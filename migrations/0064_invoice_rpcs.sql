-- Migration 0064 — invoice RPCs (T-0205, plan T-0204 step 3b)
-- All app writes to invoices go through these SECURITY DEFINER functions:
--   list_invoiceable_hour_reports, create_invoice_draft, save_invoice_draft,
--   delete_invoice_draft, send_invoice, mark_invoice_paid, mark_invoice_unpaid,
--   notify_invoice_paid (employer "I've paid" notice), cancel_invoice (credit note).
-- Signatures are FROZEN in company/outputs/engineering/T-0205-rpc-contract.md.
--
-- Rules: every function sets search_path = public, pg_temp, checks auth.uid() first,
-- locks rows with FOR UPDATE, uses explicit columns, and is granted to authenticated
-- only (revoked from public AND anon, because Supabase default privileges grant anon).
-- Errors are raised as stable machine codes (message = code), see the contract.
-- Never put the IBAN into notification or chat text.
-- Only the SELLER marks an invoice paid / unpaid. The employer can only send a notice.
--
-- Also here:
--   * notify_message_insert: skips invoice/credit_note cards (the invoice RPCs already
--     send a typed notification, so the recipient would get two).
--   * delete_own_account: same as 0060 plus a comment/guard that invoices are KEPT
--     (7 years, owner decision 5): invoices, invoice_lines, invoice_counters have no
--     FK to profiles/auth.users/orders, so nothing in the deletion cascade touches them.
--     seller_invoice_details is deleted explicitly.
-- Needs 0062 and 0063. Apply order 0062 -> 0063 -> 0064.
begin;

-- ---------------------------------------------------------------------------
-- Internal helpers (not callable by app roles)
-- ---------------------------------------------------------------------------
create or replace function public._invoice_today()
returns date
language sql
stable
set search_path = public, pg_temp
as $$ select (now() at time zone 'Europe/Amsterdam')::date; $$;

create or replace function public._invoice_money_text(p_cents bigint)
returns text
language sql
immutable
set search_path = public, pg_temp
as $$
  select case when p_cents < 0 then '-' else '' end
         || 'EUR ' || to_char(abs(p_cents) / 100.0, 'FM999999999990.00');
$$;

-- Next number for (seller, year). Atomic: the counter row lock serialises concurrent
-- sends; if the caller's transaction fails, the bump rolls back (no gaps).
create or replace function public._invoice_next_number(p_seller_id uuid, p_year int)
returns text
language plpgsql
set search_path = public, pg_temp
as $$
declare
  v_seq int;
begin
  insert into public.invoice_counters (seller_id, year, last_seq)
  values (p_seller_id, p_year, 1)
  on conflict (seller_id, year)
  do update set last_seq = public.invoice_counters.last_seq + 1
  returning last_seq into v_seq;
  return p_year::text || '-' || case when v_seq < 10000 then lpad(v_seq::text, 4, '0') else v_seq::text end;
end;
$$;

-- Notification that tolerates a deleted counterparty (invoices outlive accounts, so the
-- other side may no longer have a profile; notifications.user_id has an FK to profiles).
create or replace function public._invoice_notify(
  p_user_id uuid, p_title text, p_body text, p_type text, p_reference_id uuid
) returns void
language plpgsql
set search_path = public, pg_temp
as $$
begin
  if exists (select 1 from public.profiles p where p.id = p_user_id) then
    perform public.create_notification(p_user_id, p_title, p_body, p_type, p_reference_id);
  end if;
end;
$$;

-- Locks the invoice and checks the caller is its seller, the kind and the status.
create or replace function public._invoice_assert_seller(
  p_invoice_id uuid, p_statuses text[], p_kind text default 'invoice'
) returns void
language plpgsql
set search_path = public, pg_temp
as $$
declare
  v_uid uuid := auth.uid();
  v_seller uuid;
  v_client uuid;
  v_status text;
  v_kind text;
begin
  if v_uid is null then
    raise exception 'not_authenticated';
  end if;
  select i.seller_id, i.client_id, i.status, i.kind
    into v_seller, v_client, v_status, v_kind
  from public.invoices i
  where i.id = p_invoice_id
  for update;
  -- Not found, or a third party, or the employer looking at a draft: same answer.
  if not found
     or (v_uid <> v_seller and not (v_uid = v_client and v_status <> 'draft')) then
    raise exception 'invoice_not_found';
  end if;
  if v_uid <> v_seller then
    raise exception 'invoice_forbidden';
  end if;
  if p_kind is not null and v_kind <> p_kind then
    raise exception 'invoice_wrong_kind';
  end if;
  if not (v_status = any (p_statuses)) then
    raise exception 'invoice_wrong_status' using detail = v_status;
  end if;
end;
$$;

-- Chat card + plain text line (older app builds show the text). Returns false when no
-- conversation exists and none can be created (chat privacy / block); the invoice itself
-- is still sent and the notification still goes out.
create or replace function public._invoice_post_chat(
  p_invoice_id uuid, p_message_type text, p_content text
) returns boolean
language plpgsql
set search_path = public, pg_temp
as $$
declare
  v_seller uuid;
  v_client uuid;
  v_conv uuid;
begin
  select i.seller_id, i.client_id into v_seller, v_client
  from public.invoices i where i.id = p_invoice_id;

  select c.id into v_conv from public.conversations c
  where c.client_id = v_client and c.seller_id = v_seller;

  if v_conv is null then
    begin
      insert into public.conversations (client_id, seller_id)
      values (v_client, v_seller)
      returning id into v_conv;
    exception when others then
      raise warning '_invoice_post_chat: no conversation (% %)', sqlstate, sqlerrm;
      return false;
    end;
  end if;

  perform set_config('hupworks.invoice_message', 'on', true);
  insert into public.messages (conversation_id, sender_id, content, message_type, invoice_id)
  values (v_conv, v_seller, p_content, p_message_type, p_invoice_id);
  perform set_config('hupworks.invoice_message', 'off', true);

  update public.conversations
  set last_message = p_content, last_message_at = now()
  where id = v_conv;
  return true;
