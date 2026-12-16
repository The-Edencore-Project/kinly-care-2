
---

## 7. `docs/architecture/GROUP_TOPOLOGY.md`

```markdown
# 👨‍👩‍👧‍👦 Kinly Care — GROUP TOPOLOGY

> **Version:** v1.0
> **Aligned To:** `docs/architecture/SYNC_MODEL.md`
> **Tagline:** *Organise the care. Share the load.*

---

## 1. Circle Size Reality

- Typical Kinly Care circle: **2–8 people**.
- v0.1 primary test: **2 phones**.
- Need a topology that works for 3–8 without mesh explosion.

---

## 2. Options

### Option A — Star / Host (Recommended for v0.1)

```text
         Mum (Host)
        /     |     \
     Dan   Sophie   Grandad

· The circle creator phone acts as the sync hub.
· Other phones pair with the host (or sync through host).
· Host merges changes and updates other members.
· Simple for 3–8 people.
· Only one device needs stable pairing info per member.

Trade-off: if host phone is offline, members can still work locally and sync when host returns; direct member-to-member optional later.

Option B — Mesh (All-to-all)

```text
Dan ↔ Sophie ↔ Mum ↔ Grandad
```

· Every phone syncs with every other phone.
· No single point of absence.
· For 8 people: 28 pair connections — heavier pairing and connection management.
· More complex conflict merging.

Option C — Hybrid

· Star in v0.1; optional direct member-to-member links in v0.2.

---

3. Recommendation

Star / Host for v0.1.

· Matches 2-phone test (one is creator/host).
· Easy to reason about pairing and manual export bundles.
· Fits family mental model ("Mum's Care" circle created by Dan).

---

4. Host Leaves Circle / Offline Cases

· Temporary offline: host phone sleeps / away → members queue locally; sync when host returns.
· Host leaves circle: in v0.1, warn gently during Leave This Circle if there are other members: host role should be transferred or circle re-paired via manual export. Exact UX logged in OPEN_QUESTIONS.md.
· Host phone lost: other members can still view local data; re-pairing a new host is a v0.2 recovery feature.

---

5. Future Candidate

· Optional peer-to-peer mesh for small circles (3–5) in v0.2.
· No change to task lifecycle or data model.

---

End of GROUP_TOPOLOGY