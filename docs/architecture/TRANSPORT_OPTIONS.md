# 🛠️ Kinly Care — TRANSPORT OPTIONS

> **Version:** v1.0
> **Aligned To:** `docs/architecture/P2P_MODEL.md`
> **Tagline:** *Organise the care. Share the load.*

---

## Overview

Kinly Care uses a small set of transport pipes, tried in a cascading order.

| # | Transport | Network | Cost | Fluidity | Role |
|---|---|---|---|---|---|
| 1 | **WebRTC Direct (STUN)** | Any internet | $0 | High (once paired) | Primary cross-location P2P |
| 2 | **LAN / mDNS** | Same Wi-Fi | $0 | Very high (invisible) | Fast local path |
| 3 | **Manual Export / Import** | Any file channel | $0 | Medium (user step) | Always-works fallback |
| 4 | **TURN Relay** | Any internet | Paid bandwidth | High | Future fallback for strict NAT (~15–20%) |
| 5 | **Signaling helper** | Temporary only | $0 free tier / $0 manual | — | Handshake only; never stores tasks |

---

## 1. WebRTC Direct (Primary)

- Encrypted device-to-device connection using **STUN** (free Google STUN servers).
- Works across mobile networks and different Wi-Fi networks (~80–85% direct).
- Once paired, reconnect attempts happen quietly on app open / foreground / manual pull.
- Packages: `flutter_webrtc` (+ `qr_flutter`, `mobile_scanner` for pairing).
- **No task data stored on any server.**

### Limits
- Initial pairing needs a signaling exchange (QR / copy-text, or temporary relay).
- Strict/symmetric NAT (~15–20% of networks) blocks direct P2P → falls to Manual (or future TURN).

---

## 2. LAN / mDNS (Same Wi-Fi Fast Path)

- Auto-discovers paired peers on the same local network.
- Zero internet required; instant sync.
- Package: `nsd` / multicast DNS.
- Optional for v0.1 — WebRTC already works on same Wi-Fi, so LAN mainly adds offline-router convenience.

---

## 3. Manual Export / Import (Always Works)

- Export a small signed/plain JSON sync bundle.
- Share via WhatsApp, Signal, email, AirDrop, Nearby Share, USB, etc.
- Other phone imports bundle → merges using `SYNC_MODEL.md` rules.
- Packages: `path_provider`, `share_plus`, `file_picker` (or share intent).
- **Zero infrastructure. Never blocked by NAT or firewalls.**

---

## 4. TURN Relay (Future / Optional Paid)

- Forward encrypted WebRTC packets when direct connection fails.
- Required for ~15–20% of strict NAT / corporate network users if we want automatic sync everywhere.
- **Costs money per bandwidth** — not enabled in v0.1.
- Deferred until usage/monetization justifies a small TURN VPS (`SCALING_AND_COSTS.md`).

---

## 5. Signaling (Handshake Only)

- Used only for the first-time exchange of WebRTC connection info (SDP/ICE).
- **Never carries tasks.**
- v0.1 default: manual QR / copy-text handshake (zero server).
- Alternative: tiny free signaling relay + 10-digit code (`OPEN_QUESTIONS.md`).

---

## Package Summary (Planned)

| Purpose | Package |
|---|---|
| Local storage | `sqflite` or `drift` (or JSON file via `path_provider`) |
| WebRTC | `flutter_webrtc` |
| QR generate / scan | `qr_flutter`, `mobile_scanner` |
| LAN discovery (optional) | `nsd` |
| Manual share/import | `share_plus`, `file_picker` |
| Local prefs | `shared_preferences` |

---

**End of TRANSPORT_OPTIONS**. 