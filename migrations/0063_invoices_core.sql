-- Migration 0063 — invoices core data (T-0205, plan T-0204 step 3a)
-- Tables: invoice_counters, invoices (invoice + credit note in one table, status
-- draft/sent/paid/cancelled), invoice_lines, invoice_hour_report_claims.
-- Views: my_invoices, my_invoice_lines (the ONLY read path for the app).
-- Triggers: sent invoices are immutable (only the paid/cancel fields may change).
-- messages: new message types 'invoice' / 'credit_note' + invoice_id, guarded so only
-- the invoice RPCs (0064) can create them.
--
-- Rules (see company/outputs/engineering/T-0204-invoice-tech-plan.md + T-0205 owner decisions):
--   * Money = integer cents, EUR only (currency check). VAT rate in basis points.
--     All totals are computed in the DB; the client never supplies totals or rates.
--   * No direct table access for anon/authenticated. Reads: my_* views. Writes: definer RPCs (0064).
--   * invoices.seller_id / client_id / order_id are plain uuid with NO foreign keys on
--     purpose: invoices are kept ~7 years (owner decision 5) even if an account or an
--     order is deleted. See delete_own_account in 0064.
--   * Numbering YYYY-NNNN per seller per year, same series for credit notes, assigned only
--     inside send_invoice / cancel_invoice (0064). Drafts have no number.
--   * Only the SELLER marks an invoice paid (owner decision 3). The employer can only record
--     an "I've paid" notice (employer_paid_notice_*), which never changes the status.
-- Tax rules need accountant sign-off before launch; this is not legal advice.
-- Needs 0062 (not strictly), 0025 (messages.message_type) and 0010 (notifications).
-- Additive; safe to apply before any app release. Apply order 0062 -> 0063 -> 0064.
begin;

-- ---------------------------------------------------------------------------
-- Counters
-- ---------------------------------------------------------------------------
create table if not exists public.invoice_counters (
  seller_id uuid not null,
  year      int  not null check (year between 2000 and 2999),
  last_seq  int  not null check (last_seq >= 0),
  primary key (seller_id, year)
);
comment on table public.invoice_counters is
  'Per seller per year invoice sequence (T-0205). Bumped only inside send_invoice/cancel_invoice. No FK: kept when the account is deleted.';

