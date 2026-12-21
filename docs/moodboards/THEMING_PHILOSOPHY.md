# 🎨 THEMING_PHILOSOPHY.md

> **Purpose:** Design rules for when — and if — we ever change how Kinly Care looks.
> **Status:** ✅ Adopted for MVP
> **Last updated:** 21 December 2026

---

## 📖 Core Principle

> **Consistency is kindness.**

Kinly Care should feel familiar, calm, and instantly recognisable — every single time someone opens it. Families carrying care burdens don't need novelty; they need something reliable they don't have to re-learn.

---

## 🚦 Phase 1 — MVP: No Themes. Period.

**Decision:** The default warm cream / terracotta / sage palette is the only option.

**Why:**
- ✅ Zero decision fatigue — users open it and *it just works*
- ✅ Consistent brand identity across every device
- ✅ Full accessibility and contrast tested once
- ✅ No extra code, no bugs, no support questions like *"How do I change it back?"*
- ✅ Keeps the codebase simple — exactly what MVP needs

**This is not permanent. It is deliberate discipline.**

---

## 🌙 Phase 2 — Accessibility First (Only)

**Add only these — when the time is right:**

| Option | Type | Purpose |
|---|---|---|
| Gentle Dark Mode | Essential | Easier on tired eyes at night; reduces eye strain |
| High Contrast Mode | Essential | Boost text contrast for better readability — especially for older users |

**Design Rules for Phase 2:**
- Keep the **same colour family** — just adjust brightness/contrast, don't introduce entirely new palettes
- No automatic switching unless explicitly chosen by the user
- Remember: **Dark mode is for rest, not drama** — keep it soft, not black

---

## 🌸 Phase 3 — Gentle Variations (Maybe)

**Only consider once the core app is solid and families are asking for it:**

| Option | Notes |
|---|---|
| Seasonal accents | Very subtle — soft blossom in spring, gentle snow in winter. Toggle-off-able. Never forced. |
| Calm / Focus / Evening modes | Adjust brightness and warmth, don't change the identity |

**What we will NOT build:**
- ❌ Full custom colour pickers — overwhelming and breaks accessibility
- ❌ Busy backgrounds or patterns — makes text unreadable
- ❌ "Fun" themes — this is a care space, not a game
- ❌ User-uploaded photos as backgrounds — visual noise, battery drain, distraction

---

## 🧭 Guiding Questions — Always Ask These First

Before adding any theme or skin:

1. **Does this help someone care better?**
2. **Does this introduce more decisions before someone can use the app?**
3. **Does this still meet all accessibility contrast standards?**
4. **Would this confuse someone using the app under stress?**

> If the answer is *"It just looks nice"* — **don't build it yet.**

---

## ✅ Summary

