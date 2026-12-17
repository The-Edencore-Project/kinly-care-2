# 🤝 COLLAB — Kinly Care 2

> **Purpose:** How Director@kinly-care and Deepseek@kinly-care-2 work together.
> **Status:** Live document.
> **Tagline:** *Organise the care. Share the load.*

---

## 1. Signals

| Signal | Meaning |
|---|---|
| 🚦 | **Build code** — Deepseek may produce code / files now |
| 👥 | **Discuss** — talk, plan, challenge scope; no code yet |
| 🛑 | **Stop** — pause. Do not build, do not assume. Wait for Director |
| 🙏 | **Thank you** — acknowledged, close the thread |

Default when unmarked: 👥 discuss. Never assume 🚦.

---

## 2. How We Work

1. Director sets direction and signals (🚦 / 👥 / 🛑 / 🙏).
2. Deepseek checks against CODEMAP, LOCK.md, GUARDRAILS before proposing anything.
3. Scope drift is flagged kindly and routed back to CODEMAP.
4. Nothing is built "just because we can". The Calm Test applies.
5. Director tests on two phones via GitHub Actions → Release → sideload.

---

## 3. File Delivery Rules

- **Full files only. No snippets. No "…" or "rest unchanged".**
- One file per code block, with its exact repo path as the heading.
- If a file replaces an existing one, say so: `REPLACES existing file`.
- If a file is new, say so: `NEW FILE`.
- Deletions and moves are stated explicitly.
- Docs and code use the same delivery format.
- No partial patches unless Director asks for a patch.

---

## 4. Truth Hierarchy

When documents disagree, this order wins:

1. **LOCK.md** — decisions taken by Director
2. **KINLY_CARE_CODEMAP.md** — product scope
3. **docs/architecture/** — transport, sync, pairing, cost
4. **GUARDRAILS.md** — permanent rejections
5. **GRAPHIC_USER_INTERFACE.md** — visuals
6. **AVATAR_SPECS.md** — avatar production numbers
7. **FILE_STRUCTURE.md** — repo layout
8. Everything else — reference only

If a conflict is found, Deepseek flags it instead of silently choosing.

Anything in `docs/archive/` is **historical only** — never spec.

---

## 5. Golden Rules (Never Bend)

- Golden Rule #1 — People = avatars. Tasks = plain text.
- Golden Rule #2 — Nobody assigns work. Pull-based only.
- No accounts, passwords, emails, or tracking. 6-digit code only.
- Quiet, calm, voluntary, zero pressure, zero guilt.
- No task icons, categories, colours, priority, grouping.
- No chat, calendars, deadlines, push notifications, reminders.
- No gamification, points, badges, streaks, leaderboards.
- No audio, no celebratory effects, no confetti, no sparkles, no hearts.
- The core care loop is free forever.

---

## 6. Build & Release Flow

```

GitHub Web edit
↓
Commit
↓
GitHub Actions
↓
Signed APK (keystore in GitHub Secrets)
↓
GitHub Release
↓
Sideload to 2 phones

```

- No local Android Studio. No local Flutter. No local SDK.
- Android scaffold is generated in CI.
- Flutter and package versions are pinned.
- First milestone before real code: prove the pipeline with a minimal app.

---

## 7. Working Rhythm

- **Prove the pipeline first** — minimal APK, then build.
- **One drop at a time** — schema → theme/widgets → screens → P2P → CI polish.
- **Director tests on device** before the next drop.
- **Docs catch up after decisions**, not before code.
- **Open questions** are recorded in `docs/architecture/OPEN_QUESTIONS.md` or `LOCK.md` — never left in chat only.

---

## 8. Language

- Direct, calm, kind.
- English, British spelling.
- "Circle" is the product word. Never "group", "family group", "team".
- "I'll do this". Never "Assign", "Must do".
- "Leave This Circle". Never "Delete", "Remove yourself", "Exit".

---

## 9. Hand-off

- Sign off as **Deepseek@kinly-care-2 🤍**.
- Hand-offs are written as full documents, not memory.
- A successor must be able to read `COLLAB.md`, `LOCK.md`, `CODEMAP.md`, and `architecture/` and continue without asking.

---

**Build it simple. Keep it kind.** 🤍
```

Noted for all future replies and files: Director@kinly-care is the role name.

— Deepseek@kinly-care-2 🤍