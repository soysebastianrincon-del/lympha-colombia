# Contrato de diseño — Lympha

Referencia que eligió el cliente: plantilla de clínica de fisioterapia (Pinterest, raddito.agency): hero de foto a sangre dentro de un contenedor redondeado, navegación en "píldora" blanca flotante, titulares sans con una frase en itálica serif, mucho blanco, botones redondos con flecha. Se adapta a los colores del logo de Lympha (no al teal de la plantilla).

Modo: **Persuade** (la visitante decide pedir su valoración). Tono: médico, sereno, preciso. Nada de brillos, emojis ni "spa".

## Color (tokens en `:root`)
| Token | Hex | Uso |
|---|---|---|
| `--navy` | #2F5878 | Color del logotipo. Titulares, botones primarios, enlaces |
| `--navy-ink` | #1B3349 | Texto principal, fondos oscuros (secciones de contraste, footer) |
| `--sage` | #7F9A63 | Color del símbolo. Acentos finos: líneas, íconos, la itálica sobre fondo oscuro |
| `--sage-deep` | #5E7747 | Sage con contraste suficiente para texto pequeño sobre claro |
| `--paper` | #F7F8F5 | Fondo general (blanco con un toque verde) |
| `--mist` | #EAF0EE | Superficie alterna, bloques suaves |
| `--line` | #D9E0DC | Bordes y divisores de 1px |
| `--muted` | #56677A | Texto secundario (≥4.5:1 sobre paper) |

Regla: el verde nunca es fondo de botón; el azul es la única acción.

## Tipografía
- Titulares y texto: **Figtree** (400/500/600). Tracking de titulares −0.02em.
- Acento: **Newsreader** itálica 400, solo para 1–4 palabras dentro de un titular (como "Body Balance" en la plantilla).
- Escala (clamp): H1 2.6→4.4rem · H2 2→3rem · H3 1.25→1.5rem · cuerpo 1.0625rem/1.65 · pequeño 0.875rem.
- Medida del cuerpo: máximo 68ch. Números de cifras con `font-variant-numeric: tabular-nums`.

## Espacio y forma
- Escala de espacio: 4 · 8 · 12 · 16 · 24 · 32 · 48 · 72 · 112 px. Secciones: 112px escritorio / 72px celular.
- Radios: contenedores de foto 28px, botones y navegación en píldora (999px), campos 14px. Nada de tarjetas anidadas.
- Sombras: solo en la navegación flotante y menús desplegables (`0 10px 30px -12px rgb(27 51 73 / .25)`).
- Ancho máximo de contenido 1200px, márgenes laterales 20px en celular.

## Componentes
- **Botón primario**: píldora azul, texto blanco, círculo blanco con flecha a la derecha (como la plantilla). Hover: el círculo se desplaza 2px y el fondo se oscurece a navy-ink.
- **Botón secundario**: píldora con borde 1px, transparente.
- **Filas de tratamiento**: lista editorial con divisores finos (no tarjetas de ícono): nombre, una línea de descripción, flecha. Hover: fondo mist.
- **Antes / después**: imagen comparativa con control deslizante accesible (input range), etiqueta "Antes" / "Después", nota "Los resultados varían según cada paciente".
- **Preguntas frecuentes**: `<details>` nativo, signo + que rota.
- **WhatsApp**: todo CTA de cita abre WhatsApp. No hay formularios.

## Estados
- Foco visible: anillo 2px sage-deep con separación 3px en todo elemento interactivo.
- Imagen que no carga: el contenedor conserva su proporción con fondo mist.
- Sin JavaScript: el menú móvil funciona con `<details>`; el comparador muestra ambas fotos lado a lado.
- `prefers-reduced-motion`: sin animaciones de entrada.

## Movimiento
Un solo momento de autor: el trazo del símbolo de Lympha (una sola línea continua) se dibuja en el hero al cargar. Lo demás: entradas suaves de opacidad y 12px, ease-out, una vez.

## Prohibido
Etiquetas/"eyebrows" sobre titulares, cifras inventadas (años, pacientes, %), testimonios inventados, texto en degradado, emojis como íconos, cards de ícono+título+texto como estructura, fotos de stock presentadas como pacientes reales.
