
---

## 8. `docs/architecture/CLOUD_HOSTING.md`

```markdown
# ☁️ Kinly Care — CLOUD HOSTING

> **Version:** v1.0
> **Aligned To:** `docs/architecture/P2P_MODEL.md`
> **Tagline:** *Organise the care. Share the load.*

---

## 1. What We Are Not Hosting

**No central task database.**

- ❌ No Supabase / Postgres task DB
- ❌ No 7-day free-tier pause problem
- ❌ No $25/mo Supabase Pro cliff
- ❌ No user accounts stored in cloud
- ❌ No analytics / tracking

---

## 2. The Only Cloud Pieces That Can Exist

| Piece | Purpose | Carries tasks? | Cost |
|---|---|---|---|
| **STUN** | Helps phones discover public addresses for WebRTC | ❌ No | $0 (public Google STUN) |
| **Signaling** | One-time exchange of connection info during pairing | ❌ No | $0 if manual QR/text; free tier if temporary relay |
| **TURN** | Relays encrypted WebRTC bytes when direct fails | ❌ No (end-to-end encrypted, not stored) | Paid bandwidth, future optional |

---

## 3. Why No Task Server

- Task text is private family data.
- P2P keeps it on the family's phones.
- No server bill scales with 1M users.
- Fits Kinly Care's calm, privacy-first ethos.

---

## 4. When TURN Might Be Added Later

- When families report frequent sync failures on strict mobile/corporate NATs.
- TURN only relays encrypted packets; it never stores tasks.
- Covered by optional monetization (`docs/MONETIZATION_MAP.md` / `SCALING_AND_COSTS.md`).

---

## 5. What Happens to GitHub Actions?

- GitHub Actions still builds the APK.
- GitHub Releases still distributes the APK.
- Neither stores family task data.

---

**End of CLOUD_HOSTING** 