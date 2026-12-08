# Changelog

## Unreleased — Coop relay 1.3.2 compatibility

### Play with friends

- Move the signalling base to `https://relay.jehu.cl` (single `RELAY_BASE` constant) and update the WebView CSP without wildcards.
- Open the relay plus the four public WebTorrent trackers, one WebSocket each, with independent 1 s → 10 s reconnect; announce and answer go to every open socket.
- Reannounce every 2 s while offers are active and every 15 s otherwise.
- Add the spare WebRTC link, host deduplication by `fingerprint` + `ice-ufrag`, answer peer validation and a clear no-route error.
- Add engine/native `resume` so a WebView renderer restart can reopen the connection window while the UDP bridge and game stay alive.
- Expose the relay-only diagnostic switch in the Play screen.
- Update privacy and consent copy: the four third-party trackers receive the IP address and room `infoHash`, never the room code.

### Documentation

- Add `COMPATIBILITY-WORKER.md` with the 1.3.2 relay contract, domains, message schema, compatibility matrix and acceptance matrix.
- Update the Play implementation plan with the new relay, trackers, recovery paths and privacy statement.

## 1.9.4 — Fresh 1,342-mod current catalogue

### Catalogue

- Replace the bundled `assets/db/database_sm64coopdx.json` with the published R2 generation: 1,342 current mods, 1,428 managed files and `catalog_id` `sha256:3c52c414d6897488e81fe62d4126ecf14b2d883f3e15e7770ba29ed18c5b0d53`.
- Keep `catalog-kotlin/v1` manifest validation, size and SHA-256 verification, one-version-per-mod detail and the legacy GitHub fallback unchanged.
- Include updated mod versions such as Map Scaler Improved V1.1.
- Reuse the canonical `mods/*/current-v1-*` R2 artefacts for Flutter and Mods Explorer; no duplicate `explorer-v1` copies are published.

### Release preparation

- Candidate 1.9.4+32 keeps the package, signing configuration, Android minimum and ABI-specific APK names; it does not force an update.
- ABI versionCodes are 321 (arm32), 322 (arm64) and 323 (x86_64).

## 1.9.3 — Current R2 catalogue and verified downloads

### Catalogue

- Read the current-only R2 catalogue from `catalog-kotlin/v1/latest.json`: validate `current-mods-v1`, catalog identity and declared count, fetch the immutable JSON by URL, and reject redirects or unapproved hosts.
- Fall back to the legacy GitHub JSON when the R2 generation is unavailable or invalid; schema 1 and schema 2 catalogues remain readable.
- Bundle 1,341 current mods with one version per mod and managed R2 artefacts.
- Attempt the remote generation on pull-to-refresh and keep the last known-good copy if the refresh fails.

### Download integrity

- Accept the managed `url` field with `download_url` compatibility and preserve `source_filename` alongside the managed filename.
- Pass expected size and SHA-256 from the app, manual downloads and the overlay into WorkManager; verify both before installation and treat a mismatch as a permanent error.
- Keep app/overlay operation identity and source fallback when an artefact fails validation.

### Mod details

- Show a single expanded latest-version card for current-only catalogues; legacy multi-version history remains unchanged.
- Derive the primary download URL and filename from the recommended file when top-level fields are absent.

### Release preparation

- Candidate 1.9.3+31 keeps the package, signing configuration, Android minimum and ABI-specific APK names; it does not force an update.
- Live R2 download, refresh, integrity rejection and 404 fallback still need physical validation on a built release APK.

## 1.9.2 — Candidate: resilient downloads and animated Player

### Downloads and enriched catalog

- Integrate optional Cloudflare R2 fallback across main app, manual downloads and overlay; Settings can prefer the mirror while preserving the other valid source as fallback.
- Preserve optional mirror/artifact metadata, older catalog compatibility and stable installation identity when a download changes source.
- Retain enriched catalog handling and refresh the bundled catalog.

### Animated Player WebGL preview

- Prevent slow-scroll preview buffer churn: retain a fixed expanded AndroidView surface, scale it uniformly inside the contracting card, and repaint WebGL immediately after real size changes. Add fractional-DPR and Flutter layout regressions.

- Fix the first animated-preview APK: explicitly bundle the nested Three.js assets, verify the actual packaged module graph before artifact upload, and report module startup failures instead of leaving an endless loading indicator.