end;
$$;

-- Keeps orders.payment_received_at/by in step with the invoices of the order (D15):
-- SET when the order has live invoices and ALL are paid (only if nobody marked it
-- already); CLEARED only if this sync set it (payment_received_via_invoice). A manual mark
-- made with the old card is never touched. The order row is locked first so two
-- concurrent mark-paid calls on different invoices of one order cannot miss each other.
create or replace function public._invoice_sync_order_paid(p_order_id uuid)
returns void
language plpgsql
set search_path = public, pg_temp
as $$
declare
  v_live int;
  v_unpaid int;
  v_seller uuid;
begin
  perform 1 from public.orders o where o.id = p_order_id for update;
  if not found then
    return;
  end if;

  select count(*) filter (where i.status in ('sent', 'paid')),
         count(*) filter (where i.status = 'sent'),
         max(i.seller_id::text)::uuid
    into v_live, v_unpaid, v_seller
  from public.invoices i
  where i.order_id = p_order_id and i.kind = 'invoice';

  if v_live > 0 and v_unpaid = 0 then
    update public.orders
    set payment_received_at = now(),
        payment_received_by = v_seller,
        payment_received_via_invoice = true
    where id = p_order_id
      and payment_received_at is null;
  else
    update public.orders
    set payment_received_at = null,
        payment_received_by = null,
        payment_received_via_invoice = false
    where id = p_order_id
      and payment_received_via_invoice;
  end if;
end;
$$;

-- "480.0" -> "480", "7.5" stays
create or replace function public._invoice_minutes_text(p_minutes numeric)
returns text
language sql
immutable
set search_path = public, pg_temp
as $$ select regexp_replace(to_char(p_minutes, 'FM999999990.0'), '\.0$', ''); $$;

revoke all on function public._invoice_notify(uuid, text, text, text, uuid) from public, anon, authenticated;
revoke all on function public._invoice_minutes_text(numeric) from public, anon, authenticated;
revoke all on function public._invoice_today() from public, anon, authenticated;
revoke all on function public._invoice_money_text(bigint) from public, anon, authenticated;
revoke all on function public._invoice_next_number(uuid, int) from public, anon, authenticated;
revoke all on function public._invoice_assert_seller(uuid, text[], text) from public, anon, authenticated;
revoke all on function public._invoice_post_chat(uuid, text, text) from public, anon, authenticated;
revoke all on function public._invoice_sync_order_paid(uuid) from public, anon, authenticated;

-- ---------------------------------------------------------------------------
-- list_invoiceable_hour_reports(order) -> accepted, unclaimed reports of the caller
-- ---------------------------------------------------------------------------
create or replace function public.list_invoiceable_hour_reports(p_order_id uuid)
returns table (
  hour_report_id uuid,
  work_date date,
  minutes numeric,
  suggested_quantity numeric,
  suggested_unit_price_cents int
)
language sql
stable
security definer
set search_path = public, pg_temp
as $$
  select hr.id,
         hr.work_date,
         hr.minutes,
         greatest(round(hr.minutes / 60.0, 2), 0.01)::numeric,
         (select round(jo.price * 100)::int
            from public.job_offers jo
           where jo.id = o.job_offer_id and jo.price_basis = 'per_hour')
  from public.hour_reports hr
  join public.orders o on o.id = hr.order_id
  where auth.uid() is not null
    and o.id = p_order_id
    and o.seller_id = auth.uid()
    and hr.seller_id = auth.uid()
    and hr.status = 'accepted'
    and not exists (select 1 from public.invoice_hour_report_claims c where c.hour_report_id = hr.id)
  order by hr.work_date, hr.created_at;
$$;

-- ---------------------------------------------------------------------------
-- create_invoice_draft(order, hour reports) -> invoice id
-- ---------------------------------------------------------------------------
create or replace function public.create_invoice_draft(
  p_order_id uuid,
  p_hour_report_ids uuid[] default '{}'
) returns uuid
language plpgsql
security definer
set search_path = public, pg_temp
as $$
declare
  v_uid uuid := auth.uid();
  v_client uuid;
  v_seller uuid;
  v_status text;
  v_offer uuid;
  v_regime text;
  v_other_bp int;
  v_code text;
  v_rate int;
  v_price int;
  v_inv uuid;
  v_name text;
  v_ids uuid[];
  v_hr uuid;
  v_pos int := 0;
  r record;
