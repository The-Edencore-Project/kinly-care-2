# 🗺️ Kinly Care — CODEMAP

> **Version:** v1.1 (Frozen Consensus)
>
> **Status:** DeepSeek ✅ | Mico ✅ | Dan ⏳
>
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
- No ownership until claimed.
- No assigning tasks to another person.

## Explicitly Excluded From MVP

- Chat / messaging
- Calendars
- Due dates
- Deadlines
- Reminders
- Push notifications
- Medication tracking
- Appointment management
- Journals
- Photos
- Attachments
- AI features
- Gamification
- Points
- Badges
- Leaderboards
- Task categories
- Task colours
- Task icons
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
| Local Storage | shared_preferences |
| Build System | GitHub Actions |
| Distribution | GitHub Releases |
| Package Output | Android APK |
| Repository | Private |
| Development Device | HarmonyOS MatePad |

## Cross-Platform Intent

Android-first.

iOS-ready from day one.

One codebase.

One design.

Flutter remains platform-neutral.

---

## Version Stability

Pin all critical versions:

- Flutter SDK
- Dart SDK
- Supabase packages
- GitHub Actions

---

## Security

- Supabase anon key only in client apps.
- No service-role keys in application code.
- Configuration injected via build process.
- Keys stored in GitHub Secrets.
- Keys never committed.
- Permissive RLS acceptable during private MVP testing.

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

claimed_by_member_id
claimed_by_name
claimed_by_emoji

created_at
claimed_at
```

## Snapshot Rule

Store display names and emojis on task creation and claim.

History must survive:

- Name changes
- Emoji changes
- Member departure

If a claimed member leaves:

- Preserve claim history.
- Never rewrite historical records.

---

# 5. Future-Proof Activity Table

Included in v0.1 even if hidden.

## activity

```text
id
circle_code
member_id
member_name
action
task_id
task_text
timestamp
```

## Actions

```text
task_created
task_claimed
member_joined
member_left
```

## Example Activity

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
3. Create creator member.
4. Save local membership.
5. Show Invite Code screen.
6. Open Hub.

## Join Circle

1. Enter six-digit code.
2. Choose display name.
3. Choose emoji.
4. Create member record.
5. Save membership locally.
6. Open Hub.

## Leave Circle

1. Open People screen.
2. Tap Leave This Circle.
3. Remove local membership.
4. Return to Welcome.

---

# 7. Screens (MVP)

## Screen 1 — Welcome

### Elements

- Heart logo
- KINLY CARE
- Tagline
- Create Circle
- Join Circle

### Privacy Message

```text
Private family circles.
Only invited members can join.
```

Purpose:

Entry point only.

---

## Screen 2 — Invite Code

### Elements

- Circle avatar
- Circle name
- Large six-digit code
- Copy Code button

### Message

```text
Codes don't expire.
Share carefully.
```

### Primary Action

```text
Go to Hub
```

---

## Screen 3 — Family Hub

### Elements

- Circle name
- Current user emoji
- Gentle date line
- Today / This Week toggle

### Task Input

```text
What needs doing? Tap to add...
```

## Unclaimed Task

```text
Task text
Creator avatar
Creator name
I'll do this
```

## Claimed Task

```text
Task text
Taken by [Name]
```

## Empty State

```text
Nothing yet.
What needs doing today?
```

## Bottom Navigation

```text
People
```

---

## Screen 4 — People

### Elements

- Member avatars
- Member names
- Invite code card
- Share code action

### Self Management

- Edit display name
- Edit emoji

### Circle Management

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
- Friendly
- Readable

## Colour Palette

```text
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
- People-focused visuals

## Avoid

- Clinical medical styling
- Corporate dashboards
- Dense information
- Sharp edges
- Aggressive colours

---

# 9. Platform Neutrality Rule

All v0.1 code must assume future iOS support.

## Permitted

