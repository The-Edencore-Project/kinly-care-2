
---

## 2. `docs/architecture/P2P_MODEL.md`

```markdown
# 🤝 Kinly Care — P2P MODEL

> **Version:** v1.0
> **Status:** Deepseek ✅ | Mico ⏳ | Dan ✅ (direction)
> **Aligned To:** `docs/KINLY_CARE_CODEMAP.md` (v1.4)
> **Tagline:** *Organise the care. Share the load.*

---

## 1. Core Decision

Kinly Care is **local-first peer-to-peer**.

- Every phone owns its local copy of circle data.
- No central Postgres / Supabase / cloud task database.
- Phones sync directly with each other when able.
- Sync is **gentle and opportunistic** — never urgent, never noisy.

---

## 2. Why P2P Fits Kinly Care

| Kinly Care principle | P2P alignment |
|---|---|
| Calm, quiet, zero pressure | Sync happens on open / foreground / pull — not a live alarm |
| Privacy first | Task text never sits in a vendor database |
| No accounts / passwords | Identity is local member record + circle pairing |
| No mandatory bills | Works at $0 indefinitely for small families |
| No gamification / urgency | No "live dashboard" stress |

> *"Urgent sync is not Kinly Care. Gentle sync is."* — Mico

---

## 3. What Lives Where

### On each phone (local store)
- `circles`
- `members`
- `tasks` (active + done)
- `activity`
- Local membership pointer (`active_circle_code`)
- Peer connection info for paired devices

### In the cloud (optional / minimal only)
- **Nothing containing task data in v0.1**
- Only temporary signaling / STUN / optional TURN relay bytes if ever needed
- No user accounts
- No analytics

---

## 4. Offline Behaviour

- App opens and works fully offline.
- Adding, claiming, and marking Done write to local store immediately.
- Pending operations queue quietly.
- Next successful sync exchanges changes.
- No error banners just because Wi-Fi is off.

---

## 5. Privacy Guarantee

- No central task database.
- No ads, no tracking, no telemetry in v0.1.
- Snapshots (`created_by_name`, `created_by_avatar`, `claimed_by_*`) stay in the local circle data and travel only between paired family phones.

---

## 6. What P2P Does Not Mean

- Not "no internet needed forever" — internet WebRTC is the primary cross-city path.
- Not "pure broadcast mesh" — group topology is handled separately (`GROUP_TOPOLOGY.md`).
- Not "zero code complexity" — transport cascade is the main engineering effort.

---

## 7. Consensus

✅ Local-first P2P direction approved (Dan)
✅ No central task database
✅ Gentle sync philosophy
⏳ Transport details and topology pending (`OPEN_QUESTIONS.md`)

---

**End of P2P_MODEL**, 