# Base de Datos de Contenido Modular por Curso (INFOP)

Aplicación web interactiva para diseñar, capturar, administrar y exportar la tabla oficial **IV. Contenido Modular** de los diseños curriculares por competencia laboral del **INFOP**.

## Funcionalidades

- **Tabla IV. Contenido Modular**: Edición en línea de horas (`HH:00`), ordenamiento de módulos (`M-01`, `M-02`, ...), cálculo automático de subtotales y Práctica Productiva.
- **Pegado con Formato de Destino (Copy / Paste)**: Intercepta tablas y listas copiadas desde Word, PDF o Excel manteniendo exactamente la estructura visual y columnar de destino.
- **Escaneo OCR (Imagen y PDF)**: Extrae texto en español desde fotografías o páginas de PDF utilizando **Tesseract.js** y **PDF.js**.
- **Esquema Relacional 3FN & SQL**: Generador automático de scripts `CREATE TABLE` e `INSERT INTO` para PostgreSQL, MySQL y SQLite.
- **Exportación**: Descarga directa en **CSV (Excel)**, **SQL (`.sql`)**, **JSON** e impresión limpia en **PDF**.

## Estructura del Repositorio

- `index.html` — Aplicación web completa lista para GitHub Pages.
- `schema.sql` — Script DDL relacional normalizado con vista de resumen horario.
- `README.md` — Documentación del proyecto.
