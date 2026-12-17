-- Migration 0062 — seller_invoice_details (T-0205, plan T-0204 step 2)
-- Owner-only invoice details of a freelancer (legal name, address, country, KvK,
-- BTW id, tax regime, IBAN/BIC, payment term). Phase 1 of in-app invoices.
--   * One row per user (pk user_id -> auth.users, cascade on account deletion).
--   * RLS: authenticated users can select / insert / update ONLY their own row.
--     No delete policy. Nothing for anon. No view, no RPC, not in realtime.
--   * The IBAN is readable only by its owner. The employer sees it ONLY through the
--     snapshot columns of a SENT invoice (0063); never from this table.
--   * Admin reads: service role through the admin API, logged in admin_audit_log (0052)
--     as "viewed user X" with NO field values. Never log the IBAN.
--   * Tax regimes: nl_standard (BTW 21/9/0), nl_kor (kleineondernemersregeling, no VAT),
--     other (free-text tax id + label + one percentage). Tax rules need accountant
--     sign-off before launch; this is not legal advice.
-- Cross-field "complete enough to SEND" checks live in send_invoice (0064), so a seller
-- can save a partial form here.
-- Safe to apply before any app release. Additive only.
begin;

-- IBAN mod-97 check (ISO 13616). Input is normalised first (upper case, no spaces).
create or replace function public._iban_valid(p_iban text)
returns boolean
language plpgsql
immutable
set search_path = public, pg_temp
as $$
declare
  v text;
  r text;
  ch text;
  rem bigint := 0;
  i int;
begin
  if p_iban is null then
    return false;
  end if;
  v := upper(regexp_replace(p_iban, '\s', '', 'g'));
  if v !~ '^[A-Z]{2}[0-9]{2}[A-Z0-9]{11,30}$' then
    return false;
  end if;
  r := substr(v, 5) || substr(v, 1, 4);
  for i in 1 .. char_length(r) loop
    ch := substr(r, i, 1);
    if ch ~ '[0-9]' then
      rem := (rem * 10 + ch::int) % 97;
    else
      -- A=10 ... Z=35 (two digits)
      rem := (rem * 100 + (ascii(ch) - 55)) % 97;
    end if;
  end loop;
  return rem = 1;
end;
$$;

revoke all on function public._iban_valid(text) from public, anon;
grant execute on function public._iban_valid(text) to authenticated, service_role;

create table if not exists public.seller_invoice_details (
  user_id        uuid primary key references auth.users (id) on delete cascade,
  legal_name     text,
  trade_name     text,
  address_line1  text,
  address_line2  text,
  postal_code    text,
  city           text,
  country        text not null default 'NL',
  tax_regime     text not null default 'nl_standard',
  kvk_number     text,
  vat_id         text,
  other_tax_label    text,
  other_tax_rate_bp  int,
  iban           text,
  bic            text,
  payment_term_days int not null default 14,
  invoice_footer text,
  created_at     timestamptz not null default now(),
  updated_at     timestamptz not null default now(),

  constraint sid_regime_check
    check (tax_regime in ('nl_standard', 'nl_kor', 'other')),
  constraint sid_country_check
    check (country ~ '^[A-Z]{2}$'),
  -- Dutch regimes only make sense for NL sellers.
  constraint sid_nl_regime_country
    check (tax_regime = 'other' or country = 'NL'),
  constraint sid_legal_name_len
    check (legal_name is null or char_length(btrim(legal_name)) between 1 and 200),
  constraint sid_trade_name_len
    check (trade_name is null or char_length(btrim(trade_name)) between 1 and 200),
  constraint sid_address1_len
    check (address_line1 is null or char_length(btrim(address_line1)) between 1 and 200),
  constraint sid_address2_len
    check (address_line2 is null or char_length(btrim(address_line2)) between 1 and 200),
  constraint sid_postal_len
    check (postal_code is null or char_length(btrim(postal_code)) between 1 and 20),
  constraint sid_city_len
    check (city is null or char_length(btrim(city)) between 1 and 100),
  -- NL regimes: KvK = 8 digits, BTW id = NL + 9 digits + B + 2 digits.
  -- 'other': free text, length only.
  constraint sid_kvk_check
    check (kvk_number is null
           or (tax_regime <> 'other' and kvk_number ~ '^[0-9]{8}$')
           or (tax_regime = 'other' and char_length(btrim(kvk_number)) between 1 and 40)),
  constraint sid_vat_id_check
    check (vat_id is null
           or (tax_regime <> 'other' and vat_id ~ '^NL[0-9]{9}B[0-9]{2}$')
           or (tax_regime = 'other' and char_length(btrim(vat_id)) between 1 and 40)),
  -- Free-text tax label + rate only for the 'other' regime.
  constraint sid_other_tax_only_other
    check (tax_regime = 'other'
           or (other_tax_label is null and other_tax_rate_bp is null)),
  constraint sid_other_tax_label_len
    check (other_tax_label is null or char_length(btrim(other_tax_label)) between 1 and 30),
  constraint sid_other_tax_rate_range
    check (other_tax_rate_bp is null or other_tax_rate_bp between 0 and 10000),
  constraint sid_iban_valid
    check (iban is null or public._iban_valid(iban)),
  constraint sid_bic_format
    check (bic is null or bic ~ '^[A-Z]{4}[A-Z]{2}[A-Z0-9]{2}([A-Z0-9]{3})?$'),
  constraint sid_term_range
    check (payment_term_days between 1 and 90),
  constraint sid_footer_len
    check (invoice_footer is null or char_length(invoice_footer) <= 500)
);

