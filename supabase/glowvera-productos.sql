-- GlowVera · corrección de signos en productos y carga de borradores
-- Pegar en Supabase → SQL Editor y ejecutar una sola vez.
-- Si alguna sentencia falla, no se aplica nada (va todo en una transacción).

begin;

-- 1) Signos y tipeos mal guardados ------------------------------------------

-- "Edici√≥n Limitada" → "Edición Limitada" (y cualquier otro acento roto igual)
update public.products
   set metadata = replace(replace(replace(replace(replace(replace(replace(
                    metadata::text,
                    '√°', 'á'), '√©', 'é'), '√≠', 'í'), '√≥', 'ó'),
                    '√∫', 'ú'), '√±', 'ñ'), '√ë', 'Ñ')::jsonb
 where metadata::text like '%√%';

update public.products set description = replace(description, 'premiun', 'premium')
 where description like '%premiun%';

update public.products set description = 'Miel pura de abejas.'
 where description = 'Excekente. Miel';

update public.products set name = 'Cinturón' where name = 'Cinturon';
update public.products set name = 'Bombilla y yerba', description = 'Bombilla y yerba.'
 where name = 'bombilla y yerba';
update public.products set name = 'Miel pura de abejas' where name = 'MIEL PURA DE ABEJAS';

-- 2) Borradores con las fichas de Ricardo -----------------------------------
-- Entran SIN publicar (active = false), sin precio y sin stock.
-- Para publicarlos: cargar foto real, precio y stock desde el panel.
-- Se quitaron las frases que no se pueden demostrar ("100 % argentino",
-- "para toda la vida", "origen trazable", "cosecha temprana").

insert into public.products (category_id, name, slug, description, image_url, price, stock, active, metadata)
values
  ('00000000-0000-4000-8000-000000000002',
   'Set Parrillero GlowVera',
   'set-parrillero-glowvera',
   'Cuchillo artesanal de acero inoxidable con cabo trabajado a mano, tabla de madera dura con canaleta antiderrame y estuche enrollable de cuero con detalles en bronce.',
   'images/glowvera-mark.webp', 0, 0, false,
   '{"tag": "GlowVera Campo", "videos": [], "discount": ""}'),

  ('00000000-0000-4000-8000-000000000002',
   'Combo Parrillero y Campo GlowVera',
   'combo-parrillero-y-campo-glowvera',
   'Delantal parrillero de lona pesada con tiras y detalles en cuero, cuchillo artesanal de acero inoxidable con vaina y tabla de madera dura con canaleta antiderrame. Se entrega en caja de presentación.',
   'images/glowvera-mark.webp', 0, 0, false,
   '{"tag": "Combo", "videos": [], "discount": ""}'),

  ('00000000-0000-4000-8000-000000000003',
   'Bolso de Viaje GlowVera Leather',
   'bolso-de-viaje-glowvera-leather',
   'Bolso de cuero vacuno con interior forrado, herrajes metálicos reforzados, manijas y correa desmontable regulable. Medidas: 50 × 28 × 24 cm.',
   'images/glowvera-mark.webp', 0, 0, false,
   '{"tag": "GlowVera Leather", "videos": [], "discount": ""}'),

  ((select id from public.categories where slug = 'alimentos-saludables'),
   'Box Gourmet GlowVera',
   'box-gourmet-glowvera',
   'Aceite de oliva virgen extra en botella de vidrio oscuro (500 ml) y miel multifloral (500 g). Guardar en lugar fresco y seco, lejos del calor.',
   'images/glowvera-mark.webp', 0, 0, false,
   '{"tag": "GlowVera Gourmet", "videos": [], "discount": ""}')
on conflict do nothing;

-- Control: productos con signos raros (no debería devolver filas)
select name, metadata from public.products where metadata::text like '%√%';

commit;
