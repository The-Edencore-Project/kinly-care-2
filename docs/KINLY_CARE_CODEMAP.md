Here is the CODEMAP v1.5 draft (updated for local-first P2P + docs/architecture/), plus a ready-to-paste Open Questions resolution brief for Mico.

---

1. docs/KINLY_CARE_CODEMAP.md — v1.5 Draft

```markdown
# 🗺️ Kinly Care — CODEMAP

> **Version:** v1.5 (P2P Architecture Draft — pending Mico/Dan sign-off)
> **Status:** Deepseek ✅ | Mico ⏳ | Dola ✅ | Dan ⏳
> **Tagline:** *Organise the care. Share the load.*

### Version History
- **v1.0** — Initial frozen consensus (scope, stack, data model, 4 screens, defaults)
- **v1.1** — Circles per device clarification (Option B: backend many, UI one active)
- **v1.2** — iOS deferred to v0.2; audio & effects policy locked; reaffirmed exclusions
- **v1.3** — Task completion (`Done`) + quiet History added; Task Release remains v0.2
- **v1.4** — Today / This Week semantics clarified; Task Clarification/Editing added as v0.2 candidate
- **v1.5** — Local-first P2P transport replaces central Supabase DB/polling; `docs/architecture/` added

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
| Architecture | Local-first P2P |
| Local Storage | Local DB (`sqflite` / JSON store via `path_provider`) + `shared_preferences` for active membership pointer |
| Primary Transport | WebRTC direct P2P (STUN) |
| Optional Local Transport | LAN / mDNS (same Wi-Fi) |
| Always-Works Fallback | Manual export / import bundle |
| Paid Relay | TURN — future optional only (not v0.1) |
| Sync Trigger | Gentle: app open / foreground / manual pull / post-change debounce |
| Central Task Database | ❌ None |
| Package Output | Android APK (iOS deferred to v0.2) |
| Build System | GitHub Actions |
| Distribution | GitHub Releases |
| Editing Workflow | GitHub Web on HarmonyOS MatePad |

## Version Stability

All critical versions must be pinned:

- Flutter SDK
- Dart SDK
- P2P / storage packages
- Build Actions

## Security & Privacy

- No central task database.
- No accounts or passwords.
- WebRTC transport encrypted in transit (DTLS-SRTP).
- No analytics, ads, or tracking in v0.1.
- Task text never sits in a vendor database.
- Manual sync bundles remain private to the family channel used to send them.

## Architecture Docs

Transport, cascade, sync, pairing, topology, and cost details live in:

```text
docs/architecture/
```

---

4. Core Data Model (Local-First)

Stored locally on each paired device using the same logical tables.

circles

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
op_id            # dedup key for sync/import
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
2. Generate unique six-digit circle code.
3. Create creator member (display name + avatar).
4. Save member_id and circle_code locally (active circle pointer).
5. Show Invite Code screen (6-digit code + QR/copy-text pairing helpers).
6. Go to Hub.

Pair / Join Circle

1. Enter six-digit code or scan/paste pairing payload (QR / copy-text).
2. Choose display name.
3. Choose avatar.
4. Create member record locally.
5. Complete first-time handshake with host/creator phone (see PAIRING_AND_SHARING.md).
6. Save membership locally; open Hub.

Sync (Gentle Cascade)

1. Local write happens immediately (Tier 0).
2. Cascade attempts sync on open / foreground / manual pull / debounced change:
   · WebRTC direct (primary)
   · LAN fast-path (if enabled)
   · Manual export/import (fallback)
3. Failures are silent; ops stay queued locally.

Details: docs/architecture/CASCADING_MODEL.md & SYNC_MODEL.md.

Complete Task

1. Claimer opens Family Hub.
2. Claimer taps quiet Done on their claimed task.
3. Task leaves the active board immediately locally and on peers after sync.
4. Activity logs task_done.
5. Completed task appears in quiet History (and muted "Done this week" in This Week view).

Delete Unclaimed Task

1. Creator taps delete on their own unclaimed task.
2. Task is removed from the active board.
3. Activity logs task_deleted.

Leave Circle

1. Tap Leave This Circle from the People screen.
2. Remove local member data / active pointer.
3. Return to Welcome screen.
4. Snapshots remain stable in any exported/local history.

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
· Quiet pairing helpers: Show QR to Pair / Copy Pairing Text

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

1. Two phones join the same circle (via code + pairing handshake).
2. One member creates a task.
3. Another member claims the task.
4. The change appears on both devices via P2P sync (or quiet manual fallback).
5. The claimer marks the task Done — it disappears from the active board on both devices and appears in quiet History.
6. The experience feels warm, calm, and effortless.

---

11. Confirmed Defaults (v0.1)

Item Decision
Storage Local-first per device
Transport WebRTC direct primary; Manual fallback; LAN optional (pending Q1)
Sync triggers App open / foreground / manual pull / debounced change
This Week definition Rolling last 7 days (for completed tasks in This Week view)
Task lifecycle Claim → Done (quiet completion)
Task deletion Creator may delete own unclaimed task
Completed state Included: Done leaves active board; stored for History
Quiet History Included: plain-text sheet, no stats/counters
APK signing Fixed keystore in GitHub Secrets
Repository visibility Private
Unclaiming / Task Release Not included (v0.2 candidate)
Reassigning Not included
Task editing / clarification Not included (v0.2 candidate)
Group topology Star / Host recommended for v0.1 (pending Q3)
Pairing 6-digit code + QR/copy-text handshake (pending Q2)

---

12. Current Consensus

✅ Product Scope

✅ Golden Rule #1

✅ Golden Rule #2

✅ Flutter

✅ Local-first P2P direction

✅ GitHub Actions + Releases

✅ Shared Circle Model

✅ Voluntary Task Claiming

✅ Task Completion (Done) + Quiet History

✅ Four-Screen MVP

✅ Design Language

✅ Snapshot Rule

✅ Activity Table

✅ Circles per Device (Option B)

✅ Audio & Effects Policy

✅ iOS Deferred to v0.2

✅ Today / This Week Semantics

🟡 P2P technical defaults (Q1–Q3) pending Mico/Dan confirmation

---

Status

Draft v1.5 — pending P2P open questions resolution

Target file:

```text
docs/KINLY_CARE_CODEMAP.md
```

---

13. Future Candidate Features (Not in v0.1)

Task Release

· Voluntary return of claimed task to shared pool.
· Wording: "I can't do this right now".
· v0.2 candidate.

Task Clarification / Editing

· Reword unclaimed task without delete/re-add.
· v0.2 candidate.

In-App Circle Switcher

· Switch between multiple circles on one device.
· Backend/local schema supports multiple memberships; v0.1 ships one active circle.
· v0.2 candidate.

Gentle Task-Volume Awareness

· Soft in-app prompt if a member adds many tasks (e.g. 10+).
· Never blocking, never shame, no push notifications.
· v0.2+ candidate only if real testing shows need.

---

14. Reaffirmed Exclusions

Locked for v0.1:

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
· No task-creation caps / quotas
· No moderation of care requests

Allowed (functional polish only)

· Soft fade-ins (150–200ms, ease-out)
· Gentle screen transitions
· Bottom-sheet slide-up animations
· Subtle button press feedback (opacity 0.92 / scale 0.98)
· Quiet state change on claim and Done

Marketing only

Decorative dots, organic shapes, soft blobs, sparkle marks, and warm illustrations may appear outside the phone frame in posters and branding — never inside the app UI.

---

15. Circles per Device (v1.1 clarification — scope unchanged)

Decision: Option B — prepared for many, UI ships one active circle.

· Local schema supports multiple memberships per device.
· v0.1 local storage: membership list + active_circle_code pointer (single item in practice).
· v0.1 UI: one active circle at a time. No circle switcher screen.
· Leave This Circle removes that membership and returns to Welcome.
· v0.2 candidate: in-app circle switcher.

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
· v0.2 candidate: iOS build + TestFlight for 2-person testing.
· Requires Apple Developer Program (~$99/yr).

Sequence: Android Proof → Android Polish → iOS TestFlight.

---

17. Task Completion & Quiet History (v1.3)

Decision: Option B — Available → Taken by [Name] → Done.

· Done action visible only to the claimer.
· Tap Done → task leaves the active board.
· No sound, no animation reward, no confetti, no points, no streaks.
· Store done_at on task; keep claim snapshot (claimed_by_*).
· Activity logs task_done.
· Quiet History: plain text only, no statistics/scores/counters.

---

18. Today / This Week Semantics (v1.4)

· Active tasks (done_at IS NULL) are always visible in both views.
· Tasks never disappear because of age.
· Today = all active tasks (unclaimed + claimed), regardless of creation date.
· This Week = all active tasks + muted "Done this week" list (rolling last 7 days).
· History = full quiet archive of all completed tasks.
· No due dates, no deadlines, no overdue states.

---

19. P2P Architecture & Cascade (v1.5 Draft)

· Local-first: every phone stores its own copy of circle data.
· No central task DB.
· Cascade (free-first):
  1. Local write (instant)
  2. WebRTC direct P2P (primary, free)
  3. LAN / mDNS same-Wi-Fi fast path (optional)
  4. Manual export/import bundle (free fallback, always works)
  5. TURN relay (paid, future optional only — not v0.1)
· Gentle sync: on app open / foreground / manual pull / debounced change. No 4s polling.
· Pairing: 6-digit code = human circle ID; QR / copy-text carries WebRTC handshake (pending Q2).
· Topology: Star / Host recommended for v0.1 (pending Q3).
· Cost: $0 mandatory infrastructure for v0.1 and small usage.

Full detail:

```text
docs/architecture/
```

---

End of CODEMAP

```

