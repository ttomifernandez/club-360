-- Bienestar Rural 360 · comisión individual por vendedor (todo en uno)
-- Ejecutar una sola vez en Supabase SQL Editor, después de sellers.sql.
-- Reemplaza a settings-owner-only.sql + seller-commission-percent.sql: no
-- hace falta correr esos dos por separado si corrés este archivo.
--
-- Qué hace:
-- 1) Cierra la lectura de 3 textos de Configuración (whatsapp_number,
--    course_platform_url, seller_commission_percent) para que un usuario
--    logueado que NO sea el propietario no pueda leerlos directo de la
--    base con su propia sesión, aunque el panel no le muestre esa pestaña.
--    whatsapp_number y course_platform_url siguen siendo legibles SIN
--    sesión (los usa la tienda y el sitio externo de cursos con la anon
--    key, para gente no logueada).
-- 2) Agrega una comisión propia por vendedor (antes era un único % para
--    todos). El % de cada vendedor queda oculto para el rol Operador,
--    igual que pasaba con el % global: como RLS no puede ocultar una sola
--    columna, el panel deja de leer la tabla sellers directo y pasa a usar
--    la función sellers_for_staff(), que solo devuelve el % si quien
--    pregunta es el propietario.

-- 1) Textos de Configuración solo para el propietario -----------------

drop policy if exists "Anyone reads site texts" on public.site_texts;
create policy "Anyone reads site texts" on public.site_texts for select
  using (
    key not in ('whatsapp_number', 'course_platform_url', 'seller_commission_percent')
    or (key in ('whatsapp_number', 'course_platform_url') and (auth.uid() is null or public.current_role() = 'owner'))
    or (key = 'seller_commission_percent' and public.current_role() = 'owner')
  );

-- 2) Comisión por vendedor ---------------------------------------------

alter table public.sellers
  add column if not exists commission_percent numeric(5,2) not null default 10
  check (commission_percent >= 0 and commission_percent <= 100);

-- A los vendedores que ya existían les asigna el % global vigente hasta
-- ahora, así ninguno cambia de comisión el día que se corre este script.
update public.sellers s
set commission_percent = coalesce(
  (select value::numeric from public.site_texts where key = 'seller_commission_percent'),
  10
)
where s.commission_percent = 10;

-- El texto global pasa a ser solo el valor sugerido al crear un vendedor
-- nuevo (el panel lo usa como default del campo, no para calcular nada).
update public.site_texts
set label = 'Comisión sugerida por defecto al crear un vendedor nuevo (%)'
where key = 'seller_commission_percent';

-- Nadie lee la tabla sellers directo salvo el propietario (la política
-- "Owner manages sellers" para todas las operaciones ya lo cubre). Operador
-- y Auditor pasan a usar la función de abajo.
drop policy if exists "Staff reads sellers" on public.sellers;

create or replace function public.sellers_for_staff()
returns table(
  id uuid,
  name text,
  code text,
  active boolean,
  user_id uuid,
  created_at timestamptz,
  commission_percent numeric
)
language plpgsql
security definer
set search_path = public
as $$
begin
  if public.current_role() not in ('owner','operator','auditor') then
    raise exception 'No autorizado.';
  end if;
  return query
    select s.id, s.name, s.code, s.active, s.user_id, s.created_at,
      case when public.current_role() = 'owner' then s.commission_percent else null end
    from public.sellers s
    order by s.created_at desc;
end;
$$;

revoke all on function public.sellers_for_staff() from public;
grant execute on function public.sellers_for_staff() to authenticated;

-- Verificación ------------------------------------------------------

select policyname, qual from pg_policies where tablename = 'site_texts';
select id, name, code, commission_percent from public.sellers order by created_at desc;
