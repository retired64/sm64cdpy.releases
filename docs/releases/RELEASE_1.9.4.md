# SM64CDPY 1.9.4 — preparación de release

Candidata en `main`: **1.9.4+32**. Última release pública comprobada:
**v1.9.3**, publicada el 2026-12-01 a las 06:26 UTC. Esta preparación no crea
tag ni publica una release; deja el manifiesto, el catálogo incluido y la
documentación listos para lanzar el workflow manual cuando se autorice.

## Alcance

Es una actualización de catálogo, sin cambios funcionales en el código de la
app. El APK pasa a incluir la generación current publicada en R2 y conserva el
contrato de catálogo, la verificación de descargas y el comportamiento de
detalle de la versión 1.9.3.

### Catálogo R2 incluido

Fuente:

```text
https://mods-cdn.sm64cdpy.org/catalog-kotlin/v1/latest.json
```

Generación inmutable:

```text
https://mods-cdn.sm64cdpy.org/catalog-kotlin/v1/releases/ee20b72b21791de00fe09a4ba86fe02b3189cf6e500718bd05dd1c5fcd10fbd4/catalog.json
```

| Campo | Valor |
|---|---|
| `schema_version` | 1 |
| `selection_policy` | `current-mods-v1` |
| `mod_count` | 1342 |
| Archivos gestionados | 1428 |
| `catalog_id` | `sha256:3c52c414d6897488e81fe62d4126ecf14b2d883f3e15e7770ba29ed18c5b0d53` |
| SHA-256 del JSON | `ee20b72b21791de00fe09a4ba86fe02b3189cf6e500718bd05dd1c5fcd10fbd4` |
| Tamaño del JSON | 4,115,941 bytes |
| URLs `current-v1` | 1428 |
| URLs `explorer-v1` | 0 |

El asset `assets/db/database_sm64coopdx.json` se reemplazó por ese mismo JSON
inmutable. La app sigue leyendo `latest.json`, validando política, identidad y
cantidad, y verificando tamaño y SHA-256 antes de aceptar el catálogo remoto.
El JSON legado de GitHub se conserva como respaldo.

La generación se publicó con el workflow unificado `r2-current-mods-pipeline.yml`
en el run `46742941499`, con `explorer=true`. Flutter y Mods Explorer comparten
los mismos binarios `mods/*/current-v1-*`; no se generó una segunda copia
`explorer-v1`. La SQLite de Mods Explorer declara el mismo `catalog_id` y sus
1428 URLs apuntan a `current-v1`.

### Cambios de catálogo

- 1.342 mods actuales, una sola versión por mod.
- 1.428 archivos gestionados.
- Versiones actualizadas, incluida Map Scaler Improved V1.1.
- Sin cambios en el esquema JSON, el manifiesto R2 ni el flujo de descarga.
- Sin permisos nuevos ni actualización forzada.

## Versión y distribución

| Campo | Valor |
|---|---|
| versionName | 1.9.4 |
| Build de Flutter | 32 |
| VersionCode arm32 / arm64 / x86_64 | 321 / 322 / 323 |
| Fuente de versión | pubspec.yaml |
| Manifiesto | release-manifests/v1.9.4.json |
| Tag previsto, todavía sin crear | v1.9.4 |
| Actualización forzada | No |
| Android mínimo | API 24, sin cambio |
| Paquete y firma | Configuración existente, sin cambio |

Los APK conservan `Sm64CDPY-arm64.apk`, `Sm64CDPY-arm32.apk` y
`Sm64CDPY-x86_64.apk`. Los códigos por ABI se calculan con `build * 10 + ABI`;
no usar 32 como código final de los APK split.

El manifiesto es la fuente canónica EN/ES/PT-BR para GitHub Releases, Discord y
el sitio web. Las notas `RELEASE_NOTES_1.9.4_*` se generaron con
`scripts/release_manifest.py`; no mantener copias manuales divergentes.
`publishedAt` es provisional hasta confirmar la publicación.

## Validación y límites

Comprobaciones locales ejecutadas sobre el árbol versionado:

- `scripts/release_manifest.py` valida 1.9.4+32 y genera las notas EN/ES/PT-BR.
- El asset incluido coincide byte por byte con el JSON inmutable de R2.
- `catalog_id`, `mod_count` y las 1428 URLs `current-v1` fueron verificados.
- La SQLite remota de Mods Explorer mantiene integridad, 1342 mods y las mismas
  URLs `current-v1`.
- `python3 -m unittest discover -s test/scripts -p '*_test.py'`: 19 pruebas
  aprobadas.
- `python3 scripts/check_doc_links.py`: 92 documentos y enlaces locales
  correctos.
- `git diff --check` sin errores.

No se compiló el APK ni se ejecutó la matriz física en este entorno. Flutter,
Gradle y la validación en dispositivo deben confirmarse en el workflow de
testing sobre `main` antes de publicar. La descarga real, la actualización del
catálogo y el fallback tras un 404 no se sustituyen con comprobaciones locales.

## Puerta de publicación

Preparar esta candidata no publica tag, GitHub Release, anuncio en Discord ni
actualización del sitio. Publicar `v1.9.4` requiere confirmar `publishedAt` y
autorización explícita.
