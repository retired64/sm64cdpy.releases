# Compatibilidad con el Worker de «Jugar con amigos» (Coop Mod Loader 1.3.2)

> Documento de análisis e implementación. **Rama `feature/coop-relay-1.3.2`; cambios sin commit ni push.**
> Fecha: 2026-12-07.
> Objetivo: dejar claro qué cambió en el método de conexión de «Jugar con amigos», qué dominios y endpoints usa, y cómo quedó implementada la compatibilidad en `sm64cdpy.releases`.

---

## 0. Resumen ejecutivo

1. **El cambio de 1.3.1 a 1.3.2 es, en la práctica, un cambio de host**:
   - 1.3.1 usaba `https://coop-mod-loader-relay.jehu-cl.workers.dev`.
   - 1.3.2 usa `https://relay.jehu.cl`.
2. El **protocolo de sala, cifrado, WebRTC, DataChannel y puente UDP no cambió**. Solo cambió la URL base del relay; además hay cambios de versión, hash de un chunk y un detalle menor de UI.
3. `relay.jehu.cl` cumple **dos funciones**:
   - `GET /` → credenciales TURN temporales de Cloudflare (`iceServers`).
   - `WSS /room/<40 hex>` → punto de encuentro / señalización WebSocket.
4. En esta rama, `assets/coop/engine.js` ya usa `RELAY_BASE = "https://relay.jehu.cl"` y `assets/coop/index.html` ya permite el relay y los cuatro trackers en `connect-src`. Cambiar solo `engine.js` **no basta**: la CSP del WebView bloquearía el dominio nuevo; por eso se actualizaron ambos.
5. El motor Flutter ahora abre el relay **y** los cuatro trackers públicos, cada uno con su propio WebSocket y reconexión independiente (1 s → 10 s). `announce` y `answer` se envían a todos los sockets abiertos; la caída de uno no afecta a los demás.
6. Con el host nuevo, la CSP correcta y los trackers, la compatibilidad host/invitado con 1.3.2 es viable: la derivación, el formato de los mensajes, el cifrado, el DataChannel y el puente UDP coinciden.
7. También se implementaron las diferencias de robustez: reanuncio cada 2 s con ofertas activas, enlace `spare`, `resume`, deduplicación por `fingerprint` + `ice-ufrag`, validación del peer en respuestas, error explícito sin ruta y `relayOnly` en la UI.

---

## 1. Qué cambió exactamente en 1.3.2

Comparación del bundle web oficial 1.3.1 contra 1.3.2:

```diff
- const Fl = "https://coop-mod-loader-relay.jehu-cl.workers.dev"
+ const Fl = "https://relay.jehu.cl"
```

En el código oficial, `Fl` se usa para las dos cosas:

- `fetch(Fl)` para obtener `iceServers`.
- `Fl.replace(/^http/, "ws").replace(/\/$/, "") + "/room/" + hex(infoHash)` para el WebSocket.

El resto del diff funcional es menor:

- strings de versión `1.3.1` → `1.3.2`;
- hash del chunk `mario3d`;
- un hijo `null` eliminado en la pantalla de Opciones;
- actualizaciones de traducciones.

No hay un `protocolVersion` nuevo ni un cambio de esquema en los mensajes. Por eso, para interoperar con 1.3.2, lo determinante es **usar el mismo host base** y el mismo contrato que ya está descrito abajo.

### Comprobación en vivo (2026-12-07)

```text
GET https://relay.jehu.cl/
  200, application/json, access-control-allow-origin: *, cache-control: no-store
  {"iceServers":[{"urls":["turn:turn.cloudflare.com:3478?transport=udp", ...],
                  "username":"g...","credential":"..."}]}

GET https://relay.jehu.cl/room/0000000000000000000000000000000000000000
  426, text/plain, "Expected a WebSocket"

WSS wss://relay.jehu.cl/room/<40 hex>
  announce enviado
  respuesta: {"action":"announce","info_hash":"...","interval":120,
              "complete":0,"incomplete":1}
```

También se comprobó que el host antiguo sigue respondiendo hoy con la misma forma y que el relay nuevo reenvía ofertas/respuestas entre dos clientes de prueba. Eso no garantiza que el host antiguo vaya a seguir existiendo: el host canónico es `relay.jehu.cl`.

---

## 2. El método nuevo: un solo host, dos funciones

El método nuevo no es un protocolo distinto; es el mismo contrato servido desde un host nuevo.

