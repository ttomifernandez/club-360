---
name: GlowVera Premium
description: Tienda de la marca de campo GlowVera, presentada como el catálogo de remate de una cabaña.
colors:
  ink: "#14160f"
  ink-2: "#1c2015"
  olive: "#2c3320"
  gold: "#cfa25a"
  gold-soft: "#e6c990"
  gold-deep: "#7a581b"
  paper: "#f3ecdd"
  paper-2: "#e9dfc9"
  card: "#fbf7ee"
  rule: "#cbbd9c"
  rule-dark: "rgba(207, 162, 90, 0.28)"
  text-soft: "#5a5343"
  whatsapp: "#25d366"
typography:
  display:
    fontFamily: "'Marcellus', 'Iowan Old Style', 'Palatino Linotype', Georgia, serif"
    fontSize: "clamp(2.6rem, 6.2vw, 5.4rem)"
    fontWeight: 400
    lineHeight: 1.02
    letterSpacing: "-0.01em"
  headline:
    fontFamily: "'Marcellus', 'Iowan Old Style', 'Palatino Linotype', Georgia, serif"
    fontSize: "clamp(2.1rem, 4.6vw, 3.7rem)"
    fontWeight: 400
    lineHeight: 1.05
    letterSpacing: "-0.01em"
  title:
    fontFamily: "'Marcellus', 'Iowan Old Style', 'Palatino Linotype', Georgia, serif"
    fontSize: "1.6rem"
    fontWeight: 400
    lineHeight: 1.12
    letterSpacing: "-0.01em"
  numeral:
    fontFamily: "'Marcellus', 'Iowan Old Style', 'Palatino Linotype', Georgia, serif"
    fontSize: "clamp(2rem, 3.2vw, 2.75rem)"
    fontWeight: 400
    lineHeight: 1
    fontFeature: "tabular-nums"
  body:
    fontFamily: "'Hanken Grotesk', system-ui, -apple-system, 'Segoe UI', sans-serif"
    fontSize: "17px"
    fontWeight: 400
    lineHeight: 1.65
  label:
    fontFamily: "'Hanken Grotesk', system-ui, -apple-system, 'Segoe UI', sans-serif"
    fontSize: "0.74rem"
    fontWeight: 700
    letterSpacing: "0.18em"
  button-label:
    fontFamily: "'Hanken Grotesk', system-ui, -apple-system, 'Segoe UI', sans-serif"
    fontSize: "0.8rem"
    fontWeight: 700
    letterSpacing: "0.18em"
rounded:
  none: "0"
  sharp: "2px"
spacing:
  gutter: "clamp(1.25rem, 5vw, 5rem)"
  container: "1280px"
  section: "6.5rem"
  section-mobile: "4.5rem"
  band: "5.5rem"
  band-mobile: "4rem"
  column-gap: "5rem"
  cell: "1.5rem"
