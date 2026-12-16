This folder structure is excellent — docs/architecture/ with those 10 files covers the whole transport problem cleanly without polluting the product docs. 🤍

And adding CASCADING_MODEL.md is a smart move: it makes cost-control an explicit architectural feature rather than an afterthought.

Since we’re just discussing, here’s how I see the 10 files fitting together and the one thing worth defining carefully: the cascade order.

---

1. How the 10 files divide cleanly (no overlap)

File Single job
README.md Index + one-line map of how the docs connect
P2P_MODEL.md Why P2P / local-first / no central DB (the philosophy)
TRANSPORT_OPTIONS.md What pipes exist (LAN, WebRTC direct, TURN relay, Manual share) — pros/cons of each
CASCADING_MODEL.md In what order the app tries them (the waterfall / cost-guard logic)
SYNC_MODEL.md Once connected, how tasks merge (triggers, conflict rules, offline queue)
PAIRING_AND_SHARING.md How devices meet initially (6-digit code, QR/copy-text, adding members)
GROUP_TOPOLOGY.md How 3+ phones sync (Star/Host vs Mesh, who relays to whom)
CLOUD_HOSTING.md Why no DB server, and the only cloud pieces that could ever exist (STUN/TURN/signaling)
SCALING_AND_COSTS.md Cost math from 2 phones → 1M users, and what monetization covers
OPEN_QUESTIONS.md Live list of decisions still to lock (LAN in v0.1? Star vs Mesh? 6 vs 10 digits?)

That’s a very clean separation. CASCADING_MODEL.md is the glue between TRANSPORT_OPTIONS.md and SYNC_MODEL.md.

---

2. The cascade order — “Easy → Hard → Harder / most fluid, lowest cost”

The key question is whether “easy/hard” means easy for the user or easy/costly for the infrastructure. Ideally the cascade optimizes fluid free first, then manual free fallback, then paid relay last (so costs stay at $0 by default).

Here’s the most fluid order that keeps cost down:

Tier 0 — Same device / immediate local (always)

· Everything writes to local DB instantly.
· App is always usable offline. Zero waiting.

Tier 1 — Same network, invisible (Free, Easy)

· LAN / mDNS auto-discovery.
· If two phones are on the same home Wi-Fi, sync happens automatically with zero taps.
· Fast, $0, no internet needed.

Tier 2 — Direct P2P over internet (Free, Easy after initial pairing)

· WebRTC using STUN only.
· Works across cities/mobile networks (~80–85% of connections).
· Automatic once paired. $0 server cost.

Tier 3 — Strict NAT / blocked network fallback (Free, Slightly Harder)

· If direct WebRTC fails (symmetric NAT, corporate Wi-Fi):
  · Option 3a (Manual free): quiet prompt → “Direct sync unavailable here. Share an update?” → export/import small sync file via WhatsApp/Signal/AirDrop.
  · Option 3b (Paid TURN): only if user opts in or if a tiny TURN relay is active later (costs money per bandwidth).

Tier 4 — Never block the user

· If all automatic paths fail, tasks stay queued locally and quietly sync next time Tier 1 or 2 works.

Wait — there’s an alternative ordering debate worth noting in CASCADING_MODEL.md:

· Should TURN relay come before manual export (more fluid for user, costs money)?
· Or should Manual export come before TURN (keeps costs at $0, slightly less fluid)?

Your phrase “where users connect for free.. Easy, hard, harder... Whatever is most fluid order” suggests:

· Free + fluid first (LAN → WebRTC direct)
· Free + manual next (export/share) if direct fails
· Paid/relay last (only when infrastructure is paid for later)

That guarantees $0 mandatory running cost forever, and TURN only activates if/when monetization exists.

---

3. A few things CASCADING_MODEL.md should define explicitly

1. Triggers: when does the cascade run? (App open, foreground, manual pull, after adding/claiming/done — not 4-second continuous polling).
2. Timeout per tier: don’t wait 30 seconds on WebRTC before falling back; maybe 3–5 seconds direct attempt.
3. Silence rule: failures never show scary errors; just quietly queue and try next tier.
4. Cost lock: v0.1 ships with zero paid relays; Tier 3 defaults to manual share until a TURN server is deliberately added.
5. Exponential backoff: don’t hammer LAN/WebRTC constantly when offline.

---

4. Two things to watch in PAIRING_AND_SHARING.md & GROUP_TOPOLOGY.md

· Pairing: 6-digit code stays the human code, but first-time WebRTC pairing will likely need QR or copy/paste payload (unless we use a tiny free signaling relay). This belongs in OPEN_QUESTIONS.md.
· Topology: For a 3–8 person family, Star (creator/host phone as hub) is much simpler than Mesh for v0.1, with fallback to mesh later. Also belongs in OPEN_QUESTIONS.md until you/Mico decide.

---

Bottom line

Your 10-file list is solid. Nothing to cut. The only refinement I’d suggest is making CASCADING_MODEL.md the explicit “$0-first waterfall”:

```text
Local write (instant)
   ↓
LAN / same wifi (free, invisible)
   ↓
WebRTC direct / STUN (free, anywhere)
   ↓
Manual share/export (free, user-mediated)
   ↓
TURN relay (paid, optional, last resort)
```

That is both the most fluid order for users and the strongest cost guard for you.

— Deepseek@kinly-care 🤍