```text
                         ┌─────────────────────────────────────┐
                         │  https://relay.jehu.cl              │
                         │                                     │
  GET /  ───────────────►│  { "iceServers": [ TURN Cloudflare ]│
                         │                                     │
  WSS /room/<hex> ──────►│  WebTorrent-like announce/offer/    │
                         │  answer, SDP cifrado con AES-GCM     │
                         └─────────────────────────────────────┘
                                      │
                                      │ solo señalización y credenciales
                                      ▼
                    WebRTC directo  ──o──  TURN de Cloudflare
                                      │
                                      ▼
                         DataChannel "game" (UDP-like)
                                      │
                                      ▼
                         CoopGameBridge → 127.0.0.1:7777
```

Puntos clave:

- **`relay.jehu.cl` no transporta el tráfico del juego.** Solo ayuda a que los clientes se encuentren y entrega credenciales TURN.
- El tráfico relayado va por **Cloudflare TURN** (`turn:turn.cloudflare.com`, `turns:turn.cloudflare.com`).
- El cliente oficial sigue usando **STUN + TURN**: primero intenta la ruta directa; si no puede, usa TURN.
- El relay no ve el código de sala ni el SDP en claro; ve el `infoHash`, IPs, tiempos y SDP cifrado.
- El servidor devuelve `access-control-allow-origin: *` y `cache-control: no-store` en la respuesta ICE observada.

---

## 3. Dominios y endpoints de «Jugar con amigos»

### 3.1 Relay oficial

| Función | URL / esquema | Notas |
|---|---|---|
| Base ICE/TURN (1.3.2) | `https://relay.jehu.cl` | `GET` sin path; devuelve `{"iceServers":[...]}` |
| Sala WebSocket (1.3.2) | `wss://relay.jehu.cl/room/<40 hex>` | `infoHash` en hex minúsculas; sin query |
| Base antigua (1.3.1) | `https://coop-mod-loader-relay.jehu-cl.workers.dev` | Legado; no es el host canónico |
| Sala antigua | `wss://coop-mod-loader-relay.jehu-cl.workers.dev/room/<40 hex>` | Mismo contrato |
| Worker propio | `https://<tu-worker>[ /<PATH_SECRET>]` | Si se usa prefijo, el cliente debe incluirlo en la base |
| Sala del Worker propio | `wss://<tu-worker>[ /<PATH_SECRET>]/room/<40 hex>` | El prefijo forma parte del path |

### 3.2 STUN

```text
stun:stun.l.google.com:19302
stun:stun.cloudflare.com:3478
```

### 3.3 TURN (Cloudflare, credenciales temporales)

El `GET` del relay devuelve URLs como:

```text
turn:turn.cloudflare.com:3478?transport=udp
turn:turn.cloudflare.com:3478?transport=tcp
turns:turn.cloudflare.com:5349?transport=tcp
turn:turn.cloudflare.com:443?transport=udp
turn:turn.cloudflare.com:80?transport=tcp
turns:turn.cloudflare.com:443?transport=tcp
```

Con `username` y `credential` efímeros. **No hay secretos TURN estáticos dentro del APK.**

### 3.4 Trackers públicos que usan ambos clientes

El cliente oficial y esta app abren estos cuatro, además del relay:

```text
wss://tracker.openwebtorrent.com
wss://tracker.webtorrent.dev
wss://tracker.novage.com.ua/announce
wss://tracker.peerweb.site/announce
```

En esta rama el motor Flutter abre los cuatro, además del relay. El código de sala nunca se envía; sí se comparten la IP y el `infoHash` con esos terceros, y el consentimiento lo explica. Para interoperar con 1.3.2, el relay sigue siendo el punto de encuentro canónico; los trackers son respaldo y también permiten encontrar clientes que solo usan trackers.

### 3.5 Dominio de actualizaciones (no es de «Jugar»)

Para contexto, la app oficial comprueba actualizaciones en:

```text
https://jehu.cl/files/latest-android.json
```

No participa en la conexión de juego. Se menciona solo para no confundirlo con `relay.jehu.cl`.

---

## 4. Contrato que no cambia

### 4.1 Código y derivación

- Alfabeto Crockford: `0123456789ABCDEFGHJKMNPQRSTVWXYZ`.
- 8 símbolos, mostrados `ABCD-1234`.
- Normalización: mayúsculas; quitar espacios y guiones; `O→0`, `I/L→1`, `U→V`.
- Derivación:

