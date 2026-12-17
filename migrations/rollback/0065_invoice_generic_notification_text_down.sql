-- Rollback for 0065: restores the 0064 definitions of _invoice_notify and _invoice_post_chat.
-- Existing notifications/messages keep their generic text.
begin;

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

revoke all on function public._invoice_notify(uuid, text, text, text, uuid) from public, anon, authenticated;
revoke all on function public._invoice_post_chat(uuid, text, text) from public, anon, authenticated;

commit;
