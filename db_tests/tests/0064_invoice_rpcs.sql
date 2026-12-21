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

-- Tests for migration 0064 (invoice RPCs): numbering, snapshots, immutability via RPC,
-- double claim, seller-only paid, credit notes, order sync, notifications, chat,
-- delete_own_account retention. A failure raises an exception.
begin;

select pg_temp.mkuser('s', 'seller');
select pg_temp.mkuser('x', 'seller');   -- another seller (independent numbering)
select pg_temp.mkuser('c', 'client');
select pg_temp.mkuser('t', 'client');   -- third party
select pg_temp.mkuser('k', 'seller');   -- KOR seller
select pg_temp.mkuser('o', 'seller');   -- 'other' regime seller
select pg_temp.mkuser('d', 'seller');   -- will delete the account
select pg_temp.mkuser('y', 'client');   -- blocked pair
select pg_temp.mkuser('z', 'seller');

select set_config('test.year', extract(year from (now() at time zone 'Europe/Amsterdam'))::text, true);

-- fixtures (as table owner) ---------------------------------------------------
do $$
declare
  jp uuid; jo uuid; ord uuid; ord2 uuid; ordx uuid; ordk uuid; ordo uuid; ordd uuid; ordy uuid; ordpend uuid;
  hr uuid;
begin
  insert into public.job_posts (client_id, title) values (pg_temp.u('c'), 'Event help') returning id into jp;
  perform set_config('test.jp', jp::text, true);
  insert into public.job_offers (job_post_id, seller_id, price, price_basis, status)
    values (jp, pg_temp.u('s'), 25.00, 'per_hour', 'accepted') returning id into jo;
  insert into public.orders (client_id, seller_id, price, status, job_offer_id)
    values (pg_temp.u('c'), pg_temp.u('s'), 100, 'active', jo) returning id into ord;
  perform set_config('test.ord', ord::text, true);
  insert into public.orders (client_id, seller_id, price, status)
    values (pg_temp.u('c'), pg_temp.u('s'), 100, 'active') returning id into ord2;
  perform set_config('test.ord2', ord2::text, true);
  insert into public.orders (client_id, seller_id, price, status)
    values (pg_temp.u('c'), pg_temp.u('x'), 100, 'active') returning id into ordx;
  perform set_config('test.ordx', ordx::text, true);
  insert into public.orders (client_id, seller_id, price, status)
    values (pg_temp.u('c'), pg_temp.u('k'), 100, 'active') returning id into ordk;
  perform set_config('test.ordk', ordk::text, true);
  insert into public.orders (client_id, seller_id, price, status)
    values (pg_temp.u('c'), pg_temp.u('o'), 100, 'active') returning id into ordo;
  perform set_config('test.ordo', ordo::text, true);
  insert into public.orders (client_id, seller_id, price, status)
    values (pg_temp.u('c'), pg_temp.u('d'), 100, 'active') returning id into ordd;
  perform set_config('test.ordd', ordd::text, true);
  insert into public.orders (client_id, seller_id, price, status, payment_received_at)
    values (pg_temp.u('y'), pg_temp.u('z'), 100, 'completed', now()) returning id into ordy;
  perform set_config('test.ordy', ordy::text, true);
  insert into public.orders (client_id, seller_id, price, status)
    values (pg_temp.u('c'), pg_temp.u('s'), 100, 'pending') returning id into ordpend;
  perform set_config('test.ordpend', ordpend::text, true);

  -- hour reports on ord for S: 3 accepted, 1 pending, 1 declined
  insert into public.hour_reports (order_id, job_post_id, seller_id, client_id, work_date, minutes, status)
    values (ord, jp, pg_temp.u('s'), pg_temp.u('c'), '2026-11-03', 480, 'accepted') returning id into hr;
  perform set_config('test.hr1', hr::text, true);
  insert into public.hour_reports (order_id, job_post_id, seller_id, client_id, work_date, minutes, status)
    values (ord, jp, pg_temp.u('s'), pg_temp.u('c'), '2026-11-04', 90, 'accepted') returning id into hr;
  perform set_config('test.hr2', hr::text, true);
  insert into public.hour_reports (order_id, job_post_id, seller_id, client_id, work_date, minutes, status)
    values (ord, jp, pg_temp.u('s'), pg_temp.u('c'), '2026-11-05', 30, 'accepted') returning id into hr;
  perform set_config('test.hr3', hr::text, true);
  insert into public.hour_reports (order_id, job_post_id, seller_id, client_id, work_date, minutes, status)
    values (ord, jp, pg_temp.u('s'), pg_temp.u('c'), '2026-11-06', 60, 'pending') returning id into hr;
  perform set_config('test.hrp', hr::text, true);
  insert into public.hour_reports (order_id, job_post_id, seller_id, client_id, work_date, minutes, status)
    values (ord, jp, pg_temp.u('s'), pg_temp.u('c'), '2026-11-07', 60, 'declined') returning id into hr;
  perform set_config('test.hrd', hr::text, true);
  -- accepted report of ANOTHER seller on another order
  insert into public.hour_reports (order_id, job_post_id, seller_id, client_id, work_date, minutes, status)
    values (ordx, jp, pg_temp.u('x'), pg_temp.u('c'), '2026-11-03', 60, 'accepted') returning id into hr;
  perform set_config('test.hrx', hr::text, true);

  -- seller details
  insert into public.seller_invoice_details (user_id, legal_name, address_line1, postal_code, city, kvk_number, vat_id, iban, bic)
    values (pg_temp.u('x'), 'Xavier ZZP', 'Xlaan 1', '3011 AA', 'Rotterdam', '87654321', 'NL987654321B01', 'NL91ABNA0417164300', null);
  insert into public.seller_invoice_details (user_id, legal_name, address_line1, postal_code, city, kvk_number, tax_regime, iban)
    values (pg_temp.u('k'), 'Kim KOR', 'Klaan 1', '3011 AA', 'Rotterdam', '11112222', 'nl_kor', 'NL91ABNA0417164300');
  insert into public.seller_invoice_details (user_id, legal_name, address_line1, postal_code, city, country, tax_regime, vat_id, other_tax_label, other_tax_rate_bp, iban, payment_term_days)
    values (pg_temp.u('o'), 'Olga GmbH', 'Weg 1', '10115', 'Berlin', 'DE', 'other', 'DE 123', 'MwSt', 750, 'DE89370400440532013000', 30);
  insert into public.seller_invoice_details (user_id, legal_name, address_line1, postal_code, city, kvk_number, vat_id, iban)
    values (pg_temp.u('d'), 'Dora Del', 'Dlaan 1', '3011 AA', 'Rotterdam', '22223333', 'NL111222333B01', 'NL91ABNA0417164300');
  insert into public.seller_invoice_details (user_id, legal_name, address_line1, postal_code, city, kvk_number, vat_id, iban)
    values (pg_temp.u('z'), 'Zed Zee', 'Zlaan 1', '3011 AA', 'Rotterdam', '33334444', 'NL222333444B01', 'NL91ABNA0417164300');
  insert into public.user_blocks (blocker_id, blocked_id) values (pg_temp.u('y'), pg_temp.u('z'));
end $$;

-- grants: anon cannot execute any invoice RPC; employer-side calls are denied below
select pg_temp.as_anon();
select pg_temp.expect_err($$select public.send_invoice(gen_random_uuid())$$, '42501');
select pg_temp.expect_err($$select public.create_invoice_draft(gen_random_uuid())$$, '42501');
select pg_temp.expect_err($$select public.mark_invoice_paid(gen_random_uuid())$$, '42501');
select pg_temp.expect_err($$select * from public.list_invoiceable_hour_reports(gen_random_uuid())$$, '42501');
select pg_temp.as_admin();

-- list_invoiceable_hour_reports ----------------------------------------------
select pg_temp.as_user(pg_temp.u('s'));
do $$
declare r record; n int;
begin
  select count(*) into n from public.list_invoiceable_hour_reports(pg_temp.u('ord'));
  if n <> 3 then raise exception 'FAIL expected 3 invoiceable reports, got %', n; end if;
  select * into r from public.list_invoiceable_hour_reports(pg_temp.u('ord')) limit 1;
  if r.suggested_unit_price_cents <> 2500 then raise exception 'FAIL suggested rate %', r.suggested_unit_price_cents; end if;
  if r.suggested_quantity <> 8.00 then raise exception 'FAIL suggested qty %', r.suggested_quantity; end if;
end $$;
select pg_temp.as_user(pg_temp.u('c'));
do $$ begin
  if exists (select 1 from public.list_invoiceable_hour_reports(pg_temp.u('ord'))) then raise exception 'FAIL employer lists reports'; end if;