```text
PBKDF2-HMAC-SHA-256(
  password   = código normalizado (8 símbolos, sin guion),
  salt       = "coop-mod-loader/room/v2",
  iterations = 600000,
  dkLen      = 52 bytes
)

infoHash = dk[0:20]     // 20 bytes; nombre de sala
key      = dk[20:52]    // AES-256-GCM
```

- `infoHash` va en **hex** solo en el path del WebSocket: `/room/<40 hex>`.
- En el JSON, `info_hash` es un **string binario de 20 code points** (cada byte = un code point). No es hex y no es Base64. `JSON.stringify` puede emitirlo como caracteres UTF-8 o como `\u00xx`; ambos son válidos si el servidor compara los 20 code points.
- `peer_id` son 20 letras ASCII `A-Z`, generadas al azar.

### 4.2 Cifrado del SDP

- AES-256-GCM con IV aleatorio de 12 bytes.
- Se envía `Base64(IV || ciphertext || tag)`.
- El relay no puede leer el SDP; solo lo reenvía.

### 4.3 Mensajes de señalización

Oferta (normalmente la envía el invitado/join):

```json
{
  "action": "announce",
  "info_hash": "<20 code points>",
  "peer_id": "<20 letras A-Z>",
  "numwant": 6,
  "uploaded": 0,
  "downloaded": 0,
  "left": 1,
  "event": "started",
  "offers": [
    {
      "offer": { "type": "offer", "sdp": "<AES-GCM base64>" },
      "offer_id": "<20 letras A-Z>"
    }
  ]
}
```

Respuesta (host → invitado, dirigida):

```json
{
  "action": "announce",
  "info_hash": "<20 code points>",
  "peer_id": "<host>",
  "to_peer_id": "<invitado>",
  "answer": { "type": "answer", "sdp": "<AES-GCM base64>" },
  "offer_id": "<el offer_id recibido>"
}
```

Mensaje del servidor al publicar una oferta (el servidor añade `peer_id` del emisor):

```json
{
  "action": "announce",
  "info_hash": "<20 code points>",
  "peer_id": "<emisor>",
  "offer": { "type": "offer", "sdp": "<AES-GCM base64>" },
  "offer_id": "<id>"
}
```

Acuse del servidor:

```json
{
  "action": "announce",
  "info_hash": "<20 code points>",
  "interval": 120,
  "complete": 0,
  "incomplete": 1
}
```

Notas de comportamiento:

- 6 ofertas por anuncio, con el **mismo** SDP cifrado y distinto `offer_id`.
- Reanuncio cada 15 s; mientras hay ofertas activas, el cliente oficial reanuncia cada 2 s.
- Backoff de reconexión del WebSocket: 1 s → 10 s.
- El host deduplica por `a=fingerprint` + `a=ice-ufrag` y responde una sola vez por clave.
- El servidor debe reenviar el texto **sin reserializar**; el `info_hash` binario no debe alterarse.
- `to_peer_id` hace que la respuesta llegue solo al invitado, no a toda la sala.

### 4.4 WebRTC y juego

- `RTCPeerConnection` con `iceServers` = STUN base + TURN del relay.
- `iceTransportPolicy`: `"all"` normalmente; `"relay"` si se fuerza TURN.
- DataChannel: `createDataChannel("game", { ordered: false, maxRetransmits: 0 })`.
- Primer byte del mensaje:

| Byte | Significado |
|---:|---|
| `1` | hola; byte 1 = versión (`2`) |
| `2` | ping; bytes 1–4 = timestamp `uint32 LE`; byte 5 = juego dentro (0/1) |
| `3` | pong; bytes 1–4 = eco |
| `4` | me voy |
| `120` | datagrama del juego (zlib; se reenvía sin tocar) |

- Límites: paquete máximo 4096 B; `bufferedAmount` ≥ 64 KiB → descartar; ping 500 ms; silencio 2 s = caído; recuperar ruta 60 s; timeout de unión 90 s; 15 amigos por host.
- Puente UDP: host con un socket por amigo y envío a `127.0.0.1:7777`; join con socket local (7777 o efímero) y primer datagrama del juego fija el destino.

---

## 5. Estado actual del cliente Flutter (`sm64cdpy.releases` 1.9.4+32)

### 5.1 Archivos relevantes