begin
  if v_uid is null then
    raise exception 'not_authenticated';
  end if;

  select o.client_id, o.seller_id, lower(coalesce(o.status, '')), o.job_offer_id
    into v_client, v_seller, v_status, v_offer
  from public.orders o where o.id = p_order_id;
  if not found or v_seller <> v_uid then
    raise exception 'order_not_found';
  end if;
  if v_status not in ('active', 'delivered', 'completed') then
    raise exception 'order_not_invoiceable' using detail = v_status;
  end if;

  if (select count(*) from public.invoices i
       where i.seller_id = v_uid and i.status = 'draft') >= 200 then
    raise exception 'invoice_too_many_drafts';
  end if;

  select d.tax_regime, d.other_tax_rate_bp into v_regime, v_other_bp
  from public.seller_invoice_details d where d.user_id = v_uid;
  v_regime := coalesce(v_regime, 'nl_standard');
  v_code := case v_regime when 'nl_standard' then 'nl_21' when 'nl_kor' then 'kor' else 'other' end;
  v_rate := coalesce(public._invoice_vat_rate(v_regime, v_code, v_other_bp), 0);

  select p.name into v_name from public.profiles p where p.id = v_client;

  insert into public.invoices (kind, status, seller_id, client_id, order_id, bill_to_name, bill_to_country)
  values ('invoice', 'draft', v_uid, v_client, p_order_id, nullif(btrim(v_name), ''), 'NL')
  returning id into v_inv;

  select coalesce(array_agg(distinct x), '{}') into v_ids
  from unnest(coalesce(p_hour_report_ids, '{}')) as x where x is not null;

  select round(jo.price * 100)::int into v_price
  from public.job_offers jo
  where jo.id = v_offer and jo.price_basis = 'per_hour';
  v_price := coalesce(v_price, 0);

  for r in
    select hr.id, hr.minutes, hr.work_date, hr.seller_id, hr.order_id, hr.status
    from public.hour_reports hr
    where hr.id = any (v_ids)
    order by hr.work_date, hr.created_at
  loop
    if r.seller_id <> v_uid or r.order_id <> p_order_id or r.status <> 'accepted' then
      raise exception 'hour_report_not_invoiceable' using detail = r.id::text;
    end if;
    begin
      insert into public.invoice_hour_report_claims (hour_report_id, invoice_id)
      values (r.id, v_inv);
    exception when unique_violation then
      raise exception 'hour_report_already_invoiced' using detail = r.id::text;
    end;
    v_pos := v_pos + 1;
    insert into public.invoice_lines
      (invoice_id, position, description, quantity, unit, unit_price_cents,
       vat_code, vat_rate_bp, hour_report_id, work_date)
    values
      (v_inv, v_pos,
       to_char(r.work_date, 'YYYY-MM-DD') || ', ' || public._invoice_minutes_text(r.minutes) || ' min',
       greatest(round(r.minutes / 60.0, 2), 0.01), 'hour', v_price,
       v_code, v_rate, r.id, r.work_date);
  end loop;

  if (select count(*) from public.invoice_hour_report_claims c where c.invoice_id = v_inv)
       <> cardinality(v_ids) then
    raise exception 'hour_report_not_invoiceable'
      using detail = (select string_agg(x::text, ',') from unnest(v_ids) as x
                       where not exists (select 1 from public.invoice_hour_report_claims c
                                          where c.invoice_id = v_inv and c.hour_report_id = x));
  end if;

  perform public._invoice_recompute(v_inv);
  return v_inv;
end;
$$;

-- ---------------------------------------------------------------------------
-- save_invoice_draft(invoice, header jsonb, lines jsonb)  (replace-all lines)
-- header keys (all optional, absent = unchanged, "" = clear):
--   reference, notes, bill_to_name, bill_to_address_line1, bill_to_address_line2,
--   bill_to_postal_code, bill_to_city, bill_to_country, bill_to_vat_id
-- line keys: description, quantity, unit, unit_price_cents, vat_code, work_date?,
--   hour_report_id? (then quantity/unit/work_date come from the DB, price from the line)
-- ---------------------------------------------------------------------------
create or replace function public.save_invoice_draft(
  p_invoice_id uuid,
  p_header jsonb,
  p_lines jsonb
) returns void
language plpgsql
security definer
set search_path = public, pg_temp
as $$
declare
  v_uid uuid := auth.uid();
  v_order uuid;
  v_regime text;
  v_other_bp int;
  v_header jsonb := coalesce(p_header, '{}'::jsonb);
  v_line jsonb;
  v_pos bigint;
  v_hr uuid;
  v_seen uuid[] := '{}';
  v_claim_inv uuid;
  v_qty numeric;
  v_unit text;
  v_price int;
  v_code text;
  v_rate int;
  v_desc text;
  v_date date;
  v_minutes numeric;
  v_hr_seller uuid;
  v_hr_order uuid;
  v_hr_status text;
  v_hr_date date;