-- ---------------------------------------------------------------------------
-- Invoices (kind invoice | credit_note)
-- ---------------------------------------------------------------------------
create table if not exists public.invoices (
  id             uuid primary key default gen_random_uuid(),
  kind           text not null default 'invoice',
  status         text not null default 'draft',
  seller_id      uuid not null,
  client_id      uuid not null,
  order_id       uuid not null,
  invoice_number text,
  issue_date     date,
  due_date       date,
  currency       text not null default 'EUR',
  credits_invoice_id uuid references public.invoices (id),
  credit_note_id     uuid references public.invoices (id),
  reference      text,
  notes          text,

  -- bill-to (typed by the seller; owner decision 4)
  bill_to_name          text,
  bill_to_address_line1 text,
  bill_to_address_line2 text,
  bill_to_postal_code   text,
  bill_to_city          text,
  bill_to_country       text default 'NL',
  bill_to_vat_id        text,

  -- seller snapshot, copied by send_invoice / cancel_invoice (never read live afterwards)
  seller_legal_name    text,
  seller_trade_name    text,
  seller_address_line1 text,
  seller_address_line2 text,
  seller_postal_code   text,
  seller_city          text,
  seller_country       text,
  seller_tax_regime    text,
  seller_kvk_number    text,
  seller_vat_id        text,
  seller_other_tax_label text,
  seller_iban          text,
  seller_bic           text,
  seller_footer        text,
  tax_note             text,

  -- totals (DB computed, integer cents)
  net_total_cents   bigint not null default 0,
  vat_total_cents   bigint not null default 0,
  gross_total_cents bigint not null default 0,
  vat_breakdown     jsonb  not null default '[]'::jsonb,

  sent_at       timestamptz,
  paid_at       timestamptz,
  paid_on       date,
  paid_by       uuid,
  employer_paid_notice_at timestamptz,
  employer_paid_notice_by uuid,
  cancelled_at  timestamptz,
  cancel_reason text,
  created_at    timestamptz not null default now(),
  updated_at    timestamptz not null default now(),

  constraint invoices_kind_check check (kind in ('invoice', 'credit_note')),
  constraint invoices_status_check check (status in ('draft', 'sent', 'paid', 'cancelled')),
  constraint invoices_currency_check check (currency = 'EUR'),
  constraint invoices_credit_note_status
    check (kind = 'invoice' or status in ('draft', 'sent')),
  constraint invoices_credit_link
    check ((kind = 'credit_note') = (credits_invoice_id is not null)),
  constraint invoices_credit_note_not_self_credited
    check (kind = 'invoice' or credit_note_id is null),
  constraint invoices_number_format
    check (invoice_number is null or invoice_number ~ '^[0-9]{4}-[0-9]{4,}$'),
  constraint invoices_reference_len check (reference is null or char_length(reference) <= 200),
  constraint invoices_notes_len check (notes is null or char_length(notes) <= 1000),
  constraint invoices_bill_to_name_len
    check (bill_to_name is null or char_length(btrim(bill_to_name)) between 1 and 200),
  constraint invoices_bill_to_addr_len
    check ((bill_to_address_line1 is null or char_length(bill_to_address_line1) <= 200)
       and (bill_to_address_line2 is null or char_length(bill_to_address_line2) <= 200)
       and (bill_to_postal_code is null or char_length(bill_to_postal_code) <= 20)
       and (bill_to_city is null or char_length(bill_to_city) <= 100)
       and (bill_to_vat_id is null or char_length(bill_to_vat_id) <= 40)),
  constraint invoices_bill_to_country_check
    check (bill_to_country is null or bill_to_country ~ '^[A-Z]{2}$'),
  constraint invoices_cancel_reason_len
    check (cancel_reason is null or char_length(cancel_reason) <= 500),
  constraint invoices_seller_regime_check
    check (seller_tax_regime is null or seller_tax_regime in ('nl_standard', 'nl_kor', 'other')),

  -- draft rows carry no number; every non-draft row is complete
  constraint invoices_draft_has_no_number
    check (status <> 'draft' or (invoice_number is null and sent_at is null)),
  constraint invoices_sent_complete
    check (status = 'draft' or (
      invoice_number is not null and issue_date is not null and due_date is not null
      and sent_at is not null
      and seller_legal_name is not null and seller_address_line1 is not null
      and seller_postal_code is not null and seller_city is not null
      and seller_country is not null and seller_tax_regime is not null
      and seller_iban is not null
      and bill_to_name is not null and bill_to_address_line1 is not null
      and bill_to_postal_code is not null and bill_to_city is not null
      and bill_to_country is not null)),
  constraint invoices_due_after_issue
    check (due_date is null or issue_date is null or due_date >= issue_date),
  constraint invoices_totals_sign
    check (status = 'draft'
           or (kind = 'invoice' and gross_total_cents >= 0 and net_total_cents >= 0)
           or (kind = 'credit_note' and gross_total_cents <= 0 and net_total_cents <= 0)),
  constraint invoices_totals_sum
    check (gross_total_cents = net_total_cents + vat_total_cents),
  constraint invoices_paid_complete
    check (status <> 'paid' or (paid_at is not null and paid_on is not null and paid_by is not null)),
  constraint invoices_sent_not_paid
    check (status <> 'sent' or (paid_at is null and paid_on is null and paid_by is null)),
  constraint invoices_cancelled_complete
    check (status <> 'cancelled' or (cancelled_at is not null and credit_note_id is not null))
);

comment on table public.invoices is
  'Invoices and credit notes (T-0205). No direct access for app roles: read via my_invoices, write via definer RPCs (0064). Sent rows are immutable (trigger).';

create unique index if not exists invoices_seller_number_uidx
  on public.invoices (seller_id, invoice_number)
  where invoice_number is not null;
create unique index if not exists invoices_one_credit_note_uidx
  on public.invoices (credits_invoice_id)
  where credits_invoice_id is not null;
create index if not exists invoices_seller_status_idx
  on public.invoices (seller_id, status, created_at desc);