| Archivo | Papel |
|---|---|
| `assets/coop/engine.js` | Motor WebRTC/señalización dentro de un WebView invisible |
| `assets/coop/index.html` | Página local + CSP del WebView |
| `android/app/src/main/kotlin/mods/sm64cdpy/CoopSessionPlugin.kt` | Canal Flutter, WebView, ticker, diagnóstico |
| `android/app/src/main/kotlin/mods/sm64cdpy/CoopGameBridge.kt` | Puente UDP con el juego |
| `android/app/src/main/kotlin/mods/sm64cdpy/CoopSessionService.kt` | Foreground service, WakeLock y WifiLock |
| `lib/services/coop_session_service.dart` | Canal `sm64cdpy/coop_session` |
| `lib/presentation/providers/coop_session_provider.dart` | Estado Riverpod |
| `lib/presentation/screens/coop_session_screen.dart` | Pantalla Play 2P2 |
| `lib/domain/entities/coop_session.dart` | Código, estados, diagnóstico |

### 5.2 Lo que ya coincide con el cliente oficial

- Normalización Crockford y validación `^[0-9A-HJKMNP-TV-Z]{4}-[0-9A-HJKMNP-TV-Z]{4}$`.
- PBKDF2-HMAC-SHA-256, sal `coop-mod-loader/room/v2`, 600 000 iteraciones, 52 bytes.
- `infoHash` de 20 bytes y clave AES-256-GCM de 32 bytes.
- AES-GCM con IV de 12 bytes y Base64.
- Path de sala `/room/<hex>`.
- `action: "announce"`, `offers`, `offer`, `answer`, `offer_id`, `to_peer_id`.
- 6 ofertas por anuncio; 24 IDs máximos en el mapa local.
- DataChannel `game` no ordenado y sin retransmisiones.
- STUN base, TURN desde el relay, `iceTransportPolicy` `all`/`relay`.
- HELLO/PING/PONG/LEAVE y datagramas con primer byte `120`.
- Puente UDP: 7777, socket por amigo, `STILL_HERE`, retención de 2 MiB, flush 32 KiB/50 ms.
- Servicio en primer plano con WakeLock y WifiLock.
- Detección/apertura de `com.maniscat2.sm64coopdx`.
- `relayOnly` existe en el canal nativo, en el provider y ahora se expone como interruptor de diagnóstico en la pantalla Play.

### 5.3 Cambios aplicados en esta rama

#### `assets/coop/engine.js` — relay y trackers

```js
const RELAY_BASE = "https://relay.jehu.cl";
const TRACKERS = [
  "wss://tracker.openwebtorrent.com",
  "wss://tracker.webtorrent.dev",
  "wss://tracker.novage.com.ua/announce",
  "wss://tracker.peerweb.site/announce",
];
```

- `RELAY_BASE` es la única fuente de verdad para `fetch(RELAY_BASE)` (ICE/TURN) y para `socketUrl()` (`wss://relay.jehu.cl/room/<hex>`).
- `Signalling` mantiene un `Map` de conexiones: relay + cuatro trackers.
- Cada conexión tiene su propio `retry` (1 s → 10 s) y su propio `setTimeout` de reconexión. Un `onclose` solo afecta a esa entrada.
- `announce()` y `answer()` recorren todas las entradas abiertas; el contador `trackers` es `openCount()`.
- El cliente tolera que un tracker no exista o caiga; el relay y los demás siguen funcionando.
- `iceServers()` reintenta antes (30 s) si la última consulta quedó degradada, en vez de esperar 30 min.

#### `assets/coop/index.html` — CSP

```html
<meta http-equiv="Content-Security-Policy"
      content="default-src 'none'; script-src 'self';
               connect-src https://relay.jehu.cl wss://relay.jehu.cl
                           wss://tracker.openwebtorrent.com
                           wss://tracker.webtorrent.dev
                           wss://tracker.novage.com.ua
                           wss://tracker.peerweb.site;
               img-src 'self' data:; style-src 'self';
               base-uri 'none'; form-action 'none';
               frame-src 'none'; object-src 'none'">
```

Sin comodines. La CSP es la única lista que debe mantenerse en paralelo a `RELAY_BASE`/`TRACKERS`; por eso el comentario de `engine.js` lo recuerda.

#### Recuperación y robustez

