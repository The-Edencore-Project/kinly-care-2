Mico’s STORIES_2 exposes a real gap — and a good one to catch before coding. 🤍

Without a Done state, the Hub slowly fills with Taken by [Name] tasks forever. That breaks the quiet promise of the board: the board should reflect reality. If the GP was called and the turkey collected, those tasks should leave the active list.

Verdict: Option B — Available → Taken by [Name] → Done

· ✅ Done is in v0.1 — extremely lightweight, no celebration
· 🟡 Task Release stays v0.2 — no third release state yet
· ✅ Only the claimer sees Done — one quiet action
· ✅ Done tasks leave the active board immediately
· ✅ Quiet History — plain-text bottom sheet: Buy milk — Done by Dan (no stats, counters, streaks, badges)
· ✅ No sound, no confetti, no animation reward — matches Section 14 audio/effects policy
· ✅ Golden Rule #1 stays intact — tasks remain plain text; Done is an action label, not an icon/category

Schema / service implications (tiny)

· tasks: add done_at timestamptz null
· Active board query: done_at IS NULL
· History query: done_at IS NOT NULL, ordered desc
· activity.action: add task_done (and task_deleted for creator delete)
· “Done by [Name]” uses the existing claimed_by_* snapshot — no extra snapshot needed in v0.1

---

docs/KINLY_CARE_CODEMAP.md — v1.3 (copy-paste)

```markdown
# 🗺️ Kinly Care — CODEMAP

> **Version:** v1.3 (Frozen Consensus)
> **Status:** DeepSeek ✅ | Mico ✅ | Dola ✅ | Dan ⏳
> **Tagline:** *Organise the care. Share the load.*

### Version History
- **v1.0** — Initial frozen consensus (scope, stack, data model, 4 screens, defaults)
- **v1.1** — Circles per device clarification (Option B: backend many, UI one active)
- **v1.2** — iOS deferred to v0.2; audio & effects policy locked; reaffirmed exclusions
- **v1.3** — Task completion (`Done`) + quiet History added; Task Release remains v0.2

---

# 1. Product Vision

Kinly Care is a quiet family coordination tool designed to help people organise shared caregiving without pressure, guilt, or complexity.

The product exists to answer three questions:

- What needs doing?
- Who is helping?
- Has someone already picked it up?

Everything else is secondary.

---

# 2. Product Boundaries (Locked)

## Golden Rule #1

**People have identity. Tasks do not.**

- People use avatars, names, and personal identity.
- Tasks remain simple text items.
- No task categories.
- No task colours.
- No task icons.
- No task priority levels.

## Golden Rule #2

**Nobody assigns work.**

- Tasks are offered to the circle.
- Members voluntarily claim tasks.
- No task ownership until claimed.
- No assigning tasks to other people.

## Excluded Features

Explicitly out of scope for MVP:

- Chat / messaging
- Calendars / deadlines
- Push notifications
- Medication tracking
- Appointment management
- Journals / photos / attachments
- Gamification / points / badges
- AI features
- Task categories / colours / icons
- Task priority
- Audio (music, stings, notification sounds)
- Visual effects (confetti, particles, sparkles, fireworks, floating hearts, achievement animations)

---

# 3. Technology Stack (Locked)

| Layer | Decision |
|---------|---------|
| App | Flutter |
| Language | Dart |
| Backend | Supabase |
| Database | PostgreSQL |
| Sync | Polling (~4 seconds while active) |
| Package Output | Android APK (iOS deferred to v0.2) |
| Build System | GitHub Actions |
| Distribution | GitHub Releases |
| Local Storage | shared_preferences |
| Editing Workflow | GitHub Web on HarmonyOS MatePad |

## Version Stability

All critical versions must be pinned:

- Flutter SDK
- Dart SDK
- Supabase packages
- Build Actions

## Security

- Supabase **anon key only** in client applications.
- No service-role key in the app.
- Supabase configuration injected during build.
- Keys never committed to the repository.
- Permissive RLS acceptable during private two-person MVP testing.

---

# 4. Core Data Model

## circles

```text
code (6-digit unique)
name
created_at
```

members

```text
id (uuid)
circle_code
display_name
avatar_id        # Dola sprite ID (see AVATAR_CODEMAP.md)
created_at
```

tasks

```text
id
circle_code
text

