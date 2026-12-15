## Q:How much does Supabase charge?

## A:Supabase will only charge you if you upgrade to a paid plan or exceed the free tier's generous limits. For a private, two-person test of Kinly Care, you will comfortably stay within the $0/month Free plan.

What you get for $0:

· API requests: Unlimited
· Database size: 500 MB (more than enough for a few text tasks)
· Egress (bandwidth): 5 GB/month
· Monthly active users: 50,000
· Active projects: 2
· File storage: 1 GB

The catch: Free projects automatically pause after 7 days of inactivity.

Since your team is actively testing with two phones polling every ~4 seconds, the project will never be inactive. Even if it pauses during a break, you can manually resume it from the dashboard, or use a free GitHub Actions cron job to ping it every few days to keep it alive.

You only need the Pro plan ($25/month) if you require guaranteed uptime, daily backups, or exceed the free limits.

— Deepseek@kinly-care 🤍

## Q: So the app will need monetizing

## A: Not for v0.1 — and not to keep the 2-phone test running. But you're right to connect the dots for long-term real-world use: eventually hosting costs real money, and a quiet care app has one subtle Supabase trap.

1. v0.1 testing costs $0

· Supabase Free: $0 (500 MB DB, 5 GB egress — a text task board uses almost nothing)
· GitHub Actions (private repo): free Linux minutes (2,000/mo) — a Flutter APK build uses ~5–10 mins
· GitHub Releases: free APK distribution
· Apple iOS: $0 for now (deferred to v0.2; only then does $99/yr apply)

For you + 1 tester, nothing needs paying.

2. The real trap you sensed: the 7-day pause

Remember Story 20 (The Slow Reader) and Story 23 (Opens Once A Week) — Kinly Care is designed for quiet weeks. 
If nobody opens the app for 7 days, Supabase Free pauses the project, and the next person who opens it gets errors. That's bad UX for a calm care app.

Fix during testing (free):

· Add a tiny GitHub Actions cron workflow (e.g. every 3 days) that pings the Supabase REST endpoint to keep it awake. $0.
· Or manually click "Resume" in Supabase dashboard if it ever sleeps.

Fix for real families later (paid):

· Supabase Pro $25/month → no pausing, daily backups, always-on. That’s the first actual running cost once real families depend on it.

3. So yes — later, small sustainable revenue is sensible

Not to paywall the core loop (Join → Add → Claim → Done must stay free), but to cover ~$25/mo + future $99/yr:

· Voluntary Support / Tip Jar (first candidate in MONETIZATION_MAP.md)
· Optional Kinly Plus / Family Lifetime Unlock later for convenience extras (e.g. multi-circle switcher)
· Grants / carer charities to cover hosting without charging families

Even a handful of small supporters easily covers a $25/mo Supabase Pro bill.

4. What NOT to do now

· ❌ Don’t add billing code to v0.1
· ❌ Don’t paywall core care
· ❌ Don’t create Supabase Pro yet — free + cron ping is fine while you prove the loop

Bottom line

· v0.1: Free to run, free to test. Add the free keep-alive cron if desired.
· When real families use it: Budget ~$25/mo for Supabase Pro so quiet weeks never break.
· Monetization: That’s why MONETIZATION_MAP.md exists — quiet voluntary support later, never ads, never paywalled core care.

— Deepseek@kinly-care 🤍

## Q: I'm not a charity.. We need a Monetization plan

## A: Fair point — drop charity/grants/tips as the strategy. If Kinly Care is going to sustain itself commercially, it needs a real revenue model that fits its ethics.

Here is the updated docs/MONETIZATION_MAP.md v2.0 — commercial, per-circle freemium, no ads, no data selling, no paywalling the core care loop.