end $$;
select pg_temp.as_user(pg_temp.u('x'));
do $$ begin
  if exists (select 1 from public.list_invoiceable_hour_reports(pg_temp.u('ord'))) then raise exception 'FAIL other seller lists reports'; end if;
end $$;

-- create draft: authorisation + claims ----------------------------------------
select pg_temp.as_user(pg_temp.u('c'));
select pg_temp.expect_err($$select public.create_invoice_draft(pg_temp.u('ord'))$$, 'order_not_found');
select pg_temp.as_user(pg_temp.u('x'));
select pg_temp.expect_err($$select public.create_invoice_draft(pg_temp.u('ord'))$$, 'order_not_found');
select pg_temp.as_user(pg_temp.u('s'));
select pg_temp.expect_err($$select public.create_invoice_draft(pg_temp.u('ordpend'))$$, 'order_not_invoiceable');
select pg_temp.expect_err($$select public.create_invoice_draft(pg_temp.u('ord'), array[pg_temp.u('hrp')])$$, 'hour_report_not_invoiceable');
select pg_temp.expect_err($$select public.create_invoice_draft(pg_temp.u('ord'), array[pg_temp.u('hrd')])$$, 'hour_report_not_invoiceable');
select pg_temp.expect_err($$select public.create_invoice_draft(pg_temp.u('ord'), array[pg_temp.u('hrx')])$$, 'hour_report_not_invoiceable');
select pg_temp.expect_err($$select public.create_invoice_draft(pg_temp.u('ord'), array[gen_random_uuid()])$$, 'hour_report_not_invoiceable');
-- failed creates leave nothing behind
do $$ begin
  if exists (select 1 from public.my_invoices) then raise exception 'FAIL failed create left a draft'; end if;
end $$;

select set_config('test.inv1', public.create_invoice_draft(pg_temp.u('ord'), array[pg_temp.u('hr1'), pg_temp.u('hr2')])::text, true);
do $$
declare r record;
begin
  select * into r from public.my_invoices where id = pg_temp.u('inv1');
  if r.status <> 'draft' or r.invoice_number is not null or r.kind <> 'invoice' then raise exception 'FAIL draft shape'; end if;
  if r.bill_to_name <> 'T c' then raise exception 'FAIL bill_to prefill %', r.bill_to_name; end if;
  if (select count(*) from public.my_invoice_lines where invoice_id = r.id) <> 2 then raise exception 'FAIL lines'; end if;
  -- 8.00h*2500 + 1.50h*2500 = 20000 + 3750 ; 21% -> 4987.5 -> 4988
  if r.net_total_cents <> 23750 or r.vat_total_cents <> 4988 or r.gross_total_cents <> 28738 then
    raise exception 'FAIL totals % % %', r.net_total_cents, r.vat_total_cents, r.gross_total_cents; end if;
end $$;
-- double claim: another draft with the same report, and via save
select pg_temp.expect_err($$select public.create_invoice_draft(pg_temp.u('ord'), array[pg_temp.u('hr1')])$$, 'hour_report_already_invoiced');
do $$ begin
  if (select count(*) from public.my_invoices) <> 1 then raise exception 'FAIL double claim left a draft'; end if;
end $$;
select set_config('test.inv2', public.create_invoice_draft(pg_temp.u('ord2'))::text, true);
select pg_temp.expect_err($$select public.save_invoice_draft(pg_temp.u('inv2'), '{}'::jsonb,
  json_build_array(json_build_object('hour_report_id', pg_temp.u('hr1'), 'unit_price_cents', 2500, 'vat_code', 'nl_21'))::jsonb)$$,
  'hour_report_not_invoiceable');   -- hr1 belongs to another order
-- list now hides claimed reports
do $$ begin
  if (select count(*) from public.list_invoiceable_hour_reports(pg_temp.u('ord'))) <> 1 then raise exception 'FAIL claimed reports still listed'; end if;
end $$;

-- save_invoice_draft ------------------------------------------------------------
select pg_temp.as_user(pg_temp.u('s'));
select public.save_invoice_draft(pg_temp.u('inv1'),
  json_build_object('bill_to_address_line1', 'Laan 2', 'bill_to_postal_code', '2000 AA', 'bill_to_city', 'Haarlem',
                    'bill_to_name', 'Client BV', 'reference', 'PO 77', 'notes', '')::jsonb,
  json_build_array(
    json_build_object('hour_report_id', pg_temp.u('hr1'), 'quantity', 99, 'unit', 'piece', 'unit_price_cents', 3000, 'vat_code', 'nl_21', 'description', 'Day one'),
    json_build_object('hour_report_id', pg_temp.u('hr2'), 'unit_price_cents', 3000, 'vat_code', 'nl_21'),
    json_build_object('description', 'Material', 'quantity', 2, 'unit', 'piece', 'unit_price_cents', 1000, 'vat_code', 'nl_9'),
    json_build_object('description', 'Exempt thing', 'quantity', 1, 'unit', 'fixed', 'unit_price_cents', 500, 'vat_code', 'nl_0')
  )::jsonb);
do $$
declare r record; q numeric;
begin
  -- client-supplied quantity/unit of an hour line ignored
  select quantity into q from public.my_invoice_lines where invoice_id = pg_temp.u('inv1') and position = 1;
  if q <> 8.00 then raise exception 'FAIL hour line quantity editable: %', q; end if;
  if (select unit from public.my_invoice_lines where invoice_id = pg_temp.u('inv1') and position = 1) <> 'hour' then
    raise exception 'FAIL hour line unit editable'; end if;
  select * into r from public.my_invoices where id = pg_temp.u('inv1');
  -- nets: 8*3000=24000 + 1.5*3000=4500 + 2000 + 500 = 31000
  -- vat: 21% of 28500 = 5985 ; 9% of 2000 = 180 ; 0
  if r.net_total_cents <> 31000 or r.vat_total_cents <> 6165 or r.gross_total_cents <> 37165 then
    raise exception 'FAIL mixed totals % % %', r.net_total_cents, r.vat_total_cents, r.gross_total_cents; end if;
  if jsonb_array_length(r.vat_breakdown) <> 3 then raise exception 'FAIL breakdown'; end if;
  if r.reference <> 'PO 77' or r.notes is not null then raise exception 'FAIL header save'; end if;
end $$;
-- client cannot supply totals or rates: extra keys ignored
select public.save_invoice_draft(pg_temp.u('inv1'), '{"gross_total_cents": 1, "status": "paid"}'::jsonb,
  json_build_array(json_build_object('description', 'Only', 'quantity', 1, 'unit', 'piece', 'unit_price_cents', 10000,
                                     'vat_code', 'nl_21', 'vat_rate_bp', 0, 'line_net_cents', 1))::jsonb);
do $$
declare r record;
begin
  select * into r from public.my_invoices where id = pg_temp.u('inv1');
  if r.status <> 'draft' or r.gross_total_cents <> 12100 then raise exception 'FAIL client-supplied totals honoured: % %', r.status, r.gross_total_cents; end if;
  -- replaced lines released the hour reports
  if (select count(*) from public.list_invoiceable_hour_reports(pg_temp.u('ord'))) <> 3 then raise exception 'FAIL claims not released'; end if;
end $$;
-- validation
select pg_temp.expect_err($$select public.save_invoice_draft(pg_temp.u('inv1'), '{}'::jsonb,
  json_build_array(json_build_object('description', 'x', 'quantity', 1, 'unit', 'piece', 'unit_price_cents', 1, 'vat_code', 'kor'))::jsonb)$$, 'invoice_invalid_vat');
select pg_temp.expect_err($$select public.save_invoice_draft(pg_temp.u('inv1'), '{}'::jsonb,
  json_build_array(json_build_object('description', 'x', 'quantity', 0, 'unit', 'piece', 'unit_price_cents', 1, 'vat_code', 'nl_21'))::jsonb)$$, 'invoice_invalid_line');
select pg_temp.expect_err($$select public.save_invoice_draft(pg_temp.u('inv1'), '{}'::jsonb,
  json_build_array(json_build_object('description', 'x', 'quantity', 1, 'unit', 'weeks', 'unit_price_cents', 1, 'vat_code', 'nl_21'))::jsonb)$$, 'invoice_invalid_line');
select pg_temp.expect_err($$select public.save_invoice_draft(pg_temp.u('inv1'), '{}'::jsonb,
  json_build_array(json_build_object('description', 'x', 'quantity', 1, 'unit', 'piece', 'unit_price_cents', 1.5, 'vat_code', 'nl_21'))::jsonb)$$, 'invoice_invalid_line');