- Reconstruct articulated rigs for all five built-in characters and play the ROM-derived three-clip idle cycle, including body translation and smooth transitions.
- Keep the existing local Android WebView and profile editor; invalid optional animation falls back to the reference pose.
- Isolate the Android game parser from the old application bundle, version derived caches, coalesce rapid profile changes and clean up animation/snapshot work on teardown.
- Add CPU animation, lifecycle and resource-graph regressions to both Android workflows. Source-branch CI completed successfully; the merged 1.9.2 candidate needs its own build and physical acceptance. Local private-input results remain historical evidence, not a newly executed check.

### Game mod activation

- Match CoopDX header truncation instead of rejecting long descriptions; unreadable disabled mods no longer block other mods.
- Explain unreadable scripts separately from active incompatibilities and refresh sibling switches after confirmed writes.
- Add native and Flutter regression coverage. Flutter/Dart and the Gradle wrapper are unavailable in the local Termux checkout; source-branch CI passed, while the merged candidate still needs its own build and device validation.

### Repository maintenance

- Restore the standard MIT license text and move project clarifications into a separate disclaimer without additional licensing conditions.

- Keep the English README and repository-wide AGENTS.md in the project root; move translated READMEs and other documentation into docs and repair their relative links.

- Preserve ROM preparation and custom-theme documentation, repair local links, and separate release records and historical audits.
- Group branding, screenshots and optional tools; retire unused desktop scaffolding, copied external references and generated previews.
- Keep authored documentation visible to Git and exclude generated Android deliverables. Runtime code and release manifests are unchanged.

## 1.9.1 — Fluid navigation and guided permissions

- Route Android Back, the classic drawer, the Retro Manga menu, the dock, internal links and the themed Back arrow through one in-memory history of main destinations: secondary screens pop, query strings survive, repeated destinations do not duplicate entries and Back only exits from Home without history.
- Keep Player draft protection intact, so leaving with unsaved changes still asks first and a confirmed discard returns to the previous destination through the same navigation policy.
- Add a Permissions & access center, reachable from Settings, that re-reads the real Android state on every visit and on resume, with cards for the game folder, notifications, all-files access where supported, the floating overlay and battery optimization.
- Add a four-step guided setup — welcome, game folder, automatic installation and ready — shown once on first launch and replayable from the permissions center. It records only educational progress and never stores whether a permission is currently granted.

This patch keeps the Android minimum, storage layout, download/install contract and forced-update policy of 1.9.0; the floating overlay remains unchanged.

## 1.9.0 — Released

- Add a complete, swipeable How to Play guide and a local ROM preparation tool for valid user-provided USA `.z64`, `.v64` and `.n64` dumps.
- Add Play: create or join compatible multiplayer sessions with a short code, share the code as text, keep the connection alive while the game is open and expose privacy, diagnostics and optional battery controls.
- Replace Manga-theme drawer navigation with a responsive slide menu and add the Manga Deluxe interface, themed ROM/Save screens, ambient music and independently configurable UI sounds.
- Improve Library and Save Files startup with persisted snapshots refreshed in the background, and make Player profile restoration more immediate.
- Display supported images and video previews in mod descriptions; YouTube links open through Android's recognized URL handler.
- Add precomputed mod-description translations for Spanish, Brazilian Portuguese, French and Italian, with an offline themed toggle to return to the original English and a safe English fallback for older catalogs.
- Shorten screen transitions to a fade-and-slide that leaves the previous screen static, removing full-screen scaling and overlapping dock, shimmer and first-load animations.
- Expand Retro Manga/Manga Deluxe styling across Home, Catalog, Popular, Favorites, Library, mod details, Prepare ROM, Save Files and Play while retaining low-end-device safeguards.
- Add complete French and Italian UI localization, persistent language selection and localized Android notifications.
- Show Touch Controls creator credits, including favorites, with `Release Soon` as the safe fallback.
- Classify the Android application as a game with `android:appCategory="game"`.
- Keep technical diagnostics behind user actions and add regression coverage for navigation, localization, ROM preparation, Play, caching, themes and media metadata.

The floating overlay language remains unchanged in 1.9.0. The final physical-device matrix is still pending after publication.
