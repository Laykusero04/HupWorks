-- test helpers (session-local, pg_temp)
create or replace function pg_temp.as_user(u uuid) returns void language plpgsql as $$
begin
  perform set_config('request.jwt.claims',
    json_build_object('sub', u, 'role', 'authenticated')::text, true);
  execute 'set local role authenticated';
end $$;
create or replace function pg_temp.as_anon() returns void language plpgsql as $$
begin
  perform set_config('request.jwt.claims', '{}', true);
  execute 'set local role anon';
end $$;
create or replace function pg_temp.as_admin() returns void language plpgsql as $$
begin
  execute 'reset role';
end $$;
create or replace function pg_temp.u(n text) returns uuid language sql as $$
  select current_setting('test.' || n)::uuid $$;
-- Runs sql, requires an error whose message or sqlstate matches the pattern.
create or replace function pg_temp.expect_err(p_sql text, p_pattern text) returns void language plpgsql as $$
declare v_msg text; v_state text;
begin
  begin
    execute p_sql;
  exception when others then
    get stacked diagnostics v_msg = message_text;
    v_state := sqlstate;
    if v_msg !~ p_pattern and v_state !~ p_pattern then
      raise exception 'FAIL % raised [% %], expected /%/', p_sql, v_state, v_msg, p_pattern;
    end if;
    return;
  end;
  raise exception 'FAIL % did not raise, expected /%/', p_sql, p_pattern;
end $$;
create or replace function pg_temp.mkuser(p_tag text, p_role text) returns uuid language plpgsql as $$
declare v uuid := gen_random_uuid();
begin
  insert into auth.users (id, email, raw_user_meta_data)
  values (v, p_tag || '@example.test', json_build_object('role', p_role, 'name', 'T ' || p_tag)::jsonb);
  perform set_config('test.' || p_tag, v::text, true);
  return v;
end $$;

-- Tests for migration 0063 (invoices core: tables, views, triggers, grants, messages).
-- Rows are inserted as the table owner (fixtures); the RPCs are tested in 0064.
begin;

select pg_temp.mkuser('s', 'seller');
select pg_temp.mkuser('c', 'client');
select pg_temp.mkuser('t', 'client');   -- third party

do $$
declare o uuid;
begin
  insert into public.orders (client_id, seller_id, price, status)
  values (pg_temp.u('c'), pg_temp.u('s'), 10, 'active') returning id into o;
  perform set_config('test.o', o::text, true);
end $$;

-- fixture: one draft, one sent invoice (owner inserts; draft -> sent like the RPC does)
do $$
declare d uuid; sn uuid;
begin
  insert into public.invoices (seller_id, client_id, order_id, bill_to_name)
  values (pg_temp.u('s'), pg_temp.u('c'), pg_temp.u('o'), 'Client BV') returning id into d;
  perform set_config('test.draft', d::text, true);

  insert into public.invoices (seller_id, client_id, order_id, bill_to_name)
  values (pg_temp.u('s'), pg_temp.u('c'), pg_temp.u('o'), 'Client BV') returning id into sn;
  perform set_config('test.sent', sn::text, true);
  insert into public.invoice_lines (invoice_id, position, description, quantity, unit, unit_price_cents, vat_code, vat_rate_bp)
  values (sn, 1, 'Work', 2.50, 'hour', 3333, 'nl_21', 2100),
         (sn, 2, 'Fee', 1, 'fixed', 500, 'nl_9', 900),
         (sn, 3, 'Exempt', 1, 'piece', 101, 'nl_0', 0);
  perform public._invoice_recompute(sn);
end $$;