select pg_temp.expect_err($$select public.save_invoice_draft(pg_temp.u('inv1'), '{}'::jsonb, '"nope"'::jsonb)$$, 'invoice_invalid_lines');
select pg_temp.expect_err($$select public.save_invoice_draft(pg_temp.u('inv1'), '{}'::jsonb, (select jsonb_agg(json_build_object('description','x','quantity',1,'unit','piece','unit_price_cents',1,'vat_code','nl_21')) from generate_series(1,51)))$$, 'invoice_too_many_lines');
select pg_temp.expect_err($$select public.save_invoice_draft(pg_temp.u('inv1'), '{"bill_to_country": "NLD"}'::jsonb, '[]'::jsonb)$$, 'invoice_invalid_header');
select pg_temp.expect_err($$select public.save_invoice_draft(pg_temp.u('inv1'), json_build_object('notes', repeat('x', 1001))::jsonb, '[]'::jsonb)$$, 'invoice_invalid_header');
select pg_temp.expect_err($$select public.save_invoice_draft(pg_temp.u('inv1'), '{}'::jsonb,
  json_build_array(json_build_object('hour_report_id', 'not-a-uuid', 'unit_price_cents', 1, 'vat_code', 'nl_21'))::jsonb)$$, 'invoice_invalid_line');
select pg_temp.expect_err($$select public.save_invoice_draft(pg_temp.u('inv1'), '{}'::jsonb,
  json_build_array(json_build_object('hour_report_id', pg_temp.u('hr1'), 'unit_price_cents', 1, 'vat_code', 'nl_21'),
                   json_build_object('hour_report_id', pg_temp.u('hr1'), 'unit_price_cents', 1, 'vat_code', 'nl_21'))::jsonb)$$, 'hour_report_duplicate');
-- failed saves did not destroy the draft
do $$ begin
  if (select gross_total_cents from public.my_invoices where id = pg_temp.u('inv1')) <> 12100 then raise exception 'FAIL failed save changed draft'; end if;
end $$;

-- rounding: half a cent rounds away from zero (50 * 21% = 10.5 -> 11)
select set_config('test.invr', public.create_invoice_draft(pg_temp.u('ord2'))::text, true);
select public.save_invoice_draft(pg_temp.u('invr'), '{}'::jsonb,
  json_build_array(json_build_object('description', 'tiny', 'quantity', 1, 'unit', 'piece', 'unit_price_cents', 50, 'vat_code', 'nl_21'),
                   json_build_object('description', 'half hour', 'quantity', 0.5, 'unit', 'hour', 'unit_price_cents', 3333, 'vat_code', 'nl_0'))::jsonb);
do $$
declare r record;
begin
  select * into r from public.my_invoices where id = pg_temp.u('invr');
  -- 0.5*3333 = 1666.5 -> 1667 ; net 1717 ; vat 21% of 50 = 10.5 -> 11
  if r.net_total_cents <> 1717 or r.vat_total_cents <> 11 or r.gross_total_cents <> 1728 then
    raise exception 'FAIL rounding % % %', r.net_total_cents, r.vat_total_cents, r.gross_total_cents; end if;
end $$;
select public.delete_invoice_draft(pg_temp.u('invr'));

-- employer / third party see no draft and cannot call seller RPCs --------------
select pg_temp.as_user(pg_temp.u('c'));
do $$ begin
  if exists (select 1 from public.my_invoices) then raise exception 'FAIL employer sees draft'; end if;
end $$;
select pg_temp.expect_err($$select public.save_invoice_draft(pg_temp.u('inv1'), '{}'::jsonb, '[]'::jsonb)$$, 'invoice_not_found');
select pg_temp.expect_err($$select public.send_invoice(pg_temp.u('inv1'))$$, 'invoice_not_found');
select pg_temp.expect_err($$select public.delete_invoice_draft(pg_temp.u('inv1'))$$, 'invoice_not_found');
select pg_temp.expect_err($$select public.notify_invoice_paid(pg_temp.u('inv1'))$$, 'invoice_not_found');
select pg_temp.as_user(pg_temp.u('x'));
select pg_temp.expect_err($$select public.send_invoice(pg_temp.u('inv1'))$$, 'invoice_not_found');
select pg_temp.expect_err($$select public.mark_invoice_paid(pg_temp.u('inv1'))$$, 'invoice_not_found');

-- send: missing details / incomplete -> nothing consumed ------------------------
select pg_temp.as_user(pg_temp.u('s'));
select pg_temp.expect_err($$select public.send_invoice(pg_temp.u('inv1'))$$, 'invoice_details_missing');
select pg_temp.as_admin();
insert into public.seller_invoice_details (user_id, legal_name, address_line1, postal_code, city)
  values (pg_temp.u('s'), 'Ann Dev', 'Straat 1', '1011 AB', 'Amsterdam');
select pg_temp.as_user(pg_temp.u('s'));
do $$
declare v_detail text;
begin
  begin
    perform public.send_invoice(pg_temp.u('inv1'));
    raise exception 'FAIL incomplete invoice sent';
  exception when others then
    get stacked diagnostics v_detail = pg_exception_detail;
    if sqlerrm <> 'invoice_incomplete' then raise exception 'FAIL wrong error %', sqlerrm; end if;
    if v_detail !~ 'iban' or v_detail !~ 'kvk_number' or v_detail !~ 'vat_id' then
      raise exception 'FAIL missing list incomplete: %', v_detail; end if;
  end;
end $$;
select pg_temp.as_admin();
do $$ begin
  if exists (select 1 from public.invoice_counters where seller_id = pg_temp.u('s')) then raise exception 'FAIL failed send consumed a number'; end if;
end $$;
update public.seller_invoice_details set kvk_number = '12345678', vat_id = 'NL123456789B01', iban = 'NL91ABNA0417164300', bic = 'ABNANL2A',
  invoice_footer = 'Thanks' where user_id = pg_temp.u('s');

-- empty bill-to address (draft inv2 has no lines and no address)
select pg_temp.as_user(pg_temp.u('s'));
select pg_temp.expect_err($$select public.send_invoice(pg_temp.u('inv2'))$$, 'invoice_incomplete');
select pg_temp.as_admin();
do $$ begin
  if exists (select 1 from public.invoice_counters where seller_id = pg_temp.u('s')) then raise exception 'FAIL second failed send consumed a number'; end if;
end $$;

-- send inv1 (121.00 incl vat) --------------------------------------------------------
select pg_temp.as_user(pg_temp.u('s'));
select public.save_invoice_draft(pg_temp.u('inv1'), '{"bill_to_address_line1":"Laan 2","bill_to_postal_code":"2000 AA","bill_to_city":"Haarlem"}'::jsonb,
  json_build_array(json_build_object('hour_report_id', pg_temp.u('hr1'), 'unit_price_cents', 2500, 'vat_code', 'nl_21'),
                   json_build_object('hour_report_id', pg_temp.u('hr2'), 'unit_price_cents', 2500, 'vat_code', 'nl_21'))::jsonb);
do $$
declare j jsonb;
begin
  j := public.send_invoice(pg_temp.u('inv1'));
  if j ->> 'invoice_number' <> current_setting('test.year') || '-0001' then raise exception 'FAIL first number %', j; end if;
  if (j ->> 'gross_total_cents')::bigint <> 28738 then raise exception 'FAIL gross %', j; end if;
  if (j ->> 'chat_posted')::boolean is not true then raise exception 'FAIL chat not posted %', j; end if;
  perform set_config('test.n1', j ->> 'invoice_number', true);
end $$;
do $$
declare r record;
begin
  select * into r from public.my_invoices where id = pg_temp.u('inv1');
  if r.status <> 'sent' or r.issue_date is null or r.due_date <> r.issue_date + 14 or r.sent_at is null then raise exception 'FAIL sent shape'; end if;
  if r.seller_legal_name <> 'Ann Dev' or r.seller_iban <> 'NL91ABNA0417164300' or r.seller_vat_id <> 'NL123456789B01' then raise exception 'FAIL snapshot'; end if;
  if r.tax_note is not null then raise exception 'FAIL tax note on standard'; end if;
  if r.net_total_cents <> 23750 then raise exception 'FAIL net after send'; end if;
end $$;

-- immutability through every path as seller ---------------------------------------
select pg_temp.expect_err($$select public.save_invoice_draft(pg_temp.u('inv1'), '{}'::jsonb, '[]'::jsonb)$$, 'invoice_wrong_status');
select pg_temp.expect_err($$select public.delete_invoice_draft(pg_temp.u('inv1'))$$, 'invoice_wrong_status');
select pg_temp.expect_err($$select public.send_invoice(pg_temp.u('inv1'))$$, 'invoice_wrong_status');
select pg_temp.expect_err($$update public.invoices set notes = 'x'$$, '42501');
select pg_temp.as_admin();
select pg_temp.expect_err($$update public.invoice_lines set unit_price_cents = 1 where invoice_id = pg_temp.u('inv1')$$, 'invoice_immutable');
select pg_temp.expect_err($$update public.invoices set net_total_cents = 1, gross_total_cents = 1 + vat_total_cents where id = pg_temp.u('inv1')$$, 'invoice_immutable');
select pg_temp.expect_err($$delete from public.invoices where id = pg_temp.u('inv1')$$, 'invoice_immutable');

