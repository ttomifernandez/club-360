-- Bienestar Rural 360 · el rol "Vendedor" pasa a ver solo DOS cosas
-- Ejecutar una sola vez en Supabase SQL Editor, después de
-- seller-role-2-permissions.sql (y seller-commission-full.sql si ya se corrió).
--
-- Hasta ahora el vendedor veía TODO igual que un operador (pedidos de
-- todos, productos, categorías, clientes, cupones) salvo Vendedores,
-- Usuarios y Configuración. A partir de ahora el vendedor solo debe ver:
--   1) Sus propias ventas (pedidos que entraron por SU link) — puede
--      cambiarles el estado, pero no los de otro vendedor.
--   2) Interesados en cursos (sin cambios, ya era de solo lectura).
-- Todo lo demás (productos, categorías, clientes, cupones, subir fotos)
-- se le retira a nivel base, aunque admin.html ya lo tenía oculto en el
-- menú: esta es la barrera real, la visual es solo cosmética.

-- ---------- PEDIDOS: solo los propios ----------
-- Ojo: desde seller-commission-full.sql la tabla public.sellers ya no
-- tiene policy de lectura para nadie salvo el owner (se lee a través de
-- sellers_for_staff()). Una policy de orders/order_items normal SÍ pasa
-- por RLS al consultar sellers, así que un "select id from sellers where
-- user_id = auth.uid()" adentro de esa policy devolvería 0 filas para un
-- vendedor y lo dejaría sin ver ningún pedido. Por eso esta función
-- security definer (mismo patrón que sellers_for_staff/is_superadmin).
create or replace function public.my_seller_id() returns uuid
language sql stable security definer set search_path = public
as $$
  select id from public.sellers where user_id = auth.uid() limit 1
$$;
revoke all on function public.my_seller_id() from public;
grant execute on function public.my_seller_id() to authenticated;

drop policy if exists "Staff reads orders" on public.orders;
create policy "Staff reads orders" on public.orders for select
  using (
    public.current_role() in ('owner','operator','support','auditor')
    or (public.current_role() = 'seller' and seller_id = public.my_seller_id())
  );

drop policy if exists "Staff reads order items" on public.order_items;
create policy "Staff reads order items" on public.order_items for select
  using (
    public.current_role() in ('owner','operator','support','auditor')
    or (
      public.current_role() = 'seller'
      and exists (
        select 1 from public.orders o
        where o.id = order_items.order_id and o.seller_id = public.my_seller_id()
      )
    )
  );

-- set_order_status corre security definer (no pasa por RLS), así que hasta
-- ahora un vendedor podía cambiar el estado de CUALQUIER pedido con solo
-- conocer su id. Se agrega el chequeo de dueño para el rol seller.
create or replace function public.set_order_status(
  p_order_id uuid,
  p_status public.order_status
)
returns public.order_status
language plpgsql
security definer
set search_path = public
as $$
declare
  v_order public.orders%rowtype;
  v_item record;
begin
  if not (
    coalesce(public.current_role()::text, '') in ('owner', 'operator', 'seller')
    or coalesce(auth.role(), '') = 'service_role'
  ) then
    raise exception 'No tenés permisos para actualizar pedidos.';
  end if;

  select * into v_order from public.orders where id = p_order_id for update;
  if not found then raise exception 'El pedido no existe.'; end if;

  if coalesce(public.current_role()::text, '') = 'seller' and not exists (
    select 1 from public.sellers s where s.id = v_order.seller_id and s.user_id = auth.uid()
  ) then
    raise exception 'No podés modificar pedidos que no entraron por tu link.';
  end if;

  if v_order.status = p_status then return v_order.status; end if;

  if p_status = 'cancelled' and not v_order.stock_returned then
    for v_item in
      select product_id, quantity from public.order_items
      where order_id = p_order_id and product_id is not null
    loop
      update public.products
        set stock = stock + v_item.quantity, updated_at = now()
        where id = v_item.product_id;
    end loop;
    update public.orders set stock_returned = true where id = p_order_id;

  elsif p_status <> 'cancelled' and v_order.stock_returned then
    for v_item in
      select oi.product_id, oi.quantity, oi.product_name
      from public.order_items oi
      where oi.order_id = p_order_id and oi.product_id is not null
    loop
      perform 1 from public.products
        where id = v_item.product_id and stock >= v_item.quantity for update;
      if not found then
        raise exception 'No hay stock suficiente de % para reactivar el pedido.', v_item.product_name;
      end if;
      update public.products
        set stock = stock - v_item.quantity, updated_at = now()
        where id = v_item.product_id;
    end loop;
    update public.orders set stock_returned = false where id = p_order_id;
  end if;

  update public.orders set status = p_status, updated_at = now() where id = p_order_id;
  return p_status;
