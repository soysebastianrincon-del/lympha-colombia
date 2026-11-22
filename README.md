# Lympha — sitio web

Centro especializado en lipedema y linfedema (Bogotá). Sitio estático de varias páginas.

- `build.rb` — textos y estructura de todas las páginas. Generar con `ruby build.rb` → carpeta `sitio/` (la que se publica).
- `src/styles.css`, `src/main.js` — estilos e interacciones.
- `assets/brand` (logos) y `assets/img` (fotos usadas en la web).
- `brief.md`, `contrato-diseno.md`, `pendientes.md` — datos del cliente, reglas visuales y pendientes.

## Publicar
GitHub Pages con GitHub Actions (`.github/workflows/deploy.yml`). Para actualizar sin git: comprimir el proyecto como `subir.zip`, subirlo con *Add file → Upload files*; el flujo lo descomprime, guarda el commit y publica.
