## SM64CDPY v1.9.4 — Fresh 1,342-mod catalogue from the current R2 generation

Version 1.9.4 refreshes the bundled catalogue to the published 1,342-mod current generation, keeps verified downloads and single-version details, and does not change permissions, package or signing.

### Catalogue refresh

- `assets/db/database_sm64coopdx.json` now matches the immutable R2 catalogue with `catalog_id` `sha256:3c52c414d6897488e81fe62d4126ecf14b2d883f3e15e7770ba29ed18c5b0d53`, `mod_count` 1342 and 1,428 files.
- Remote refresh still reads `catalog-kotlin/v1/latest.json`, validates `current-mods-v1`, the catalogue identity and the declared count, then fetches the immutable JSON by URL.
- If the R2 generation is unavailable or invalid, the legacy GitHub JSON remains the fallback; schema 1 and schema 2 catalogues remain readable.
- The refresh includes updated mod versions such as Map Scaler Improved V1.1 and keeps exactly one version per mod.

### Downloads and details

- Expected size and SHA-256 from the catalogue continue to be verified before installation; a mismatch remains a permanent error.
- Current-only catalogues keep the single expanded latest-version card; legacy multi-version catalogues keep their history controls.
- The app continues to reject redirects and unapproved hosts when reading the R2 manifest.

### Release preparation

- Candidate 1.9.4+32 keeps the package, signing configuration, Android minimum API 24 and ABI-specific APK names. It does not force an update.
- ABI versionCodes are 321 (arm32), 322 (arm64) and 323 (x86_64), derived as build × 10 + ABI.
- The manifest timestamp is provisional until publication. Preparing this candidate does not publish a tag, GitHub Release, Discord announcement or website update.
- Physical validation of the refreshed catalogue and download flow on a built release APK is still recommended before publishing.