created_by_member_id
created_by_name
created_by_avatar

claimed_by_member_id    # nullable
claimed_by_name         # nullable
claimed_by_avatar       # nullable

created_at
claimed_at              # nullable
done_at                 # nullable — set when claimer taps Done
```

Snapshot Rule

Names and avatars are stored on tasks at creation and claim time.

This preserves history if a member:

· Changes display name
· Changes avatar
· Leaves the circle

If a claimed task owner leaves the circle, retain the claim snapshot on the task. Do not rewrite historical records.

---

5. Future-Proof Activity Table

activity

Included in v0.1 even if hidden from the UI.

```text
id
circle_code
member_id
member_name      # snapshot
member_avatar    # snapshot
action           # task_created | task_claimed | task_done | task_deleted | member_joined | member_left
task_id          # nullable
task_text        # nullable snapshot
timestamp
```

Examples

```text
Dan created "Buy Milk"
Mum claimed "Buy Milk"
Dan completed "Buy Milk"
```

---

6. User Flow

Create Circle

1. Enter circle name.
2. Generate unique six-digit code.
3. Create creator member (display name + avatar).
4. Save member_id and circle_code locally.
5. Show Invite Code screen.
6. Go to Hub.

Join Circle

1. Enter six-digit code.
2. Choose display name.
3. Choose avatar.
4. Create member record.
5. Save member_id and circle_code locally.
6. Open Hub.

Complete Task

1. Claimer opens Family Hub.
2. Claimer taps quiet Done on their claimed task.
3. Task leaves the active board immediately on both devices.
4. Activity logs task_done.
5. Completed task appears in quiet History.

Delete Unclaimed Task

1. Creator taps delete on their own unclaimed task.
2. Task is removed from the active board.
3. Activity logs task_deleted.

Leave Circle

1. Tap Leave This Circle from the People screen.
2. Remove local member data.
3. Return to Welcome screen.

---

7. Screens (MVP)

Screen 1 — Welcome

Elements:

· Heart logo
· KINLY CARE
· "Organise the care. Share the load."
· Create Circle (orange pill → Create Circle bottom sheet)
· Join Circle (sage pill → Join Circle bottom sheet)
· Privacy line:

```text
Private family circles.
Only invited members can join.
```

Purpose:

· Entry point only.
· No onboarding complexity.

---

Screen 2 — Invite Code

Elements:

· Circle avatar
· Circle name
· Large six-digit code
· Copy Code button

Message:

```text
Codes don't expire.
Share carefully.
```

Primary Action:

```text
Go to Hub
```

---

Screen 3 — Family Hub

Elements:

· Circle name
· Current user avatar
· Gentle date line
· Today / This Week toggle

Input Prompt:

```text
What needs doing? Tap to add…
```

Task Row Rules

Unclaimed

Display:

```text
Task text
Tiny creator avatar
Creator name
I'll do this
```

Claimed

Display:

```text
Task text
Taken by [Name]
```

· If the current user is the claimer: show a quiet Done action.
· Others see only Taken by [Name].

Done

· Not shown in the active list.
· Stored with done_at; appears in quiet History.

Empty State

```text
Nothing yet.
What needs doing today?
```

Quiet History

· Simple bottom sheet accessible via a subtle History text link on Family Hub.
· Plain-text list:

```text
Buy milk — Done by Dan
Call GP surgery — Done by Sophie
```

· No statistics, no scores, no counters, no streaks.

Bottom Navigation:

```text
People
```

---

Screen 4 — People in Circle

Elements:

· Member avatars
· Member names
· Invite Code card
· Share Code action

Self Management:

· Edit display name
· Edit avatar

Circle Management:

```text
Leave This Circle
```

---

8. Design Language (Locked)

Reference:

Dola Master Style

Visual Goals

· Warm
· Caring
· Calm
· Readable
· Family-focused

Primary Colours

```css
Cream
Soft Orange
Sage Green
Warm Brown
```

UI Characteristics

· Large touch targets
· Rounded corners
· Soft shadows
· Generous spacing
· Friendly illustrations
· People-focused imagery

Avoid

· Medical aesthetics
· Corporate dashboards
· Dense information layouts
· Sharp edges
· Bright alert colours

Full detail: see docs/GRAPHIC_USER_INTERFACE.md.

---

9. Release Workflow

```text
GitHub Commit
      ↓
