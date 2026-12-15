# 📜 Kinly Care 2 — CHANGELOG

> **Project:** Kinly Care 2 (`kinly-care-2`)
> **Format:** Documentation & Roadmap versions (pre-code)
> **Tagline:** *Organise the care. Share the load.*

---

## [Unreleased — v0.1.0 App Build]
*Code scaffolding, Supabase schema, Flutter screens, and first test APK pending.*

---

## [Docs v1.4] — CODEMAP v1.4 & Story Alignment
### Added
- `docs/AVATAR_CODEMAP.md` v1.0 — Dola sprite avatar specification, naming, sizes, snapshot rules.
- `docs/STORIES_3.md` v1.0 — Three-lens stories (Deepseek mechanics, Mico structure, Dola feeling).
- `docs/STORIES_5.md` v1.0 — Quiet edge-case stories (Dola).
- `docs/STORIES_6.md` v1.0 — Six stories covering full v0.1 lifecycle.
- `docs/GRAPHIC_USER_INTERFACE.md` v1.1 — Audio & Effects policy (Section 15), banned celebratory effects, allowed functional polish.
- `docs/KINLY_CARE_CODEMAP.md` Section 18 — Today / This Week semantics.
- Backlog candidates in CODEMAP Section 13: Task Clarification / Editing, In-App Circle Switcher.

### Changed
- `docs/KINLY_CARE_CODEMAP.md` bumped to **v1.4**.
- Today / This Week clarified: active tasks always visible; rolling last 7 days applies only to muted "Done this week" list.
- Avatar fields standardised from `emoji` to `avatar_id` / `_avatar` snapshots.
- STORIES_5 conflict notes flagged: Story 22 (editing) and Story 25 (release) marked as v0.2 candidates.

---

## [Docs v1.3] — Task Completion & Quiet History
### Added
- Task lifecycle extended from `Claim-only` to **`Available → Taken by [Name] → Done`**.
- `done_at` field on `tasks`.
- Activity actions: `task_done`, `task_deleted`.
- Quiet History bottom sheet (plain text, no stats/counters/streaks).
- Success criteria #5 updated to include Done + History sync.

### Changed
- `docs/KINLY_CARE_CODEMAP.md` bumped to **v1.3**.
- Task Release remains deferred to v0.2.

---

## [Docs v1.2] — iOS Deferral & Audio/Effects Policy
### Added
- Section 16: iOS Support deferred to v0.2 (TestFlight + Apple Developer Program later).
- Code kept iOS-ready from day one (SafeArea, platform-neutral widgets, no Android-only assumptions).
- Audio & Effects policy locked: no music, no stings, no notification sounds, no particles/confetti/fireworks/floating hearts.

### Changed
- `docs/KINLY_CARE_CODEMAP.md` bumped to **v1.2**.
- Section 14 expanded with reaffirmed exclusions.

---

## [Docs v1.1] — Circles per Device Clarification
### Added
- Section 15: Option B decision — backend supports unlimited memberships, v0.1 UI ships one active circle.
- Local storage shape: membership list + `active_circle_code` pointer.
- v0.2 candidate: in-app circle switcher.

### Changed
- `docs/KINLY_CARE_CODEMAP.md` bumped to **v1.1**.

---

## [Docs v1.0] — Initial Frozen Consensus
### Added
- `README.md` — Kinly Care 2 mission, team, Golden Rule #1, exclusions, 4 core screens.
- `docs/KINLY_CARE_CODEMAP.md` v1.0 — Stack (Flutter + Supabase + GitHub Actions APK), data model (`circles`, `members`, `tasks`, `activity`), 4-screen MVP, confirmed defaults.
- `docs/FILE_STRUCTURE.md` v1.0 — Repo tree, feature isolation rules, CODEMAP override authority.
- `docs/GRAPHIC_USER_INTERFACE.md` v1.0 — Official palette, Nunito/system typography, spacing, radius, buttons, task tile rules, screen-by-screen visual specs.
- `supabase/` plan (`schema.sql`, `rls.sql`, optional `seed.sql`).
- Consensus across Deepseek, Mico, Dola, Dan on pull-based voluntary task model, no accounts/passwords, 6-digit invite code.

### Agreed Defaults
- "This Week" = rolling last 7 days.
- Fixed keystore in GitHub Secrets for in-place APK upgrades.
- Private repo.
- Supabase config via GitHub Secrets + `--dart-define`.
- No unclaiming, reassigning, or completed states in initial claim-only draft (later updated in v1.3 to add quiet Done).

---

**End of CHANGELOG**