- Standard Flutter widgets
- SafeArea
- Platform-neutral layouts
- Responsive sizing

## Avoid

- Android-specific APIs
- Hardcoded Material-only assumptions
- Platform-specific navigation unless essential

---

# 10. Release Workflow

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

## APK Signing

Use a fixed keystore stored in GitHub Secrets.

Allows upgrades without uninstalling.

---

# 11. Success Criteria (MVP)

Kinly Care v0.1 succeeds if:

1. Two phones join the same circle.
2. One member creates a task.
3. Another member claims the task.
4. Changes sync correctly.
5. Both devices display identical state.
6. APK upgrades without data loss.
7. Create → Claim → Sync works reliably across repeated tests.
8. Experience feels warm, calm and effortless.

---

# 12. Confirmed Defaults (v0.1)

| Item | Decision |
|---------|---------|
| This Week definition | Rolling last 7 days |
| Task lifecycle | Claim-only |
| Task deletion | Creator deletes own unclaimed task |
| Repository | Private |
| APK signing | Fixed keystore |
| Supabase config | GitHub Secrets + dart-define |
| Unclaiming | Not included |
| Reassigning | Not included |
| Completed states | Not included |

---

# 13. Build Order

## v0.1

Prove the care loop.

```text
Create Circle
      ↓
Join Circle
      ↓
Add Task
      ↓
Claim Task
      ↓
Sync
```

Nothing else matters until this works.

## v0.2

Potential items:

- TestFlight
- iOS build pipeline
- Multi-circle switcher
- Task release testing

## v0.3+

User-led feature expansion only.

No speculative features.

---

# 14. Future Candidate Features

## Task Release

Purpose:

Allow a member to voluntarily return a claimed task.

### Example

```text
Dan released "Pick up shopping"
```

### Principles

- No blame
- No pressure
- No tracking
- No metrics

### Deferred Because

v0.1 remains:

```text
Unclaimed
Claimed
```

Release introduces a third state.

Prove the loop first.

---

# 15. Circles Per Device

## Decision

Backend supports many circles.

UI ships one active circle.

## v0.1

- Membership model supports multiple circles.
- Single active circle.
- No circle switcher UI.
- Leaving active circle returns user to Welcome.

## v0.2 Candidate

Circle switcher screen.

Status:

DeepSeek ✅ | Mico ✅ | Dola ✅ | Dan ⏳

---

# 16. iOS Support (Future Candidate — v0.2)

## Principle

Flutter remains cross-platform.

One codebase.

One design.

Multiple platforms.

## v0.1 Strategy

- Android APK only.
- Core loop proven with two phones.
- No platform-specific features unless absolutely required.
- Keep all code iOS-ready.

## iOS Readiness Requirements

- Use SafeArea.
- Avoid Android-only APIs.
- Avoid Material assumptions.
- Use platform-neutral widgets.

## Future Build Options

- GitHub Actions macOS runner
- Codemagic
- Xcode Cloud

## Distribution

- TestFlight preferred.
- Apple Developer Program required (~$99/year).

## CI Roadmap

```text
v0.1
build-apk.yml

v0.2
build-ios.yml
```

Evaluate Codemagic only if iOS testing becomes active.

## Recommended Sequence

```text
Android Proof
      ↓
Android Polish
      ↓
iOS TestFlight
```

Status:

DeepSeek ✅ | Mico ✅ | Dan ⏳

---

# 17. Current Consensus

✅ Product scope frozen

✅ Four-screen MVP

✅ Flutter + Supabase

✅ Shared family circles

✅ Voluntary task claiming

✅ Snapshot history rule

✅ Activity table

✅ Android-first workflow

✅ iOS-ready codebase

✅ GitHub Actions release pipeline

✅ All v0.1 defaults confirmed

---

# Status

**Approved and Frozen**

Target:

```text
docs/KINLY_CARE_CODEMAP.md
```

---

**End of CODEMAP v1.1** 🤍