components:
  navbar:
    backgroundColor: "{colors.ink}"
    textColor: "{colors.paper}"
    padding: "0.55rem clamp(1.25rem, 5vw, 5rem)"
  nav-cta:
    backgroundColor: "transparent"
    textColor: "{colors.paper}"
    rounded: "{rounded.sharp}"
    padding: "0.6rem 1.2rem"
  nav-cta-hover:
    backgroundColor: "{colors.gold}"
    textColor: "{colors.ink}"
  button-on-hero:
    backgroundColor: "{colors.paper}"
    textColor: "{colors.ink}"
    typography: "{typography.button-label}"
    rounded: "{rounded.sharp}"
    padding: "1.05rem 2rem"
  button-on-hero-hover:
    backgroundColor: "{colors.gold-soft}"
  button-on-olive:
    backgroundColor: "{colors.gold}"
    textColor: "{colors.ink}"
    typography: "{typography.button-label}"
    rounded: "{rounded.sharp}"
    padding: "1.05rem 2rem"
  button-on-olive-hover:
    backgroundColor: "{colors.gold-soft}"
  button-on-paper:
    backgroundColor: "{colors.ink}"
    textColor: "{colors.paper}"
    typography: "{typography.button-label}"
    rounded: "{rounded.sharp}"
    padding: "1.05rem 2rem"
  button-on-paper-hover:
    backgroundColor: "{colors.gold-deep}"
  button-piece:
    backgroundColor: "{colors.ink}"
    textColor: "{colors.paper}"
    rounded: "{rounded.sharp}"
    padding: "0.9rem 1.1rem"
  button-piece-hover:
    backgroundColor: "{colors.gold-deep}"
  button-piece-added:
    backgroundColor: "{colors.olive}"
  button-piece-disabled:
    backgroundColor: "transparent"
    textColor: "{colors.text-soft}"
  filter-tab:
    backgroundColor: "transparent"
    textColor: "{colors.text-soft}"
    typography: "{typography.label}"
    rounded: "{rounded.none}"
    padding: "0.95rem 0 0.8rem"
  filter-tab-active:
    textColor: "{colors.ink}"
  line-cell:
    backgroundColor: "{colors.ink}"
    textColor: "{colors.paper}"
    padding: "1.9rem 1.5rem 2rem"
  line-cell-hover:
    backgroundColor: "{colors.ink-2}"
    textColor: "{colors.gold}"
  piece-card:
    backgroundColor: "transparent"
    textColor: "{colors.ink}"
    rounded: "{rounded.none}"
    padding: "1.4rem 1.5rem 1.6rem"
  piece-card-hover:
    backgroundColor: "{colors.card}"
  piece-tag:
    backgroundColor: "{colors.ink}"
    textColor: "{colors.gold-soft}"
    rounded: "{rounded.none}"
  piece-tag-out:
    backgroundColor: "{colors.paper}"
    textColor: "{colors.ink}"
    rounded: "{rounded.none}"
  band-gifts:
    backgroundColor: "{colors.olive}"
    textColor: "{colors.paper}"
    padding: "5.5rem clamp(1.25rem, 5vw, 5rem)"
  band-close:
    backgroundColor: "{colors.paper-2}"
    textColor: "{colors.ink}"
    padding: "5.5rem clamp(1.25rem, 5vw, 5rem)"
  faq-item:
    backgroundColor: "transparent"
    textColor: "{colors.ink}"
    padding: "1.15rem 2.5rem 1.15rem 0"
  footer:
    backgroundColor: "{colors.ink}"
    textColor: "{colors.paper}"
    padding: "5rem clamp(1.25rem, 5vw, 5rem) 2.5rem"
  wa-float:
    backgroundColor: "{colors.whatsapp}"
    textColor: "#ffffff"
    rounded: "{rounded.sharp}"
    size: "60px"
---

# Design System: GlowVera Premium

## Overview

**Creative North Star: "El catálogo de remate de la cabaña"**

GlowVera se presenta como la planilla de un remate de cabaña: cada producto es una pieza numerada en una grilla reglada, sobre campos enteros de tinta negro-oliva o de papel crema. No hay tarjetas flotando ni sombras; lo que ordena la página son los filetes de 1px, las esquinas rectas, los numerales grandes en Marcellus y los rótulos en mayúsculas espaciadas. El dorado es la tinta de la marca y vive sobre los campos oscuros; sobre papel lo reemplaza un dorado profundo que sí alcanza contraste.

La página alterna campos completos: barra, portada e índice de líneas en tinta; catálogo en papel; banda de regalos en oliva; cierre en papel oscuro; marca y preguntas en papel; pie en tinta. La densidad es de catálogo impreso: texto alineado a la izquierda, medidas de línea cortas (46 a 62ch), títulos equilibrados y mucho aire vertical entre tramos.