-- snapshot: later changes to the seller details do not touch the sent invoice
update public.seller_invoice_details set legal_name = 'Renamed', iban = 'DE89370400440532013000', city = 'Elsewhere'
  where user_id = pg_temp.u('s');
do $$
declare r record;
begin
  select seller_legal_name, seller_iban, seller_city into r from public.invoices where id = pg_temp.u('inv1');
  if r.seller_legal_name <> 'Ann Dev' or r.seller_iban <> 'NL91ABNA0417164300' or r.seller_city <> 'Amsterdam' then
    raise exception 'FAIL snapshot changed with live details: %', r; end if;
end $$;
update public.seller_invoice_details set legal_name = 'Ann Dev', iban = 'NL91ABNA0417164300', city = 'Amsterdam'
  where user_id = pg_temp.u('s');

-- employer view, notification, chat --------------------------------------------------
select pg_temp.as_user(pg_temp.u('c'));
do $$
declare r record;
begin
  select * into r from public.my_invoices where id = pg_temp.u('inv1');
  if r.invoice_number <> current_setting('test.n1') or r.seller_iban <> 'NL91ABNA0417164300' then raise exception 'FAIL employer view'; end if;
  if (select count(*) from public.notifications where user_id = pg_temp.u('c') and type = 'invoice' and reference_id = pg_temp.u('inv1')) <> 1 then
    raise exception 'FAIL employer invoice notification count'; end if;
  if exists (select 1 from public.notifications where user_id = pg_temp.u('c') and type = 'message') then
    raise exception 'FAIL duplicate message notification for invoice card'; end if;
  if exists (select 1 from public.notifications where body ~* 'NL91|ABNA|iban') then raise exception 'FAIL IBAN in notification'; end if;
  if (select count(*) from public.messages where invoice_id = pg_temp.u('inv1') and message_type = 'invoice') <> 1 then
    raise exception 'FAIL chat card'; end if;
  if exists (select 1 from public.messages where content ~* 'NL91|ABNA|iban') then raise exception 'FAIL IBAN in chat'; end if;
  if (select content from public.messages where invoice_id = pg_temp.u('inv1')) <> 'Invoice' then  -- generic since 0065 (no number/amount)
    raise exception 'FAIL chat text: %', (select content from public.messages where invoice_id = pg_temp.u('inv1')); end if;
end $$;

-- seller-only paid: employer cannot mark paid, only send a notice ------------------------
select pg_temp.expect_err($$select public.mark_invoice_paid(pg_temp.u('inv1'))$$, 'invoice_forbidden');
select pg_temp.expect_err($$select public.mark_invoice_unpaid(pg_temp.u('inv1'))$$, 'invoice_forbidden');
select pg_temp.expect_err($$select public.cancel_invoice(pg_temp.u('inv1'), 'nope')$$, 'invoice_forbidden');
select pg_temp.expect_err($$select public.send_invoice(pg_temp.u('inv1'))$$, 'invoice_forbidden');
select pg_temp.expect_err($$update public.invoices set status = 'paid'$$, '42501');
select public.notify_invoice_paid(pg_temp.u('inv1'));
select pg_temp.expect_err($$select public.notify_invoice_paid(pg_temp.u('inv1'))$$, 'invoice_notice_already_sent');
do $$
declare r record;
begin
  select status, employer_paid_notice_at, employer_paid_notice_by, paid_at into r from public.my_invoices where id = pg_temp.u('inv1');
  if r.status <> 'sent' or r.paid_at is not null then raise exception 'FAIL notice changed status'; end if;
  if r.employer_paid_notice_at is null or r.employer_paid_notice_by <> pg_temp.u('c') then raise exception 'FAIL notice not stored'; end if;
end $$;
-- seller cannot send the employer notice, third party cannot either
select pg_temp.as_user(pg_temp.u('s'));
select pg_temp.expect_err($$select public.notify_invoice_paid(pg_temp.u('inv1'))$$, 'invoice_not_found');
do $$ begin
  if (select count(*) from public.notifications where user_id = pg_temp.u('s') and type = 'invoice_paid_notice') <> 1 then
    raise exception 'FAIL seller did not get the notice'; end if;
end $$;
select pg_temp.as_user(pg_temp.u('t'));
select pg_temp.expect_err($$select public.notify_invoice_paid(pg_temp.u('inv1'))$$, 'invoice_not_found');
select pg_temp.expect_err($$select public.mark_invoice_paid(pg_temp.u('inv1'))$$, 'invoice_not_found');

-- numbering: second invoice, deleted draft, independent seller ----------------------------
select pg_temp.as_user(pg_temp.u('s'));
select set_config('test.inv3', public.create_invoice_draft(pg_temp.u('ord'), array[pg_temp.u('hr3')])::text, true);
select public.save_invoice_draft(pg_temp.u('inv3'), '{"bill_to_address_line1":"Laan 2","bill_to_postal_code":"2000 AA","bill_to_city":"Haarlem"}'::jsonb,
  json_build_array(json_build_object('hour_report_id', pg_temp.u('hr3'), 'unit_price_cents', 4000, 'vat_code', 'nl_9'))::jsonb);
select set_config('test.gone', public.create_invoice_draft(pg_temp.u('ord2'))::text, true);
select public.delete_invoice_draft(pg_temp.u('gone'));
do $$
declare j jsonb;
begin
  j := public.send_invoice(pg_temp.u('inv3'));
  if j ->> 'invoice_number' <> current_setting('test.year') || '-0002' then raise exception 'FAIL second number %', j; end if;
  perform set_config('test.n3', j ->> 'invoice_number', true);
  -- 0.5h * 4000 = 2000 ; 9% = 180
  if (j ->> 'gross_total_cents')::bigint <> 2180 then raise exception 'FAIL gross inv3 %', j; end if;
end $$;
-- deleting a draft left no hole: next is 0003
select set_config('test.inv4', public.create_invoice_draft(pg_temp.u('ord2'))::text, true);
select public.save_invoice_draft(pg_temp.u('inv4'), '{"bill_to_address_line1":"Laan 2","bill_to_postal_code":"2000 AA","bill_to_city":"Haarlem"}'::jsonb,
  json_build_array(json_build_object('description', 'Fixed fee', 'quantity', 1, 'unit', 'fixed', 'unit_price_cents', 10000, 'vat_code', 'nl_0'))::jsonb);
do $$
declare j jsonb;
begin
  j := public.send_invoice(pg_temp.u('inv4'));
  if j ->> 'invoice_number' <> current_setting('test.year') || '-0003' then raise exception 'FAIL third number %', j; end if;
end $$;
select pg_temp.as_admin();
do $$ begin
  if (select last_seq from public.invoice_counters where seller_id = pg_temp.u('s') and year = current_setting('test.year')::int) <> 3 then
    raise exception 'FAIL counter'; end if;
end $$;
-- another seller has an independent series
select pg_temp.as_user(pg_temp.u('x'));
select set_config('test.invx', public.create_invoice_draft(pg_temp.u('ordx'), array[pg_temp.u('hrx')])::text, true);
select public.save_invoice_draft(pg_temp.u('invx'), '{"bill_to_address_line1":"Laan 2","bill_to_postal_code":"2000 AA","bill_to_city":"Haarlem"}'::jsonb,
  json_build_array(json_build_object('hour_report_id', pg_temp.u('hrx'), 'unit_price_cents', 2000, 'vat_code', 'nl_21'))::jsonb);
do $$
declare j jsonb;
begin
  j := public.send_invoice(pg_temp.u('invx'));
  if j ->> 'invoice_number' <> current_setting('test.year') || '-0001' then raise exception 'FAIL other seller number %', j; end if;
end $$;
-- employer sees both sellers' invoices; seller X does not see S's
do $$ begin
  if exists (select 1 from public.my_invoices where seller_id = pg_temp.u('s')) then raise exception 'FAIL X sees S invoices'; end if;
end $$;