begin
  perform public._invoice_assert_seller(p_invoice_id, array['draft']);
  if jsonb_typeof(v_header) <> 'object' then
    raise exception 'invoice_invalid_header';
  end if;
  if p_lines is null or jsonb_typeof(p_lines) <> 'array' then
    raise exception 'invoice_invalid_lines';
  end if;
  if jsonb_array_length(p_lines) > 50 then
    raise exception 'invoice_too_many_lines';
  end if;

  select i.order_id into v_order from public.invoices i where i.id = p_invoice_id;
  select d.tax_regime, d.other_tax_rate_bp into v_regime, v_other_bp
  from public.seller_invoice_details d where d.user_id = v_uid;
  v_regime := coalesce(v_regime, 'nl_standard');

  begin
  update public.invoices i set
    reference = case when v_header ? 'reference' then nullif(btrim(v_header ->> 'reference'), '') else i.reference end,
    notes = case when v_header ? 'notes' then nullif(btrim(v_header ->> 'notes'), '') else i.notes end,
    bill_to_name = case when v_header ? 'bill_to_name' then nullif(btrim(v_header ->> 'bill_to_name'), '') else i.bill_to_name end,
    bill_to_address_line1 = case when v_header ? 'bill_to_address_line1' then nullif(btrim(v_header ->> 'bill_to_address_line1'), '') else i.bill_to_address_line1 end,
    bill_to_address_line2 = case when v_header ? 'bill_to_address_line2' then nullif(btrim(v_header ->> 'bill_to_address_line2'), '') else i.bill_to_address_line2 end,
    bill_to_postal_code = case when v_header ? 'bill_to_postal_code' then nullif(btrim(v_header ->> 'bill_to_postal_code'), '') else i.bill_to_postal_code end,
    bill_to_city = case when v_header ? 'bill_to_city' then nullif(btrim(v_header ->> 'bill_to_city'), '') else i.bill_to_city end,
    bill_to_country = case when v_header ? 'bill_to_country' then nullif(upper(btrim(v_header ->> 'bill_to_country')), '') else i.bill_to_country end,
    bill_to_vat_id = case when v_header ? 'bill_to_vat_id' then nullif(btrim(v_header ->> 'bill_to_vat_id'), '') else i.bill_to_vat_id end
  where i.id = p_invoice_id;
  exception when check_violation or string_data_right_truncation or invalid_text_representation then
    raise exception 'invoice_invalid_header' using detail = sqlerrm;
  end;

  -- Release claims of reports no longer on the draft; then replace all lines.
  begin
    select coalesce(array_agg((l.value ->> 'hour_report_id')::uuid)
             filter (where nullif(l.value ->> 'hour_report_id', '') is not null), '{}')
      into v_seen
    from jsonb_array_elements(p_lines) as l(value);
  exception when invalid_text_representation then
    raise exception 'invoice_invalid_line' using detail = 'hour_report_id: ' || sqlerrm;
  end;
  delete from public.invoice_hour_report_claims c
  where c.invoice_id = p_invoice_id and c.hour_report_id <> all (v_seen);
  v_seen := '{}';
  delete from public.invoice_lines where invoice_id = p_invoice_id;

  for v_line, v_pos in
    select l.value, l.ordinality from jsonb_array_elements(p_lines) with ordinality as l(value, ordinality)
  loop
    begin
      if jsonb_typeof(v_line) <> 'object' then
        raise exception 'invoice_invalid_line' using detail = v_pos::text;
      end if;
      v_hr := nullif(v_line ->> 'hour_report_id', '')::uuid;
      v_code := v_line ->> 'vat_code';
      v_price := (v_line ->> 'unit_price_cents')::int;
      v_desc := nullif(btrim(v_line ->> 'description'), '');
      if v_price is null or v_code is null then
        raise exception 'invoice_invalid_line' using detail = v_pos::text;
      end if;

      if v_hr is not null then
        if v_hr = any (v_seen) then
          raise exception 'hour_report_duplicate' using detail = v_hr::text;
        end if;
        v_seen := array_append(v_seen, v_hr);
        select hr.minutes, hr.work_date, hr.seller_id, hr.order_id, hr.status
          into v_minutes, v_hr_date, v_hr_seller, v_hr_order, v_hr_status
        from public.hour_reports hr where hr.id = v_hr;
        if not found or v_hr_seller <> v_uid or v_hr_order <> v_order or v_hr_status <> 'accepted' then
          raise exception 'hour_report_not_invoiceable' using detail = v_hr::text;
        end if;
        select c.invoice_id into v_claim_inv
        from public.invoice_hour_report_claims c where c.hour_report_id = v_hr;
        if found and v_claim_inv <> p_invoice_id then
          raise exception 'hour_report_already_invoiced' using detail = v_hr::text;
        end if;
        if not found then
          insert into public.invoice_hour_report_claims (hour_report_id, invoice_id)
          values (v_hr, p_invoice_id);
        end if;
        v_qty := greatest(round(v_minutes / 60.0, 2), 0.01);
        v_unit := 'hour';
        v_date := v_hr_date;
        v_desc := coalesce(v_desc,
          to_char(v_hr_date, 'YYYY-MM-DD') || ', ' || public._invoice_minutes_text(v_minutes) || ' min');
      else
        v_qty := round((v_line ->> 'quantity')::numeric, 2);
        v_unit := v_line ->> 'unit';
        v_date := nullif(v_line ->> 'work_date', '')::date;
        if v_qty is null or v_qty <= 0 or v_unit is null or v_desc is null then
          raise exception 'invoice_invalid_line' using detail = v_pos::text;
        end if;
      end if;

      v_rate := public._invoice_vat_rate(v_regime, v_code, v_other_bp);
      if v_rate is null then
        raise exception 'invoice_invalid_vat' using detail = v_pos::text;
      end if;

      insert into public.invoice_lines
        (invoice_id, position, description, quantity, unit, unit_price_cents,
         vat_code, vat_rate_bp, hour_report_id, work_date)
      values
        (p_invoice_id, v_pos, v_desc, v_qty, v_unit, v_price, v_code, v_rate, v_hr, v_date);
    exception
      when invalid_text_representation or numeric_value_out_of_range
           or invalid_datetime_format or datetime_field_overflow
           or check_violation then
        raise exception 'invoice_invalid_line' using detail = v_pos::text || ': ' || sqlerrm;
      when unique_violation then
        raise exception 'hour_report_already_invoiced' using detail = coalesce(v_hr::text, '');
    end;
  end loop;

  perform public._invoice_recompute(p_invoice_id);
end;
$$;

-- ---------------------------------------------------------------------------
-- delete_invoice_draft(invoice): draft only. Consumes no number. Claims cascade.
-- ---------------------------------------------------------------------------
create or replace function public.delete_invoice_draft(p_invoice_id uuid)
returns void
language plpgsql
security definer
set search_path = public, pg_temp
as $$
begin
  perform public._invoice_assert_seller(p_invoice_id, array['draft']);
  delete from public.invoices where id = p_invoice_id;
end;
$$;

-- ---------------------------------------------------------------------------
-- send_invoice(invoice) -> jsonb. Validates, numbers, snapshots, notifies, posts chat.
-- Everything happens in one transaction: any failure rolls back, so no number is used.
-- ---------------------------------------------------------------------------
create or replace function public.send_invoice(p_invoice_id uuid)
returns jsonb
language plpgsql
security definer
set search_path = public, pg_temp
as $$
declare
  v_uid uuid := auth.uid();
  v_client uuid;
  v_order uuid;
  v_bill_name text; v_bill_a1 text; v_bill_pc text; v_bill_city text; v_bill_cc text;
  d record;
  v_missing text[] := '{}';
  v_lines int;
  v_gross bigint;
  v_net bigint;
  v_today date := public._invoice_today();
  v_number text;
  v_note text;
  v_seller_name text;
  v_chat boolean;