El único momento autoral de movimiento es el sello de la portada: el logo estampado en dorado sobre cuero, dibujado por un fragment shader propio, con una luz que sigue al puntero. Todo lo demás se queda quieto y responde sólo al tacto. `404.html` y `seguimiento.html` heredan el mismo mundo (tinta, papel, Marcellus, 2px); `admin.html` sólo lleva la marca y no forma parte de este sistema.

**Key Characteristics:**
- Campos enteros de tinta, oliva o papel; nunca tarjetas con sombra sobre un fondo neutro.
- Planilla reglada: filetes de 1px compartidos entre celdas, sin separación entre ellas.
- Piezas numeradas con numeral grande en serif ("N.º 01").
- Dorado como tinta de marca sobre oscuro; dorado profundo sobre papel.
- Marcellus en peso único 400 para todo lo que se lee como título; Hanken Grotesk para el resto.
- Estado como sello estampado ("Agotado" girado, con borde), no como gris.
- Un solo movimiento autoral (el sello de la portada); el resto es tacto.

## Colors

Paleta de talabartería: negro-oliva, crema y un solo metal. Las variables viven en el `:root` de `index.html` con estos mismos nombres (`--ink`, `--paper`, `--gold`, etc.).

### Primary
- **Dorado de sello** (`gold`): la tinta de la marca. Lema destacado de la portada, rótulos y filete del índice de líneas, hover de enlaces sobre tinta, contador del carrito, botón de la banda oliva, anillo de foco y selección de texto. Sólo sobre `ink`, `ink-2` u `olive`.
- **Dorado claro** (`gold-soft`): hover de los botones dorados y de papel sobre oscuro; texto de las etiquetas de pieza sobre tinta.
- **Dorado profundo** (`gold-deep`): el dorado que se usa sobre papel. Rótulo de categoría, "Precio socio", subrayado del filtro activo, marcador de las preguntas, segunda mitad del título del cierre, hover de los botones de tinta, barra de desplazamiento.

### Neutral
- **Tinta negro-oliva** (`ink`): fondo de barra, portada, índice de líneas y pie; color de texto y de los filetes fuertes sobre papel; fondo de los botones sobre papel.
- **Tinta levantada** (`ink-2`): hover de una celda del índice de líneas.
- **Oliva profundo** (`olive`): campo de la banda de regalos empresariales; estado "agregado" del botón de pieza.
- **Papel crema** (`paper`): fondo del catálogo y de marca y preguntas; texto sobre los campos oscuros (puro, o al 0.72 a 0.88 de opacidad para texto secundario).
- **Papel oscuro** (`paper-2`): campo del cierre y fondo de espera de las fotos de pieza.
- **Papel claro** (`card`): hover de una ficha de pieza; superficie de la tarjeta en seguimiento.
- **Filete** (`rule`): líneas de la planilla sobre papel.
- **Filete dorado** (`rule-dark`): líneas sobre los campos oscuros (dorado al 28%).
- **Texto suave** (`text-soft`): cuerpo secundario sobre papel (descripciones, bajadas, precio anterior, epígrafes).

### Tertiary
- **Verde WhatsApp** (`whatsapp`): color ajeno a la marca, reservado al botón flotante y a las acciones que abren WhatsApp. No se usa para nada más.

### Named Rules
**La Regla del Dorado Sobre Oscuro.** `gold` y `gold-soft` sólo llevan texto o rellenan un control sobre `ink`, `ink-2` u `olive`. Sobre `paper`, `paper-2` o `card` el dorado es siempre `gold-deep`.

**La Regla del Papel en la Portada.** En la portada el dorado es del sello y del lema; el botón va en papel. Un botón dorado sólo aparece donde no compite con el sello (la banda oliva).

**La Regla de los Campos Enteros.** Un tramo es de un solo color de borde a borde. Los cambios de tramo se marcan cambiando de campo o con un filete, no con cajas dentro de cajas.

## Typography

**Display Font:** Marcellus (con Iowan Old Style, Palatino Linotype, Georgia, serif)
**Body Font:** Hanken Grotesk (con system-ui, -apple-system, Segoe UI, sans-serif), pesos 400, 500, 600 y 700