- **Reanuncio:** `publishOffer()` marca `offering = true`; `tick()` reanuncia cada 2 s mientras haya ofertas activas y cada 15 s en reposo.
- **`spare`:** `offerNew()` crea un segundo `RTCPeerConnection` cuando el slot ya está conectado. Al abrir su DataChannel, `wire()` lo promueve a principal, retira el anterior y cierra el viejo sin tocar el juego.
- **`resume`:** `Session` acepta `params.resume` (lista de peers ya enlazados). Crea slots `joined`/`modern` en estado perdido y reabre la ventana. `CoopSessionPlugin` conserva el puente UDP si el renderer del WebView muere y relanza el motor con `bridge.peers()`; el proceso Android sigue siendo terminal.
- **Deduplicación:** el host construye `key = fingerprint + "/" + ice-ufrag`; `owners` evita que otro peer use la misma clave y `link.seen` evita responder dos veces la misma ruta.
- **Validación:** `answer()` rechaza un `peer` inválido o distinto del que respondió primero para ese enlace; `offer()` también valida el peer.
- **Sin ruta:** `notReached()` publica “Couldn’t connect to your friend, not even through the relay.” y cierra el slot; `tick()` lo invoca si el `RTCPeerConnection` falla antes de unirse.
- **`relayOnly`:** el interruptor de la pantalla pasa `relayOnly` al canal nativo; `makeLink()` usa `iceTransportPolicy: "relay"`.
- **Privacidad:** `coopPrivacy`, `coopConsentIp` y `coopConsentThirdParty` ahora dicen que los cuatro trackers de terceros reciben la IP y el `infoHash`, nunca el código.

### 5.4 Lo que ya es correcto en el puente nativo

`CoopGameBridge.kt` es esencialmente el mismo diseño que el puente oficial:

- `GAME_PORT = 7777`, `MAX_PACKET = 4096`.
- Host: un `DatagramSocket` por amigo, `toGame()` a `127.0.0.1:7777`.
- Join: bind a 7777 o efímero; el primer datagrama del juego fija la dirección.
- `setLink(false)` envía `STILL_HERE` cada 2 s y guarda paquetes; `setLink(true)` reenvía.
- `keep()` descomprime, indexa por `uint16 LE` en offset 1 y limita a 2 MiB.
- `stop()` es idempotente y libera sockets, links y timer.

`CoopSessionService.kt` mantiene el foreground service, WakeLock y WifiLock solo durante la sesión. `CoopSessionPlugin.kt` valida el código, arranca el bridge, crea el WebView, mantiene el ticker y traduce el estado.

---

## 6. Matriz de compatibilidad

| Punto | Oficial 1.3.2 | Flutter en esta rama | ¿Compatible? |
|---|---|---|---|
| Host de sala | `relay.jehu.cl` | `relay.jehu.cl` | Sí |
| Host de ICE/TURN | `relay.jehu.cl` | `relay.jehu.cl` | Sí |
| CSP del WebView | N/A (app nativa) | Relay + 4 trackers | Sí |
| Derivación PBKDF2 | 600k, `room/v2` | Igual | Sí |
| `info_hash` JSON | 20 code points | Igual | Sí |
| Path `/room/<hex>` | Hex 40 | Igual | Sí |
| Cifrado AES-GCM | Igual | Igual | Sí |
| 6 ofertas + `offer_id` | Igual | Igual | Sí |
| `to_peer_id` | Igual | Igual | Sí |
| Trackers públicos | 4 + relay | 4 + relay | Sí |
| Sockets independientes | Sí | Sí (1 s → 10 s) | Sí |
| DataChannel `game` | Igual | Igual | Sí |
| Puente UDP 7777 | Igual | Igual | Sí |
| Reanuncio 2 s / 15 s | Sí | Sí | Sí |
| `spare` / reconexión | Sí | Sí | Sí |
| `resume` | Sí | Sí (renderer) | Sí |
| Dedupe fingerprint+ufrag | Sí | Sí | Sí |
| Validación de peer | Sí | Sí | Sí |
| Error explícito sin ruta | Sí | Sí | Sí |
| `relayOnly` | Sí (test) | Sí (UI) | Sí |

**Conclusión:** el motor Flutter queda alineado con el contrato de 1.3.2 y con el método nuevo del relay. La compatibilidad inicial y las rutas de recuperación dependen ahora de que ambos lados usen `https://relay.jehu.cl`; un Worker propio con `PATH_SECRET` sigue siendo un modo separado para clientes propios.

---

## 7. Implementación aplicada

> Estado: implementado en `feature/coop-relay-1.3.2`, sin commit ni push. La matriz de pruebas cruzadas sigue pendiente de ejecución física.

1. **Una sola fuente de verdad para el relay.**  
   `RELAY_BASE = "https://relay.jehu.cl"` en `assets/coop/engine.js`; se usa tanto para `fetch` como para `socketUrl()`.

