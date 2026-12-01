# SM64CDPY 1.9.3 — preparación de release

> Publicada como **v1.9.3** el 2026-12-01 a las 06:26 UTC. Este documento
> conserva el contexto de la preparación; la candidata vigente es 1.9.4+32.

Candidata en `main`: **1.9.3+31**. Última release pública comprobada en el
momento de la preparación: **v1.9.2**, publicada el 2026-11-04 UTC. Esta
preparación no crea tag ni publica una release; deja el manifiesto y la
documentación listos para lanzar el workflow manual cuando se autorice.

## Integración y alcance

- Base `main`: `a4dd563` (catálogo actual incluido en el APK).
- Merge de `feature/r2-current-catalog-compat`: `a45d5c4`.
- Actualización remota del catálogo: `05cc5d2`.
- Versión subida a `1.9.3+31`: `7015130`.
- Catálogo current-only incluido: `a4dd563`.
- No hay tag `v1.9.3` en `origin`.

### Catálogo R2 current-only

La app lee `https://mods-cdn.sm64cdpy.org/catalog-kotlin/v1/latest.json`,
comprueba la política `current-mods-v1`, la identidad del catálogo y la cantidad
declarada, y descarga el catálogo inmutable indicado por el manifiesto. Verifica
tamaño y SHA-256 del documento, rechaza redirecciones y hosts no aprobados y
mantiene el JSON legado de GitHub como respaldo si la generación R2 no está
disponible o no es válida.

El catálogo incluido en el APK pasa a ser current-only: **1.341 mods**, una sola
versión por mod y artefactos gestionados en R2. `catalog_id` del asset:
`sha256:22a0bdc1fbe3c2201deaa16f6e454565963b49bcd5dd258a0dcdb451abb27d40`.
Los catálogos de esquema 1 y 2 siguen siendo legibles.

### Integridad de descargas

Los archivos aceptan `url` como ubicación gestionada y mantienen compatibilidad
con `download_url`; `source_filename` se conserva junto al nombre gestionado.
La app, la descarga manual y el overlay envían el tamaño y el SHA-256 esperados
a WorkManager. El worker verifica ambos antes de instalar y trata una diferencia
como error permanente, sin sustituir un archivo corrupto ni afirmar éxito.

El overlay recibe la misma metadata de integridad, por lo que una operación
iniciada desde la app o desde la burbuja valida el mismo artefacto y conserva su
identidad. La actualización del catálogo intenta primero la generación remota y
conserva la última copia válida si falla.

### Detalle del mod

Los catálogos current-only tienen exactamente una versión por mod: el detalle
muestra una sola tarjeta de última versión expandida, sin contador ni historial.
Los catálogos antiguos con varias versiones mantienen el comportamiento
existente. Cuando faltan los campos de descarga de nivel superior, la URL y el
nombre principales se derivan del archivo recomendado.

## Versión y distribución

| Campo | Valor |
|---|---|
| versionName | 1.9.3 |
| Build de Flutter | 31 |
| VersionCode arm32 / arm64 / x86_64 | 311 / 312 / 313 |
| Fuente de versión | pubspec.yaml |
| Manifiesto | release-manifests/v1.9.3.json |
| Tag previsto, todavía sin crear | v1.9.3 |
| Actualización forzada | No |
| Android mínimo | API 24, sin cambio |
| Paquete y firma | Configuración existente, sin cambio |

Los APK conservan `Sm64CDPY-arm64.apk`, `Sm64CDPY-arm32.apk` y
`Sm64CDPY-x86_64.apk`. Los códigos por ABI se calculan con `build * 10 + ABI`;
no usar 31 como código final de los APK split.

El manifiesto es la fuente canónica EN/ES/PT-BR para GitHub Releases, Discord y
el sitio web. Las notas `RELEASE_NOTES_1.9.3_*` se generaron con
`scripts/release_manifest.py`; no mantener copias manuales divergentes.
`publishedAt` es provisional hasta confirmar la publicación.

## Validación y límites

Comprobaciones locales ejecutadas sobre el árbol versionado:

- `scripts/release_manifest.py` valida 1.9.3+31 y genera las notas EN/ES/PT-BR.
- `python3 -m unittest discover -s test/scripts -p '*_test.py' -v`: **19 pruebas
  aprobadas**, incluidos manifiestos, localización y assets del visor.
- `node --test test/player3d/*.test.mjs`: **19 aprobadas**, 0 fallos y **1
  omitida** por no proporcionar ROM/ELF privados.
- `python3 scripts/check_doc_links.py`: todos los enlaces locales válidos.
- `git diff --check`: sin errores de espacios.

No se ejecutaron `flutter analyze`, `flutter test` ni la compilación Kotlin/APK
porque el SDK local es Flutter 3.38.7 y el proyecto fija Flutter 3.41.7 con Dart
3.11.x. Tampoco se probó un APK nuevo ni la matriz física. El workflow de
testing sobre este commit debe cubrir esas comprobaciones.

## Puerta de testing y publicación

1. Subir este commit a `main` (incluye el manifiesto y las notas).
2. Ejecutar `buildAndroid-testing.yml` sobre `main`; `all_abis: true` valida las
   tres arquitecturas sin publicar.
3. Confirmar versión, firma, catálogo incluido y notas del APK generado.
4. Probar en dispositivo: primer inicio con el catálogo incluido, descarga real
   desde R2, fallback al JSON legado, rechazo por tamaño/SHA-256 incorrectos,
   respuesta 404, actualización, dos descargas en paralelo, cancelación, overlay
   y detalle con una sola versión.
5. Revisar OTA por ABI, confirmar `publishedAt` y lanzar **Build & Release**
   solo con autorización explícita. El flujo comprueba que el tag no exista y
   exige `WEBSITE_DISPATCH_TOKEN` para releases estables.

Esta preparación no ejecuta el workflow de publicación, avisos de Discord ni el
dispatch del sitio, y no afirma que la matriz física esté aprobada.