begin
  perform public._invoice_assert_seller(p_invoice_id, array['draft']);

  select i.client_id, i.order_id, i.bill_to_name, i.bill_to_address_line1,
         i.bill_to_postal_code, i.bill_to_city, i.bill_to_country
    into v_client, v_order, v_bill_name, v_bill_a1, v_bill_pc, v_bill_city, v_bill_cc
  from public.invoices i where i.id = p_invoice_id;

  if public.pair_contact_blocked(v_uid, v_client) then
    raise exception 'invoice_contact_blocked';
  end if;

  select sd.legal_name, sd.trade_name, sd.address_line1, sd.address_line2, sd.postal_code,
         sd.city, sd.country, sd.tax_regime, sd.kvk_number, sd.vat_id,
         sd.other_tax_label, sd.other_tax_rate_bp, sd.iban, sd.bic,
         sd.payment_term_days, sd.invoice_footer
    into d
  from public.seller_invoice_details sd where sd.user_id = v_uid
  for share;
  if not found then
    raise exception 'invoice_details_missing';
  end if;

  if d.legal_name is null then v_missing := array_append(v_missing, 'legal_name'::text); end if;
  if d.address_line1 is null then v_missing := array_append(v_missing, 'address_line1'::text); end if;
  if d.postal_code is null then v_missing := array_append(v_missing, 'postal_code'::text); end if;
  if d.city is null then v_missing := array_append(v_missing, 'city'::text); end if;
  if d.iban is null then v_missing := array_append(v_missing, 'iban'::text); end if;
  if d.tax_regime = 'nl_standard' then
    if d.kvk_number is null then v_missing := array_append(v_missing, 'kvk_number'::text); end if;
    if d.vat_id is null then v_missing := array_append(v_missing, 'vat_id'::text); end if;
  elsif d.tax_regime = 'nl_kor' then
    if d.kvk_number is null then v_missing := array_append(v_missing, 'kvk_number'::text); end if;
  else
    if d.other_tax_label is null then v_missing := array_append(v_missing, 'other_tax_label'::text); end if;
    if d.other_tax_rate_bp is null then v_missing := array_append(v_missing, 'other_tax_rate_bp'::text); end if;
  end if;
  if v_bill_name is null then v_missing := array_append(v_missing, 'bill_to_name'::text); end if;
  if v_bill_a1 is null then v_missing := array_append(v_missing, 'bill_to_address_line1'::text); end if;
  if v_bill_pc is null then v_missing := array_append(v_missing, 'bill_to_postal_code'::text); end if;
  if v_bill_city is null then v_missing := array_append(v_missing, 'bill_to_city'::text); end if;
  if v_bill_cc is null then v_missing := array_append(v_missing, 'bill_to_country'::text); end if;
  select count(*) into v_lines from public.invoice_lines l where l.invoice_id = p_invoice_id;
  if v_lines = 0 then v_missing := array_append(v_missing, 'lines'::text); end if;
  if cardinality(v_missing) > 0 then
    raise exception 'invoice_incomplete' using detail = array_to_string(v_missing, ',');
  end if;

  -- The regime may have changed since the lines were saved: re-derive every rate from
  -- the live rules, or refuse.
  if exists (select 1 from public.invoice_lines l
              where l.invoice_id = p_invoice_id
                and public._invoice_vat_rate(d.tax_regime, l.vat_code, d.other_tax_rate_bp) is null) then
    raise exception 'invoice_invalid_vat';
  end if;
  update public.invoice_lines l
  set vat_rate_bp = public._invoice_vat_rate(d.tax_regime, l.vat_code, d.other_tax_rate_bp)
  where l.invoice_id = p_invoice_id;
  perform public._invoice_recompute(p_invoice_id);

  select i.gross_total_cents, i.net_total_cents into v_gross, v_net
  from public.invoices i where i.id = p_invoice_id;
  if v_gross <= 0 or v_net <= 0 then
    raise exception 'invoice_total_not_positive';
  end if;
  if v_gross > 1000000000 then
    raise exception 'invoice_total_too_large';   -- EUR 10,000,000
  end if;

  v_number := public._invoice_next_number(v_uid, extract(year from v_today)::int);
  v_note := case when d.tax_regime = 'nl_kor' then
    'Vrijgesteld van btw op grond van de kleineondernemersregeling (KOR). / VAT exempt under the Dutch small business scheme (KOR).'
    else null end;

  update public.invoices i set
    status = 'sent',
    invoice_number = v_number,
    issue_date = v_today,
    due_date = v_today + d.payment_term_days,
    sent_at = now(),
    seller_legal_name = d.legal_name,
    seller_trade_name = d.trade_name,
    seller_address_line1 = d.address_line1,
    seller_address_line2 = d.address_line2,
    seller_postal_code = d.postal_code,
    seller_city = d.city,
    seller_country = d.country,
    seller_tax_regime = d.tax_regime,
    seller_kvk_number = d.kvk_number,
    seller_vat_id = d.vat_id,
    seller_other_tax_label = d.other_tax_label,
    seller_iban = d.iban,
    seller_bic = d.bic,
    seller_footer = d.invoice_footer,
    tax_note = v_note
  where i.id = p_invoice_id;

  perform public._invoice_sync_order_paid(v_order);

  select coalesce(nullif(btrim(p.name), ''), d.legal_name) into v_seller_name
  from public.profiles p where p.id = v_uid;

  perform public._invoice_notify(
    v_client,
    'New invoice',
    v_seller_name || ' sent you invoice ' || v_number || ' of '
      || public._invoice_money_text(v_gross) || '.',
    'invoice',
    p_invoice_id);

  v_chat := public._invoice_post_chat(
    p_invoice_id, 'invoice',
    'Invoice ' || v_number || ' - ' || public._invoice_money_text(v_gross));

  return jsonb_build_object(
    'invoice_id', p_invoice_id,
    'invoice_number', v_number,
    'issue_date', v_today,
    'due_date', v_today + d.payment_term_days,
    'gross_total_cents', v_gross,
    'chat_posted', v_chat);