-- paid: seller only, order sync ------------------------------------------------------------
select pg_temp.as_user(pg_temp.u('s'));
select pg_temp.expect_err($$select public.mark_invoice_paid(pg_temp.u('inv1'), current_date + 1)$$, 'invoice_paid_on_future');
select pg_temp.expect_err($$select public.mark_invoice_paid(pg_temp.u('inv1'), current_date - 3650)$$, 'invoice_paid_on_before_issue');
select pg_temp.expect_err($$select public.mark_invoice_unpaid(pg_temp.u('inv1'))$$, 'invoice_wrong_status');
select public.mark_invoice_paid(pg_temp.u('inv1'));
select pg_temp.expect_err($$select public.mark_invoice_paid(pg_temp.u('inv1'))$$, 'invoice_wrong_status');
do $$
declare r record;
begin
  select status, paid_by, paid_at, paid_on into r from public.my_invoices where id = pg_temp.u('inv1');
  if r.status <> 'paid' or r.paid_by <> pg_temp.u('s') or r.paid_at is null or r.paid_on is null then raise exception 'FAIL paid state'; end if;
  -- order has 3 live invoices (inv1 paid, inv3 sent, inv4 is on ord2): ord has inv1+inv3 -> not all paid
  if (select payment_received_at from public.orders where id = pg_temp.u('ord')) is not null then
    raise exception 'FAIL order marked paid with an unpaid invoice'; end if;
end $$;
select pg_temp.as_user(pg_temp.u('c'));
do $$ begin
  if (select count(*) from public.notifications where user_id = pg_temp.u('c') and type = 'invoice_paid') <> 1 then raise exception 'FAIL employer paid notification'; end if;
  if (select status from public.my_invoices where id = pg_temp.u('inv1')) <> 'paid' then raise exception 'FAIL employer status view'; end if;
end $$;
select pg_temp.as_user(pg_temp.u('s'));
select public.mark_invoice_paid(pg_temp.u('inv3'), current_date);
do $$ begin
  if (select payment_received_at from public.orders where id = pg_temp.u('ord')) is null
     or (select payment_received_by from public.orders where id = pg_temp.u('ord')) <> pg_temp.u('s') then
    raise exception 'FAIL order not marked paid when all invoices paid'; end if;
end $$;
select public.mark_invoice_unpaid(pg_temp.u('inv3'));
do $$
declare r record;
begin
  select status, paid_at, paid_on, paid_by into r from public.my_invoices where id = pg_temp.u('inv3');
  if r.status <> 'sent' or r.paid_at is not null or r.paid_by is not null then raise exception 'FAIL unpaid state'; end if;
  if (select payment_received_at from public.orders where id = pg_temp.u('ord')) is not null then raise exception 'FAIL order flag not cleared'; end if;
end $$;
select public.mark_invoice_paid(pg_temp.u('inv3'));

-- legacy order-level paid mark still works for orders without invoices
select pg_temp.as_admin();
insert into public.orders (client_id, seller_id, price, status) values (pg_temp.u('c'), pg_temp.u('t'), 5, 'completed');
select pg_temp.as_user(pg_temp.u('c'));
do $$
declare lo uuid;
begin
  select id into lo from public.orders where seller_id = pg_temp.u('t');
  perform public.set_order_payment_received(lo, true);
  if (select payment_received_at from public.orders where id = lo) is null then raise exception 'FAIL legacy paid mark'; end if;
end $$;

-- cancel -> credit note ---------------------------------------------------------------------------
select pg_temp.as_user(pg_temp.u('s'));
select pg_temp.expect_err($$select public.cancel_invoice(pg_temp.u('inv1'), '   ')$$, 'invoice_reason_required');
select pg_temp.expect_err($$select public.cancel_invoice(pg_temp.u('inv1'), null)$$, 'invoice_reason_required');
select pg_temp.expect_err($$select public.cancel_invoice(pg_temp.u('inv2'), 'draft')$$, 'invoice_wrong_status');
select set_config('test.cn1', public.cancel_invoice(pg_temp.u('inv1'), 'Wrong rate')::text, true);
do $$
declare r record; o record;
begin
  select * into o from public.my_invoices where id = pg_temp.u('inv1');
  select * into r from public.my_invoices where id = pg_temp.u('cn1');
  if o.status <> 'cancelled' or o.credit_note_id <> r.id or o.cancel_reason <> 'Wrong rate' or o.cancelled_at is null then raise exception 'FAIL original not cancelled'; end if;
  if r.kind <> 'credit_note' or r.status <> 'sent' or r.credits_invoice_id <> o.id then raise exception 'FAIL credit note shape'; end if;
  if r.invoice_number <> current_setting('test.year') || '-0004' then raise exception 'FAIL credit note number %', r.invoice_number; end if;
  if r.net_total_cents <> -o.net_total_cents or r.vat_total_cents <> -o.vat_total_cents or r.gross_total_cents <> -o.gross_total_cents then
    raise exception 'FAIL credit note totals % vs %', r.gross_total_cents, o.gross_total_cents; end if;
  if r.credits_invoice_number <> o.invoice_number or o.credit_note_number <> r.invoice_number then raise exception 'FAIL credit links'; end if;
  if r.seller_iban <> o.seller_iban or r.bill_to_name <> o.bill_to_name then raise exception 'FAIL credit snapshot'; end if;
  if (select count(*) from public.my_invoice_lines where invoice_id = r.id) <> 2 then raise exception 'FAIL credit lines'; end if;
  if (select min(unit_price_cents) from public.my_invoice_lines where invoice_id = r.id) >= 0 then raise exception 'FAIL credit lines not negative'; end if;
  -- hours released, can be billed again
  if (select count(*) from public.list_invoiceable_hour_reports(pg_temp.u('ord'))) <> 2 then raise exception 'FAIL hours not released'; end if;
  -- order flag recomputed: only inv3 (paid) is live -> paid
  if (select payment_received_at from public.orders where id = pg_temp.u('ord')) is null then raise exception 'FAIL order flag after cancel'; end if;
end $$;
select pg_temp.expect_err($$select public.cancel_invoice(pg_temp.u('inv1'), 'again')$$, 'invoice_wrong_status');
select pg_temp.expect_err($$select public.cancel_invoice(pg_temp.u('cn1'), 'cancel a credit note')$$, 'invoice_wrong_kind');
select pg_temp.expect_err($$select public.mark_invoice_paid(pg_temp.u('cn1'))$$, 'invoice_wrong_kind');
-- the freed hours can be re-billed
select set_config('test.inv5', public.create_invoice_draft(pg_temp.u('ord'), array[pg_temp.u('hr1'), pg_temp.u('hr2')])::text, true);
-- credit notes are immutable too
select pg_temp.as_admin();
select pg_temp.expect_err($$update public.invoices set net_total_cents = 0, gross_total_cents = vat_total_cents where id = pg_temp.u('cn1')$$, 'invoice_immutable');
select pg_temp.expect_err($$update public.invoices set status = 'sent', cancelled_at = null where id = pg_temp.u('inv1')$$, 'invoice_immutable|invalid_transition|check');
select pg_temp.as_user(pg_temp.u('c'));
do $$ begin
  if (select count(*) from public.notifications where user_id = pg_temp.u('c') and type = 'credit_note') <> 1 then raise exception 'FAIL credit note notification'; end if;
  if (select count(*) from public.messages where message_type = 'credit_note' and invoice_id = pg_temp.u('cn1')) <> 1 then raise exception 'FAIL credit note chat card'; end if;
  if exists (select 1 from public.my_invoices where id = pg_temp.u('inv5')) then raise exception 'FAIL employer sees new draft'; end if;
end $$;

-- KOR seller -----------------------------------------------------------------------------------------
select pg_temp.as_user(pg_temp.u('k'));
select set_config('test.invk', public.create_invoice_draft(pg_temp.u('ordk'))::text, true);
select pg_temp.expect_err($$select public.save_invoice_draft(pg_temp.u('invk'), '{}'::jsonb,
  json_build_array(json_build_object('description', 'x', 'quantity', 1, 'unit', 'piece', 'unit_price_cents', 1000, 'vat_code', 'nl_21'))::jsonb)$$, 'invoice_invalid_vat');
select public.save_invoice_draft(pg_temp.u('invk'), '{"bill_to_address_line1":"Laan 2","bill_to_postal_code":"2000 AA","bill_to_city":"Haarlem"}'::jsonb,
  json_build_array(json_build_object('description', 'Work', 'quantity', 3, 'unit', 'hour', 'unit_price_cents', 2000, 'vat_code', 'kor'))::jsonb);
do $$
declare j jsonb; r record;
begin
  j := public.send_invoice(pg_temp.u('invk'));
  select * into r from public.my_invoices where id = pg_temp.u('invk');
  if r.vat_total_cents <> 0 or r.gross_total_cents <> 6000 then raise exception 'FAIL KOR totals'; end if;
  if r.tax_note !~ 'kleineondernemersregeling' then raise exception 'FAIL KOR note'; end if;
  if r.seller_tax_regime <> 'nl_kor' or r.seller_vat_id is not null then raise exception 'FAIL KOR snapshot'; end if;
end $$;