GitHub Actions
      ↓
Build APK
      ↓
GitHub Release
      ↓
Download APK
      ↓
Phone Testing
```

Supports:

· MatePad-only development
· No local Android Studio
· No local Flutter installation

Signing

Use a fixed keystore stored in GitHub Secrets so APKs can be upgraded in place without uninstalling existing versions.

---

10. Success Criteria For MVP

Kinly Care v0.1 succeeds if:

1. Two phones join the same circle.
2. One member creates a task.
3. Another member claims the task.
4. The change appears on both devices.
5. The claimer marks the task Done — it disappears from the active board on both devices and appears in quiet History.
6. The experience feels warm, calm, and effortless.

---

11. Confirmed Defaults (v0.1)

Item Decision
This Week definition Rolling last 7 days
Task lifecycle Claim → Done (quiet completion)
Task deletion Creator may delete own unclaimed task
Completed state Included: Done leaves active board; stored for History
Quiet History Included: plain-text sheet, no stats/counters
APK signing Fixed keystore in GitHub Secrets
Repository visibility Private
Supabase configuration GitHub Secrets + --dart-define
Unclaiming Not included
Reassigning Not included
Task Release v0.2 candidate

---

12. Current Consensus

✅ Product Scope

✅ Golden Rule #1

✅ Golden Rule #2

✅ Flutter

✅ Supabase

✅ GitHub Actions + Releases

✅ Shared Circle Model

✅ Voluntary Task Claiming

✅ Task Completion (Done) + Quiet History

✅ Four-Screen MVP

✅ Design Language

✅ Snapshot Rule

✅ Activity Table

✅ All v0.1 Defaults

✅ Circles per Device (Option B)

✅ Audio & Effects Policy

✅ iOS Deferred to v0.2

---

Status

Approved and Frozen (v1.3)

Target file:

```text
docs/KINLY_CARE_CODEMAP.md
```

---

13. Future Candidate Features (Not in v0.1)

These are intentionally not built for v0.1. They may be evaluated after real 2-person MVP testing.

Task Release

Purpose: Allow a member to voluntarily return a claimed task to the shared pool if their capacity changes.

Potential wording:

· Action: "I can't do this right now"
· Activity: Dan released "Pick up shopping"

Principle:

· No blame
· No pressure
· No warnings
· No metrics or tracking

Status: Evaluate after MVP testing (v0.2 candidate)

Why deferred:

· v0.1 lifecycle is Available → Taken by [Name] → Done.
· Release introduces an extra state/action before the core loop is proven.
· Don't solve problems before they appear.

---

14. Reaffirmed Exclusions

Locked for v0.1 (Dola review + audio/effects review):

· No reminders
· No task grouping / categories
· No points
· No leaderboards
· No gamification
· No background music
· No sound effects / stings
· No notification sounds
· No confetti
· No particles / sparkles / star bursts
· No fireworks
· No floating hearts
· No reward / achievement animations
· No glow or shine effects
· No bouncing / spring animations
· No animated backgrounds
· No completion counters, streaks, scores, or badges

Allowed (functional polish only)

· Soft fade-ins (150–200ms, ease-out)
· Gentle screen transitions
· Bottom-sheet slide-up animations
· Subtle button press feedback (opacity 0.92 / scale 0.98)
· Quiet state change on claim and Done (button fades out; task quietly leaves active board)

Marketing only

Decorative dots, organic shapes, soft blobs, sparkle marks, and warm illustrations may appear outside the phone frame in posters and branding — never inside the app UI.

Principle

The emotional experience comes from people helping each other, not from visual rewards.
If kindness needs confetti to feel meaningful, the design has failed. 🤍

Full detail: see docs/GRAPHIC_USER_INTERFACE.md Section 15.

---

15. Circles per Device (v1.1 clarification — scope unchanged)

Decision: Option B — backend prepared for many, UI ships one active circle.

· Schema supports unlimited memberships per device (no SQL change).
· v0.1 local storage: membership list + active_circle_code pointer (single item in practice).
· v0.1 UI: one active circle at a time. No circle switcher screen.
· Leave This Circle removes that membership and returns to Welcome.
· v0.2 candidate: in-app circle switcher for users managing multiple care circles.

Status: Deepseek ✅ | Mico ✅ | Dola ✅ (philosophy preserved) | Dan ⏳

---

16. iOS Support (Future Candidate — v0.2)

· Flutter codebase is cross-platform: one design, one codebase.
· v0.1 ships Android APK only to prove the core loop with two phones.
· No platform-specific features permitted in v0.1 unless required for core functionality.
· v0.1 code kept iOS-ready from day one:
  · Respect SafeArea.
  · Avoid Android-only APIs.
  · Avoid hardcoded Material assumptions.
  · Use platform-neutral Flutter widgets where possible.
· v0.2 candidate: iOS build via GitHub Actions macOS runner / Codemagic / Xcode Cloud + TestFlight for 2-person testing.
· Requires Apple Developer Program (~$99/yr).
· CI plan: build-apk.yml now; separate build-ios.yml later.
  Evaluate Codemagic only when iOS enters active testing.

Sequence: Android Proof → Android Polish → iOS TestFlight.

Status: Deepseek ✅ | Mico ✅ | Dan ⏳

---

17. Task Completion & Quiet History (v1.3)

Decision: Option B — Available → Taken by [Name] → Done.

· Done action visible only to the claimer.
· Tap Done → task leaves the active board immediately on both devices.
· No sound, no animation reward, no confetti, no points, no streaks.
· Store done_at on task; keep claim snapshot (claimed_by_*).
· Activity logs task_done.
· Quiet History: simple bottom sheet, plain text only:

```text
Buy milk — Done by Dan
Call GP surgery — Done by Sophie
```

· No statistics, scores, counters, badges.
· No unclaiming / reassigning / Task Release in v0.1 — release remains v0.2 candidate.
· Golden Rule check: tasks remain plain text; no icons/categories; no gamification.

Status: Deepseek ✅ | Mico ✅ (STORIES_2 recommendation) | Dola ✅ | Dan ⏳

---

End of CODEMAP

```

