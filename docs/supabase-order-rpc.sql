-- Step 4: 注文作成 + 在庫減算を1トランザクションで行うRPC
-- Supabase SQL Editorで実行してください。

create or replace function public.create_order(payload jsonb)
returns jsonb
language plpgsql
security definer
set search_path = public
as $fn$
declare
  v_order_number text;
  v_customer_name text;
  v_email text;
  v_phone text;
  v_address text;
  v_note text;
  v_items jsonb;
  v_item jsonb;
  v_product_id bigint;
  v_qty integer;
  v_product record;
  v_total_ex integer := 0;
  v_total_incl integer := 0;
  v_items_snapshot jsonb := '[]'::jsonb;
  v_line_ex integer;
  v_line_incl integer;
begin
  v_order_number := nullif(trim(payload->>'order_number'), '');
  if v_order_number is null then
    v_order_number := 'FL-' || floor(extract(epoch from now()) * 1000)::text;
  end if;

  v_customer_name := nullif(trim(payload->>'customer_name'), '');
  v_email := nullif(trim(payload->>'email'), '');
  v_phone := nullif(trim(payload->>'phone'), '');
  v_address := nullif(trim(payload->>'address'), '');
  v_note := nullif(trim(payload->>'note'), '');
  v_items := payload->'items';

  if v_customer_name is null or v_email is null or v_address is null then
    raise exception 'INVALID_ORDER: required fields missing';
  end if;
  if v_items is null or jsonb_typeof(v_items) <> 'array' or jsonb_array_length(v_items) = 0 then
    raise exception 'INVALID_ORDER: items required';
  end if;

  for v_item in select * from jsonb_array_elements(v_items)
  loop
    v_product_id := (v_item->>'id')::bigint;
    v_qty := coalesce((v_item->>'qty')::integer, 0);
    if v_product_id is null or v_qty <= 0 then
      raise exception 'INVALID_ORDER: invalid item';
    end if;

    select id, title, price_ex_tax, price_incl_tax, stock, is_published
      into v_product
      from public.products
     where id = v_product_id
     for update;

    if not found or v_product.is_published is not true then
      raise exception 'PRODUCT_NOT_FOUND: %', v_product_id;
    end if;

    if v_product.stock is not null and v_product.stock < v_qty then
      raise exception 'STOCK_SHORTAGE: %', v_product.title;
    end if;

    v_line_ex := v_product.price_ex_tax * v_qty;
    v_line_incl := v_product.price_incl_tax * v_qty;
    v_total_ex := v_total_ex + v_line_ex;
    v_total_incl := v_total_incl + v_line_incl;

    v_items_snapshot := v_items_snapshot || jsonb_build_array(jsonb_build_object(
      'id', v_product.id,
      'title', v_product.title,
      'qty', v_qty,
      'price_ex_tax', v_product.price_ex_tax,
      'price_incl_tax', v_product.price_incl_tax,
      'subtotal_ex_tax', v_line_ex,
      'subtotal_incl_tax', v_line_incl
    ));

    if v_product.stock is not null then
      update public.products
         set stock = stock - v_qty,
             updated_at = now()
       where id = v_product_id;
    end if;
  end loop;

  if v_total_incl <= 0 then
    raise exception 'INVALID_ORDER: total must be positive';
  end if;

  insert into public.orders (
    order_number, customer_name, email, phone, address, note,
    items, total_ex_tax, total_incl_tax, status
  ) values (
    v_order_number, v_customer_name, v_email, v_phone, v_address, v_note,
    v_items_snapshot, v_total_ex, v_total_incl, 'pending_payment'
  );

  return jsonb_build_object(
    'ok', true,
    'order_number', v_order_number,
    'total_ex_tax', v_total_ex,
    'total_incl_tax', v_total_incl
  );
end;
$fn$;

-- サーバー(service_role)からのみ実行想定。publicには実行権を与えない。
revoke all on function public.create_order(jsonb) from public;
revoke all on function public.create_order(jsonb) from anon;
revoke all on function public.create_order(jsonb) from authenticated;
grant execute on function public.create_order(jsonb) to service_role;
