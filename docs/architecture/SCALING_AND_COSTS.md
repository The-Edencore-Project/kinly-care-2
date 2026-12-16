# 📈 Kinly Care — SCALING & COSTS

> **Version:** v1.0
> **Aligned To:** `docs/MONETIZATION_MAP.md`
> **Tagline:** *Organise the care. Share the load.*

---

## 1. Cost by Stage

| Stage | Infrastructure | Monthly Cost |
|---|---|---|
| **2-phone v0.1 test** | WebRTC STUN ($0) + Manual fallback ($0) | **$0** |
| **10–100 families** | Same | **$0** |
| **1,000 families** | Same (manual fallback covers strict NAT) | **$0** |
| **100k+ users / 1M users** | Add TURN relay for ~15–20% strict NAT + store fees | **~$200–$1,000/mo** |

**No database bill at any stage.**

---

## 2. The TURN Reality at 1M Users

- ~80–85% of WebRTC connections succeed directly via STUN.
- ~15–20% need TURN relay bandwidth.
- At 1M users, that's 150k–200k relay-dependent users.
- Small TURN VPS capacity scales with concurrent sessions, not total installs.
- Indicative: **$200–$1,000/mo** total at 1M users depending on usage.
- Compared with cloud DB (Supabase Pro/cluster) — P2P is ~10× cheaper at scale.

---

## 3. Store Fees (When Published)

- Google Play / Apple App Store: ~15% fee on paid subscriptions (first $1M/year).
- Only applies once billing/subscriptions launch.
- v0.1 sideloaded APK via GitHub Releases: **$0 store fee**.

---

## 4. How Monetization Covers It

From `docs/MONETIZATION_MAP.md`:

- **Kinly Plus per circle:** e.g. $3.99/mo or $29.99/yr per circle.
- ~7 monthly paying circles cover a small TURN VPS.
- ~100 paying circles cover TURN + Apple Developer + misc comfortably.
- **Core loop stays free forever** (1 circle, 4 members, unlimited tasks).

---

## 5. Cost Guard Checklist

- [x] v0.1 ships with zero paid services
- [x] No central task DB
- [x] Manual export/import covers strict NAT at $0
- [ ] TURN added only when real demand + monetization exist

---

**End of SCALING_AND_COSTS** 