# Pendientes — Lympha

Estado al 2026-11-22. Lista viva: anotar aquí cada cambio que pida el cliente (qué, estado, fecha).

## Datos que debe confirmar el cliente
- [ ] **Nombres y credenciales** del equipo (en Nosotros aparecen como "PENDIENTE: nombre"). En las batas se lee parcialmente "Dr. Gonzalo …" (cirugía plástica / microcirugía reconstructiva, Chang Gung) y "Dr. Cami… Sepúlve…". No publicar nada de esto sin confirmación.
- [x] **Horario de atención**: lunes a viernes de 8 a. m. a 5 p. m. (confirmado 2026-12-01).
- [x] **Dominio**: definitivo lymphacolombia.com (comprado en mi.com.co, 2026-12-01). Antes: la bio usa lymphacolombia.net (Wix, hoy no carga) y los posts dicen "lymphacolumbia.net" (con u). Confirmar cuál es el real y quién lo administra. El sitio usa `BASE = https://lymphacolombia.net` en build.rb para canonical, sitemap y Open Graph.
- [ ] **WhatsApp**: los botones usan wa.me/573242334464 con mensaje prellenado (número de los posts). La bio usa wa.me/message/3MWS4RPJAVJFC1. Confirmar que 324 233 4464 es la línea de citas.
- [ ] **Autorización de pacientes** para las fotos de antes/después publicadas en la web (la nota de la página dice "publicadas con su autorización"; confirmar que es cierto para cada foto).
- [ ] **Validación médica de los textos**: las descripciones de lipedema, linfedema, terapia descongestiva, drenaje, cirugía y fisioterapia oncológica se redactaron a partir de sus posts. El equipo médico debe revisarlas antes de publicar en el dominio final.
- [ ] **Proceso en 4 pasos** (Valoración → Plan integral → Tratamiento → Seguimiento): redactado como proceso general, confirmar que así trabajan.
- [ ] Cifras: "hasta el 11 % de las mujeres" y "8 de mayo, reconocimiento por la OMS" vienen de sus posts; confirmar fuente.

## Fotos
- [ ] Sesión de fotos en el consultorio: no hay foto real de un drenaje o de una terapia en curso, ni del consultorio vacío. Hoy se usan fotos del equipo y retratos recortados de posts.
- [ ] Retratos del especialista y de rehabilitación oncológica salen de historias de Instagram (recortados, resolución media). Pedir originales.
- [ ] Logo vectorial: existe "EDITABLE LYMPHA JUNIO.ai" en Drive (338 MB). Se usan PNG recortados.

## No usar
- Post del incidente "con Yulitza" / "Ninguna cirugía debería poner en riesgo tu vida…".
- Fotos con cara completa del paciente (cuello de perfil, playa/espejo) sin consentimiento escrito; foto post-mastectomía.
- Imágenes del evento Novo Nordisk / Wegovy.

## Técnico
- [ ] Conectar dominio definitivo a GitHub Pages cuando el cliente apruebe (DNS: 4 registros A a 185.199.108-111.153 y CNAME www → soysebastianrincon-del.github.io).
- [ ] Google Analytics / Search Console: no incluidos (el script ya registra `click_whatsapp`, `generate_lead` y `click_phone` si se agrega gtag).
- [ ] Testimonios en video (Testimonio_Valeria.mp4 y otros) existen en Drive; hoy la web enlaza al Instagram. Se pueden incrustar si el cliente quiere.

## Cambios pedidos por el cliente
| Fecha | Pedido | Estado |
|---|---|---|
| 2026-11-30 | Foto linfedema de brazo: que se vea completo el brazo derecho de la paciente | Hecho 2026-12-01 (resultados se muestran sin recorte) |
| 2026-12-01 | SEO: robots, canonical, Open Graph/Twitter, schema MedicalClinic + migas + FAQ, sitemap con fecha, alt de imágenes | Hecho |
| 2026-12-01 | Optimización: fotos −38 % de peso, logos redimensionados | Hecho |
| 2026-12-01 | Más información en las páginas de servicios + resultados (antes/después) en cada una | Hecho. Textos nuevos (estadios del lipedema, fases de la TDC, cirugía, drenaje, fisioterapia oncológica, nuevas FAQ) deben ser validados por el equipo médico |
| 2026-12-18 | SEO pensado en pacientes que agendan + optimización móvil | Hecho: botón de agendar y ubicación en cada tratamiento, barra fija "Agendar por WhatsApp / Llamar" en celular, mensaje de WhatsApp según el tratamiento, datos de Google por tratamiento (MedicalWebPage), descripciones con Bogotá y llamada a agendar, fuentes locales, fotos WebP, áreas táctiles de 44 px. Lighthouse móvil: rendimiento 84→95, accesibilidad 98→100 |
| 2026-12-01 | Conectar dominio lymphacolombia.com (comprado en mi.com.co) | Web lista con el dominio; falta DNS en mi.com.co y Custom domain en GitHub |

## Google y legal (pendiente con el cliente)
- [ ] Gmail del negocio para crear Search Console y Google Analytics a nombre de Lympha (Sergio como administrador). El código ya está listo: pegar el ID G-XXXXXXX en `GA_ID` de build.rb y se activan Analytics y el aviso de cookies.
- [ ] Search Console: verificar el dominio con un registro TXT en mi.com.co, enviar el sitemap y pedir indexación.
- [ ] Datos legales para la Política de tratamiento de datos (Ley 1581): razón social, NIT, correo para datos personales. Necesarios cuando se active Analytics o se agregue un formulario.
- [ ] Ficha de Google Maps: poner https://lymphacolombia.com como sitio web de la ficha.
- [ ] Opcional: perfil en Doctoralia (Google muestra Doctoralia en los primeros resultados de "drenaje linfático Bogotá" y "cirugía de lipedema Bogotá").
