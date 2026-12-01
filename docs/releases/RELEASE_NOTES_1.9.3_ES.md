## SM64CDPY v1.9.3 — Catálogo R2 actual, descargas verificadas y una sola versión

La versión 1.9.3 añade soporte del catálogo R2 current-only, incluye 1.341 mods actuales en el APK, verifica tamaño y SHA-256 de los artefactos antes de instalar y simplifica el detalle de los mods con una sola versión.

### Descargas y catálogo

- La app lee `catalog-kotlin/v1/latest.json`, comprueba la política `current-mods-v1`, la identidad del catálogo y la cantidad declarada, y luego descarga el catálogo inmutable indicado por el manifiesto. Se rechazan redirecciones y hosts no aprobados.
- Si la generación R2 no está disponible o no es válida, la app usa el JSON legado de GitHub. Los catálogos de esquema 1 y 2 siguen siendo legibles.
- El gesto de actualizar intenta la generación remota antes de releer la copia local; si falla, conserva la última copia válida.
- El catálogo incluido ahora contiene 1.341 mods current-only, cada uno con una sola versión y artefactos gestionados en R2.

### Integridad de descargas

- Los archivos aceptan el campo gestionado `url` y mantienen compatibilidad con `download_url`; se conserva el `source_filename` original junto al nombre gestionado.
- El tamaño y el SHA-256 esperados viajan desde la app, la descarga manual y el overlay hasta WorkManager. El worker verifica ambos antes de instalar y trata una diferencia como error permanente.
- El overlay recibe la misma metadata de integridad, así que una operación iniciada desde cualquiera de los dos engines valida el mismo artefacto y conserva su identidad.

### Detalle del mod

- Los catálogos current-only exponen exactamente una versión por mod; el detalle muestra una sola tarjeta de última versión expandida, sin controles de historial.
- Los catálogos antiguos con varias versiones conservan la lista y el comportamiento de historial existentes.
- Cuando el catálogo omite los campos de descarga de nivel superior, la URL y el nombre principales se derivan del archivo recomendado.

### Preparación del lanzamiento

- La candidata 1.9.3+31 mantiene paquete, configuración de firma, Android mínimo y nombres de APK por ABI. No obliga a actualizar.
- La descarga R2 real, la actualización, el rechazo por integridad y el fallback tras un 404 todavía necesitan validación física sobre un APK de release compilado; las comprobaciones de la rama fuente no sustituyen esa matriz.
- La fecha del manifiesto es provisional hasta publicar. Preparar esta candidata no publica tag, GitHub Release, anuncio Discord ni actualización del sitio.
