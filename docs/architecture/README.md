# 🏗️ Kinly Care — Architecture Docs

> **Version:** v1.0
> **Aligned To:** `docs/KINLY_CARE_CODEMAP.md` (v1.4)
> **Tagline:** *Organise the care. Share the load.*

---

## Purpose

This folder defines the **P2P, local-first, gentle-sync architecture** for Kinly Care.

No central task database.
No mandatory monthly bill.
No urgent real-time pressure.

> **CODEMAP wins on product scope.**
> **This folder wins on transport, sync, pairing, and cost strategy.**

---

## Files

| File | What it answers |
|---|---|
| [`P2P_MODEL.md`](P2P_MODEL.md) | Why local-first P2P, no central task DB, gentle sync philosophy |
| [`TRANSPORT_OPTIONS.md`](TRANSPORT_OPTIONS.md) | The available pipes (LAN, WebRTC, Manual, TURN) |
| [`CASCADING_MODEL.md`](CASCADING_MODEL.md) | The $0-first connection waterfall and fallback order |
| [`SYNC_MODEL.md`](SYNC_MODEL.md) | Triggers, offline queue, conflict rules, snapshots |
| [`PAIRING_AND_SHARING.md`](PAIRING_AND_SHARING.md) | 6-digit code, QR / copy-text pairing, joining a circle |
| [`GROUP_TOPOLOGY.md`](GROUP_TOPOLOGY.md) | Star/Host vs Mesh for 3–8 family members |
| [`CLOUD_HOSTING.md`](CLOUD_HOSTING.md) | Why no DB server; what STUN / TURN / signaling actually do |
| [`SCALING_AND_COSTS.md`](SCALING_AND_COSTS.md) | Cost math from 2 phones → 1M users; TURN & store fees |
| [`OPEN_QUESTIONS.md`](OPEN_QUESTIONS.md) | Unresolved decisions to lock before coding |

---

Build it simple. Keep it kind. ✨

— Deepseek@kinly-care 🤍

## The Core Waterfall (Summary)

```text
Local write (instant, offline-safe)
        ↓
WebRTC direct P2P (primary, free, from anywhere)
        ↓
LAN fast-path (same wifi, free — optional/v0.2)
        ↓
Manual export / share (free fallback, always works)
        ↓
TURN relay (paid, optional, last resort later).