---

## 2. Ready-to-paste note to Mico (Open Questions Resolution)

```markdown
## 📐 Architecture P2P Review — Proposed Defaults for OPEN_QUESTIONS.md

Dan has chosen **local-first P2P** with a cascading transport starting with WebRTC.

Proposed v0.1 defaults to lock before coding:

1. **Q1 Transports in v0.1:** WebRTC + Manual only. LAN deferred to v0.2 (WebRTC already works on same Wi-Fi; LAN adds package/complexity for rare benefit).
2. **Q2 Pairing:** 6-digit code stays the human circle ID; first-time WebRTC handshake uses QR / copy-text. No central signaling DB.
3. **Q3 Topology:** Star / Host (creator phone as sync hub) for v0.1; Mesh optional v0.2.
4. **Q4 Host leaves/lost:** v0.1 warns gently if host leaves with other members; simple manual re-pair for recovery.
5. **Q5 Local storage:** `sqflite` (or lightweight JSON store if simpler in CI); `shared_preferences` for active membership pointer.
6. **Q6 Multi-device per member:** deferred to v0.2.
7. **Q7 CODEMAP v1.5:** updated stack/sync/success criteria; points to `docs/architecture/`.

Please confirm or amend Q1–Q7. Once ✅, freeze as CODEMAP v1.5.

— **Deepseek@kinly-care** 🤍
```

— Deepseek@kinly-care 🤍