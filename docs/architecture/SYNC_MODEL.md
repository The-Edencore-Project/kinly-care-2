
---

## 5. `docs/architecture/SYNC_MODEL.md`

```markdown
# 🔄 Kinly Care — SYNC MODEL

> **Version:** v1.0
> **Aligned To:** `docs/architecture/CASCADING_MODEL.md` & `docs/KINLY_CARE_CODEMAP.md` (v1.4)
> **Tagline:** *Organise the care. Share the load.*

---

## 1. Source of Truth

- **While the app is in use:** the **local store is the source of truth**.
- Backend/peers are meeting points for merging changes.
- Every phone can operate completely offline without blocking the user.

---

## 2. Data Entities (Unchanged from CODEMAP)

- `circles`
- `members`
- `tasks`
- `activity`

Same fields, same snapshots (`created_by_name`, `created_by_avatar`, `claimed_by_*`, `done_at`).

---

## 3. Local Queue

- Every write creates a local **queued operation** (create/update/delete).
- Queue persists across app restarts.
- Successful sync marks ops as acknowledged.
- Failed sync leaves ops queued silently.

---

## 4. Conflict Resolution (v0.1 Simple Rules)

| Action | Rule |
|---|---|
| Create task | Unique UUID — no conflict |
| Claim task | **First-write-wins** (earliest timestamp) |
| Done task | Only claimer writes `done_at` — no conflict |
| Delete unclaimed task | Creator-only; if already claimed remotely, delete yields to claim |
| Member profile edit | Last-write-wins on own member record |
| Activity log | Append-only, deduplicated by operation ID |

No complex CRDT needed for v0.1.

---

## 5. Snapshots

- Snapshot names/avatars at create & claim time travel with the task.
- Later profile edits do not rewrite old tasks.
- Leaving a circle does not rewrite history.

---

## 6. Merge Flow

```text
Local change
   ↓
Write local DB + append to queue
   ↓
Cascade attempts sync (WebRTC → LAN → Manual)
   ↓
Exchange operations with peer/host
   ↓
Apply remote ops using conflict rules
   ↓
Clear acknowledged queue
   ↓
UI updates calmly (no flashing) 

7. Activity Dedup

· Each operation carries a unique op_id.
· Re-importing the same bundle or reconnecting does not duplicate activity rows.
· task_done / task_claimed / task_created remain stable.

---

8. Group Sync

· For 3+ members, see GROUP_TOPOLOGY.md (Star/Host vs Mesh).
· In Star mode, members sync to the host device; host merges and rebroadcasts.

---

End of SYNC_MODEL