-- 'other' regime: 7.5 %, free-text tax id -----------------------------------------------------------
select pg_temp.as_user(pg_temp.u('o'));
select set_config('test.invo', public.create_invoice_draft(pg_temp.u('ordo'))::text, true);
select pg_temp.expect_err($$select public.save_invoice_draft(pg_temp.u('invo'), '{}'::jsonb,
  json_build_array(json_build_object('description', 'x', 'quantity', 1, 'unit', 'piece', 'unit_price_cents', 1000, 'vat_code', 'nl_9'))::jsonb)$$, 'invoice_invalid_vat');
select public.save_invoice_draft(pg_temp.u('invo'), '{"bill_to_address_line1":"Laan 2","bill_to_postal_code":"2000 AA","bill_to_city":"Haarlem"}'::jsonb,
  json_build_array(json_build_object('description', 'Service', 'quantity', 1, 'unit', 'fixed', 'unit_price_cents', 10000, 'vat_code', 'other'))::jsonb);
do $$
declare j jsonb; r record;
begin
  perform public.send_invoice(pg_temp.u('invo'));
  select * into r from public.my_invoices where id = pg_temp.u('invo');
  if r.vat_total_cents <> 750 or r.gross_total_cents <> 10750 then raise exception 'FAIL other totals % %', r.vat_total_cents, r.gross_total_cents; end if;
  if r.due_date <> r.issue_date + 30 then raise exception 'FAIL payment term'; end if;
  if r.seller_vat_id <> 'DE123' then raise exception 'FAIL other tax id %', r.seller_vat_id; end if;
end $$;

-- regime changed after the draft was saved: re-checked at send ----------------------------------------
select pg_temp.as_user(pg_temp.u('k'));
select set_config('test.invk2', public.create_invoice_draft(pg_temp.u('ordk'))::text, true);
select public.save_invoice_draft(pg_temp.u('invk2'), '{"bill_to_address_line1":"Laan 2","bill_to_postal_code":"2000 AA","bill_to_city":"Haarlem"}'::jsonb,
  json_build_array(json_build_object('description', 'Work', 'quantity', 1, 'unit', 'hour', 'unit_price_cents', 2000, 'vat_code', 'kor'))::jsonb);
select pg_temp.as_admin();
update public.seller_invoice_details set tax_regime = 'nl_standard', vat_id = 'NL111111111B01' where user_id = pg_temp.u('k');
select pg_temp.as_user(pg_temp.u('k'));
select pg_temp.expect_err($$select public.send_invoice(pg_temp.u('invk2'))$$, 'invoice_invalid_vat');
select pg_temp.as_admin();

-- blocked pair: no send (the pair has no open obligation) ------------------------------------------------
select pg_temp.as_user(pg_temp.u('z'));
select set_config('test.invz', public.create_invoice_draft(pg_temp.u('ordy'))::text, true);
select public.save_invoice_draft(pg_temp.u('invz'), '{"bill_to_name":"Y","bill_to_address_line1":"Laan 2","bill_to_postal_code":"2000 AA","bill_to_city":"Haarlem"}'::jsonb,
  json_build_array(json_build_object('description', 'Work', 'quantity', 1, 'unit', 'hour', 'unit_price_cents', 2000, 'vat_code', 'nl_21'))::jsonb);
select pg_temp.expect_err($$select public.send_invoice(pg_temp.u('invz'))$$, 'invoice_contact_blocked');
select pg_temp.as_admin();

-- delete_own_account: invoices are kept, details are removed -------------------------------------------------
select pg_temp.as_user(pg_temp.u('d'));
select set_config('test.invd', public.create_invoice_draft(pg_temp.u('ordd'))::text, true);
select public.save_invoice_draft(pg_temp.u('invd'), '{"bill_to_address_line1":"Laan 2","bill_to_postal_code":"2000 AA","bill_to_city":"Haarlem"}'::jsonb,
  json_build_array(json_build_object('description', 'Work', 'quantity', 2, 'unit', 'hour', 'unit_price_cents', 2000, 'vat_code', 'nl_21'))::jsonb);
select public.send_invoice(pg_temp.u('invd'));
select public.delete_own_account();
select pg_temp.as_admin();
do $$
begin
  if not exists (select 1 from public.invoices where id = pg_temp.u('invd') and status = 'sent') then raise exception 'FAIL invoice deleted with account'; end if;
  if (select count(*) from public.invoice_lines where invoice_id = pg_temp.u('invd')) <> 1 then raise exception 'FAIL invoice lines deleted'; end if;
  if not exists (select 1 from public.invoice_counters where seller_id = pg_temp.u('d')) then raise exception 'FAIL counter deleted'; end if;
  if exists (select 1 from public.seller_invoice_details where user_id = pg_temp.u('d')) then raise exception 'FAIL details kept after deletion'; end if;
  if exists (select 1 from auth.users where id = pg_temp.u('d')) then raise exception 'FAIL auth user kept'; end if;
end $$;
select pg_temp.as_user(pg_temp.u('c'));
do $$ begin
  if not exists (select 1 from public.my_invoices where id = pg_temp.u('invd')) then raise exception 'FAIL employer lost the invoice after seller deletion'; end if;
end $$;
-- the employer can still send the "I've paid" notice for a retained invoice
select public.notify_invoice_paid(pg_temp.u('invd'));
select pg_temp.as_admin();

-- employer account deleted: the seller can still mark paid / cancel (no notification FK error)
select pg_temp.mkuser('g', 'client');
select pg_temp.mkuser('h', 'seller');
do $$
declare ord uuid;
begin
  insert into public.orders (client_id, seller_id, price, status)
    values (pg_temp.u('g'), pg_temp.u('h'), 5, 'active') returning id into ord;
  perform set_config('test.ordh', ord::text, true);
  insert into public.seller_invoice_details (user_id, legal_name, address_line1, postal_code, city, kvk_number, vat_id, iban)
    values (pg_temp.u('h'), 'Hank', 'Hlaan 1', '3011 AA', 'Rotterdam', '44445555', 'NL333444555B01', 'NL91ABNA0417164300');
end $$;
select pg_temp.as_user(pg_temp.u('h'));
select set_config('test.invh', public.create_invoice_draft(pg_temp.u('ordh'))::text, true);
select public.save_invoice_draft(pg_temp.u('invh'), '{"bill_to_address_line1":"Laan 2","bill_to_postal_code":"2000 AA","bill_to_city":"Haarlem"}'::jsonb,
  json_build_array(json_build_object('description', 'Work', 'quantity', 1, 'unit', 'hour', 'unit_price_cents', 2000, 'vat_code', 'nl_21'))::jsonb);
select public.send_invoice(pg_temp.u('invh'));
select pg_temp.as_user(pg_temp.u('g'));
select public.delete_own_account();
select pg_temp.as_user(pg_temp.u('h'));
select public.mark_invoice_paid(pg_temp.u('invh'));
select public.mark_invoice_unpaid(pg_temp.u('invh'));
select set_config('test.cnh', public.cancel_invoice(pg_temp.u('invh'), 'Customer gone')::text, true);
select pg_temp.as_admin();
do $$ begin
  if (select status from public.invoices where id = pg_temp.u('invh')) <> 'cancelled' then raise exception 'FAIL cancel after employer deletion'; end if;
end $$;

-- =====================================================================================
-- Review fixes (T-0205 db + code review)
-- =====================================================================================
select pg_temp.mkuser('m', 'client');
do $$
declare ordm uuid; ordn uuid; ord3 uuid; hr uuid;
begin
  -- completed order that was marked paid the OLD way (manual)
  insert into public.orders (client_id, seller_id, price, status, payment_received_at, payment_received_by)
    values (pg_temp.u('c'), pg_temp.u('s'), 5, 'completed', now(), pg_temp.u('c')) returning id into ordm;
  perform set_config('test.ordm', ordm::text, true);
  insert into public.orders (client_id, seller_id, price, status)
    values (pg_temp.u('c'), pg_temp.u('s'), 5, 'completed') returning id into ordn;
  perform set_config('test.ordn', ordn::text, true);
  insert into public.orders (client_id, seller_id, price, status)
    values (pg_temp.u('c'), pg_temp.u('s'), 5, 'active') returning id into ord3;
  perform set_config('test.ord3', ord3::text, true);
  insert into public.hour_reports (order_id, job_post_id, seller_id, client_id, work_date, minutes, status)
    values (ord3, pg_temp.u('jp'), pg_temp.u('s'), pg_temp.u('c'), '2026-11-10', 1, 'accepted') returning id into hr;
  perform set_config('test.hr1m', hr::text, true);
  insert into public.hour_reports (order_id, job_post_id, seller_id, client_id, work_date, minutes, status)
    values (ord3, pg_temp.u('jp'), pg_temp.u('s'), pg_temp.u('c'), '2026-11-11', 7, 'accepted') returning id into hr;
  perform set_config('test.hr7m', hr::text, true);
