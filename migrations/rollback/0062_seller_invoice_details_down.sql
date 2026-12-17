-- Rollback for 0062. DESTROYS all rows in seller_invoice_details (names, addresses,
-- KvK, BTW id, IBAN). Take a backup first if any real data was collected.
-- Roll back 0064 and 0063 first (they depend on _iban_valid / this table).
begin;
drop table if exists public.seller_invoice_details;
drop function if exists public.trg_seller_invoice_details_normalise();
drop function if exists public._iban_valid(text);
commit;