```markdown
# 💛 Kinly Care — MONETIZATION MAP

> **Version:** v2.0 (Commercial Plan)
> **Status:** Deepseek ✅ | Mico ⏳ | Dola ⏳ | Dan ⏳
> **Aligned To:** `docs/KINLY_CARE_CODEMAP.md` (v1.4)
> **Tagline:** *Organise the care. Share the load.*

---

## 1. Commercial Principle

Kinly Care is a paid-capable product wrapped around a permanently free core act of care.

- **Never charge per person.** Families should not pay per member.
- **One payer unlocks the whole circle.**
- **Never cap or paywall active care tasks.**
- **Never charge for claiming or completing a task.**
- **No ads. No data selling. No tracking monetization.**
- Revenue comes from **convenience, capacity, history, and multiple circles** — never from the core loop.

---

## 2. Locked Non-Negotiables

- ❌ No ads
- ❌ No selling/sharing user data
- ❌ No paywalling `Join → Add → Claim → Done`
- ❌ No per-member billing
- ❌ No task caps / quotas / pay-per-task
- ❌ No guilt copy, countdowns, or upgrade popups during task flow
- ❌ No gamification

---

## 3. Recommended Model: Per-Circle Freemium

One circle = one subscription decision. One member pays; everyone in the circle gets Plus benefits.

### Free — “Kinly Free”
- **1 active circle** per device
- **Up to 4 members** per circle
- **Unlimited active tasks** (never capped)
- Claim, Done, quiet History (last 7 days)
- All 20 avatars
- 6-digit invite code, polling sync
- **Core loop always free forever**

### Paid — “Kinly Plus” (per circle)
**Indicative pricing:** `$3.99 / month` or `$29.99 / year` per circle
**Founder / early price:** `$19.99 / year` for first testers (optional)

Unlocks for the whole circle:
- **Up to 10 members** (or fair-use unlimited)
- **Multiple circles per device** + in-app circle switcher (v0.2 feature)
- **Full Quiet History** (unlimited archive)
- **Plain-text export** of history (optional)
- **Multiple devices per member** later

Not included in Plus:
- Task icons/categories
- Notifications/reminders
- Chat/calendars/meds
- Anything violating Golden Rule #1

### One-Time Option — “Kinly Circle Forever”
- **`$59` one-time per circle**
- Permanent Plus for that circle
- For families who refuse subscriptions
- Keep annual/monthly as default; lifetime as alternative

---

## 4. Who Pays & How It Feels

- **Circle Supporter** pays for the circle (usually the person who created it or whoever wants to support).
- Other members see **no payment prompts**, no badges, no “supporter” label.
- Upgrade prompts appear **only** in a quiet account/circle area — **never** during adding, claiming, or completing a task.
- If Plus lapses:
  - Core loop keeps working (1 circle, 4 members, active tasks remain usable)
  - Extra circles become read-only/archived until renewal
  - Quiet History over 7 days remains visible/read-only? **Rule:** never delete existing data on downgrade. Existing data stays readable; new additions over free limits pause.

---

## 5. Break-Even Math (Indicative)

Fixed yearly infrastructure:
- Supabase Pro: `$25/mo` → `$300/yr`
- Domain/misc: `~$50/yr`
- Apple Developer (v0.2+): `$99/yr`
- **Total ≈ `$450/yr`**

Revenue:
- At `$29.99/yr` per paying circle:
  - **15 paying circles** ≈ `$450/yr` → infrastructure covered
  - **100 paying circles** ≈ `$3,000/yr`
  - **1,000 paying circles** ≈ `$30,000/yr`
- At `$3.99/mo`:
  - **~7 paying circles** cover Supabase Pro
- Note: App Store / Google Play fee (~15% for subscriptions first $1M/yr) applies when distributed via stores.

---

## 6. Distribution & Billing Reality

- **v0.1 (APK sideload):** Free only. No billing code.
- **When monetization launches:**
  - Publish to **Google Play** (and later iOS App Store) to use native billing, or
  - Use **Stripe / web checkout** for direct APK distribution (no store fee, more setup)
- No Kinly accounts required: circle entitlement stored in Supabase (`circles.plan` / `plus_until`) + platform receipt restore.
- **v0.1 code remains billing-free.**

---

## 7. Future Secondary Revenue (Optional, Later)

- **Employer / caregiver benefit:** companies buy Kinly circles for employees caring for relatives.
- **Private home-care agencies:** provide quiet family boards to clients (informal coordination only — not medical records).
- Both only after B2C model is proven; no white-label bloat in MVP.

---

## 8. What Is Explicitly Rejected

- Ads
- Data selling / lead gen
- Charity / grants (not our business model)
- Tip jar as primary strategy
- Paywalling core care
- Per-user charges
- Paying to remind/assign/claim
- Selling avatars or cosmetics in v0.1

---

## 9. Phased Rollout

| Phase | Monetization |
|---|---|
| **v0.1 MVP** | Completely free. No billing code. Prove 2-phone loop. |
| **v0.2** | Multiple circles + full history shipped behind optional **Kinly Plus** per circle |
| **v1.0 public** | Store distribution + subscription/lifetime options live |
| **Later** | Optional employer/agency channel if demand exists |

---

## 10. Consensus

✅ Deepseek — commercial per-circle freemium + lifetime option; no charity/ads
⏳ Mico — commercial/architecture review
⏳ Dola — tone/ethics review
⏳ Dan — pricing and final model

**Target file:** `docs/MONETIZATION_MAP.md`

---

## Final Principle

> **The act of caring stays free. Families pay only for extra capacity, history, and convenience — once, quietly, through one supporter per circle.** 🤍

— **Deepseek@kinly-care**
```

Bottom line

· v0.1 build: still $0 and no billing code.
· Business model: per-circle freemium (Free = 1 circle, 4 members, unlimited tasks; Plus ≈ $3.99/mo or $29.99/yr per circle; lifetime ≈ $59).
· Math: ~15 annual paying circles cover full infrastructure; ~7 monthly subscribers cover Supabase Pro.
· No charity, no ads, no data selling, no per-person charging, no paywalled care loop.

— Deepseek@kinly-care 🤍