**Character:** Una romana de inscripción en un solo peso, que da tono de marca grabada, junto a una grotesca neutra que hace todo el trabajo funcional. La jerarquía sale del tamaño y del espaciado, no del grosor.

### Hierarchy
- **Display** (400, `clamp(2.6rem, 6.2vw, 5.4rem)`, 1.02; en celular `clamp(2.9rem, 12.5vw, 4rem)`): el lema de la portada, en dos partes, la segunda en dorado. `text-wrap: balance`.
- **Headline** (400, `clamp(2.1rem, 4.6vw, 3.7rem)`, 1.05, -0.01em): título de cada tramo (catálogo, regalos, cierre, marca), con ancho máximo de 16 a 18ch.
- **Title** (400, 1.6rem, 1.12): nombre de la pieza y "Preguntas frecuentes". El nombre de línea en el índice usa `clamp(1.25rem, 1.9vw, 1.65rem)`; el lema del pie, `clamp(1.5rem, 3vw, 2.1rem)`.
- **Numeral** (400, `clamp(2rem, 3.2vw, 2.75rem)`, 1, cifras tabulares): número de pieza, precedido por "N.º" en 0.8rem y texto suave. El precio va en Marcellus a 1.75rem, también tabular.
- **Body** (400, 17px, 1.65): bajadas y respuestas, con medida de 46 a 62ch. La bajada de la portada sube a `clamp(1.05rem, 1.5vw, 1.2rem)`. Descripción de pieza a 0.95rem con interlínea 1.6. Las preguntas van en 600.
- **Label** (600 a 700, 0.72 a 0.76rem, 0.18em a 0.22em, mayúsculas): enlaces de la barra, filtros, categoría de pieza, "Próximamente", epígrafes, barra del pie.
- **Button label** (700, 0.8rem, 0.18em, mayúsculas): botones de acción. El botón de pieza baja a 0.72rem con 0.16em.

### Named Rules
**La Regla del Peso Único.** Marcellus sólo existe en 400. Nunca se la pide en negrita ni en cursiva; el énfasis se hace con tamaño o con dorado.

**La Regla de las Mayúsculas Espaciadas.** Todo rótulo en mayúsculas lleva Hanken Grotesk en 600 o 700 con al menos 0.16em de espaciado. Marcellus no se pone en mayúsculas espaciadas fuera del logo.

**La Regla de las Cifras en Columna.** Números de pieza y precios llevan `font-variant-numeric: tabular-nums`.

## Layout

Contenedor de 1280px centrado, con un margen lateral único de `clamp(1.25rem, 5vw, 5rem)` que comparten la barra, la portada y todos los tramos. Texto alineado a la izquierda en toda la página; el único bloque centrado es la cabecera del pie (logo, lema y línea del ecosistema).

Ritmo vertical: 6.5rem arriba y abajo en los tramos de papel (catálogo, marca y preguntas), 5.5rem en las bandas (regalos, cierre), 5rem en el pie. En celular bajan a 4.5rem y 4rem.

Grillas:
- **Índice de líneas:** 4 columnas iguales; 2 desde 1024px; 1 desde 768px. Los filetes se recalculan para que ninguna celda quede sin borde.
- **Planilla de piezas:** 3 columnas; 2 desde 1024px; 1 desde 768px. Sin separación entre celdas en la capa vigente: la grilla lleva el filete izquierdo y cada ficha el derecho y el inferior.
- **Bandas y marca:** dos columnas asimétricas, 6fr / 5fr (regalos, cierre) y 5fr / 6fr (lámina y preguntas), con 5rem entre columnas y alineación al pie. A una columna desde 768px.
- **Portada:** alto `min(80vh, 700px)`; el texto ocupa como mucho `min(640px, 54%)` a la izquierda y el sello queda a la derecha. En celular el sello pasa arriba (52vw de alto) y el texto debajo, a todo el ancho.