end $$;

-- helper to create + send a one-line invoice quickly
create or replace function pg_temp.quick_send(p_order uuid, p_lines jsonb) returns uuid language plpgsql as $$
declare v uuid;
begin
  v := public.create_invoice_draft(p_order);
  perform public.save_invoice_draft(v, '{"bill_to_address_line1":"Laan 2","bill_to_postal_code":"2000 AA","bill_to_city":"Haarlem"}'::jsonb, p_lines);
  perform public.send_invoice(v);
  return v;
end $$;

-- M1: a manual paid mark survives send and cancel; sync only clears its own mark ----------
select pg_temp.as_user(pg_temp.u('s'));
select set_config('test.invm', pg_temp.quick_send(pg_temp.u('ordm'),
  json_build_array(json_build_object('description','x','quantity',1,'unit','fixed','unit_price_cents',1000,'vat_code','nl_21'))::jsonb)::text, true);
select pg_temp.as_admin();
do $$ begin
  if (select payment_received_at from public.orders where id = pg_temp.u('ordm')) is null then raise exception 'FAIL M1 send cleared a manual paid mark'; end if;
  if (select payment_received_via_invoice from public.orders where id = pg_temp.u('ordm')) then raise exception 'FAIL M1 manual mark flagged as invoice'; end if;
  if pg_temp.u('ordm') = any (public.pair_open_order_ids(pg_temp.u('c'), pg_temp.u('s'))) then raise exception 'FAIL M1 paid order became an open obligation'; end if;
end $$;
select pg_temp.as_user(pg_temp.u('s'));
select public.cancel_invoice(pg_temp.u('invm'), 'oops');
select pg_temp.as_admin();
do $$ begin
  if (select payment_received_at from public.orders where id = pg_temp.u('ordm')) is null then raise exception 'FAIL M1 cancel cleared a manual paid mark'; end if;
end $$;
-- after the only invoice is cancelled the legacy RPC works again (and records a manual mark)
select pg_temp.as_user(pg_temp.u('c'));
select public.set_order_payment_received(pg_temp.u('ordm'), false);
do $$ begin
  if (select payment_received_at from public.orders where id = pg_temp.u('ordm')) is not null then raise exception 'FAIL legacy unmark after cancel'; end if;
end $$;
-- sync-set mark is cleared by the sync
select pg_temp.as_user(pg_temp.u('s'));
select set_config('test.invn', pg_temp.quick_send(pg_temp.u('ordn'),
  json_build_array(json_build_object('description','x','quantity',1,'unit','fixed','unit_price_cents',1000,'vat_code','nl_21'))::jsonb)::text, true);
select public.mark_invoice_paid(pg_temp.u('invn'));
select pg_temp.as_admin();
do $$ begin
  if not (select payment_received_via_invoice from public.orders where id = pg_temp.u('ordn')) then raise exception 'FAIL M1 sync mark not flagged'; end if;
end $$;
select pg_temp.as_user(pg_temp.u('s'));
select public.mark_invoice_unpaid(pg_temp.u('invn'));
select pg_temp.as_admin();
do $$ begin
  if (select payment_received_at from public.orders where id = pg_temp.u('ordn')) is not null
     or (select payment_received_via_invoice from public.orders where id = pg_temp.u('ordn')) then raise exception 'FAIL M1 sync mark not cleared'; end if;
end $$;

-- S1: legacy RPC refused while the order has a sent/paid invoice -----------------------------------
select pg_temp.as_user(pg_temp.u('c'));
select pg_temp.expect_err($$select public.set_order_payment_received(pg_temp.u('ordn'), true)$$, 'order_has_invoices');
select pg_temp.expect_err($$select public.set_order_payment_received(pg_temp.u('ordn'), false)$$, 'order_has_invoices');
select pg_temp.as_user(pg_temp.u('s'));
select pg_temp.expect_err($$select public.set_order_payment_received(pg_temp.u('ordn'), true)$$, 'order_has_invoices');
select pg_temp.as_user(pg_temp.u('t'));
select pg_temp.expect_err($$select public.set_order_payment_received(pg_temp.u('ordn'), true)$$, 'Only the client or seller');

-- S2: invoice cards are frozen for the recipient; read flag still works --------------------------------
select pg_temp.as_user(pg_temp.u('c'));
select pg_temp.expect_err($$update public.messages set content = 'hacked' where invoice_id = pg_temp.u('invn')$$, '42501|cannot be edited');
select pg_temp.expect_err($$update public.messages set sender_id = pg_temp.u('c') where invoice_id = pg_temp.u('invn')$$, '42501|cannot be edited');
select pg_temp.expect_err($$update public.messages set attachment_url = 'http://x' where invoice_id = pg_temp.u('invn')$$, '42501|cannot be edited');
update public.messages set read = true where invoice_id = pg_temp.u('invn');
do $$ begin
  if not (select read from public.messages where invoice_id = pg_temp.u('invn')) then raise exception 'FAIL S2 read mark blocked'; end if;
end $$;
select pg_temp.as_admin();

-- send checks: net < 0 with gross > 0, too large ------------------------------------------------------
select pg_temp.as_user(pg_temp.u('s'));
select set_config('test.invneg', public.create_invoice_draft(pg_temp.u('ord3'))::text, true);
select public.save_invoice_draft(pg_temp.u('invneg'), '{"bill_to_address_line1":"Laan 2","bill_to_postal_code":"2000 AA","bill_to_city":"Haarlem"}'::jsonb,
  json_build_array(json_build_object('description','a','quantity',1,'unit','fixed','unit_price_cents',1000,'vat_code','nl_21'),
                   json_build_object('description','b','quantity',1,'unit','fixed','unit_price_cents',-1100,'vat_code','nl_0'))::jsonb);
do $$ begin
  if (select gross_total_cents from public.my_invoices where id = pg_temp.u('invneg')) <= 0 then raise exception 'FAIL fixture: gross should be > 0'; end if;
  if (select net_total_cents from public.my_invoices where id = pg_temp.u('invneg')) >= 0 then raise exception 'FAIL fixture: net should be < 0'; end if;
end $$;
select pg_temp.expect_err($$select public.send_invoice(pg_temp.u('invneg'))$$, 'invoice_total_not_positive');
select public.save_invoice_draft(pg_temp.u('invneg'), '{}'::jsonb,
  json_build_array(json_build_object('description','a','quantity',99999999,'unit','fixed','unit_price_cents',100000000,'vat_code','nl_21'))::jsonb);
select pg_temp.expect_err($$select public.send_invoice(pg_temp.u('invneg'))$$, 'invoice_total_too_large');
select public.save_invoice_draft(pg_temp.u('invneg'), '{}'::jsonb,
  json_build_array(json_build_object('description','a','quantity',1,'unit','fixed','unit_price_cents',0,'vat_code','nl_21'))::jsonb);
select pg_temp.expect_err($$select public.send_invoice(pg_temp.u('invneg'))$$, 'invoice_total_not_positive');
select public.delete_invoice_draft(pg_temp.u('invneg'));

-- contract: unknown report id carries a detail; minutes text; 1 and 7 minute reports ---------------------
do $$
declare ghost uuid := gen_random_uuid(); d text;
begin
  begin
    perform public.create_invoice_draft(pg_temp.u('ord3'), array[ghost]);
    raise exception 'FAIL unknown report accepted';
  exception when others then
    get stacked diagnostics d = pg_exception_detail;
    if sqlerrm <> 'hour_report_not_invoiceable' or d is distinct from ghost::text then raise exception 'FAIL unknown report error %, %', sqlerrm, d; end if;
  end;
end $$;
select set_config('test.invmin', public.create_invoice_draft(pg_temp.u('ord3'), array[pg_temp.u('hr1m'), pg_temp.u('hr7m')])::text, true);
do $$
declare q1 numeric; q7 numeric; dsc text;
begin
  select quantity, description into q1, dsc from public.my_invoice_lines where invoice_id = pg_temp.u('invmin') and work_date = '2026-11-10';
  select quantity into q7 from public.my_invoice_lines where invoice_id = pg_temp.u('invmin') and work_date = '2026-11-11';
  if q1 <> 0.02 or q7 <> 0.12 then raise exception 'FAIL minute rounding % %', q1, q7; end if;   -- 1/60=0.0167, 7/60=0.1167
  if dsc <> '2026-11-10, 1 min' then raise exception 'FAIL line text %', dsc; end if;
end $$;
select public.delete_invoice_draft(pg_temp.u('invmin'));

-- rounding: 9 %, odd rate, group sums -------------------------------------------------------------------
select set_config('test.invr9', public.create_invoice_draft(pg_temp.u('ord3'))::text, true);
select public.save_invoice_draft(pg_temp.u('invr9'), '{}'::jsonb,
  json_build_array(json_build_object('description','a','quantity',1,'unit','fixed','unit_price_cents',1050,'vat_code','nl_9'))::jsonb);