create index if not exists invoices_client_status_idx
  on public.invoices (client_id, status, created_at desc)
  where status <> 'draft';
create index if not exists invoices_order_idx
  on public.invoices (order_id);

-- ---------------------------------------------------------------------------
-- Lines
-- ---------------------------------------------------------------------------
create table if not exists public.invoice_lines (
  id          uuid primary key default gen_random_uuid(),
  invoice_id  uuid not null references public.invoices (id) on delete cascade,
  position    int  not null check (position >= 1),
  description text not null,
  quantity    numeric(10,2) not null,
  unit        text not null,
  unit_price_cents int not null,
  vat_code    text not null,
  vat_rate_bp int not null,
  line_net_cents bigint not null default 0,
  hour_report_id uuid,
  work_date   date,

  constraint invoice_lines_desc_len check (char_length(btrim(description)) between 1 and 300),
  constraint invoice_lines_qty check (quantity > 0),
  constraint invoice_lines_unit check (unit in ('hour', 'day', 'piece', 'fixed')),
  constraint invoice_lines_price_range check (unit_price_cents between -100000000 and 100000000),
  constraint invoice_lines_vat_code check (vat_code in ('nl_21', 'nl_9', 'nl_0', 'kor', 'other')),
  constraint invoice_lines_vat_rate check (vat_rate_bp between 0 and 10000),
  constraint invoice_lines_position_uniq unique (invoice_id, position)
);

comment on table public.invoice_lines is
  'Invoice lines (T-0205). hour_report_id is plain history (no FK); the claim table enforces single use.';

-- ---------------------------------------------------------------------------
-- Hour-report claims: a report can be on at most one live invoice.
-- ---------------------------------------------------------------------------
create table if not exists public.invoice_hour_report_claims (
  hour_report_id uuid primary key references public.hour_reports (id) on delete cascade,
  invoice_id     uuid not null references public.invoices (id) on delete cascade,
  created_at     timestamptz not null default now()
);
create index if not exists invoice_hour_report_claims_invoice_idx
  on public.invoice_hour_report_claims (invoice_id);

comment on table public.invoice_hour_report_claims is
  'One row per hour report that sits on a live (draft/sent/paid) invoice. Deleted with the draft or when the invoice is cancelled, so the hours can be billed again.';

-- ---------------------------------------------------------------------------
-- orders: remember when the paid mark was set by the invoice sync (not by a person), so
-- the sync only ever clears its own mark and never a manual one (review M1).
-- ---------------------------------------------------------------------------
alter table public.orders
  add column if not exists payment_received_via_invoice boolean not null default false;
comment on column public.orders.payment_received_via_invoice is
  'True only while payment_received_at/by were set by the invoice sync (T-0205). Manual marks keep it false and are never cleared by invoices.';

-- ---------------------------------------------------------------------------
-- Tax rule helper (mirrors lib/core/invoice/invoice_tax_rules.dart). NULL = invalid.
-- ---------------------------------------------------------------------------
create or replace function public._invoice_vat_rate(
  p_regime text, p_code text, p_other_bp int
) returns int
language sql
immutable
set search_path = public, pg_temp
as $$
  select case
    when p_regime = 'nl_standard' and p_code = 'nl_21' then 2100
    when p_regime = 'nl_standard' and p_code = 'nl_9'  then 900
    when p_regime = 'nl_standard' and p_code = 'nl_0'  then 0
    when p_regime = 'nl_kor'      and p_code = 'kor'   then 0
    when p_regime = 'other'       and p_code = 'other' then p_other_bp
    else null
  end;
$$;

-- ---------------------------------------------------------------------------
-- Totals
-- ---------------------------------------------------------------------------
create or replace function public._invoice_recompute(p_invoice_id uuid)
returns void
language plpgsql
set search_path = public, pg_temp
as $$
declare
  v_breakdown jsonb;
  v_net bigint;
  v_vat bigint;
