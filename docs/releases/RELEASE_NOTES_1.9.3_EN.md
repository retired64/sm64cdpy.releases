## SM64CDPY v1.9.3 — Current R2 catalogue, verified downloads and a single latest version

Version 1.9.3 adds support for the current-only R2 catalogue, bundles 1,341 current mods, verifies managed artefacts by size and SHA-256 before installation, and simplifies details for single-version mods.

### Downloads and catalogue

- The app reads `catalog-kotlin/v1/latest.json`, checks the `current-mods-v1` selection policy, catalog identity and declared count, then fetches the immutable catalogue named by the manifest. Redirects and unapproved hosts are rejected.
- If the R2 generation is unavailable or invalid, the app falls back to the legacy GitHub JSON. Schema 1 and schema 2 catalogues remain readable.
- Pull-to-refresh tries the remote generation before re-reading the local snapshot; a failed refresh keeps the last known-good copy.
- The bundled catalogue now contains 1,341 current-only mods, each with exactly one version and managed R2 artefacts.

### Download integrity

- Files accept the managed `url` field while `download_url` stays compatible; the original `source_filename` is preserved alongside the managed filename.
- Expected size and SHA-256 travel from the app, manual downloads and the overlay into WorkManager. The worker verifies both before installation and treats a mismatch as permanent.
- The overlay receives the same integrity metadata, so an operation started from either engine validates the same artefact and keeps its identity.

### Mod details

- Current-only catalogues expose exactly one version per mod; the detail screen shows a single expanded latest-version card without history controls.
- Legacy multi-version catalogues keep the existing version list and history behaviour.
- When the catalogue omits top-level download fields, the primary URL and filename are derived from the recommended file.

### Release preparation

- Candidate 1.9.3+31 keeps the existing package, signing configuration, Android minimum and ABI-specific APK names. It does not force an update.
- Live R2 download, refresh, integrity rejection and 404 fallback still need physical validation on a built release APK; source-branch checks do not replace that matrix.
- The manifest timestamp is provisional until publication. Preparing this candidate does not publish a tag, GitHub Release, Discord announcement or website update.
