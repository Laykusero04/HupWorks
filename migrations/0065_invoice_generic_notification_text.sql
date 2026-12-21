-- 0065: generic text for invoice notifications and chat cards (T-0210).
-- Why: notifications.title/body are pushed to the phone (lock screen) and chat message
-- text can be echoed by message push. 0064 put the seller/employer name, invoice number
-- and amount in them. Now they carry none of that; the app shows the details after the
-- user opens it, and localises the title from notifications.type.
-- Scope: only the helpers _invoice_notify and _invoice_post_chat are replaced, so the
-- 0064 RPCs (send_invoice, mark_invoice_paid, notify_invoice_paid, cancel_invoice) are
-- untouched. type and reference_id are stored as before (routing).
--   * _invoice_notify: for types invoice, invoice_paid, invoice_paid_notice, credit_note
--     the title/body arguments are ignored and replaced by a generic English text.
--     Any other type (0064's notify_message_insert uses it with 'message') passes through.
--   * _invoice_post_chat: messages.content / conversations.last_message are now the
--     generic "Invoice" / "Credit note" (no number, no amount). Older app builds that
--     show the text as a plain bubble therefore see only that word; new builds render the
--     card from invoice_id.
-- Needs 0064. Idempotent (create or replace). Rollback: rollback/0065_..._down.sql.
begin;

create or replace function public._invoice_notify(
  p_user_id uuid, p_title text, p_body text, p_type text, p_reference_id uuid
) returns void
language plpgsql
set search_path = public, pg_temp
as $$
declare
  v_title text := p_title;
  v_body text := p_body;
begin
  if p_type in ('invoice', 'invoice_paid', 'invoice_paid_notice', 'credit_note') then
    v_title := case p_type
      when 'invoice' then 'New invoice'
      when 'invoice_paid' then 'Invoice marked as paid'
      when 'invoice_paid_notice' then 'Employer says they paid'
      else 'Credit note'
    end;
    v_body := 'Open HupWorks to view it.';
  end if;
  if exists (select 1 from public.profiles p where p.id = p_user_id) then
    perform public.create_notification(p_user_id, v_title, v_body, p_type, p_reference_id);
  end if;
end;
$$;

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
  v_content text := case p_message_type
    when 'credit_note' then 'Credit note'
    else 'Invoice'
  end;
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
  values (v_conv, v_seller, v_content, p_message_type, p_invoice_id);
  perform set_config('hupworks.invoice_message', 'off', true);

  update public.conversations
  set last_message = v_content, last_message_at = now()
  where id = v_conv;
  return true;
end;
$$;

revoke all on function public._invoice_notify(uuid, text, text, text, uuid) from public, anon, authenticated;
revoke all on function public._invoice_post_chat(uuid, text, text) from public, anon, authenticated;

commit;