begin
  with g as (
    select vat_code, vat_rate_bp, sum(line_net_cents)::bigint as net
    from public.invoice_lines
    where invoice_id = p_invoice_id
    group by vat_code, vat_rate_bp
  ), g2 as (
    select vat_code, vat_rate_bp, net,
           round(net::numeric * vat_rate_bp / 10000.0)::bigint as vat
    from g
  )
  select coalesce(jsonb_agg(jsonb_build_object(
           'vat_code', vat_code, 'rate_bp', vat_rate_bp,
           'net_cents', net, 'vat_cents', vat)
           order by vat_rate_bp desc, vat_code), '[]'::jsonb),
         coalesce(sum(net), 0)::bigint,
         coalesce(sum(vat), 0)::bigint
    into v_breakdown, v_net, v_vat
  from g2;

  update public.invoices
  set vat_breakdown = v_breakdown,
      net_total_cents = v_net,
      vat_total_cents = v_vat,
      gross_total_cents = v_net + v_vat
  where id = p_invoice_id;
end;
$$;

-- line_net_cents is always derived: round(quantity * unit price), half away from zero.
create or replace function public.trg_invoice_lines_guard()
returns trigger
language plpgsql
set search_path = public, pg_temp
as $$
declare
  v_status text;
begin
  if tg_op = 'DELETE' then
    select status into v_status from public.invoices where id = old.invoice_id;
    -- Parent already gone = cascade from deleting a draft.
    if found and v_status <> 'draft' then
      raise exception 'invoice_immutable: lines of a sent invoice cannot be deleted'
        using errcode = 'check_violation';
    end if;
    return old;
  end if;

  select status into v_status from public.invoices where id = new.invoice_id;
  if not found then
    raise exception 'invoice_not_found' using errcode = 'foreign_key_violation';
  end if;
  if v_status <> 'draft' then
    raise exception 'invoice_immutable: lines of a sent invoice cannot be changed'
      using errcode = 'check_violation';
  end if;
  if tg_op = 'UPDATE' and new.invoice_id is distinct from old.invoice_id then
    raise exception 'invoice_immutable: line cannot move to another invoice'
      using errcode = 'check_violation';
  end if;

  new.line_net_cents := round(new.quantity * new.unit_price_cents)::bigint;
  return new;
end;
$$;

drop trigger if exists invoice_lines_guard on public.invoice_lines;
create trigger invoice_lines_guard
  before insert or update or delete on public.invoice_lines
  for each row execute function public.trg_invoice_lines_guard();

-- ---------------------------------------------------------------------------
-- Immutability of sent invoices (also applies to service_role / table owner)
-- ---------------------------------------------------------------------------
create or replace function public.trg_invoices_guard()
returns trigger
language plpgsql
set search_path = public, pg_temp
as $$
declare
  v_mutable text[] := array[
    'status', 'paid_at', 'paid_on', 'paid_by', 'credit_note_id',
    'cancelled_at', 'cancel_reason',
    'employer_paid_notice_at', 'employer_paid_notice_by', 'updated_at'];
begin
  if tg_op = 'DELETE' then
    if old.status <> 'draft' then
      raise exception 'invoice_immutable: a sent invoice cannot be deleted'
        using errcode = 'check_violation';
    end if;
    return old;
  end if;

  if tg_op = 'INSERT' then
    return new;
  end if;

  -- UPDATE
  new.updated_at := clock_timestamp();
  new.created_at := old.created_at;

  if new.id is distinct from old.id
     or new.seller_id is distinct from old.seller_id
     or new.client_id is distinct from old.client_id
     or new.order_id is distinct from old.order_id
     or new.kind is distinct from old.kind
     or new.credits_invoice_id is distinct from old.credits_invoice_id then
    raise exception 'invoice_immutable: identity fields cannot change'
      using errcode = 'check_violation';
  end if;

  if old.status = 'draft' then
    -- draft -> sent is the only way out of draft
    if new.status not in ('draft', 'sent') then
      raise exception 'invoice_invalid_transition: % -> %', old.status, new.status
        using errcode = 'check_violation';
    end if;
    return new;
  end if;

  -- non-draft: only the allowed fields may differ
  if (to_jsonb(new) - v_mutable) is distinct from (to_jsonb(old) - v_mutable) then
    raise exception 'invoice_immutable: a sent invoice cannot be changed'
      using errcode = 'check_violation';
  end if;

  if old.status = 'cancelled' then
    if (to_jsonb(new) - 'updated_at') is distinct from (to_jsonb(old) - 'updated_at') then
      raise exception 'invoice_immutable: a cancelled invoice cannot be changed'
        using errcode = 'check_violation';
    end if;
    return new;
  end if;

  if new.status = 'draft'
     or (old.status = 'sent' and new.status not in ('sent', 'paid', 'cancelled'))
     or (old.status = 'paid' and new.status not in ('paid', 'sent', 'cancelled')) then
    raise exception 'invoice_invalid_transition: % -> %', old.status, new.status
      using errcode = 'check_violation';
  end if;

  if old.credit_note_id is not null and new.credit_note_id is distinct from old.credit_note_id then
    raise exception 'invoice_immutable: credit note link cannot change'
      using errcode = 'check_violation';
  end if;

  return new;
