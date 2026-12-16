# ❓ Kinly Care — ARCHITECTURE OPEN QUESTIONS

> **Version:** v1.0
> **Purpose:** Track unresolved P2P / sync decisions before coding.
> **Status:** Live document

---

## Q1 — Which transports ship in v0.1?

- **A:** WebRTC + Manual only (LAN deferred to v0.2)
- **B:** WebRTC + LAN + Manual (all 3 now)
- **Proposed default:** **A** (WebRTC already works on same Wi-Fi; LAN adds complexity for rare gain)
- **Status:** ⏳ Dan / Mico

---

## Q2 — First-time pairing method

- **A:** Manual QR code + copy-text handshake (zero server, 6-digit code stays friendly circle ID)
- **B:** 10-digit code + tiny free signaling relay (no QR; typing only)
- **Status:** ⏳ Dan / Mico

---

## Q3 — Group topology for v0.1

- **A:** Star / Host (creator phone is hub)
- **B:** Mesh (all-to-all)
- **Proposed default:** **A** for v0.1
- **Status:** ⏳ Dan / Mico

---

## Q4 — Host leaves circle / host phone lost

- Transfer host role?
- Or circle pauses / requires re-pair?
- **Status:** ⏳ design detail before coding

---

## Q5 — Local storage engine

- `sqflite`
- `drift`
- simple JSON file + `path_provider`
- **Proposed default:** `sqflite` (or JSON file for ultra-small v0.1)
- **Status:** ⏳ coder choice

---

## Q6 — Multiple devices per member

- v0.1: one device per member record
- v0.2: same member on phone + tablet?
- **Status:** ⏳ deferred (v0.2)

---

## Q7 — CODEMAP amendment

Need CODEMAP v1.5 update to replace:
- `Backend: Supabase` → `Transport: P2P (WebRTC + Manual)`
- `Sync: Polling ~4s` → `Gentle sync on open/foreground/pull`
- Add pointer to `docs/architecture/`

**Status:** ⏳ ready to draft once Q1–Q3 confirmed

---

**End of OPEN_QUESTIONS** 