-- totals: 2.5*3333 = 8332.5 -> 8333 ; vat21 = round(1749.93)=1750 ; vat9 = 45
do $$
declare r record;
begin
  select net_total_cents n, vat_total_cents v, gross_total_cents g, vat_breakdown b into r
  from public.invoices where id = pg_temp.u('sent');
  if r.n <> 8333 + 500 + 101 then raise exception 'FAIL net %', r.n; end if;
  if r.v <> 1750 + 45 then raise exception 'FAIL vat %', r.v; end if;
  if r.g <> r.n + r.v then raise exception 'FAIL gross'; end if;
  if jsonb_array_length(r.b) <> 3 then raise exception 'FAIL breakdown %', r.b; end if;
  if (r.b -> 0 ->> 'rate_bp') <> '2100' then raise exception 'FAIL breakdown order'; end if;
end $$;

-- non-draft rows must be complete; draft must have no number
select pg_temp.expect_err($$update public.invoices set status = 'sent' where id = pg_temp.u('sent')$$, 'invoices_sent_complete|check');
select pg_temp.expect_err($$update public.invoices set invoice_number = '2026-0001' where id = pg_temp.u('draft')$$, 'invoices_draft_has_no_number|check');
select pg_temp.expect_err($$update public.invoices set currency = 'USD' where id = pg_temp.u('draft')$$, 'invoices_currency_check|check');
select pg_temp.expect_err($$update public.invoices set gross_total_cents = 1 where id = pg_temp.u('draft')$$, 'invoices_totals_sum|check');
select pg_temp.expect_err($$update public.invoice_lines set vat_code = 'bogus' where invoice_id = pg_temp.u('sent')$$, 'check');

-- move 'sent' fixture to sent properly
update public.invoices set
  status = 'sent', invoice_number = '2026-0001', issue_date = current_date,
  due_date = current_date + 14, sent_at = now(),
  seller_legal_name = 'Ann Dev', seller_address_line1 = 'Straat 1', seller_postal_code = '1011 AB',
  seller_city = 'Amsterdam', seller_country = 'NL', seller_tax_regime = 'nl_standard',
  seller_iban = 'NL91ABNA0417164300', bill_to_address_line1 = 'Laan 2', bill_to_postal_code = '2000 AA',
  bill_to_city = 'Haarlem'
where id = pg_temp.u('sent');

-- duplicate number for the same seller is rejected
do $$
declare x uuid;
begin
  insert into public.invoices (seller_id, client_id, order_id, bill_to_name)
  values (pg_temp.u('s'), pg_temp.u('c'), pg_temp.u('o'), 'Client BV') returning id into x;
  perform set_config('test.draft2', x::text, true);
end $$;
select pg_temp.expect_err($$update public.invoices set status='sent', invoice_number='2026-0001', issue_date=current_date, due_date=current_date, sent_at=now(),
  seller_legal_name='a', seller_address_line1='a', seller_postal_code='a', seller_city='a', seller_country='NL', seller_tax_regime='other',
  seller_iban='x', bill_to_address_line1='a', bill_to_postal_code='a', bill_to_city='a', bill_to_country='NL'
  where id = pg_temp.u('draft2')$$, 'invoices_seller_number_uidx|23505|duplicate');

-- immutability, as table owner (triggers apply to every role)
select pg_temp.expect_err($$update public.invoice_lines set quantity = 9 where invoice_id = pg_temp.u('sent')$$, 'invoice_immutable');
select pg_temp.expect_err($$delete from public.invoice_lines where invoice_id = pg_temp.u('sent')$$, 'invoice_immutable');
select pg_temp.expect_err($$insert into public.invoice_lines (invoice_id, position, description, quantity, unit, unit_price_cents, vat_code, vat_rate_bp)
  values (pg_temp.u('sent'), 9, 'x', 1, 'piece', 1, 'nl_0', 0)$$, 'invoice_immutable');