end;
$$;

-- ---------------------------------------------------------------------------
-- mark_invoice_paid / mark_invoice_unpaid: SELLER ONLY (owner decision 3)
-- ---------------------------------------------------------------------------
create or replace function public.mark_invoice_paid(
  p_invoice_id uuid,
  p_paid_on date default null
) returns void
language plpgsql
security definer
set search_path = public, pg_temp
as $$
declare
  v_uid uuid := auth.uid();
  v_client uuid;
  v_order uuid;
  v_issue date;
  v_number text;
  v_paid_on date;
  v_today date := public._invoice_today();
begin
  perform public._invoice_assert_seller(p_invoice_id, array['sent']);
  select i.client_id, i.order_id, i.issue_date, i.invoice_number
    into v_client, v_order, v_issue, v_number
  from public.invoices i where i.id = p_invoice_id;

  v_paid_on := coalesce(p_paid_on, v_today);
  if v_paid_on > v_today then
    raise exception 'invoice_paid_on_future';
  end if;
  if v_paid_on < v_issue then
    raise exception 'invoice_paid_on_before_issue';
  end if;

  update public.invoices i
  set status = 'paid', paid_at = now(), paid_on = v_paid_on, paid_by = v_uid
  where i.id = p_invoice_id;

  perform public._invoice_sync_order_paid(v_order);
  perform public._invoice_notify(
    v_client,
    'Invoice marked as paid',
    'Invoice ' || v_number || ' was marked as paid by the freelancer (payment happens outside the app).',
    'invoice_paid',
    p_invoice_id);
end;
$$;

create or replace function public.mark_invoice_unpaid(p_invoice_id uuid)
returns void
language plpgsql
security definer
set search_path = public, pg_temp
as $$
declare
  v_order uuid;
begin
  perform public._invoice_assert_seller(p_invoice_id, array['paid']);
  select i.order_id into v_order from public.invoices i where i.id = p_invoice_id;
  update public.invoices i
  set status = 'sent', paid_at = null, paid_on = null, paid_by = null
  where i.id = p_invoice_id;
  perform public._invoice_sync_order_paid(v_order);
end;
$$;

-- ---------------------------------------------------------------------------
-- notify_invoice_paid(invoice): EMPLOYER ONLY. "I've paid" notice to the seller.
-- Never changes the invoice status. Once per invoice.
-- ---------------------------------------------------------------------------
create or replace function public.notify_invoice_paid(p_invoice_id uuid)
returns void
language plpgsql
security definer
set search_path = public, pg_temp
as $$
declare
  v_uid uuid := auth.uid();
  v_seller uuid;
  v_client uuid;
  v_status text;
  v_kind text;
  v_number text;
  v_notice timestamptz;
  v_name text;
begin
  if v_uid is null then
    raise exception 'not_authenticated';
  end if;
  select i.seller_id, i.client_id, i.status, i.kind, i.invoice_number, i.employer_paid_notice_at
    into v_seller, v_client, v_status, v_kind, v_number, v_notice
  from public.invoices i where i.id = p_invoice_id
  for update;
  if not found or v_status = 'draft' or v_uid <> v_client then
    raise exception 'invoice_not_found';
  end if;
  if v_kind <> 'invoice' then
    raise exception 'invoice_wrong_kind';
  end if;
  if v_status <> 'sent' then
    raise exception 'invoice_wrong_status' using detail = v_status;
  end if;
  if v_notice is not null then
    raise exception 'invoice_notice_already_sent';
  end if;

  update public.invoices i
  set employer_paid_notice_at = now(), employer_paid_notice_by = v_uid
  where i.id = p_invoice_id;

  select coalesce(nullif(btrim(p.name), ''), 'The employer') into v_name
  from public.profiles p where p.id = v_uid;
  perform public._invoice_notify(
    v_seller,
    'Employer says they paid',
    v_name || ' says invoice ' || v_number || ' is paid. Check your bank and mark it as paid.',
    'invoice_paid_notice',
    p_invoice_id);
end;
$$;

-- ---------------------------------------------------------------------------
-- cancel_invoice(invoice, reason) -> credit note id. Full credit note + cancel.
-- ---------------------------------------------------------------------------
create or replace function public.cancel_invoice(
  p_invoice_id uuid,
  p_reason text
) returns uuid
language plpgsql
security definer
set search_path = public, pg_temp
as $$
declare
  v_uid uuid := auth.uid();
  o record;
  v_reason text := nullif(btrim(p_reason), '');
  v_cn uuid := gen_random_uuid();
  v_today date := public._invoice_today();
  v_number text;
  v_gross bigint;