do $$
declare r record;
begin
  select * into r from public.my_invoices where id = pg_temp.u('invr9');
  if r.vat_total_cents <> 95 then raise exception 'FAIL 9 percent rounding (94.5 -> 95): %', r.vat_total_cents; end if;   -- 1050 * .09 = 94.5
end $$;
-- ten lines of 0.33: VAT is per rate group (330 * 21 % = 69.3 -> 69), not per line (10 x 7 = 70)
select public.save_invoice_draft(pg_temp.u('invr9'), '{}'::jsonb,
  (select jsonb_agg(json_build_object('description','l'||g,'quantity',1,'unit','piece','unit_price_cents',33,'vat_code','nl_21')) from generate_series(1,10) g));
do $$
declare r record;
begin
  select * into r from public.my_invoices where id = pg_temp.u('invr9');
  if r.net_total_cents <> 330 or r.vat_total_cents <> 69 then raise exception 'FAIL group rounding % %', r.net_total_cents, r.vat_total_cents; end if;
end $$;
select public.delete_invoice_draft(pg_temp.u('invr9'));

-- credit notes of KOR and other-regime invoices; reference carried over -------------------------------
select pg_temp.as_user(pg_temp.u('o'));
do $$
declare v uuid; r record;
begin
  -- odd rate 7.5 % on 333 cents: 24.975 -> 25 ; credit note -25
  v := public.create_invoice_draft(pg_temp.u('ordo'));
  perform public.save_invoice_draft(v, '{"reference":"REF-9","bill_to_address_line1":"Laan 2","bill_to_postal_code":"2000 AA","bill_to_city":"Haarlem"}'::jsonb,
    json_build_array(json_build_object('description','odd','quantity',1,'unit','fixed','unit_price_cents',333,'vat_code','other'))::jsonb);
  perform public.send_invoice(v);
  if (select vat_total_cents from public.my_invoices where id = v) <> 25 then raise exception 'FAIL odd rate rounding'; end if;
  perform set_config('test.cno', public.cancel_invoice(v, 'wrong')::text, true);
  select * into r from public.my_invoices where id = pg_temp.u('cno');
  if r.vat_total_cents <> -25 or r.net_total_cents <> -333 or r.reference <> 'REF-9' then raise exception 'FAIL other credit note % % %', r.vat_total_cents, r.net_total_cents, r.reference; end if;
  if (select vat_rate_bp from public.my_invoice_lines where invoice_id = r.id) <> 750 then raise exception 'FAIL other credit note rate'; end if;
  if r.seller_vat_id <> 'DE123' or r.seller_other_tax_label <> 'MwSt' then raise exception 'FAIL other credit note snapshot'; end if;
end $$;
select pg_temp.as_admin();
update public.seller_invoice_details set tax_regime = 'nl_kor', vat_id = null where user_id = pg_temp.u('k');
select pg_temp.as_user(pg_temp.u('k'));
do $$
declare r record; v uuid;
begin
  -- invk was sent as KOR earlier in this file
  perform set_config('test.cnk', public.cancel_invoice(pg_temp.u('invk'), 'KOR fix')::text, true);
  select * into r from public.my_invoices where id = pg_temp.u('cnk');
  if r.gross_total_cents <> -6000 or r.vat_total_cents <> 0 or r.tax_note !~ 'kleineondernemersregeling' or r.seller_tax_regime <> 'nl_kor' then
    raise exception 'FAIL KOR credit note'; end if;
end $$;
select pg_temp.as_admin();

-- employer notice survives unpaid; second notice rejected ----------------------------------------------------
select pg_temp.as_user(pg_temp.u('c'));
select public.notify_invoice_paid(pg_temp.u('inv4'));
select pg_temp.as_user(pg_temp.u('s'));
select public.mark_invoice_paid(pg_temp.u('inv4'), (select issue_date from public.my_invoices where id = pg_temp.u('inv4')));  -- paid_on == issue date is allowed
select public.mark_invoice_unpaid(pg_temp.u('inv4'));
select pg_temp.as_user(pg_temp.u('c'));
select pg_temp.expect_err($$select public.notify_invoice_paid(pg_temp.u('inv4'))$$, 'invoice_notice_already_sent');
do $$
declare r record;
begin
  select status, employer_paid_notice_at into r from public.my_invoices where id = pg_temp.u('inv4');
  if r.status <> 'sent' or r.employer_paid_notice_at is null then raise exception 'FAIL notice/unpaid state'; end if;
end $$;
select pg_temp.as_admin();

-- Amsterdam year rollover (override _invoice_today inside this transaction; rolled back) -----------------------
do $$ begin
  if ('2026-12-31 23:30:00+00'::timestamptz at time zone 'Europe/Amsterdam')::date <> date '2027-01-01' then raise exception 'FAIL tz expression'; end if;
end $$;
create or replace function public._invoice_today() returns date language sql stable as $$ select date '2026-12-31' $$;
select pg_temp.as_user(pg_temp.u('x'));
select set_config('test.invy1', pg_temp.quick_send(pg_temp.u('ordx'),
  json_build_array(json_build_object('description','y','quantity',1,'unit','fixed','unit_price_cents',1000,'vat_code','nl_21'))::jsonb)::text, true);
select pg_temp.as_admin();
create or replace function public._invoice_today() returns date language sql stable as $$ select date '2027-01-01' $$;
select pg_temp.as_user(pg_temp.u('x'));
select set_config('test.invy2', pg_temp.quick_send(pg_temp.u('ordx'),
  json_build_array(json_build_object('description','y','quantity',1,'unit','fixed','unit_price_cents',1000,'vat_code','nl_21'))::jsonb)::text, true);
do $$
declare a text; b text;
begin
  select invoice_number into a from public.my_invoices where id = pg_temp.u('invy1');
  select invoice_number into b from public.my_invoices where id = pg_temp.u('invy2');
  if a !~ '^2026-000[0-9]$' or b <> '2027-0001' then raise exception 'FAIL year rollover % %', a, b; end if;
end $$;
select pg_temp.as_admin();

-- S3: drafts are removed with the account, sent invoices stay ------------------------------------------------------
select pg_temp.mkuser('p', 'seller');
select pg_temp.mkuser('q', 'client');
do $$
declare o uuid;
begin
  insert into public.orders (client_id, seller_id, price, status) values (pg_temp.u('q'), pg_temp.u('p'), 5, 'active') returning id into o;
  perform set_config('test.ordp', o::text, true);
  insert into public.seller_invoice_details (user_id, legal_name, address_line1, postal_code, city, kvk_number, vat_id, iban)
    values (pg_temp.u('p'), 'Pia', 'Plaan 1', '3011 AA', 'Rotterdam', '55556666', 'NL444555666B01', 'NL91ABNA0417164300');
end $$;
select pg_temp.as_user(pg_temp.u('p'));
select set_config('test.dsent', pg_temp.quick_send(pg_temp.u('ordp'),
  json_build_array(json_build_object('description','s','quantity',1,'unit','fixed','unit_price_cents',1000,'vat_code','nl_21'))::jsonb)::text, true);
select set_config('test.ddraft', public.create_invoice_draft(pg_temp.u('ordp'))::text, true);
select public.delete_own_account();
select pg_temp.as_admin();
do $$ begin
  if exists (select 1 from public.invoices where id = pg_temp.u('ddraft')) then raise exception 'FAIL draft survived account deletion'; end if;
  if exists (select 1 from public.invoice_lines where invoice_id = pg_temp.u('ddraft')) then raise exception 'FAIL draft lines survived'; end if;
  if not exists (select 1 from public.invoices where id = pg_temp.u('dsent') and status = 'sent') then raise exception 'FAIL sent invoice removed'; end if;
end $$;
-- a draft addressed to a deleted employer is removed too
select pg_temp.mkuser('r', 'seller');
select pg_temp.mkuser('w', 'client');
do $$
declare o uuid;
begin
  insert into public.orders (client_id, seller_id, price, status) values (pg_temp.u('w'), pg_temp.u('r'), 5, 'active') returning id into o;
  perform set_config('test.ordr', o::text, true);
end $$;
select pg_temp.as_user(pg_temp.u('r'));
select set_config('test.rdraft', public.create_invoice_draft(pg_temp.u('ordr'))::text, true);
select pg_temp.as_user(pg_temp.u('w'));
select public.delete_own_account();
select pg_temp.as_admin();
do $$ begin
  if exists (select 1 from public.invoices where id = pg_temp.u('rdraft')) then raise exception 'FAIL draft to deleted employer survived'; end if;
end $$;

rollback;
