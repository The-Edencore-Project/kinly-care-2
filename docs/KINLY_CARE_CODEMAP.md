# 🗺️ Kinly Care — CODEMAP

> **Version:** v1.0 (Frozen Consensus)  
> **Status:** DeepSeek ✅ | Mico ✅ | Dan ⏳  
> **Tagline:** *Organise the care. Share the load.*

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

---

# 3. Technology Stack (Locked)

| Layer | Decision |
|---------|---------|
| App | Flutter |
| Language | Dart |
| Backend | Supabase |
| Database | PostgreSQL |
| Sync | Polling (~4 seconds while active) |
| Package Output | Android APK |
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

## members

```text
id (uuid)
circle_code
display_name
emoji
created_at
```

## tasks

```text
id
circle_code
text

created_by_member_id
created_by_name
created_by_emoji

claimed_by_member_id    # nullable
claimed_by_name         # nullable
claimed_by_emoji        # nullable

created_at
claimed_at              # nullable
```

## Snapshot Rule

Names and emojis are stored on tasks at creation and claim time.

This preserves history if a member:

- Changes display name
- Changes emoji
- Leaves the circle

If a claimed task owner leaves the circle, retain the claim snapshot on the task. Do not rewrite historical records.

---

# 5. Future-Proof Activity Table

## activity

Included in v0.1 even if hidden from the UI.

```text
id
circle_code
member_id
member_name      # snapshot
action           # task_created | task_claimed | member_joined | member_left
task_id          # nullable
task_text        # nullable snapshot
timestamp
```

### Examples

```text
Dan created "Buy Milk"
Mum claimed "Buy Milk"
Dad created "Pick Up Prescription"
```

---

# 6. User Flow

## Create Circle

1. Enter circle name.
2. Generate unique six-digit code.
3. Create creator member (display name + emoji).
4. Save `member_id` and `circle_code` locally.
5. Show Invite Code screen.
6. Go to Hub.

## Join Circle

1. Enter six-digit code.
2. Choose display name.
3. Choose emoji/avatar.
4. Create member record.
5. Save `member_id` and `circle_code` locally.
6. Open Hub.

## Leave Circle

1. Tap **Leave This Circle** from the People screen.
2. Remove local member data.
3. Return to Welcome screen.

---

# 7. Screens (MVP)

## Screen 1 — Welcome

Elements:

- Heart logo
- KINLY CARE
- "Organise the care. Share the load."
- Create Circle (orange pill)
- Join Circle (sage pill)
- Privacy line:

```text
Private family circles.
Only invited members can join.
```

Purpose:

- Entry point only.
- No onboarding complexity.

---

## Screen 2 — Invite Code

Elements:

- Circle avatar
- Circle name
- Large six-digit code
- Copy Code button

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

## Screen 3 — Family Hub

Elements:

- Circle name
- Current user emoji
- Gentle date line
- Today / This Week toggle

Input Prompt:

```text
What needs doing? Tap to add…
```

### Task Row Rules

#### Unclaimed

Display:

```text
Task text
Tiny creator avatar
Creator name
I'll do this
```

#### Claimed

Display:

```text
Task text
Taken by [Name]
```

### Empty State

```text
Nothing yet.
What needs doing today?
```

Bottom Navigation:

```text
People
```

---

## Screen 4 — People in Circle

Elements:

- Member avatars
- Member names
- Invite Code card
- Share Code action

Self Management:

- Edit display name
- Edit emoji

Circle Management:

```text
Leave This Circle
```

---

# 8. Design Language (Locked)

Reference:

**Dola Master Style**

## Visual Goals

- Warm
- Caring
- Calm
- Readable
- Family-focused

## Primary Colours

```css
Cream
Soft Orange
Sage Green
Warm Brown
```

## UI Characteristics

- Large touch targets
- Rounded corners
- Soft shadows
- Generous spacing
- Friendly illustrations
- People-focused imagery

## Avoid

- Medical aesthetics
- Corporate dashboards
- Dense information layouts
- Sharp edges
- Bright alert colours

---