begin
  perform public._invoice_assert_seller(p_invoice_id, array['sent', 'paid']);
  if v_reason is null or char_length(v_reason) > 500 then
    raise exception 'invoice_reason_required';
  end if;

  select i.client_id, i.order_id, i.invoice_number, i.credit_note_id, i.reference,
         i.bill_to_name, i.bill_to_address_line1, i.bill_to_address_line2,
         i.bill_to_postal_code, i.bill_to_city, i.bill_to_country, i.bill_to_vat_id,
         i.seller_legal_name, i.seller_trade_name, i.seller_address_line1, i.seller_address_line2,
         i.seller_postal_code, i.seller_city, i.seller_country, i.seller_tax_regime,
         i.seller_kvk_number, i.seller_vat_id, i.seller_other_tax_label,
         i.seller_iban, i.seller_bic, i.seller_footer, i.tax_note
    into o
  from public.invoices i where i.id = p_invoice_id;

  if o.credit_note_id is not null then
    raise exception 'invoice_already_credited';
  end if;

  -- Build the credit note as a draft first (lines are locked once sent), then send it.
  insert into public.invoices (
    id, kind, status, seller_id, client_id, order_id, credits_invoice_id, notes, reference,
    bill_to_name, bill_to_address_line1, bill_to_address_line2, bill_to_postal_code,
    bill_to_city, bill_to_country, bill_to_vat_id,
    seller_legal_name, seller_trade_name, seller_address_line1, seller_address_line2,
    seller_postal_code, seller_city, seller_country, seller_tax_regime,
    seller_kvk_number, seller_vat_id, seller_other_tax_label,
    seller_iban, seller_bic, seller_footer, tax_note)
  values (
    v_cn, 'credit_note', 'draft', v_uid, o.client_id, o.order_id, p_invoice_id, v_reason, o.reference,
    o.bill_to_name, o.bill_to_address_line1, o.bill_to_address_line2, o.bill_to_postal_code,
    o.bill_to_city, o.bill_to_country, o.bill_to_vat_id,
    o.seller_legal_name, o.seller_trade_name, o.seller_address_line1, o.seller_address_line2,
    o.seller_postal_code, o.seller_city, o.seller_country, o.seller_tax_regime,
    o.seller_kvk_number, o.seller_vat_id, o.seller_other_tax_label,
    o.seller_iban, o.seller_bic, o.seller_footer, o.tax_note);

  insert into public.invoice_lines
    (invoice_id, position, description, quantity, unit, unit_price_cents,
     vat_code, vat_rate_bp, work_date)
  select v_cn, l.position, l.description, l.quantity, l.unit, -l.unit_price_cents,
         l.vat_code, l.vat_rate_bp, l.work_date
  from public.invoice_lines l where l.invoice_id = p_invoice_id;

  perform public._invoice_recompute(v_cn);
  select i.gross_total_cents into v_gross from public.invoices i where i.id = v_cn;

  v_number := public._invoice_next_number(v_uid, extract(year from v_today)::int);
  update public.invoices i set
    status = 'sent', invoice_number = v_number, issue_date = v_today, due_date = v_today,
    sent_at = now()
  where i.id = v_cn;

  update public.invoices i set
    status = 'cancelled', cancelled_at = now(), cancel_reason = v_reason, credit_note_id = v_cn
  where i.id = p_invoice_id;

  -- The hours can be billed again on a corrected invoice.
  delete from public.invoice_hour_report_claims c where c.invoice_id = p_invoice_id;

  perform public._invoice_sync_order_paid(o.order_id);

  perform public._invoice_notify(
    o.client_id,
    'Credit note',
    'Invoice ' || o.invoice_number || ' was cancelled. Credit note ' || v_number
      || ' of ' || public._invoice_money_text(v_gross) || '.',
    'credit_note',
    v_cn);

  perform public._invoice_post_chat(
    v_cn, 'credit_note',
    'Credit note ' || v_number || ' - ' || public._invoice_money_text(v_gross));

  return v_cn;
end;
$$;

-- ---------------------------------------------------------------------------
-- notify_message_insert: do not add a second notification for invoice cards.
-- Body is the 0024 function plus the early return.
-- ---------------------------------------------------------------------------
create or replace function public.notify_message_insert()
returns trigger
language plpgsql
security definer
set search_path = public
as $$
declare
  v_client_id uuid;
  v_seller_id uuid;
  v_recipient uuid;
  v_sender_name text;
  v_context text;
  v_order_id uuid;
  v_job_title text;
  v_body text;
  v_preview text;
begin
  if new.message_type in ('invoice', 'credit_note') then
    return new;
  end if;

  select c.client_id, c.seller_id
    into v_client_id, v_seller_id
    from public.conversations c
    where c.id = new.conversation_id;

  if not found then
    return new;
  end if;

  if new.sender_id = v_client_id then
    v_recipient := v_seller_id;
  elsif new.sender_id = v_seller_id then
    v_recipient := v_client_id;
  else
    return new;
  end if;

  if v_recipient is null or v_recipient = new.sender_id then
    return new;
  end if;

  select p.name into v_sender_name
    from public.profiles p
    where p.id = new.sender_id;

  select o.id,
         coalesce(jp.title, s.title)
    into v_order_id, v_job_title
    from public.orders o
    left join public.job_offers jo on jo.id = o.job_offer_id
    left join public.job_posts jp on jp.id = jo.job_post_id
    left join public.services s on s.id = o.service_id
    where o.client_id = v_client_id
      and o.seller_id = v_seller_id
      and lower(coalesce(o.status, '')) not in ('completed', 'cancelled')
    order by o.created_at desc
    limit 1;

  if v_job_title is not null and trim(v_job_title) <> '' then
    v_context := trim(v_job_title);
  elsif v_order_id is not null then
    v_context := 'Order #' || upper(substring(v_order_id::text, 1, 8));
  end if;

  v_preview := left(trim(coalesce(new.content, '')), 120);
  if v_preview = '' and new.attachment_url is not null then
    v_preview := 'Sent an attachment';
  end if;

  if v_context is not null then
    v_body := 'You have a new message about "' || v_context || '".';
    if v_preview <> '' then
      v_body := v_body || ' "' || v_preview || '"';
    end if;
  elsif v_preview <> '' then
    v_body := v_preview;
  else
    v_body := 'You have a new message.';
  end if;

  perform public._invoice_notify(
    v_recipient,
    coalesce(nullif(trim(v_sender_name), ''), 'New message'),
    v_body,
    'message',
    new.conversation_id
  );

  return new;
