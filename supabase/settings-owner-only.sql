-- Bienestar Rural 360 · 3 textos de Configuración solo para el propietario
-- Ejecutar una sola vez en Supabase SQL Editor, después de sellers.sql y
-- course-leads.sql.
--
-- El número de WhatsApp y la URL de la plataforma de cursos tienen que
-- seguir siendo legibles SIN sesión (los usan la tienda y el sitio externo
-- de cursos con la anon key, para gente que no está logueada en nada). Lo
-- que se cierra acá es que un usuario logueado que NO sea owner (operador,
-- vendedor, etc.) los lea directo de la base con su propia sesión, aunque
-- el panel no le muestre la pestaña Configuración.

drop policy if exists "Anyone reads site texts" on public.site_texts;
create policy "Anyone reads site texts" on public.site_texts for select
  using (
    key not in ('whatsapp_number', 'course_platform_url', 'seller_commission_percent')
    or (key in ('whatsapp_number', 'course_platform_url') and (auth.uid() is null or public.current_role() = 'owner'))
    or (key = 'seller_commission_percent' and public.current_role() = 'owner')
  );

-- Nota: en el panel, el rol Operador ve la columna "Comisión" de Vendedores
-- pero como ya no puede leer el valor, esa columna le va a quedar en $0 en
-- vez del monto real — no revela el %, que era el objetivo.

select policyname, qual from pg_policies where tablename = 'site_texts';