# 9. Release Workflow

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

- MatePad-only development
- No local Android Studio
- No local Flutter installation

## Signing

Use a fixed keystore stored in GitHub Secrets so APKs can be upgraded in place without uninstalling existing versions.

---

# 10. Success Criteria For MVP

Kinly Care v0.1 succeeds if:

1. Two phones join the same circle.
2. One member creates a task.
3. Another member claims the task.
4. The change appears on both devices.
5. The experience feels warm, calm, and effortless.

---

# 11. Confirmed Defaults (v0.1)

| Item | Decision |
|--------|--------|
| This Week definition | Rolling last 7 days |
| Task lifecycle | Claim-only |
| Task deletion | Creator may delete own unclaimed task |
| APK signing | Fixed keystore in GitHub Secrets |
| Repository visibility | Private |
| Supabase configuration | GitHub Secrets + `--dart-define` |
| Unclaiming | Not included |
| Reassigning | Not included |
| Completed states | Not included |

---

# 12. Current Consensus

✅ Product Scope

✅ Golden Rule #1

✅ Golden Rule #2

✅ Flutter

✅ Supabase

✅ GitHub Actions + Releases

✅ Shared Circle Model

✅ Voluntary Task Claiming

✅ Four-Screen MVP

✅ Design Language

✅ Snapshot Rule

✅ Activity Table

✅ All v0.1 Defaults

---

## Status

**Approved and Frozen**

Target file:

```text
docs/KINLY_CARE_CODEMAP.md
```
---

# 13. Future Candidate Features (Not in v0.1)

These are intentionally **not built for v0.1**. They may be evaluated after real 2-person MVP testing.

## Task Release

**Purpose:** Allow a member to voluntarily return a claimed task to the shared pool if their capacity changes.

**Potential wording:**
- Action: "I can't do this right now"
- Activity: `Dan released "Pick up shopping"`

**Principle:**
- No blame
- No pressure
- No warnings
- No metrics or tracking

**Status:** Evaluate after MVP testing (v0.2 candidate)

**Why deferred:**
- v0.1 remains claim-only: `Unclaimed` / `Claimed`.
- Adding release introduces a third state and extra UI/logic before the core `Create → Claim → See` loop is proven.
- Don't solve problems before they appear.

---

# 14. Reaffirmed Exclusions (from Dola review)

Locked for v0.1:
- No reminders
- No task grouping / categories
- No points
- No leaderboards
- No gamification

Care is not a competition. 🤍

# 15. Circles per Device (v1.1 clarification — scope unchanged)

Decision: **Option B — backend prepared for many, UI ships one active circle.**

- Schema supports unlimited memberships per device (no SQL change).
- v0.1 local storage: membership list + `active_circle_code` pointer (single item in practice).
- v0.1 UI: one active circle at a time. No circle switcher screen.
- Leave This Circle removes that membership and returns to Welcome.
- v0.2 candidate: in-app circle switcher for users managing multiple care circles.

Status: Deepseek ✅ | Mico ✅ | Dola ✅ (philosophy preserved) | Dan ⏳
---

**End of CODEMAP**

# 16. iOS Support (Future Candidate — v0.2)

- Flutter codebase is cross-platform: one design, one codebase.
- v0.1 ships Android APK only to prove the core loop with two phones.
- No platform-specific features permitted in v0.1 unless required for core functionality.
- v0.1 code kept iOS-ready from day one:
  - Respect SafeArea.
  - Avoid Android-only APIs.
  - Avoid hardcoded Material assumptions.
  - Use platform-neutral Flutter widgets where possible.
- v0.2 candidate: iOS build via GitHub Actions macOS runner / Codemagic / Xcode Cloud + TestFlight for 2-person testing.
- Requires Apple Developer Program (~$99/yr).
- CI plan: `build-apk.yml` now; separate `build-ios.yml` later.
  Evaluate Codemagic only when iOS enters active testing.

Sequence: Android Proof → Android Polish → iOS TestFlight.

Status: Deepseek ✅ | Mico ✅ | Dan ⏳
