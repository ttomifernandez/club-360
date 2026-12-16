-- GlowVera · cambio de marca en los textos guardados en la base
-- Pegar en Supabase → SQL Editor y ejecutar una sola vez.

begin;

-- Sección "Nosotros"
update public.site_texts
   set value = 'GlowVera: la esencia del campo, elevada a su máxima expresión'
 where key = 'about_title';

update public.site_texts
   set value = 'Nacida dentro del ecosistema de Plataforma Agropecuaria 360, GlowVera transforma lo mejor de nuestra tierra en productos de estilo de vida, bienestar y diseño artesanal. Unimos la nobleza de las materias primas argentinas con terminaciones de excelencia para acompañarte todos los días, en el campo o en la ciudad. Calidad con origen, pensada para durar.'
 where key = 'about_text';

-- Resto de los textos que nombran la marca anterior
update public.site_texts
   set value = replace(replace(replace(value,
                 'BIENESTAR RURAL 360', 'GLOWVERA'),
                 'Bienestar Rural 360', 'GlowVera'),
                 'Bienestar Rural', 'GlowVera')
 where value ilike '%bienestar rural%';

-- Banner del inicio
-- La portada ya muestra el logo en grande: el título pasa a ser el lema.
update public.hero_banners
   set title = 'Lo verdadero,', title_alt = 'bien hecho.', kicker = null,
       cta_label = 'Ver el catálogo', updated_at = now()
 where title = 'BIENESTAR RURAL 360';

-- Control: no debería devolver filas
select key, value from public.site_texts where value ilike '%bienestar rural%';

commit;