end;
$$;

revoke all on function public.set_order_status(uuid, public.order_status) from public, anon;
grant execute on function public.set_order_status(uuid, public.order_status) to authenticated, service_role;

-- ---------- LO DEMÁS: se retira, el vendedor ya no lo necesita ----------

-- Clientes: vuelve a ser owner/operator/support/auditor (sin seller).
drop policy if exists "Staff reads customers" on public.customers;
create policy "Staff reads customers" on public.customers for select
  using (public.current_role() in ('owner', 'operator', 'support', 'auditor'));

drop policy if exists "Owner and operator update customers" on public.customers;
create policy "Owner and operator update customers" on public.customers for update
  using (public.current_role() in ('owner', 'operator'))
  with check (public.current_role() in ('owner', 'operator'));

-- Cupones: vuelve a ser solo lectura para owner/operator/support/auditor.
drop policy if exists "Staff reads coupons" on public.coupons;
create policy "Staff reads coupons" on public.coupons for select
  using (public.current_role() in ('owner', 'operator', 'support', 'auditor'));

-- Productos / categorías: se le retira alta y edición (la lectura queda
-- igual, es la misma info pública que ve cualquiera en la tienda).
drop policy if exists "Catalog and operator create products" on public.products;
create policy "Catalog and operator create products" on public.products for insert
  with check (public.current_role() in ('catalog', 'operator'));

drop policy if exists "Catalog and operator update products" on public.products;
create policy "Catalog and operator update products" on public.products for update
  using (public.current_role() in ('catalog', 'operator'))
  with check (public.current_role() in ('catalog', 'operator'));

drop policy if exists "Catalog and operator create categories" on public.categories;
create policy "Catalog and operator create categories" on public.categories for insert
  with check (public.current_role() in ('catalog', 'operator'));

drop policy if exists "Catalog and operator update categories" on public.categories;
create policy "Catalog and operator update categories" on public.categories for update
  using (public.current_role() in ('catalog', 'operator'))
  with check (public.current_role() in ('catalog', 'operator'));

do $$
begin
  drop policy if exists "Catalog uploads product media" on storage.objects;
  create policy "Catalog uploads product media"
    on storage.objects for insert to authenticated
    with check (bucket_id = 'product-media' and public.current_role() in ('owner','catalog','operator'));

  drop policy if exists "Catalog updates product media" on storage.objects;
  create policy "Catalog updates product media"
    on storage.objects for update to authenticated
    using (bucket_id = 'product-media' and public.current_role() in ('owner','catalog','operator'))
    with check (bucket_id = 'product-media' and public.current_role() in ('owner','catalog','operator'));
exception when insufficient_privilege then
  raise notice 'Sin permisos sobre storage.objects: ajustá las policies del bucket desde Storage → Policies.';
end $$;

-- Interesados en cursos (course_leads): sin cambios, el vendedor sigue
-- viéndolos de solo lectura (política ya existente en
-- seller-role-2-permissions.sql).

-- Verificación ------------------------------------------------------
select tablename, policyname, cmd
from pg_policies
where schemaname in ('public','storage')
  and tablename in ('orders','order_items','products','categories','customers','coupons','course_leads','objects')
order by tablename, policyname;