2. **CSP cerrada y sin comodines.**  
   `assets/coop/index.html` permite `https://relay.jehu.cl`, `wss://relay.jehu.cl` y los cuatro orígenes `wss://` de los trackers. Es la única lista que debe mantenerse en paralelo a `RELAY_BASE`/`TRACKERS`.

3. **Trackers y sockets independientes.**  
   Relay + cuatro trackers; cada uno con su propio `WebSocket` y backoff 1 s → 10 s. `announce`/`answer` a todos los abiertos; `trackers` cuenta los abiertos.

4. **Reanuncio.**  
   Cada 2 s mientras `offering` está activo; cada 15 s en reposo.

5. **`spare`, `resume` y deduplicación.**  
   Enlace secundario promovido al abrir; lista de peers ya enlazados para reabrir la ventana; host deduplica por `fingerprint` + `ice-ufrag`.

6. **Validación y errores.**  
   El invitado valida el `peer` de la respuesta; una respuesta ajena se rechaza. Si el `RTCPeerConnection` falla antes de unirse, se muestra el error explícito de “ni siquiera por el relay”.

7. **`relayOnly` y privacidad.**  
   Interruptor de diagnóstico en Play; el consentimiento explica que los cuatro trackers de terceros reciben IP e `infoHash`.

8. **Pruebas cruzadas obligatorias.**  
   - Flutter host ↔ oficial 1.3.2 join.
   - Oficial 1.3.2 host ↔ Flutter join.
   - Datagramas UDP idénticos en ambos sentidos.
   - Fallo del relay → STUN/directo; TURN disponible → ruta `relay`.
   - CSP: `fetch` y `WebSocket` al host nuevo permitidos.

**Estado:** puntos 1–7 y 9–10 implementados; el punto 8 queda como matriz de pruebas cruzadas a ejecutar en dispositivos.

---

## 8. Dos modos de despliegue

### Modo A — Compatibilidad con la app oficial 1.3.2

- Base: `https://relay.jehu.cl`.
- WebSocket: `wss://relay.jehu.cl/room/<hex>`.
- Todos los jugadores usan el mismo host.
- No se puede usar `PATH_SECRET`, porque la app oficial no lo conoce.
- Es el modo que permite host/invitado cruzado con 1.3.2.

### Modo B — Worker propio (independencia)

- Base: `https://<tu-worker>` (opcionalmente `/<PATH_SECRET>`).
- WebSocket: `wss://<tu-worker>/room/<hex>` o `wss://<tu-worker>/<PATH_SECRET>/room/<hex>`.
- Todos los jugadores deben usar exactamente la misma base; si uno usa el host oficial y otro tu Worker, no se encuentran.
- La app oficial **no** puede unirse a una sala con `PATH_SECRET`; ese modo sirve solo para tus clientes.
- El Worker debe implementar:
  - `GET /` → `{"iceServers":[...]}`;
  - `GET /room/<40 hex>` con upgrade WebSocket;
  - reenvío de mensajes y `to_peer_id`;
  - `GET /healthz` (opcional, propio).
- Sin TURN configurado, devuelve `[]` y solo hay rutas directas/STUN.

### Modo C — Híbrido

No es posible hacer que la app oficial use tu Worker sin recompilarla. Para interoperar con ella, tu cliente debe hablar con `relay.jehu.cl`; tu Worker propio puede seguir existiendo para pruebas o para un modo “solo mis clientes”. No mezclar bases en una misma partida.

---

## 9. Pruebas de aceptación propuestas

### 9.1 Relay

- [ ] `GET https://relay.jehu.cl/` → 200, JSON, `iceServers` lista.
- [ ] `GET /room/<40 hex>` sin upgrade → 426.
- [ ] WebSocket a `/room/<hex>` → abre y responde al `announce` con `interval:120`.
- [ ] Dos clientes en la misma sala → la oferta llega al otro; la respuesta con `to_peer_id` solo al invitado.
- [ ] Salas distintas → no se cruzan.
- [ ] `info_hash` ajeno → se descarta.
- [ ] Mensaje basura / binario → no rompe la sala.
- [ ] Rate limit / cierre 1008 / 1009 (si se prueba el Worker propio).

### 9.2 Motor

