## SM64CDPY v1.9.4 — Catálogo actual de 1.342 mods desde la generación R2 vigente

La versión 1.9.4 actualiza el catálogo incluido a la generación current publicada de 1.342 mods, mantiene las descargas verificadas y el detalle de una sola versión, y no cambia permisos, paquete ni firma.

### Actualización del catálogo

- `assets/db/database_sm64coopdx.json` ahora coincide con el catálogo inmutable de R2 con `catalog_id` `sha256:3c52c414d6897488e81fe62d4126ecf14b2d883f3e15e7770ba29ed18c5b0d53`, `mod_count` 1342 y 1.428 archivos.
- La actualización remota sigue leyendo `catalog-kotlin/v1/latest.json`, valida `current-mods-v1`, la identidad del catálogo y la cantidad declarada, y luego descarga el JSON inmutable por su URL.
- Si la generación R2 no está disponible o no es válida, el JSON legado de GitHub sigue siendo el respaldo; los catálogos de esquema 1 y 2 siguen siendo legibles.
- La actualización incluye versiones nuevas como Map Scaler Improved V1.1 y conserva exactamente una versión por mod.

### Descargas y detalle

- El tamaño y el SHA-256 esperados del catálogo se siguen verificando antes de instalar; una diferencia sigue siendo un error permanente.
- Los catálogos current-only mantienen una sola tarjeta expandida de última versión; los catálogos antiguos con varias versiones conservan su historial.
- La app sigue rechazando redirecciones y hosts no aprobados al leer el manifiesto R2.

### Preparación del lanzamiento

- La candidata 1.9.4+32 mantiene paquete, configuración de firma, Android mínimo API 24 y nombres de APK por ABI. No obliga a actualizar.
- Los versionCodes por ABI son 321 (arm32), 322 (arm64) y 323 (x86_64), calculados como build × 10 + ABI.
- La fecha del manifiesto es provisional hasta publicar. Preparar esta candidata no publica tag, GitHub Release, anuncio Discord ni actualización del sitio.
- Antes de publicar se recomienda validar físicamente el catálogo actualizado y el flujo de descarga en un APK de release.
