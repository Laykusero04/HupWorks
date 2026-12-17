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

-- Tests for migration 0062 (seller_invoice_details). A failure raises an exception.
begin;

select pg_temp.mkuser('a', 'seller');
select pg_temp.mkuser('b', 'seller');
select pg_temp.mkuser('c', 'client');

-- IBAN validator
do $$
begin
  if not public._iban_valid('NL91ABNA0417164300') then raise exception 'FAIL valid NL iban rejected'; end if;
  if not public._iban_valid('nl91 abna 0417 1643 00') then raise exception 'FAIL spaced/lowercase iban rejected'; end if;
  if not public._iban_valid('DE89370400440532013000') then raise exception 'FAIL valid DE iban rejected'; end if;
  if not public._iban_valid('GB82WEST12345698765432') then raise exception 'FAIL valid GB iban rejected'; end if;
  if public._iban_valid('NL91ABNA0417164301') then raise exception 'FAIL bad checksum accepted'; end if;
  if public._iban_valid('NL91ABNA04171643') then raise exception 'FAIL short iban accepted'; end if;
  if public._iban_valid(null) then raise exception 'FAIL null accepted'; end if;
  if public._iban_valid('1234') then raise exception 'FAIL garbage accepted'; end if;
end $$;

-- anon: nothing
select pg_temp.as_anon();
select pg_temp.expect_err($$select 1 from public.seller_invoice_details$$, 'insufficient_privilege|42501');
select pg_temp.expect_err($$insert into public.seller_invoice_details (user_id) values (gen_random_uuid())$$, '42501');
select pg_temp.as_admin();

-- owner A: upsert, normalisation, reload
select pg_temp.as_user(pg_temp.u('a'));
insert into public.seller_invoice_details
  (user_id, legal_name, address_line1, postal_code, city, kvk_number, vat_id, iban, bic)
values (pg_temp.u('a'), '  Ann Dev  ', 'Straat 1', '1011 AB', 'Amsterdam', '12345678',
        'nl123456789b01', 'nl91 abna 0417 1643 00', 'abnanl2a');
do $$
declare r record;
begin
  select legal_name, country, tax_regime, vat_id, iban, bic, payment_term_days
    into r from public.seller_invoice_details where user_id = pg_temp.u('a');
  if r.legal_name <> 'Ann Dev' then raise exception 'FAIL name not trimmed: %', r.legal_name; end if;
  if r.country <> 'NL' or r.tax_regime <> 'nl_standard' or r.payment_term_days <> 14 then
    raise exception 'FAIL defaults wrong'; end if;
  if r.vat_id <> 'NL123456789B01' then raise exception 'FAIL vat not normalised: %', r.vat_id; end if;
  if r.iban <> 'NL91ABNA0417164300' then raise exception 'FAIL iban not normalised: %', r.iban; end if;
  if r.bic <> 'ABNANL2A' then raise exception 'FAIL bic not normalised'; end if;
end $$;
update public.seller_invoice_details set city = 'Utrecht' where user_id = pg_temp.u('a');

-- validation failures
select pg_temp.expect_err($$update public.seller_invoice_details set iban = 'NL91ABNA0417164301'$$, 'sid_iban_valid|check');
select pg_temp.expect_err($$update public.seller_invoice_details set kvk_number = '1234'$$, 'sid_kvk_check|check');
select pg_temp.expect_err($$update public.seller_invoice_details set vat_id = 'NL12345'$$, 'sid_vat_id_check|check');
select pg_temp.expect_err($$update public.seller_invoice_details set payment_term_days = 0$$, 'sid_term_range|check');
select pg_temp.expect_err($$update public.seller_invoice_details set country = 'DE'$$, 'sid_nl_regime_country|check');
select pg_temp.expect_err($$update public.seller_invoice_details set other_tax_rate_bp = 700$$, 'sid_other_tax_only_other|check');
select pg_temp.expect_err($$update public.seller_invoice_details set tax_regime = 'bogus'$$, 'sid_regime_check|check');

-- A cannot write for B or see B
select pg_temp.expect_err($$insert into public.seller_invoice_details (user_id, legal_name) values (pg_temp.u('b'), 'x')$$, '42501|row-level');
select pg_temp.expect_err($$delete from public.seller_invoice_details$$, '42501');
select pg_temp.as_admin();

-- other regime: free text, rate
select pg_temp.as_user(pg_temp.u('b'));
insert into public.seller_invoice_details
  (user_id, legal_name, country, tax_regime, vat_id, other_tax_label, other_tax_rate_bp, iban)
values (pg_temp.u('b'), 'Bob GmbH', 'DE', 'other', 'DE 123 free text', 'MwSt', 1900, 'DE89370400440532013000');
do $$
begin
  -- B sees only own row (A's row is invisible)
  if (select count(*) from public.seller_invoice_details) <> 1 then raise exception 'FAIL B sees other rows'; end if;
  if exists (select 1 from public.seller_invoice_details where user_id = pg_temp.u('a')) then
    raise exception 'FAIL B can read A details'; end if;
  update public.seller_invoice_details set legal_name = 'hacked' where user_id = pg_temp.u('a');
  if found then raise exception 'FAIL B updated A row'; end if;
end $$;
select pg_temp.expect_err($$update public.seller_invoice_details set other_tax_rate_bp = 10001$$, 'sid_other_tax_rate_range|check');
select pg_temp.as_admin();

-- employer (client) cannot read any details, IBAN included
select pg_temp.as_user(pg_temp.u('c'));
do $$
begin
  if exists (select 1 from public.seller_invoice_details) then raise exception 'FAIL client reads details'; end if;
end $$;
select pg_temp.as_admin();

-- cascade from auth.users
delete from auth.users where id = pg_temp.u('b');
do $$
begin
  if exists (select 1 from public.seller_invoice_details where user_id = pg_temp.u('b')) then
    raise exception 'FAIL details survived user deletion'; end if;
end $$;

-- function privileges: anon cannot call the validator
select pg_temp.as_anon();
select pg_temp.expect_err($$select public._iban_valid('NL91ABNA0417164300')$$, '42501');
select pg_temp.as_admin();

rollback;