select pg_temp.expect_err($$update public.invoices set gross_total_cents = 1, net_total_cents = 1, vat_total_cents = 0 where id = pg_temp.u('sent')$$, 'invoice_immutable');
select pg_temp.expect_err($$update public.invoices set invoice_number = '2026-0009' where id = pg_temp.u('sent')$$, 'invoice_immutable');
select pg_temp.expect_err($$update public.invoices set bill_to_name = 'Other BV' where id = pg_temp.u('sent')$$, 'invoice_immutable');
select pg_temp.expect_err($$update public.invoices set seller_iban = 'NL00' where id = pg_temp.u('sent')$$, 'invoice_immutable');
select pg_temp.expect_err($$update public.invoices set client_id = pg_temp.u('t') where id = pg_temp.u('sent')$$, 'invoice_immutable');
select pg_temp.expect_err($$update public.invoices set status = 'draft' where id = pg_temp.u('sent')$$, 'invoice_(immutable|invalid_transition)|check');
select pg_temp.expect_err($$delete from public.invoices where id = pg_temp.u('sent')$$, 'invoice_immutable');
-- same as service_role
set local role service_role;
select pg_temp.expect_err($$update public.invoices set gross_total_cents = 0 where id = pg_temp.u('sent')$$, 'invoice_immutable');
select pg_temp.expect_err($$delete from public.invoices where id = pg_temp.u('sent')$$, 'invoice_immutable');
reset role;

-- allowed changes after send: paid fields (status sent <-> paid), employer notice
update public.invoices set status = 'paid', paid_at = now(), paid_on = current_date, paid_by = pg_temp.u('s')
  where id = pg_temp.u('sent');
update public.invoices set status = 'sent', paid_at = null, paid_on = null, paid_by = null
  where id = pg_temp.u('sent');
update public.invoices set employer_paid_notice_at = now(), employer_paid_notice_by = pg_temp.u('c')
  where id = pg_temp.u('sent');
select pg_temp.expect_err($$update public.invoices set status = 'paid' where id = pg_temp.u('sent')$$, 'invoices_paid_complete|check');

-- draft stays editable, drafts can be deleted (cascade lines)
update public.invoices set reference = 'PO 1' where id = pg_temp.u('draft');
delete from public.invoices where id = pg_temp.u('draft2');

-- views / privileges --------------------------------------------------------
-- seller sees draft + sent; employer only sent; third party nothing
select pg_temp.as_user(pg_temp.u('s'));
do $$
begin
  if (select count(*) from public.my_invoices) <> 2 then raise exception 'FAIL seller sees % invoices', (select count(*) from public.my_invoices); end if;
  if (select count(*) from public.my_invoice_lines) <> 3 then raise exception 'FAIL seller lines'; end if;
  if (select my_role from public.my_invoices where id = pg_temp.u('sent')) <> 'seller' then raise exception 'FAIL my_role'; end if;
end $$;
select pg_temp.as_user(pg_temp.u('c'));
do $$
begin
  if (select count(*) from public.my_invoices) <> 1 then raise exception 'FAIL employer sees % invoices', (select count(*) from public.my_invoices); end if;
  if exists (select 1 from public.my_invoices where id = pg_temp.u('draft')) then raise exception 'FAIL employer sees draft'; end if;
  if (select seller_iban from public.my_invoices where id = pg_temp.u('sent')) <> 'NL91ABNA0417164300' then
    raise exception 'FAIL employer cannot see snapshot IBAN'; end if;
  if (select my_role from public.my_invoices) <> 'client' then raise exception 'FAIL client role'; end if;
  if (select count(*) from public.my_invoice_lines) <> 3 then raise exception 'FAIL employer lines'; end if;
  if exists (select 1 from public.my_invoice_lines where invoice_id = pg_temp.u('draft')) then raise exception 'FAIL draft lines visible'; end if;
end $$;
-- direct table access denied for everyone
select pg_temp.expect_err($$select 1 from public.invoices$$, '42501');
select pg_temp.expect_err($$select 1 from public.invoice_lines$$, '42501');
select pg_temp.expect_err($$select 1 from public.invoice_counters$$, '42501');
select pg_temp.expect_err($$select 1 from public.invoice_hour_report_claims$$, '42501');
select pg_temp.expect_err($$update public.invoices set notes = 'x'$$, '42501');
select pg_temp.expect_err($$insert into public.invoices (seller_id, client_id, order_id) values (gen_random_uuid(), gen_random_uuid(), gen_random_uuid())$$, '42501');
select pg_temp.expect_err($$delete from public.invoices$$, '42501');
select pg_temp.as_user(pg_temp.u('t'));
do $$
begin
  if exists (select 1 from public.my_invoices) then raise exception 'FAIL third party sees invoices'; end if;
  if exists (select 1 from public.my_invoice_lines) then raise exception 'FAIL third party sees lines'; end if;
