-- Rollback for 0064. Drops the invoice RPCs and helpers, restores set_order_payment_received() to 0037, notify_message_insert()
-- to its 0024 definition and delete_own_account() to its 0060 definition.
-- Existing invoices/lines are NOT touched (roll back 0063 for that).
begin;

create or replace function public.notify_message_insert()
returns trigger
language plpgsql
security definer
set search_path = public
as $$
declare
  v_client_id uuid;
  v_seller_id uuid;
  v_recipient uuid;
  v_sender_name text;
  v_context text;
  v_order_id uuid;
  v_job_title text;
  v_body text;
  v_preview text;
begin
  select c.client_id, c.seller_id
    into v_client_id, v_seller_id
    from public.conversations c
    where c.id = new.conversation_id;

  if not found then
    return new;
  end if;

  if new.sender_id = v_client_id then
    v_recipient := v_seller_id;
  elsif new.sender_id = v_seller_id then
    v_recipient := v_client_id;
  else
    return new;
  end if;

  if v_recipient is null or v_recipient = new.sender_id then
    return new;
  end if;

  select p.name into v_sender_name
    from public.profiles p
    where p.id = new.sender_id;

  select o.id,
         coalesce(jp.title, s.title)
    into v_order_id, v_job_title
    from public.orders o
    left join public.job_offers jo on jo.id = o.job_offer_id
    left join public.job_posts jp on jp.id = jo.job_post_id
    left join public.services s on s.id = o.service_id
    where o.client_id = v_client_id
      and o.seller_id = v_seller_id
      and lower(coalesce(o.status, '')) not in ('completed', 'cancelled')
    order by o.created_at desc
    limit 1;

  if v_job_title is not null and trim(v_job_title) <> '' then
    v_context := trim(v_job_title);
  elsif v_order_id is not null then
    v_context := 'Order #' || upper(substring(v_order_id::text, 1, 8));
  end if;

  v_preview := left(trim(coalesce(new.content, '')), 120);
  if v_preview = '' and new.attachment_url is not null then
    v_preview := 'Sent an attachment';
  end if;

  if v_context is not null then
    v_body := 'You have a new message about "' || v_context || '".';
    if v_preview <> '' then
      v_body := v_body || ' "' || v_preview || '"';
    end if;
  elsif v_preview <> '' then
    v_body := v_preview;
  else
    v_body := 'You have a new message.';
  end if;

  perform public.create_notification(
    v_recipient,
    coalesce(nullif(trim(v_sender_name), ''), 'New message'),
    v_body,
    'message',
    new.conversation_id
  );

  return new;
end;
$$;

create or replace function public.delete_own_account()
returns void
language plpgsql
security definer
set search_path = public, pg_temp
as $$
declare
  uid uuid := auth.uid();
begin
  if uid is null then
    raise exception 'Not authenticated';
  end if;

  perform public.prepare_account_deletion(uid);

  delete from public.user_private_details where user_id = uid;

  -- Cascades most marketplace rows (seller_profiles, chat, jobs, etc.).
  delete from public.profiles where id = uid;

  -- Remove Auth identity (also cascades verification tables -> auth.users).
  delete from auth.users where id = uid;
end;
$$;

revoke all on function public.delete_own_account() from public;
grant execute on function public.delete_own_account() to authenticated;
grant execute on function public.delete_own_account() to service_role;

-- set_order_payment_received back to its 0037 definition (no invoice guard)
create or replace function public.set_order_payment_received(
  p_order_id uuid,
  p_received boolean
)
returns void
language plpgsql
security definer
set search_path = public
as $$
declare
  v_order public.orders%rowtype;
begin
  if auth.uid() is null then
    raise exception 'Not authenticated';
  end if;

  select * into v_order from public.orders where id = p_order_id for update;
  if not found then
    raise exception 'Order not found';
  end if;

  if auth.uid() is distinct from v_order.client_id
     and auth.uid() is distinct from v_order.seller_id then
    raise exception 'Only the client or seller can update payment status';
  end if;

  if lower(coalesce(v_order.status, '')) <> 'completed' then
    raise exception 'Payment can only be marked on completed orders';
  end if;

  if p_received then
    update public.orders
    set payment_received_at = coalesce(payment_received_at, now()),
        payment_received_by = coalesce(payment_received_by, auth.uid())
    where id = p_order_id;
  else
    update public.orders
    set payment_received_at = null,
        payment_received_by = null
    where id = p_order_id;
  end if;
end;
$$;

grant execute on function public.set_order_payment_received(uuid, boolean)
  to authenticated;

drop function if exists public._invoice_minutes_text(numeric);
drop function if exists public.list_invoiceable_hour_reports(uuid);
drop function if exists public.create_invoice_draft(uuid, uuid[]);
drop function if exists public.save_invoice_draft(uuid, jsonb, jsonb);
drop function if exists public.delete_invoice_draft(uuid);
drop function if exists public.send_invoice(uuid);
drop function if exists public.mark_invoice_paid(uuid, date);
drop function if exists public.mark_invoice_unpaid(uuid);
drop function if exists public.notify_invoice_paid(uuid);
drop function if exists public.cancel_invoice(uuid, text);
drop function if exists public._invoice_sync_order_paid(uuid);
drop function if exists public._invoice_post_chat(uuid, text, text);
drop function if exists public._invoice_assert_seller(uuid, text[], text);
drop function if exists public._invoice_next_number(uuid, int);
drop function if exists public._invoice_notify(uuid, text, text, text, uuid);
drop function if exists public._invoice_money_text(bigint);
drop function if exists public._invoice_today();

commit;
