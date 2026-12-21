-- Rollback for 0063. DESTROYS every invoice, credit note, line, claim and counter
-- (legal/tax records: take a backup first if any real invoice was sent; Dutch law wants
-- them kept ~7 years). Roll back 0064 first.
-- Chat cards of type invoice/credit_note become plain text messages (their text line
-- stays) so the old messages_message_type_check can be restored.
begin;

drop trigger if exists messages_invoice_guard on public.messages;
drop function if exists public.trg_messages_invoice_guard();

update public.messages
set message_type = 'text', invoice_id = null
where message_type in ('invoice', 'credit_note') or invoice_id is not null;

drop index if exists public.messages_invoice_id_idx;
alter table public.messages drop column if exists invoice_id;
alter table public.messages drop constraint if exists messages_message_type_check;
alter table public.messages
  add constraint messages_message_type_check
  check (message_type in ('text', 'job_offer', 'counter_offer'));

drop view if exists public.my_invoice_lines;
drop view if exists public.my_invoices;

drop table if exists public.invoice_hour_report_claims;
drop table if exists public.invoice_lines;
-- credit notes reference their original: break the self links before dropping
alter table if exists public.invoices drop constraint if exists invoices_credits_invoice_id_fkey;
alter table if exists public.invoices drop constraint if exists invoices_credit_note_id_fkey;
drop trigger if exists invoices_guard on public.invoices;
drop table if exists public.invoices;
drop table if exists public.invoice_counters;

alter table public.orders drop column if exists payment_received_via_invoice;

drop function if exists public.trg_invoices_guard();
drop function if exists public.trg_invoice_lines_guard();
drop function if exists public._invoice_recompute(uuid);
drop function if exists public._invoice_vat_rate(text, text, int);

commit;
