# Product

<!-- impeccable:product-schema 1 -->

## Platform

web

## Users

Compradores argentinos, mayormente vinculados al agro o a su estética, que llegan desde un link compartido por WhatsApp, redes o el ecosistema Plataforma Agropecuaria 360, casi siempre desde el celular. Buscan una pieza para uso propio o para regalar. Un segundo público, confirmado por el dueño de la marca, son empresas que cotizan regalos institucionales por volumen.

## Product Purpose

GlowVera es la tienda online de la marca de estilo de vida de Plataforma Agropecuaria 360 (antes "Bienestar Rural 360"). Muestra un catálogo administrable, toma pedidos con pago por Mercado Pago o coordinación por WhatsApp, y permite seguir el pedido. Éxito: que el visitante entienda qué es GlowVera, encuentre una pieza y cierre el pedido o escriba por WhatsApp.

## Positioning

"La esencia del campo, elevada a su máxima expresión": productos de origen argentino con terminación cuidada, dentro de un ecosistema agropecuario real. El nombre une Vera (origen auténtico) y Glow (sofisticación). Lema usado por el cliente en sus piezas: "Lo verdadero, bien hecho."

## Operating Context

- El link se comparte por WhatsApp; la vista previa al compartir es parte del producto.
- El dueño (Ricardo Tortello) y su equipo cargan productos, precios, textos y banners desde `/admin`.
- Los textos de la home y el banner viven en Supabase (`site_texts`, `hero_banners`) y pisan el HTML.

## Capabilities and Constraints

- Sitio estático (HTML, CSS y JS sin framework) en Vercel, con funciones en `/api` y Supabase.
- Carrito, checkout con Mercado Pago, pedido por WhatsApp, seguimiento, panel con roles.
- Las categorías y productos salen de la base; el HTML sólo trae un catálogo local de respaldo.
- Líneas definidas por el cliente: Leather, Campo & Campo Home, Beauty & Hombre, Gourmet & Bienestar.
- Catálogo publicado hoy: mates, termo, cuchillo, bolsos, mochila, billetera, cinto, gorra, miel y gomitas, varios con precio de prueba ($1 o $0).
- Sin decidir (inferido, falta confirmación del cliente): si Beauty y los suplementos tienen registro de ANMAT. Hasta confirmarlo no se publican promesas de salud ni la palabra "suplemento".

## Brand Commitments

- Nombre: GlowVera, con bajada "Premium". Sublíneas se nombran "GlowVera Campo", "GlowVera Leather", etc.
- Logo: tres hojas doradas sobre el nombre en serif, con "PREMIUM" entre dos filetes (`images/glowvera-logo.webp`).
- Las piezas del cliente usan negro y verde oliva profundo, dorado, crema y cuero marrón, con tipografía serif.
- Voz: español rioplatense con voseo, clara, cercana y comercial.

## Evidence on Hand

- Texto de presentación de marca y guiones de difusión escritos por el cliente.
- Fichas redactadas por el cliente para ocho productos base y cuatro combos; no están cargadas en el catálogo y no tienen precio.
- Ocho imágenes de marca enviadas por el cliente. Se tratan como imágenes de ambiente generadas con IA (inferido): no representan un producto en venta y no se usan como foto de producto.
- No hay testimonios, cifras de ventas ni certificaciones. No inventarlos.

## Product Principles

1. Se muestra sólo lo que se puede comprar hoy; lo que viene se rotula como próximo.
2. Toda afirmación sobre origen, materiales o efectos tiene que poder sostenerse ante el cliente (Ley 24.240).
3. El camino a comprar o a escribir por WhatsApp nunca queda a más de un gesto.
4. El celular es el caso principal.

## Accessibility & Inclusion

Contraste AA en texto y controles; el dorado sólo lleva texto sobre fondos oscuros.