- [ ] Vector PBKDF2 conocido → mismo `infoHash` hex.
- [ ] `JSON.stringify` del `info_hash` → 20 code points, no Base64.
- [ ] 6 ofertas con el mismo SDP y distinto `offer_id`.
- [ ] Host responde una sola vez por `fingerprint`+`ufrag`.
- [ ] DataChannel `game` no ordenado, `maxRetransmits: 0`.
- [ ] `relayOnly` → `iceTransportPolicy: "relay"`.
- [ ] Fallo de `fetch` ICE → solo STUN, log “direct routes only”.
- [ ] Ruta `direct` vs `relay` detectada por `getStats`.

### 9.3 Juego / Android

- [ ] Host: socket por amigo, envío a `127.0.0.1:7777`.
- [ ] Join: 7777 o puerto alternativo; primer datagrama fija destino.
- [ ] `STILL_HERE` cada 2 s al perder enlace; retención 2 MiB; flush 32 KiB/50 ms.
- [ ] Servicio en primer plano, WakeLock y WifiLock solo durante la sesión.
- [ ] Detener dos veces no deja sockets, locks ni servicio huérfanos.
- [ ] Pérdida de Activity/WebView → estado terminal, no falso “conectado”.

### 9.4 Cruzadas

- [ ] Flutter host ↔ oficial 1.3.2 join.
- [ ] Oficial 1.3.2 host ↔ Flutter join.
- [ ] Ambos sentidos con mods activos y con el juego dentro.
- [ ] Reconexión tras 10–30 s de corte.
- [ ] NAT restrictivo/CGNAT → TURN.
- [ ] Relay caído → directo/STUN (y error claro si no hay ruta).

---

## 10. Riesgos y preguntas abiertas

- **El host antiguo sigue vivo hoy, pero no es el canónico.** No basar la compatibilidad a largo plazo en `workers.dev`.
- **No hay contrato público de disponibilidad, límites ni retención** de `relay.jehu.cl`. Es infraestructura de terceros.
- **El código de sala tiene 40 bits.** Es el límite del protocolo; no cambia con el host nuevo.
- **La CSP es el fallo más probable** si solo se cambia `engine.js`: el WebView bloqueará el dominio nuevo. En esta rama ya se actualizó; cualquier cambio futuro de relay/trackers debe tocar también la CSP.
- **Con los cuatro trackers, la superficie de privacidad aumenta.** Reciben la IP y el `infoHash`; el código y el SDP siguen cifrados. La UI y el consentimiento ya lo explican.
- **El relay sigue siendo el punto de encuentro canónico con 1.3.2.** Los trackers son respaldo y también permiten encontrar clientes que solo usan trackers; si todos caen y el relay falla, no hay encuentro.
- **El `PATH_SECRET` de un Worker propio no es compatible con la app oficial.** Sirve para tus clientes, no para salas cruzadas.
- **Las credenciales TURN son efímeras.** El cliente oficial las cachea 30 min; el Worker propio las cachea 10 min con TTL 1 h. Si se cambia el TTL, revisar la caché del cliente.
- **No hay versión de protocolo negociada en la sala.** La compatibilidad depende de que ambos lados usen el mismo host y el mismo contrato.
- **La recuperación tras muerte del proceso Android sigue siendo terminal.** `resume` cubre la recreación del renderer/WebView con el puente nativo vivo, no la muerte del proceso.

---

## 11. Referencias internas

### APK oficial analizada

- Archivo: `CoopModLoader-Android-1.3.2.apk`
- Paquete: `com.coopmodloader.app`
- Versión: `1.3.2` (`versionCode 1030299`)
- SHA-256: `fd725df46f627a60c2bce51e0ab341421e42ecb11340bcb974601b764e495cb7`
- Bundle: `assets/public/assets/index-BNam0SXB.js`
  - `Fl = "https://relay.jehu.cl"` (1.3.2)
  - `Fl = "https://coop-mod-loader-relay.jehu-cl.workers.dev"` (1.3.1)
  - `Wg()` construye `wss://.../room/<hex>`
  - `Ul` señalización multi-socket
  - `bA` sesión/WebRTC
  - `Cn` STUN base
  - `Qc` trackers públicos

### Cliente Flutter analizado