end;
$$;

-- ---------------------------------------------------------------------------
-- set_order_payment_received (0037) + guard: once an order has a live invoice
-- (sent or paid), the invoice status is authoritative and only the seller marks
-- paid (owner decision 3), so the old order-level mark is refused for either party.
-- Orders without invoices (or only draft/cancelled ones) behave exactly as before.
-- Also records that the mark is manual (never cleared by the invoice sync).
-- ---------------------------------------------------------------------------
create or replace function public.set_order_payment_received(
  p_order_id uuid,
  p_received boolean
)
returns void
language plpgsql
security definer
set search_path = public, pg_temp
as $$
declare
  v_client uuid;
  v_seller uuid;
  v_status text;
begin
  if auth.uid() is null then
    raise exception 'Not authenticated';
  end if;

  select o.client_id, o.seller_id, o.status into v_client, v_seller, v_status
  from public.orders o where o.id = p_order_id for update;
  if not found then
    raise exception 'Order not found';
  end if;

  if auth.uid() is distinct from v_client and auth.uid() is distinct from v_seller then
    raise exception 'Only the client or seller can update payment status';
  end if;

  if exists (select 1 from public.invoices i
              where i.order_id = p_order_id and i.kind = 'invoice'
                and i.status in ('sent', 'paid')) then
    raise exception 'order_has_invoices';
  end if;

  if lower(coalesce(v_status, '')) <> 'completed' then
    raise exception 'Payment can only be marked on completed orders';
  end if;

  if p_received then
    update public.orders
    set payment_received_at = coalesce(payment_received_at, now()),
        payment_received_by = coalesce(payment_received_by, auth.uid()),
        payment_received_via_invoice = false
    where id = p_order_id;
  else
    update public.orders
    set payment_received_at = null,
        payment_received_by = null,
        payment_received_via_invoice = false
    where id = p_order_id;
  end if;
end;
$$;

revoke all on function public.set_order_payment_received(uuid, boolean) from public, anon;
grant execute on function public.set_order_payment_received(uuid, boolean) to authenticated;

-- ---------------------------------------------------------------------------
-- delete_own_account: same as 0060 + explicit seller_invoice_details delete.
-- RETENTION (owner decision 5): invoices, invoice_lines, invoice_counters and
-- invoice_hour_report_claims' parent rows are NOT deleted (drafts are, see below). They have no FK to
-- profiles / auth.users / orders. (Claims go with the orders via hour_reports cascade,
-- which only frees the hour-report links.) The counterparty keeps seeing the invoice.
-- ---------------------------------------------------------------------------
create or replace function public.delete_own_account()
returns void
language plpgsql
security definer
set search_path = public, pg_temp
as $$
declare
  uid uuid := auth.uid();
begin
  if uid is null then
    raise exception 'Not authenticated';
  end if;

  perform public.prepare_account_deletion(uid);

  delete from public.user_private_details where user_id = uid;
  delete from public.seller_invoice_details where user_id = uid;

  -- Drafts are not legal records (no number): remove the user's own drafts and drafts
  -- addressed to them (lines and hour-report claims cascade). Sent invoices stay.
  delete from public.invoices
  where status = 'draft' and (seller_id = uid or client_id = uid);

  -- Cascades most marketplace rows (seller_profiles, chat, jobs, etc.).
  -- NOT invoices / invoice_lines / invoice_counters (kept 7 years, no FK).
  delete from public.profiles where id = uid;

  -- Remove Auth identity (also cascades verification tables -> auth.users).
  delete from auth.users where id = uid;
end;
$$;

revoke all on function public.delete_own_account() from public;
grant execute on function public.delete_own_account() to authenticated;
grant execute on function public.delete_own_account() to service_role;

-- ---------------------------------------------------------------------------
-- Grants for the public RPCs: authenticated only (anon explicitly revoked).
-- ---------------------------------------------------------------------------
revoke all on function public.list_invoiceable_hour_reports(uuid) from public, anon;
revoke all on function public.create_invoice_draft(uuid, uuid[]) from public, anon;
revoke all on function public.save_invoice_draft(uuid, jsonb, jsonb) from public, anon;
revoke all on function public.delete_invoice_draft(uuid) from public, anon;
revoke all on function public.send_invoice(uuid) from public, anon;
revoke all on function public.mark_invoice_paid(uuid, date) from public, anon;
revoke all on function public.mark_invoice_unpaid(uuid) from public, anon;
revoke all on function public.notify_invoice_paid(uuid) from public, anon;
revoke all on function public.cancel_invoice(uuid, text) from public, anon;
revoke all on function public.delete_own_account() from anon;

grant execute on function public.list_invoiceable_hour_reports(uuid) to authenticated;
grant execute on function public.create_invoice_draft(uuid, uuid[]) to authenticated;
grant execute on function public.save_invoice_draft(uuid, jsonb, jsonb) to authenticated;
grant execute on function public.delete_invoice_draft(uuid) to authenticated;
grant execute on function public.send_invoice(uuid) to authenticated;
grant execute on function public.mark_invoice_paid(uuid, date) to authenticated;
grant execute on function public.mark_invoice_unpaid(uuid) to authenticated;
grant execute on function public.notify_invoice_paid(uuid) to authenticated;
grant execute on function public.cancel_invoice(uuid, text) to authenticated;

commit;