end;
$$;

drop trigger if exists invoices_guard on public.invoices;
create trigger invoices_guard
  before insert or update or delete on public.invoices
  for each row execute function public.trg_invoices_guard();

-- ---------------------------------------------------------------------------
-- RLS (defence in depth; app roles have no table privileges, see below)
-- ---------------------------------------------------------------------------
alter table public.invoice_counters enable row level security;
alter table public.invoices enable row level security;
alter table public.invoice_lines enable row level security;
alter table public.invoice_hour_report_claims enable row level security;

drop policy if exists "invoices_select_participants" on public.invoices;
create policy "invoices_select_participants"
  on public.invoices for select to authenticated
  using (auth.uid() = seller_id or (auth.uid() = client_id and status <> 'draft'));

drop policy if exists "invoice_lines_select_participants" on public.invoice_lines;
create policy "invoice_lines_select_participants"
  on public.invoice_lines for select to authenticated
  using (exists (
    select 1 from public.invoices i
    where i.id = invoice_lines.invoice_id
      and (auth.uid() = i.seller_id or (auth.uid() = i.client_id and i.status <> 'draft'))));

-- Counters and claims: no policy for app roles at all.

revoke all on table public.invoice_counters from public, anon, authenticated;
revoke all on table public.invoices from public, anon, authenticated;
revoke all on table public.invoice_lines from public, anon, authenticated;
revoke all on table public.invoice_hour_report_claims from public, anon, authenticated;
grant all on table public.invoice_counters to service_role;
grant all on table public.invoices to service_role;
grant all on table public.invoice_lines to service_role;
grant all on table public.invoice_hour_report_claims to service_role;

revoke all on function public._invoice_vat_rate(text, text, int) from public, anon, authenticated;
revoke all on function public._invoice_recompute(uuid) from public, anon, authenticated;
revoke all on function public.trg_invoice_lines_guard() from public, anon, authenticated;
revoke all on function public.trg_invoices_guard() from public, anon, authenticated;
grant execute on function public._invoice_vat_rate(text, text, int) to service_role;
grant execute on function public._invoice_recompute(uuid) to service_role;

-- ---------------------------------------------------------------------------
-- Views: the only read path for the app. Explicit columns, no select *.
-- Seller: all own rows incl. drafts. Employer: only non-draft rows addressed to them.
-- ---------------------------------------------------------------------------
create or replace view public.my_invoices
  with (security_barrier = true) as
  select
    i.id, i.kind, i.status,
    case when i.seller_id = auth.uid() then 'seller' else 'client' end as my_role,
    i.seller_id, i.client_id, i.order_id,
    i.invoice_number, i.issue_date, i.due_date, i.currency,
    i.credits_invoice_id,
    (select c.invoice_number from public.invoices c where c.id = i.credits_invoice_id) as credits_invoice_number,
    i.credit_note_id,
    (select c.invoice_number from public.invoices c where c.id = i.credit_note_id) as credit_note_number,
    i.reference, i.notes,
    i.bill_to_name, i.bill_to_address_line1, i.bill_to_address_line2,
    i.bill_to_postal_code, i.bill_to_city, i.bill_to_country, i.bill_to_vat_id,
    i.seller_legal_name, i.seller_trade_name,
    i.seller_address_line1, i.seller_address_line2, i.seller_postal_code,
    i.seller_city, i.seller_country, i.seller_tax_regime,
    i.seller_kvk_number, i.seller_vat_id, i.seller_other_tax_label,
    i.seller_iban, i.seller_bic, i.seller_footer, i.tax_note,
    i.net_total_cents, i.vat_total_cents, i.gross_total_cents, i.vat_breakdown,
    i.sent_at, i.paid_at, i.paid_on, i.paid_by,
    i.employer_paid_notice_at, i.employer_paid_notice_by,
    i.cancelled_at, i.cancel_reason,
    (i.status = 'sent' and i.kind = 'invoice'
       and i.due_date < (now() at time zone 'Europe/Amsterdam')::date) as is_overdue,
    i.created_at, i.updated_at
  from public.invoices i
  where i.seller_id = auth.uid()
     or (i.client_id = auth.uid() and i.status <> 'draft');