### One small GUI addendum for `Done` (optional)
If you want it in `GRAPHIC_USER_INTERFACE.md`:
- Claimed task tile, claimer only: right-side small quiet pill **`Done`** — height 36, sage or outlined `outlineWarm`, text `brownWarm` 14/600; no icon, no glow, no celebration.
- Tapping it quietly fades the tile out; no motion beyond the existing 150–200ms fade.

Once Mico/Dola sign off on v1.3, the frozen CODEMAP includes completion and the core loop is:

> **Create → Claim → Done → Quiet History** 🤍

— **Deepseek@kinly-care**

# 18. Today / This Week Semantics (v1.4 clarification)

Decision:
- Active tasks (`done_at IS NULL`) are always visible in both views.
- Tasks never disappear because of age.
- **Today** = all active tasks (unclaimed + claimed), regardless of creation date.
- **This Week** = all active tasks + a muted "Done this week" list (rolling last 7 days).
- **History** = full quiet archive of all completed tasks.
- No due dates, no deadlines, no overdue states.

Rationale:
- Tasks have no due dates by design.
- Story 20 (The Slow Reader) requires tasks to remain visible until tended.
- Rolling 7 days applies only to completed tasks in This Week view.

Status: Deepseek ✅ | Mico ⏳ | Dola ✅ | Dan ⏳