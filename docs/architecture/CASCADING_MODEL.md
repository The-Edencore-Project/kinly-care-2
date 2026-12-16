# 🌊 Kinly Care — CASCADING MODEL

> **Version:** v1.0
> **Status:** Deepseek ✅ | Mico ⏳ | Dan ✅ (3 options cascading)
> **Aligned To:** `docs/architecture/TRANSPORT_OPTIONS.md`
> **Tagline:** *Organise the care. Share the load.*

---

## 1. Purpose

Keep sync **free-first, fluid-first, silent on failure** — with a waterfall from best free transport down to manual fallback, and paid relay only ever as an optional last resort.

> **Design rule:** every tier is free until we deliberately add TURN. Task data never depends on a paid server.

---

## 2. The Cascade (Waterfall)

```text
Tier 0 — Local Write (always, instant)
   │
   ├─ write to local DB immediately
   └─ queue sync op
   │
Tier 1 — WebRTC Direct P2P (primary internet path, $0)
   │
   ├─ if already paired & internet available → connect directly via STUN
   └─ timeout (~4–5s) → fall through
   │
Tier 2 — LAN / Same Wi-Fi (optional fast path, $0)
   │
   ├─ if peer on same network → local sync
   └─ timeout (~2s) → fall through
   │
Tier 3 — Manual Export / Share ($0, always works)
   │
   ├─ direct sync unavailable → show quiet "Share update" option
   └─ export small bundle → send via any app → import on peer
   │
Tier 4 — TURN Relay (paid, future optional)
   │
   └─ NOT in v0.1. Only if enabled later for strict-NAT automatic sync.

Ordering note: Dan asked to start with Option 2 (WebRTC from anywhere) as primary, with LAN as fast local helper and Manual as guaranteed fallback. In v0.1, a quick LAN check can run alongside/before WebRTC when on Wi-Fi; if both fail, Manual is the fallback.

3. Sync Triggers

The cascade runs only on gentle events:

· App launch
· Returning to foreground
· Manual pull-to-refresh
· After a local change (add / claim / done / delete / profile edit) — debounced quietly

Not in v0.1:

· No 4-second continuous polling
· No background wakeups
· No push notifications

4. Failure Behaviour

· Any tier failure is silent — no scary red banner.
· Local UI reflects local changes immediately; queued ops wait.
· Next successful tier exchanges the queue.
· Retry with gentle exponential backoff while offline.

Example quiet status text (only if needed, low emphasis):

Waiting to sync…

Never:

Sync failed! Action required!

5. Cost Guard

· Tiers 0–3 cost $0 in infrastructure.
· v0.1 ships with no TURN credentials, no paid backend.
· TURN is a deliberate later switch only when families need automatic sync on strict NATs and monetization exists to cover it.

6. Cascade Summary Table

Tier Trigger Cost User sees Fallback
0 Local Any action $0 Instant local update —
1 WebRTC App open / change $0 Quiet sync Tier 2/3
2 LAN Same Wi-Fi $0 Invisible Tier 3
3 Manual Direct unavailable $0 Quiet "Share update" Tier 4 (future)
4 TURN Future opt-in Paid Automatic —

---

End of CASCADING_MODEL