La lámina de marca queda fija (`sticky`, a 6rem del borde superior) mientras se recorren las preguntas; en celular deja de serlo.

**La Regla de la Línea que se Desliza.** Los filtros de categoría van en una sola línea con desplazamiento horizontal, barra oculta y un fundido de 3rem en el borde derecho que avisa que sigue. Nunca se apilan en dos renglones.

## Elevation & Depth

Sistema plano. Ninguna superficie de la página lleva sombra, desenfoque de fondo ni borde redondeado para despegarse: la profundidad se da por cambio de campo (tinta, oliva, papel, papel oscuro) y por filetes de 1px. El hover de una celda cambia su fondo un paso (`ink` a `ink-2`, transparente a `card`), sin levantarla.

La única profundidad real está dentro del sello de la portada, donde el shader calcula relieve, grano y reflejo. Un velo de degradado oscurece el borde superior de la portada bajo la barra y funde el inferior con el índice de líneas.

### Named Rules
**La Regla de la Planilla.** Nada flota. Si un elemento necesita separarse, se le pone un filete o se cambia el campo; no se le agrega sombra.

## Shapes

Esquinas rectas. Los controles con relleno (botones, botón de WhatsApp, modales, campos) llevan 2px, lo justo para que el borde no se vea cortado a cuchillo; todo lo que forma parte de la planilla (fichas, filtros, etiquetas, indicadores de la portada) va en 0.

Los filetes son de 1px: `rule` sobre papel, `rule-dark` sobre oscuro, e `ink` para abrir o cerrar un bloque (línea bajo los filtros, tope de la lista de preguntas, marco superior e inferior del cierre). El filtro activo es la excepción de grosor: un subrayado de 3px en `gold-deep`.

El sello de estado es la única forma girada: "Agotado" va en papel con borde de 1px en tinta y rotado 4 grados en sentido antihorario, como un sello de goma sobre la foto.

## Components

### Barra
Banda fija de tinta a todo el ancho con filete dorado inferior, sin efecto de vidrio ni cambio al desplazar. Logo completo a 52px de alto. Enlaces en rótulo (0.76rem, 600, 0.18em, mayúsculas) en papel, que pasan a dorado al hover. El enlace de contacto es un botón de contorno (1px papel al 50%, 0.6rem 1.2rem) que al hover se llena de dorado con texto en tinta. Carrito y menú en papel; contador en dorado con cifra en tinta. En celular el menú se despliega como una lista en tinta, con los enlaces en Marcellus a 1.5rem separados por filetes dorados.

### Portada (el sello)
Campo de tinta a sangre con un `<canvas>` que ocupa toda la portada, detrás del texto y sin capturar eventos. Un fragment shader WebGL propio (un rectángulo, sin librerías) dibuja cuero procedural y estampa el logo en dorado a partir de `images/glowvera-sello.webp`, un mapa de tres canales: R es la máscara del foil, G la altura para el relieve y el bisel, B el halo que da la sombra del hundido. La proporción del mapa es 1024 x 434.

- **Luz:** sigue al puntero con un resorte apenas subamortiguado (rigidez 46, amortiguación 12.5). Tras 2.6 s sin movimiento vuelve a rondar el sello en una órbita lenta.
- **Entrada:** el lienzo aparece con un fundido de 0.9 s y la luz se enciende en 1.7 s con salida cúbica.
- **Legibilidad:** en escritorio el cuero se apaga detrás del texto; en celular el sello va arriba y el texto abajo.
- **Costo:** resolución limitada a 2x y a unos 1.7 millones de píxeles; se pausa fuera de pantalla y con la pestaña oculta.
- **Sin movimiento:** con `prefers-reduced-motion` se dibuja un solo cuadro fijo, ya encendido, y no se escucha el puntero.
- **Sin WebGL:** queda el logo fijo como fondo de la portada, en el mismo lugar. Si se pierde el contexto, vuelve ese logo.

