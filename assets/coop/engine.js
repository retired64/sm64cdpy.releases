(() => {
  "use strict";

  // Single source of truth for the relay. Keep in sync with the connect-src
  // policy in index.html; the relay serves both ICE credentials (HTTPS) and
  // the room WebSocket (WSS).
  const RELAY_BASE = "https://relay.jehu.cl";
  const TRACKERS = [
    "wss://tracker.openwebtorrent.com",
    "wss://tracker.webtorrent.dev",
    "wss://tracker.novage.com.ua/announce",
    "wss://tracker.peerweb.site/announce",
  ];
  const ICE = [
    { urls: "stun:stun.l.google.com:19302" },
    { urls: "stun:stun.cloudflare.com:3478" },
  ];

  const encoder = new TextEncoder();
  const HELLO = 1, PING = 2, PONG = 3, LEAVE = 4;
  const VERSION = 2, MAX_PACKET = 4096, MAX_BUFFERED = 65536;
  const MAX_PEERS = 15, MAX_OFFERS = 6, MAX_OFFER_IDS = 24;
  const MAX_RETIRED = 32, MAX_OWNERS = 1024;
  const JOIN_TIMEOUT = 90000, LOST_TIMEOUT = 60000;
  const RETRY_FAST = 6000, RETRY_SLOW = 10000;
  const PING_MS = 500, SILENCE_MS = 2000;
  const ICE_CACHE_MS = 30 * 60 * 1000;
  const ICE_RETRY_MS = 30 * 1000;
  const CHANNEL = "game";
  const CHANNEL_OPTIONS = { ordered: false, maxRetransmits: 0 };

  const api = {
    publish: state => NativeCoop.publish(JSON.stringify(state)),
    packet: (peer, bytes) => NativeCoop.packet(peer, to64(bytes), Date.now()),
    open: peer => NativeCoop.peerOpen(peer),
    close: peer => NativeCoop.peerClose(peer),
    link: (peer, up) => NativeCoop.setLink(peer, up),
    log: line => NativeCoop.log(String(line).slice(0, 500)),
    fail: line => NativeCoop.failed(String(line).slice(0, 300)),
  };

  function binary(bytes) {
    let value = "";
    for (let i = 0; i < bytes.length; i++) value += String.fromCharCode(bytes[i]);
    return value;
  }
  const to64 = bytes => btoa(binary(bytes));
  const from64 = value => Uint8Array.from(atob(value), c => c.charCodeAt(0));
  const randomId = () => binary(crypto.getRandomValues(new Uint8Array(20)).map(v => 65 + (v % 26)));
  const short = value => String(value).slice(0, 6);

  function validPeer(value) {
    return typeof value === "string" && value.length > 0 && value.length <= 64 &&
      !/[\u0000-\u001f\u007f]/.test(value);
  }

  const relayWsBase = () => RELAY_BASE.replace(/^http/, "ws").replace(/\/+$/, "");

  function socketUrl(infoHash) {
    const hex = [...infoHash].map(c => c.charCodeAt(0).toString(16).padStart(2, "0")).join("");
    return `${relayWsBase()}/room/${hex}`;
  }

  async function room(code) {
    const input = await crypto.subtle.importKey("raw", encoder.encode(code), "PBKDF2", false, ["deriveBits"]);
    const bits = new Uint8Array(await crypto.subtle.deriveBits({
      name: "PBKDF2", hash: "SHA-256", salt: encoder.encode("coop-mod-loader/room/v2"), iterations: 600000,
    }, input, 416));
    return {
      infoHash: binary(bits.subarray(0, 20)),
      key: await crypto.subtle.importKey("raw", bits.slice(20), "AES-GCM", false, ["encrypt", "decrypt"]),
    };
  }

  async function seal(roomKey, text) {
    const iv = crypto.getRandomValues(new Uint8Array(12));
    const body = new Uint8Array(await crypto.subtle.encrypt({ name: "AES-GCM", iv }, roomKey.key, encoder.encode(text)));
    const result = new Uint8Array(iv.length + body.length);
    result.set(iv); result.set(body, iv.length);
    return to64(result);
  }

  async function unseal(roomKey, text) {
    try {
      const value = from64(text);
      const clear = await crypto.subtle.decrypt({ name: "AES-GCM", iv: value.slice(0, 12) }, roomKey.key, value.slice(12));
      return new TextDecoder().decode(clear);
    } catch (_) { return null; }
  }

  const sdpField = (sdp, field) => sdp.match(new RegExp(`^a=${field}:(.+)$`, "m"))?.[1]?.trim() ?? "";

  class Signalling {
    constructor(infoHash, peerId, events) {
      this.infoHash = infoHash; this.peerId = peerId; this.events = events;
      this.offers = []; this.conns = new Map(); this.closed = false; this.timer = null;
    }

    start() {
      this.connect(socketUrl(this.infoHash));
      for (const tracker of TRACKERS) this.connect(tracker);
      this.timer = setInterval(() => this.announce(), 15000);
    }

    connect(url) {
      if (this.closed) return;
      const existing = this.conns.get(url);
      if (existing?.socket && (existing.socket.readyState === WebSocket.OPEN || existing.socket.readyState === WebSocket.CONNECTING)) return;
      const entry = existing ?? { socket: null, retry: 1000, timer: null };
      if (entry.timer) clearTimeout(entry.timer);
      entry.timer = null;
      entry.socket = null;
      this.conns.set(url, entry);
      let socket;
      try {
        socket = new WebSocket(url);
      } catch (error) {
        api.log(`couldn't open ${new URL(url).host} (${error.message})`);
        const delay = entry.retry;
        entry.retry = Math.min(delay * 2, 10000);
        entry.timer = setTimeout(() => {
          entry.timer = null;
          this.connect(url);
        }, delay);
        return;
      }
      entry.socket = socket;
      socket.onopen = () => {
        if (entry.socket !== socket) return;
        entry.retry = 1000;
        this.announce(socket);
        this.events.status(this.openCount());
      };
      socket.onmessage = event => this.receive(event);
      socket.onclose = () => {
        if (entry.socket !== socket) return;
        entry.socket = null;
        this.events.status(this.openCount());
        if (this.closed) return;
        const delay = entry.retry;
        entry.retry = Math.min(delay * 2, 10000);
        entry.timer = setTimeout(() => {
          entry.timer = null;
          this.connect(url);
        }, delay);
      };
      socket.onerror = () => {};
    }

    openCount() {
      let count = 0;
      for (const entry of this.conns.values()) {
        if (entry.socket?.readyState === WebSocket.OPEN) count++;
      }
      return count;
    }

    receive(event) {
      let message;
      try { message = JSON.parse(String(event.data)); } catch (_) { return; }
      if (!message || message.info_hash !== this.infoHash || message.peer_id === this.peerId) return;
      const peer = String(message.peer_id ?? "");
      if (!validPeer(peer)) return;
      if (message.offer?.sdp) this.events.offer(peer, message.offer.sdp, String(message.offer_id ?? ""));
      if (message.answer?.sdp) this.events.answer(peer, message.answer.sdp, String(message.offer_id ?? ""));
    }

    setOffers(offers, publish = true) {
      this.offers = offers.map(v => ({ offer: { type: "offer", sdp: v.sdp }, offer_id: v.id }));
      if (publish) this.announce();
    }

    announce(onlySocket) {
      const payload = JSON.stringify({
        action: "announce", info_hash: this.infoHash, peer_id: this.peerId,
        numwant: this.offers.length || 10, uploaded: 0, downloaded: 0,
        left: 1, event: "started", offers: this.offers,
      });
      const targets = onlySocket
        ? [onlySocket]
        : [...this.conns.values()].map(entry => entry.socket).filter(socket => socket?.readyState === WebSocket.OPEN);
      for (const socket of targets) {
        try { socket.send(payload); } catch (_) { /* another socket keeps working */ }
      }
    }

    answer(peer, offerId, sdp) {
      const payload = JSON.stringify({
        action: "announce", info_hash: this.infoHash, peer_id: this.peerId,
        to_peer_id: peer, answer: { type: "answer", sdp }, offer_id: offerId,
      });
      for (const entry of this.conns.values()) {
        if (entry.socket?.readyState !== WebSocket.OPEN) continue;
        try { entry.socket.send(payload); } catch (_) { /* another socket keeps working */ }
      }
    }

    close() {
      this.closed = true;
      clearInterval(this.timer);
      this.timer = null;
      for (const entry of this.conns.values()) {
        if (entry.timer) clearTimeout(entry.timer);
        entry.timer = null;
        entry.socket?.close();
        entry.socket = null;
      }
      this.conns.clear();
    }
  }

  function gather(pc, timeout, relayAvailable) {
    return new Promise(resolve => {
      let srflx = false, relay = false, settle;
      const done = () => {
        clearTimeout(limit); clearTimeout(settle);
        pc.removeEventListener("icecandidate", candidate);
        pc.removeEventListener("icegatheringstatechange", state);
        resolve();
      };
      const limit = setTimeout(done, timeout);
      const candidate = event => {
        srflx ||= event.candidate?.type === "srflx";
        relay ||= event.candidate?.type === "relay";
        if ((relay || (srflx && !relayAvailable)) && settle === undefined) settle = setTimeout(done, 300);
      };
      const state = () => { if (pc.iceGatheringState === "complete") done(); };
      pc.addEventListener("icecandidate", candidate);
      pc.addEventListener("icegatheringstatechange", state);
    });
  }

  async function route(pc) {
    try {
      const stats = await pc.getStats(); let selected, answer = null;
      stats.forEach(v => { if (v.type === "transport" && v.selectedCandidatePairId) selected = v.selectedCandidatePairId; });
      stats.forEach(v => {
        if (v.type !== "candidate-pair" || !(v.id === selected || (!selected && v.nominated && v.state === "succeeded"))) return;
        const local = stats.get(v.localCandidateId), remote = stats.get(v.remoteCandidateId);
        answer = local?.candidateType === "relay" || remote?.candidateType === "relay" ? "relay" : "direct";
      });
      return answer;
    } catch (_) { return null; }
  }

  class Session {
    constructor(params) {
      this.mode = params.mode; this.code = params.code; this.relayOnly = !!params.relayOnly;
      this.resume = Array.isArray(params.resume) ? params.resume.filter(validPeer).slice(0, MAX_PEERS) : [];
      this.self = randomId(); this.slots = new Map(); this.chains = new Map();
      this.offers = new Map(); this.owners = new Map();
      this.state = { mode: this.mode, code: this.code, phase: "starting", friends: [], trackers: 0, message: null };
      this.started = Date.now(); this.gameIn = false; this.stopped = false; this.leaving = false;
      this.offering = false; this.lastAnnounce = 0; this.ice = null; this.signal = null; this.room = null;
    }

    publish(patch = {}) {
      this.state = { ...this.state, ...patch, friends: [...this.slots.values()].filter(v => v.joined).map(v => ({
        id: v.id, route: v.route, reconnecting: v.lostAt !== null, game: v.game,
      })) };
      api.publish(this.state);
    }

    newSlot(id) {
      const now = Date.now();
      const value = {
        id, link: null, spare: null, joined: false, modern: false, leaving: false,
        firstSeen: now, lastHeard: now, lastPing: 0, lostAt: null, route: null,
        game: null, attempts: 0, nextAttempt: 0, retired: new Set(),
      };
      this.slots.set(id, value);
      return value;
    }

    short(id) { return short(id); }

    async start() {
      this.room = await room(this.code);
      this.signal = new Signalling(this.room.infoHash, this.self, {
        offer: (peer, sdp, id) => this.chain(peer, () => this.offer(peer, sdp, id)),
        answer: (peer, sdp, id) => this.answer(peer, sdp, id).catch(e => api.log(`answer failed (${e.message})`)),
        status: trackers => this.publish({ trackers }),
      });
      this.signal.start();

      for (const id of this.resume) {
        const value = this.newSlot(id);
        value.joined = value.modern = true;
        value.lostAt = Date.now();
        value.nextAttempt = Date.now();
        if (this.mode === "host") api.open(id);
        api.link(id, false);
      }

      if (this.mode === "host") {
        this.publish({ phase: this.slots.size ? "connected" : "waiting" });
      } else if (this.resume.length) {
        this.publish({ phase: "connected" });
        for (const value of [...this.slots.values()]) this.attempt(value);
      } else {
        this.publish({ phase: "connecting" });
        await this.offerNew(this.newSlot("host"));
      }
    }

    async iceServers() {
      const cacheMs = this.ice?.degraded ? ICE_RETRY_MS : ICE_CACHE_MS;
      if (this.ice && Date.now() - this.ice.at < cacheMs) return this.ice.servers;
      let servers = ICE;
      let degraded = false;
      try {
        const data = await (await fetch(RELAY_BASE, { signal: AbortSignal.timeout(4000) })).json();
        servers = [...ICE, ...(data.iceServers ?? [])];
        degraded = servers.length <= ICE.length;
      } catch (_) {
        degraded = true;
        api.log("relay logins unavailable; direct routes only");
      }
      this.ice = { servers, at: Date.now(), degraded };
      return servers;
    }

    relayed() { return (this.ice?.servers.length ?? 0) > ICE.length; }

    makeLink(slot, fingerprint = "") {
      const pc = new RTCPeerConnection({
        iceServers: this.ice?.servers ?? ICE,
        iceTransportPolicy: this.relayOnly ? "relay" : "all",
      });
      const link = {
        pc, dc: null, fingerprint, generation: 0, answered: 0,
        answeredAt: 0, answeredPeer: null, answeredData: null, seen: new Set(),
      };
      pc.onconnectionstatechange = () => this.check(slot);
      pc.oniceconnectionstatechange = () => this.check(slot);
      return link;
    }

    wire(slot, link, channel) {
      link.dc = channel; channel.binaryType = "arraybuffer";
      channel.onopen = async () => {
        if (this.slots.get(slot.id) !== slot) return;
        if (slot.spare === link) {
          const old = slot.link;
          slot.link = link; slot.spare = null;
          this.retire(slot, old);
          old?.pc.close();
          this.log(`${short(slot.id)}: moved to the new connection`);
        }
        if (slot.link !== link) return;
        this.control(link, [HELLO, VERSION]);
        if (this.mode === "host" && !slot.joined) api.open(slot.id);
        slot.joined = true;
        slot.route = await route(link.pc);
        slot.lostAt = null; slot.attempts = 0; slot.nextAttempt = 0;
        this.offering = false;
        this.signal?.setOffers([], false);
        api.link(slot.id, true);
        this.publish({ phase: this.mode === "join" ? "connected" : this.state.phase, message: null });
        this.check(slot);
      };
      channel.onmessage = event => this.receive(slot, link, new Uint8Array(event.data));
      channel.onclose = () => this.closed(slot, link);
    }

    closed(slot, link) {
      if (this.slots.get(slot.id) !== slot) return;
      if (slot.spare === link) {
        slot.spare = null;
        return;
      }
      if (slot.link === link) this.check(slot);
    }

    control(link, bytes) {
      try {
        if (link?.dc?.readyState === "open") link.dc.send(new Uint8Array(bytes));
      } catch (_) { /* the link is closing; the reconnection path handles it */ }
    }

    receive(slot, link, bytes) {
      if (bytes.length > MAX_PACKET || this.slots.get(slot.id) !== slot) return;
      slot.lastHeard = Date.now();
      if (bytes[0] === 120) api.packet(slot.id, bytes);
      else if (bytes[0] === HELLO) slot.modern = true;
      else if (bytes[0] === PING && bytes.length >= 5) {
        this.control(link, [PONG, bytes[1], bytes[2], bytes[3], bytes[4]]);
        if (bytes.length >= 6 && slot.game !== (bytes[5] === 1)) {
          slot.game = bytes[5] === 1;
          this.publish();
        }
      } else if (bytes[0] === LEAVE) {
        slot.leaving = true;
        this.drop(slot, "they left");
        return;
      }
      if (slot.lostAt !== null) this.back(slot).catch(e => this.log(`back failed (${e.message})`));
    }

    nativePacket(peer, bytes) {
      const channel = this.slots.get(peer)?.link?.dc;
      try {
        if (channel?.readyState === "open" && channel.bufferedAmount < MAX_BUFFERED) channel.send(bytes);
      } catch (_) { /* the next heartbeat/reconnect reports the loss */ }
    }

    async offerNew(slot) {
      await this.iceServers();
      const link = this.makeLink(slot);
      if (slot.link && slot.joined) {
        slot.spare?.pc.close();
        slot.spare = link;
      } else {
        slot.link?.pc.close();
        slot.link = link;
      }
      this.wire(slot, link, link.pc.createDataChannel(CHANNEL, CHANNEL_OPTIONS));
      try {
        const waiting = gather(link.pc, slot.joined ? 3000 : 5000, this.relayed());
        await link.pc.setLocalDescription(await link.pc.createOffer({ iceRestart: slot.joined }));
        await waiting;
        if (slot.link !== link && slot.spare !== link) return;
        await this.publishOffer(link);
        if (slot.joined) this.log(`${short(slot.id)}: building a new connection`);
      } catch (error) {
        this.log(`couldn't make an offer (${error.message})`);
      }
    }

    async publishOffer(link) {
      if (!this.room || !this.signal) return;
      const generation = ++link.generation;
      const encrypted = await seal(this.room, link.pc.localDescription.sdp);
      const ids = Array.from({ length: MAX_OFFERS }, randomId);
      for (const id of ids) this.offers.set(id, { link, generation });
      while (this.offers.size > MAX_OFFER_IDS) this.offers.delete(this.offers.keys().next().value);
      this.signal.setOffers(ids.map(id => ({ id, sdp: encrypted })));
      this.offering = true;
      this.lastAnnounce = Date.now();
    }

    async answer(peer, encrypted, id) {
      if (this.mode !== "join") return;
      if (!validPeer(peer)) {
        this.log("answer from an invalid peer");
        return;
      }
      const found = this.offers.get(id), link = found?.link;
      if (!found || !link || found.generation !== link.generation || link.pc.signalingState !== "have-local-offer") return;
      if (link.answeredPeer && link.answeredPeer !== peer) {
        this.log(`${short(peer)}: answer from an unexpected peer`);
        return;
      }
      const sdp = await unseal(this.room, encrypted);
      if (!sdp || link.answered === link.generation) return;
      link.answered = link.generation;
      link.answeredAt = Date.now();
      link.answeredPeer = peer;
      this.offering = false;
      this.signal?.setOffers([], false);
      try {
        await link.pc.setRemoteDescription({ type: "answer", sdp });
        this.log(`${short(peer)}: host answered`);
      } catch (error) {
        this.log(`couldn't use the host's answer (${error.message})`);
      }
    }

    chain(peer, operation) {
      const previous = this.chains.get(peer) ?? Promise.resolve();
      const next = previous.then(operation).catch(error => {
        this.log(`${short(peer)}: offer failed (${error.message})`);
      });
      this.chains.set(peer, next);
    }

    async offer(peer, encrypted, offerId) {
      if (this.mode !== "host" || !this.room || this.stopped) return;
      if (!validPeer(peer)) return;
      const sdp = await unseal(this.room, encrypted);
      if (!sdp) return;
      const fingerprint = sdpField(sdp, "fingerprint");
      const ufrag = sdpField(sdp, "ice-ufrag");
      if (!fingerprint || !ufrag) return;
      const key = `${fingerprint}/${ufrag}`;
      const owner = this.owners.get(key);
      if (owner && owner !== peer) return;
      this.owners.set(key, peer);
      while (this.owners.size > MAX_OWNERS) this.owners.delete(this.owners.keys().next().value);

      let slot = this.slots.get(peer);
      if (!slot && this.slots.size >= MAX_PEERS) return;
      if (slot?.retired.has(fingerprint)) return;

      if (slot) {
        for (const existing of [slot.link, slot.spare]) {
          if (!existing) continue;
          if (existing.answered?.key === key) {
            this.signal?.answer(peer, offerId, existing.answered.sealed);
            return;
          }
          if (existing.seen.has(key)) return;
        }
        for (const existing of [slot.link, slot.spare]) {
          if (existing && existing.fingerprint === fingerprint) {
            existing.seen.add(key);
            this.log(`${short(peer)}: new route offer (${ufrag.slice(0, 4)}), answering`);
            await this.renegotiate(slot, existing, sdp, key, offerId);
            return;
          }
        }
      }

      if (!slot) {
        slot = this.newSlot(peer);
        this.log(`friend ${short(peer)} is connecting`);
      }

      const link = this.makeLink(slot, fingerprint);
      link.seen.add(key);
      if (slot.link && slot.joined) {
        this.retire(slot, slot.spare);
        slot.spare?.pc.close();
        slot.spare = link;
      } else {
        slot.link?.pc.close();
        slot.link = link;
      }
      link.pc.ondatachannel = event => this.wire(slot, link, event.channel);
      await link.pc.setRemoteDescription({ type: "offer", sdp });
      const waiting = gather(link.pc, slot.joined ? 3000 : 5000, this.relayed());
      await link.pc.setLocalDescription(await link.pc.createAnswer());
      await waiting;
      await this.sendAnswer(peer, link, key, offerId);
    }

    async renegotiate(slot, link, sdp, key, offerId) {
      const pc = link.pc;
      pc.setConfiguration({ ...pc.getConfiguration(), iceServers: await this.iceServers() });
      await pc.setRemoteDescription({ type: "offer", sdp });
      const waiting = gather(pc, 3000, this.relayed());
      await pc.setLocalDescription(await pc.createAnswer());
      await waiting;
      await this.sendAnswer(slot.id, link, key, offerId);
    }

    async sendAnswer(peer, link, key, offerId) {
      if (!this.room) return;
      const sealed = await seal(this.room, link.pc.localDescription.sdp);
      link.answered = { key, sealed };
      this.signal?.answer(peer, offerId, sealed);
    }

    retire(slot, link) {
      if (!link?.fingerprint) return;
      slot.retired.add(link.fingerprint);
      while (slot.retired.size > MAX_RETIRED) slot.retired.delete(slot.retired.values().next().value);
    }

    up(slot) {
      const link = slot.link;
      if (!link || link.dc?.readyState !== "open") return false;
      const state = link.pc.connectionState;
      if (state === "failed" || state === "closed") return false;
      return slot.modern ? Date.now() - slot.lastHeard <= SILENCE_MS : state !== "disconnected";
    }

    check(slot) {
      if (!slot.joined || this.stopped || slot.leaving) return;
      const up = this.up(slot);
      if (!up && slot.lostAt === null) this.lost(slot, slot.link?.dc?.readyState === "open" ? "quiet" : "closed");
      else if (up && slot.lostAt !== null) this.back(slot).catch(e => this.log(`back failed (${e.message})`));
    }

    lost(slot, why) {
      slot.lostAt = Date.now();
      slot.attempts = 0;
      slot.nextAttempt = slot.lostAt;
      api.link(slot.id, false);
      this.log(`${short(slot.id)}: link lost (${why}), holding their place`);
      this.publish(this.mode === "join" ? { phase: "reconnecting" } : {});
    }

    async back(slot) {
      const lostAt = slot.lostAt;
      if (lostAt === null) return;
      slot.lostAt = null; slot.attempts = 0; slot.nextAttempt = 0;
      api.link(slot.id, true);
      const info = slot.link ? await route(slot.link.pc).catch(() => null) : null;
      if (info?.route) slot.route = info.route;
      this.log(`${short(slot.id)}: back after ${((Date.now() - lostAt) / 1000).toFixed(1)} s`);
      this.publish(this.mode === "join" ? { phase: "connected", message: null } : { message: null });
    }

    attempt(slot) {
      const spare = slot.spare;
      const state = spare?.pc.connectionState;
      if (spare?.answeredAt && state !== "failed" && state !== "closed") {
        const until = spare.answeredAt + RETRY_SLOW;
        if (Date.now() < until) {
          slot.nextAttempt = until;
          return;
        }
      }
      const attempts = slot.attempts++;
      const noLink = !slot.link || slot.link.dc?.readyState !== "open" || slot.link.pc.connectionState === "closed";
      const useNew = slot.modern && (noLink || attempts >= 2);
      if (noLink && !slot.modern) return;
      slot.nextAttempt = Date.now() + (useNew ? RETRY_SLOW : RETRY_FAST);
      if (useNew) this.offerNew(slot);
      else this.restart(slot);
    }

    async restart(slot) {
      const link = slot.link;
      if (!link) return;
      const pc = link.pc;
      try {
        if (pc.signalingState === "have-local-offer") await pc.setLocalDescription({ type: "rollback" });
        pc.setConfiguration({ ...pc.getConfiguration(), iceServers: await this.iceServers() });
        const waiting = gather(pc, 3000, this.relayed());
        await pc.setLocalDescription(await pc.createOffer({ iceRestart: true }));
        await waiting;
        if (slot.link !== link || slot.lostAt === null) return;
        await this.publishOffer(link);
        this.log(`${short(slot.id)}: asked for a new route`);
      } catch (error) {
        this.log(`${short(slot.id)}: couldn't ask for a new route (${error.message})`);
      }
    }

    tick() {
      if (this.stopped) return;
      const now = Date.now();
      if (this.offering && now - this.lastAnnounce >= 2000) {
        this.lastAnnounce = now;
        this.signal?.announce();
      }
      if (this.mode === "join" && this.state.phase === "connecting" && now - this.started > JOIN_TIMEOUT) {
        return this.fail("Couldn’t find your friend. Check the code and that they are hosting.");
      }
      for (const slot of [...this.slots.values()]) {
        if (!slot.joined) {
          if (slot.link?.pc.connectionState === "failed") this.notReached(slot);
          else if (this.mode === "host" && now - slot.firstSeen > LOST_TIMEOUT) this.drop(slot, "never connected");
          continue;
        }
        if (slot.link?.dc?.readyState === "open" && slot.modern && now - slot.lastPing >= PING_MS) {
          slot.lastPing = now;
          const time = performance.now() >>> 0;
          this.control(slot.link, [PING, time & 255, (time >>> 8) & 255, (time >>> 16) & 255, time >>> 24, this.gameIn ? 1 : 0]);
        }
        this.check(slot);
        if (slot.lostAt !== null) {
          if (now - slot.lostAt > LOST_TIMEOUT) {
            this.drop(slot, `no route back within ${LOST_TIMEOUT / 1000} s`);
            continue;
          }
          if (this.mode === "join" && now >= slot.nextAttempt) this.attempt(slot);
        }
      }
    }

    drop(slot, reason) {
      if (this.slots.get(slot.id) !== slot) return;
      this.log(`${short(slot.id)}: dropped (${reason})`);
      this.slots.delete(slot.id);
      slot.link?.pc.close();
      slot.spare?.pc.close();
      this.chains.delete(slot.id);
      for (const [id, offer] of [...this.offers]) {
        if (offer.link === slot.link || offer.link === slot.spare) this.offers.delete(id);
      }
      api.close(slot.id);
      if (this.mode === "host") {
        this.publish({ phase: this.slots.size ? "connected" : "waiting" });
      } else if (this.state.phase === "connected" || this.state.phase === "reconnecting") {
        this.fail(slot.leaving ? "Your friend stopped hosting." : "The connection to your friend was lost.");
      }
    }

    notReached(slot) {
      if (this.mode === "join") {
        this.fail("Couldn’t connect to your friend, not even through the relay.");
      }
      this.drop(slot, "no route found");
    }

    fail(message) {
      this.publish({ phase: "failed", message });
      api.fail(message);
    }

    async stop() {
      if (this.stopped || this.leaving) return;
      this.leaving = true;
      const links = [...this.slots.values()].flatMap(slot => [slot.link, slot.spare]).filter(link => link?.dc?.readyState === "open");
      for (const link of links) this.control(link, [LEAVE]);
      if (links.length) await new Promise(resolve => setTimeout(resolve, links.every(link => !link.dc?.bufferedAmount) ? 100 : 400));
      this.stopped = true;
      this.signal?.close();
      this.signal = null;
      for (const slot of this.slots.values()) {
        slot.link?.pc.close();
        slot.spare?.pc.close();
        api.close(slot.id);
      }
      this.slots.clear();
      this.offers.clear();
      this.chains.clear();
      this.publish({ phase: "stopped" });
    }
  }

  let active = null;
  window.coopEngine = {
    async start(params) {
      try {
        if (active) await active.stop();
        active = new Session(params);
        await active.start();
      } catch (e) {
        api.fail(e?.message ?? String(e));
      }
    },
    async stop() {
      const old = active;
      active = null;
      if (old) await old.stop();
    },
    tick() { active?.tick(); },
    setGameIn(value) { if (active) active.gameIn = !!value; },
    onGameSeen() { if (active) active.gameIn = true; },
    onNativeLog(message) { api.log(message); },
    onNativePacket(peer, value) { active?.nativePacket(peer, from64(value)); },
  };
  NativeCoop.ready();
})();