create or replace view public.my_invoice_lines
  with (security_barrier = true) as
  select
    l.id, l.invoice_id, l.position, l.description, l.quantity, l.unit,
    l.unit_price_cents, l.vat_code, l.vat_rate_bp, l.line_net_cents,
    l.hour_report_id, l.work_date
  from public.invoice_lines l
  join public.invoices i on i.id = l.invoice_id
  where i.seller_id = auth.uid()
     or (i.client_id = auth.uid() and i.status <> 'draft');

revoke all on public.my_invoices from public, anon, authenticated;
revoke all on public.my_invoice_lines from public, anon, authenticated;
grant select on public.my_invoices to authenticated;
grant select on public.my_invoice_lines to authenticated;
grant all on public.my_invoices to service_role;
grant all on public.my_invoice_lines to service_role;

-- ---------------------------------------------------------------------------
-- messages: invoice / credit_note cards
-- ---------------------------------------------------------------------------
alter table public.messages
  add column if not exists invoice_id uuid;
create index if not exists messages_invoice_id_idx on public.messages (invoice_id)
  where invoice_id is not null;

alter table public.messages drop constraint if exists messages_message_type_check;
alter table public.messages
  add constraint messages_message_type_check
  check (message_type in ('text', 'job_offer', 'counter_offer', 'invoice', 'credit_note'));

-- Only the invoice RPCs (0064) may create or change invoice cards. They set
-- hupworks.invoice_message = 'on' for the transaction. A participant cannot forge a card.
create or replace function public.trg_messages_invoice_guard()
returns trigger
language plpgsql
set search_path = public, pg_temp
as $$
declare
  v_ok boolean := coalesce(current_setting('hupworks.invoice_message', true), '') = 'on';
begin
  if v_ok then
    return new;
  end if;
  if tg_op = 'INSERT' then
    if new.message_type in ('invoice', 'credit_note') or new.invoice_id is not null then
      raise exception 'Invoice messages can only be created by the invoice functions'
        using errcode = 'insufficient_privilege';
    end if;
  else
    if new.message_type is distinct from old.message_type
       or new.invoice_id is distinct from old.invoice_id then
      raise exception 'Invoice messages can only be changed by the invoice functions'
        using errcode = 'insufficient_privilege';
    end if;
    -- A card (invoice / credit_note) is frozen: only the read flag may change
    -- (the recipient's "mark as read" update policy has no column limit).
    if (old.message_type in ('invoice', 'credit_note') or old.invoice_id is not null)
       and (new.content is distinct from old.content
            or new.sender_id is distinct from old.sender_id
            or new.conversation_id is distinct from old.conversation_id
            or new.attachment_url is distinct from old.attachment_url
            or new.created_at is distinct from old.created_at
            or new.job_offer_id is distinct from old.job_offer_id) then
      raise exception 'Invoice cards cannot be edited'
        using errcode = 'insufficient_privilege';
    end if;
  end if;
  return new;
end;
$$;

revoke all on function public.trg_messages_invoice_guard() from public, anon, authenticated;

drop trigger if exists messages_invoice_guard on public.messages;
create trigger messages_invoice_guard
  before insert or update on public.messages
  for each row execute function public.trg_messages_invoice_guard();

commit;