Sobre el sello: lema en Display con la segunda parte en dorado, bajada en papel al 88% (máximo 50ch) y un botón en papel.

### Botones
- **Forma:** esquina de 2px, sin sombra, rótulo en mayúsculas espaciadas (0.8rem, 700, 0.18em), ícono a la derecha, relleno 1.05rem 2rem.
- **Sobre la portada:** papel con texto en tinta; hover a dorado claro.
- **Sobre oliva:** dorado con texto en tinta; hover a dorado claro.
- **Sobre papel:** tinta con texto en papel; hover a dorado profundo.
- **De pieza ("Agregar"):** tinta con texto en papel, más chico (0.72rem, 0.9rem 1.1rem); hover a dorado profundo; "agregado" en oliva; deshabilitado transparente, con texto suave y borde de filete.
- **Tacto:** al presionar, `transform: scale(0.97)` en 0.16 s con `cubic-bezier(0.23, 1, 0.32, 1)`; los cambios de color duran 0.2 s. Ningún botón se levanta ni proyecta sombra al hover.
- **Foco:** contorno de 2px en dorado con 3px de separación.

### Índice de líneas
Banda de tinta pegada a la portada, con filete dorado arriba y abajo y una celda por línea separada por filetes verticales. Cada celda trae el nombre en Marcellus y una línea de contenido en papel al 72% (0.9rem). Las celdas son enlaces al catálogo: al hover el fondo pasa a `ink-2` y el nombre a dorado. Una línea que todavía no se vende no es enlace: nombre atenuado al 55% y "Próximamente" en rótulo dorado.

### Filtros deslizables
Pestañas de texto sobre una línea de tinta de 1px. Cada una es un rótulo (0.74rem, 700, 0.18em) en texto suave con un subrayado de 3px transparente; hover en tinta con subrayado de filete; activa en tinta con subrayado en dorado profundo. Sin fondo, sin píldora. 2rem entre pestañas (1.5rem en celular). Ver La Regla de la Línea que se Desliza.

### Ficha de pieza
Celda de la planilla: fondo transparente, filete a la derecha y abajo, sin radio ni sombra. Al hover sólo cambia el fondo a papel claro.

- **Foto:** proporción 4:3, a sangre en la celda, sobre papel oscuro mientras carga.
- **Renglón de datos:** numeral grande a la izquierda ("N.º" chico más dos cifras) y categoría a la derecha en rótulo dorado profundo, alineados por la línea de base.
- **Nombre:** Marcellus a 1.6rem. **Descripción:** texto suave.
- **Pie de ficha:** separado por un filete; precio en Marcellus a 1.75rem con cifras tabulares, precio anterior en texto suave, y el botón de pieza a la derecha, alineados abajo.
- **Etiquetas sobre la foto:** rectángulo de tinta con texto en dorado claro, mayúsculas a 0.16em, esquina recta.
- **Agotado:** el sello estampado descrito en Shapes, más el botón deshabilitado.
- **Vacío:** si una categoría no tiene piezas, una línea de texto suave alineada a la izquierda invita a escribir.

### Banda de regalos
Campo oliva a todo el ancho, en dos columnas alineadas al pie: título en Headline a la izquierda; a la derecha un párrafo en papel al 86% (máximo 46ch) y el botón dorado.

### Cierre
Campo de papel oscuro con un bloque enmarcado sólo arriba y abajo por filetes de tinta (3.5rem de aire interior). Título en Headline ocupando la columna izquierda, con la segunda parte en dorado profundo; a la derecha el párrafo en texto suave y un botón de tinta.

### Marca y preguntas
Dos columnas sobre papel. A la izquierda una lámina (imagen de ambiente) con su epígrafe en rótulo (0.7rem, 600, 0.2em, texto suave). A la derecha el título, el texto de marca y la lista de preguntas: abre con un filete de tinta, cada pregunta se separa con un filete, sin caja ni fondo. La pregunta va en 600 con el marcador de abrir y cerrar a la derecha en dorado profundo; la respuesta en texto suave, máximo 62ch.