end $$;
select pg_temp.as_anon();
select pg_temp.expect_err($$select 1 from public.my_invoices$$, '42501');
select pg_temp.expect_err($$select 1 from public.my_invoice_lines$$, '42501');
select pg_temp.expect_err($$select 1 from public.invoices$$, '42501');
select pg_temp.as_admin();

-- internal functions are not callable by app roles
select pg_temp.as_user(pg_temp.u('s'));
select pg_temp.expect_err($$select public._invoice_recompute(gen_random_uuid())$$, '42501');
select pg_temp.expect_err($$select public._invoice_vat_rate('nl_standard','nl_21',null)$$, '42501');
select pg_temp.as_admin();

-- VAT rule table
do $$
begin
  if public._invoice_vat_rate('nl_standard','nl_21',null) <> 2100 then raise exception 'FAIL 21'; end if;
  if public._invoice_vat_rate('nl_standard','nl_9',null) <> 900 then raise exception 'FAIL 9'; end if;
  if public._invoice_vat_rate('nl_standard','nl_0',null) <> 0 then raise exception 'FAIL 0'; end if;
  if public._invoice_vat_rate('nl_kor','kor',null) <> 0 then raise exception 'FAIL kor'; end if;
  if public._invoice_vat_rate('other','other',750) <> 750 then raise exception 'FAIL other'; end if;
  if public._invoice_vat_rate('nl_kor','nl_21',null) is not null then raise exception 'FAIL kor with 21 allowed'; end if;
  if public._invoice_vat_rate('nl_standard','kor',null) is not null then raise exception 'FAIL standard with kor allowed'; end if;
  if public._invoice_vat_rate('other','nl_21',750) is not null then raise exception 'FAIL other with nl code'; end if;
end $$;

-- messages: new types only through the invoice functions ----------------------
do $$
declare cv uuid;
begin
  insert into public.conversations (client_id, seller_id) values (pg_temp.u('c'), pg_temp.u('s')) returning id into cv;
  perform set_config('test.conv', cv::text, true);
end $$;
select pg_temp.as_user(pg_temp.u('c'));
select pg_temp.expect_err($$insert into public.messages (conversation_id, sender_id, content, message_type, invoice_id)
  values (pg_temp.u('conv'), pg_temp.u('c'), 'fake', 'invoice', pg_temp.u('sent'))$$, '42501|Invoice messages');
select pg_temp.expect_err($$insert into public.messages (conversation_id, sender_id, content, invoice_id)
  values (pg_temp.u('conv'), pg_temp.u('c'), 'fake', pg_temp.u('sent'))$$, '42501|Invoice messages');
insert into public.messages (conversation_id, sender_id, content) values (pg_temp.u('conv'), pg_temp.u('c'), 'hello');
select pg_temp.expect_err($$update public.messages set message_type = 'invoice'$$, '42501|Invoice messages|invoice');
update public.messages set read = true;  -- normal updates still work
select pg_temp.as_admin();
select pg_temp.expect_err($$insert into public.messages (conversation_id, sender_id, content, message_type)
  values (pg_temp.u('conv'), pg_temp.u('c'), 'x', 'bogus')$$, 'messages_message_type_check|check');

-- one credit note per invoice
select pg_temp.expect_err($$insert into public.invoices (kind, seller_id, client_id, order_id) values ('credit_note', pg_temp.u('s'), pg_temp.u('c'), pg_temp.u('o'))$$, 'invoices_credit_link|check');

rollback;
