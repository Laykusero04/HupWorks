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

-- Tests for migration 0065: invoice notifications and chat cards carry generic text only
-- (no name, invoice number or amount), keep type + reference_id, other types untouched.
begin;

select pg_temp.mkuser('s', 'seller');
select pg_temp.mkuser('c', 'client');
-- recognisable values that must never appear in notification/chat text
update public.profiles set name = 'Zorro Sellerman' where id = pg_temp.u('s');
update public.profiles set name = 'Quentin Employerson' where id = pg_temp.u('c');

do $$
declare jp uuid; jo uuid; ord uuid; hr uuid;
begin
  insert into public.job_posts (client_id, title) values (pg_temp.u('c'), 'Event help') returning id into jp;
  insert into public.job_offers (job_post_id, seller_id, price, price_basis, status)
    values (jp, pg_temp.u('s'), 25.00, 'per_hour', 'accepted') returning id into jo;
  insert into public.orders (client_id, seller_id, price, status, job_offer_id)
    values (pg_temp.u('c'), pg_temp.u('s'), 100, 'active', jo) returning id into ord;
  perform set_config('test.ord', ord::text, true);
  insert into public.hour_reports (order_id, job_post_id, seller_id, client_id, work_date, minutes, status)
    values (ord, jp, pg_temp.u('s'), pg_temp.u('c'), '2026-11-03', 480, 'accepted') returning id into hr;
  perform set_config('test.hr1', hr::text, true);
  insert into public.seller_invoice_details (user_id, legal_name, address_line1, postal_code, city, kvk_number, vat_id, iban)
    values (pg_temp.u('s'), 'Zorro Legal BV', 'Straat 1', '1011 AB', 'Amsterdam', '12345678', 'NL123456789B01', 'NL91ABNA0417164300');
end $$;

select pg_temp.as_user(pg_temp.u('s'));
select set_config('test.inv1', public.create_invoice_draft(pg_temp.u('ord'), array[pg_temp.u('hr1')])::text, true);
select public.save_invoice_draft(pg_temp.u('inv1'), '{"bill_to_address_line1":"Laan 2","bill_to_postal_code":"2000 AA","bill_to_city":"Haarlem"}'::jsonb,
  json_build_array(json_build_object('hour_report_id', pg_temp.u('hr1'), 'unit_price_cents', 2500, 'vat_code', 'nl_21'))::jsonb);
do $$
declare j jsonb;
begin
  j := public.send_invoice(pg_temp.u('inv1'));
  perform set_config('test.n1', j ->> 'invoice_number', true);
  perform set_config('test.cents1', j ->> 'gross_total_cents', true);
end $$;

select pg_temp.as_user(pg_temp.u('c'));
select public.notify_invoice_paid(pg_temp.u('inv1'));
select pg_temp.as_user(pg_temp.u('s'));
select public.mark_invoice_paid(pg_temp.u('inv1'));
select set_config('test.cn1', public.cancel_invoice(pg_temp.u('inv1'), 'Wrong rate')::text, true);

select pg_temp.as_admin();
do $$
declare
  r record;
  v_n int := 0;
  v_expect_title text;
begin
  for r in
    select n.* from public.notifications n
    where n.type in ('invoice', 'invoice_paid', 'invoice_paid_notice', 'credit_note')
  loop
    v_n := v_n + 1;
    v_expect_title := case r.type when 'invoice' then 'New invoice' when 'invoice_paid' then 'Invoice marked as paid'
      when 'invoice_paid_notice' then 'Employer says they paid' else 'Credit note' end;
    if r.title <> v_expect_title or r.body <> 'Open HupWorks to view it.' then
      raise exception 'FAIL generic text for %: [%] [%]', r.type, r.title, r.body; end if;
    if (r.title || ' ' || r.body) ~* ('Zorro|Quentin|Legal|EUR|[0-9]{4}-[0-9]{4}|' || current_setting('test.n1') || '|[0-9]+[.,][0-9]{2}') then
      raise exception 'FAIL leak in %: [%] [%]', r.type, r.title, r.body; end if;
    if r.reference_id is null then raise exception 'FAIL reference_id missing for %', r.type; end if;
  end loop;
  if v_n <> 4 then raise exception 'FAIL expected 4 invoice notifications, got %', v_n; end if;
  -- routing: type + reference ids
  if not exists (select 1 from public.notifications where type = 'invoice' and user_id = pg_temp.u('c') and reference_id = pg_temp.u('inv1')) then raise exception 'FAIL invoice routing'; end if;
  if not exists (select 1 from public.notifications where type = 'invoice_paid_notice' and user_id = pg_temp.u('s') and reference_id = pg_temp.u('inv1')) then raise exception 'FAIL notice routing'; end if;
  if not exists (select 1 from public.notifications where type = 'invoice_paid' and user_id = pg_temp.u('c') and reference_id = pg_temp.u('inv1')) then raise exception 'FAIL paid routing'; end if;
  if not exists (select 1 from public.notifications where type = 'credit_note' and user_id = pg_temp.u('c') and reference_id = pg_temp.u('cn1')) then raise exception 'FAIL credit routing'; end if;
  -- chat cards: generic content, same in conversations.last_message; card still linked by invoice_id
  if (select content from public.messages where invoice_id = pg_temp.u('inv1') and message_type = 'invoice') <> 'Invoice' then raise exception 'FAIL invoice chat text'; end if;
  if (select content from public.messages where invoice_id = pg_temp.u('cn1') and message_type = 'credit_note') <> 'Credit note' then raise exception 'FAIL credit chat text'; end if;
  if exists (select 1 from public.messages where message_type in ('invoice', 'credit_note') and content ~* ('EUR|[0-9]|Zorro|Quentin')) then raise exception 'FAIL leak in chat content'; end if;
  if exists (select 1 from public.conversations where last_message ~* 'EUR|[0-9]') then raise exception 'FAIL leak in last_message'; end if;
end $$;

-- other types pass through untouched (the message trigger uses the same helper)
do $$
declare c uuid; r record;
begin
  perform public._invoice_notify(pg_temp.u('c'), 'Keep title', 'Keep body 12', 'message', gen_random_uuid());
  select title, body into r from public.notifications where user_id = pg_temp.u('c') and type = 'message' and title = 'Keep title';
  if r.body <> 'Keep body 12' then raise exception 'FAIL non-invoice type was altered'; end if;
  -- deleted counterparty still skipped silently
  perform public._invoice_notify(gen_random_uuid(), 't', 'b', 'invoice', gen_random_uuid());
end $$;

-- helpers stay internal
select pg_temp.as_user(pg_temp.u('c'));
select pg_temp.expect_err($$select public._invoice_notify(pg_temp.u('c'), 'a', 'b', 'invoice', gen_random_uuid())$$, '42501');
select pg_temp.expect_err($$select public._invoice_post_chat(pg_temp.u('inv1'), 'invoice', 'x')$$, '42501');
select pg_temp.as_admin();

rollback;