comment on table public.seller_invoice_details is
  'Owner-only seller invoice details incl. IBAN (T-0205). Never expose via views/RPC/realtime. Employer sees IBAN only in the invoice snapshot (0063). Admin reads: service role + admin_audit_log, no field values.';

-- Normalise input, empty strings to null, keep created_at, set updated_at.
create or replace function public.trg_seller_invoice_details_normalise()
returns trigger
language plpgsql
set search_path = public, pg_temp
as $$
begin
  new.legal_name     := nullif(btrim(new.legal_name), '');
  new.trade_name     := nullif(btrim(new.trade_name), '');
  new.address_line1  := nullif(btrim(new.address_line1), '');
  new.address_line2  := nullif(btrim(new.address_line2), '');
  new.postal_code    := nullif(btrim(new.postal_code), '');
  new.city           := nullif(btrim(new.city), '');
  new.country        := upper(btrim(coalesce(new.country, 'NL')));
  new.kvk_number     := nullif(regexp_replace(coalesce(new.kvk_number, ''), '\s', '', 'g'), '');
  new.vat_id         := nullif(upper(regexp_replace(coalesce(new.vat_id, ''), '[\s.]', '', 'g')), '');
  new.other_tax_label := nullif(btrim(new.other_tax_label), '');
  new.iban           := nullif(upper(regexp_replace(coalesce(new.iban, ''), '\s', '', 'g')), '');
  new.bic            := nullif(upper(regexp_replace(coalesce(new.bic, ''), '\s', '', 'g')), '');
  new.invoice_footer := nullif(btrim(new.invoice_footer), '');
  if tg_op = 'UPDATE' then
    new.created_at := old.created_at;
    new.updated_at := clock_timestamp();
  end if;
  return new;
end;
$$;

revoke all on function public.trg_seller_invoice_details_normalise() from public, anon, authenticated;

drop trigger if exists seller_invoice_details_normalise on public.seller_invoice_details;
create trigger seller_invoice_details_normalise
  before insert or update on public.seller_invoice_details
  for each row execute function public.trg_seller_invoice_details_normalise();

alter table public.seller_invoice_details enable row level security;

drop policy if exists "seller_invoice_details_select_own" on public.seller_invoice_details;
create policy "seller_invoice_details_select_own"
  on public.seller_invoice_details for select to authenticated
  using (auth.uid() = user_id);

drop policy if exists "seller_invoice_details_insert_own" on public.seller_invoice_details;
create policy "seller_invoice_details_insert_own"
  on public.seller_invoice_details for insert to authenticated
  with check (auth.uid() = user_id);

drop policy if exists "seller_invoice_details_update_own" on public.seller_invoice_details;
create policy "seller_invoice_details_update_own"
  on public.seller_invoice_details for update to authenticated
  using (auth.uid() = user_id)
  with check (auth.uid() = user_id);

-- Supabase default privileges grant everything to anon/authenticated: reset explicitly.
revoke all on table public.seller_invoice_details from public;
revoke all on table public.seller_invoice_details from anon;
revoke all on table public.seller_invoice_details from authenticated;
grant select, insert, update on table public.seller_invoice_details to authenticated;
grant all on table public.seller_invoice_details to service_role;

commit;