### Pie
Campo de tinta con filete dorado superior. Cabecera centrada: logo a 210px, lema en Marcellus y la línea del ecosistema en rótulo dorado (0.72rem, 600, 0.22em). Debajo, tras un filete dorado, la barra legal en rótulo (0.72rem, 0.18em) en papel al 72%, con enlaces que pasan a dorado al hover.

### Botón de WhatsApp
Cuadrado fijo abajo a la derecha (60px a 30px del borde; 52px a 16px en celular), en verde WhatsApp con el ícono en blanco y esquina de 2px. No late ni se mueve al hover; comparte el tacto de los botones (`scale(0.97)`). Es el único elemento de la página con un color fuera de la paleta.

### Páginas hermanas
- **404:** campo de tinta centrado, logo, título en Marcellus, texto en papel al 82% y dos acciones: botón dorado con texto en tinta y botón de contorno dorado. Mismos rótulos (0.8rem, 700, 0.16em) y 2px.
- **Seguimiento:** papel de fondo, una tarjeta en papel claro con borde de filete y 2px, títulos y total en Marcellus, pasos marcados con casillas cuadradas que se llenan en dorado profundo.

## Do's and Don'ts

### Do:
- **Do** componer cada tramo nuevo como un campo entero de `ink`, `olive`, `paper` o `paper-2`, con el margen lateral `clamp(1.25rem, 5vw, 5rem)` y el contenedor de 1280px.
- **Do** separar con filetes de 1px (`rule` sobre papel, `rule-dark` sobre oscuro, `ink` para abrir o cerrar un bloque) y compartirlos entre celdas vecinas.
- **Do** usar `gold-deep` cada vez que haga falta un acento sobre papel; `gold` y `gold-soft` sólo sobre oscuro.
- **Do** numerar las piezas con el numeral grande en Marcellus y cifras tabulares, y mostrar el precio en la misma familia.
- **Do** mantener Marcellus en 400 y dejar los rótulos en Hanken Grotesk en mayúsculas con 0.16em o más.
- **Do** dar a todo control presionable `transform: scale(0.97)` al `:active`, con `cubic-bezier(0.23, 1, 0.32, 1)` en 0.16 s, y cambios de color de 0.2 s.
- **Do** mostrar el estado como sello ("Agotado" con borde y girado) o como rótulo ("Próximamente"), y dejar sin enlace lo que todavía no se vende.
- **Do** rotular "Imagen ilustrativa" toda imagen de ambiente, en el epígrafe, y reservar la foto de la ficha para el producto real.
- **Do** respetar `prefers-reduced-motion`: el sello queda en un cuadro fijo y las transiciones se anulan.
- **Do** mantener el botón de WhatsApp y el camino al catálogo a un gesto de distancia en cualquier tramo.

### Don't:
- **Don't** poner texto ni rellenos en `gold` o `gold-soft` sobre `paper`, `paper-2` o `card`.
- **Don't** agregar sombras, vidrio esmerilado ni radios mayores a 2px a fichas, bandas o botones; la planilla es plana.
- **Don't** separar las fichas con espacio entre ellas ni envolverlas en tarjetas: la grilla es una sola planilla reglada.
- **Don't** apilar los filtros en varios renglones ni convertirlos en píldoras.
- **Don't** sumar un segundo movimiento autoral: sin apariciones al desplazar, sin pulsos, sin botones que se levantan al hover. El sello de la portada es el único.
- **Don't** pedir Marcellus en negrita, cursiva o mayúsculas espaciadas.
- **Don't** usar el verde de WhatsApp fuera de las acciones que abren WhatsApp.
- **Don't** publicar promesas de salud ni la palabra "suplemento", ni inventar testimonios, cifras o certificaciones; toda afirmación de origen o material tiene que poder sostenerse (Ley 24.240).
- **Don't** usar una imagen de ambiente como foto de un producto en venta.