- Repo: `sm64cdpy.releases`
- Versión: `1.9.4+32`
- Rama: `feature/coop-relay-1.3.2` (sin commit ni push).
- `assets/coop/engine.js` — `RELAY_BASE`, `TRACKERS`, `Signalling` multi-socket, `spare`, `resume`, dedupe y validación.
- `assets/coop/index.html` — CSP nueva con relay y 4 trackers, sin comodines.
- `assets/coop/engine.js` — derivación PBKDF2, `iceServers()`, ofertas/respuestas.
- `android/.../CoopGameBridge.kt` — constantes UDP y `peers()` para `resume`.
- `android/.../CoopSessionPlugin.kt` — regex de código, arranque, `activeStart`, `recoverWebView`, puente JS.
- `lib/services/coop_session_service.dart` — `relayOnly` y `resume` en el canal.
- `lib/presentation/providers/coop_session_provider.dart` — inicio de sesión con `relayOnly`/`resume`.
- `lib/presentation/screens/coop_session_screen.dart` — interruptor `relayOnly` y paso a `start()`.
- `lib/l10n/app_*.arb` y `app_localizations_*.dart` — textos de privacidad y diagnóstico.
- `lib/domain/entities/coop_session.dart` — normalización/validación.

### Documentación existente

- `docs/PLAY_2P2_IMPLEMENTATION_PLAN.md` — arquitectura, estados, privacidad y criterios de aceptación.
- `launcher-coopdx/docs/PROTOCOL.md` — contrato observado completo, incluido el `info_hash` binario y el puente UDP.
- `play-cloudflare/coop-relay-worker/README.md` — Worker propio, `GET /`, `/room/<hex>`, `PATH_SECRET`, TURN.
- `play-cloudflare/coop-relay-worker/src/index.js` — implementación de referencia del Worker.

---

## Apéndice A — Prueba mínima de sala contra el host nuevo

```bash
# 1. ICE/TURN
curl -sS https://relay.jehu.cl/ | jq .

# 2. Sala (debe dar 426 sin upgrade)
curl -sS -i https://relay.jehu.cl/room/0000000000000000000000000000000000000000

# 3. WebSocket + announce, con la derivación real (Node 22+)
node --input-type=module - <<'EOF'
import crypto from 'node:crypto';

const code = 'K7QD-9XPA';
const normalized = code.toUpperCase().replace(/[^A-Z0-9]/g, '');
const dk = crypto.pbkdf2Sync(
  Buffer.from(normalized, 'utf8'),
  Buffer.from('coop-mod-loader/room/v2', 'utf8'),
  600000,
  52,
  'sha256',
);
const infoBytes = dk.subarray(0, 20);
const hex = [...infoBytes].map((b) => b.toString(16).padStart(2, '0')).join('');
const info = [...infoBytes].map((b) => String.fromCharCode(b)).join('');

const ws = new WebSocket(`wss://relay.jehu.cl/room/${hex}`);
ws.onopen = () => ws.send(JSON.stringify({
  action: 'announce',
  info_hash: info,
  peer_id: 'A'.repeat(20),
  numwant: 1,
  uploaded: 0,
  downloaded: 0,
  left: 1,
  event: 'started',
  offers: [],
}));
ws.onmessage = (event) => console.log(event.data);
ws.onerror = (event) => console.error(event.message ?? event);
EOF
```

> `info_hash` viaja como string binario de 20 code points; el hex solo se usa en el path. No usar Base64 ni `'a'.repeat(40)` en una prueba real.

## Apéndice B — Diferencia resumida entre el motor oficial y el Flutter

| Capacidad | Oficial 1.3.2 | Flutter en esta rama |
|---|---|---|
| Relay base | `relay.jehu.cl` | `relay.jehu.cl` |
| CSP | N/A | Relay + 4 trackers |
| Trackers públicos | 4 | 4 |
| Sockets de señalización | Relay + 4 trackers | Relay + 4 trackers |
| Reanuncio de ofertas | 15 s / 2 s activo | 15 s / 2 s activo |
| Enlace `spare` | Sí | Sí |
| `resume` | Sí | Sí (renderer) |
| Dedupe host | fingerprint + ufrag | fingerprint + ufrag |
| Validación de peer | Sí | Sí |
| Error sin ruta | Sí | Sí |
| DataChannel `game` | Sí | Sí |
| Puente UDP | Sí | Sí |
| Servicio/locks | Sí | Sí |
| `relayOnly` | Sí | Sí (UI) |

---

**Estado:** implementación terminada en `feature/coop-relay-1.3.2`, sin commit ni push. Se actualizaron `assets/coop/engine.js`, `assets/coop/index.html`, el puente Android, la pantalla Play, las traducciones y la documentación. `dart format` se aplicó a los archivos modificados; `flutter analyze`/`flutter test` y la matriz cruzada host/invitado contra Coop Mod Loader 1.3.2 quedan pendientes porque este entorno no tiene Flutter SDK.
