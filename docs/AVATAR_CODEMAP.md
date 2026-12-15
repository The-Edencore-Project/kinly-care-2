# 🫂 Kinly Care — AVATAR_CODEMAP

> **Version:** v1.0 (Frozen Consensus)
> **Status:** DeepSeek ✅ | Dola ✅ | Mico ✅ | Dan ⏳
> **Aligned To:** `docs/KINLY_CARE_CODEMAP.md`
> **Aligned To:** `docs/GRAPHIC_USER_INTERFACE.md`
> **Tagline:** *People = Avatars. Tasks = Plain Text.*

---

# 1. Purpose

Avatars exist for one reason:

> **Help people instantly recognise who is helping.**

Kinly Care is built around a simple human principle:

```text
People have identity.
Tasks do not.
```

Per Golden Rule #1:

- People use avatars and names.
- Tasks remain plain text.
- Tasks never receive icons, categories, colours or decorative artwork.

The avatar system provides warmth and recognition without adding complexity.

---

# 2. Golden Rule #1

> **People = Avatars. Tasks = Plain Text. Keep It Clean.** 🫂

## People

People may have:

- Avatar
- Display name
- Membership in a circle

## Tasks

Tasks remain:

- Plain text
- Uncategorised
- Uncoloured
- Unranked

The system should never evolve into:

```text
Task Icons
Task Categories
Task Tags
Task Badges
Task Rewards
```

---

# 3. Avatar Philosophy

Kinly Care avatars are not social-media profiles.

They are not collectibles.

They are not customisable characters.

They are simply:

> Small, warm, recognisable faces that help family members identify each other quickly.

The avatar system should feel:

- Calm
- Friendly
- Lightweight
- Consistent
- Private

---

# 4. Technical Decision

## Official Approach

✅ Sprite-based avatar assets

---

### Approved

```text
PNG Sprites
WebP Sprites
```

Stored locally within the application.

---

### Rejected

❌ Runtime-generated avatars

❌ AI-generated avatars

❌ Code-drawn portrait systems

❌ Photo uploads

❌ Remote avatar fetching

❌ NFT/profile systems

---

# 5. Why Sprites Were Chosen

Sprite assets provide:

- Consistent appearance across devices
- Simple GitHub-web workflow
- Zero runtime drawing complexity
- No dependency on operating-system emoji styles
- Direct alignment with Dola's artwork

The Kinly Care visual identity should belong to Kinly Care.

Not Android.

Not iOS.

Not Samsung.

Not Huawei.

---

# 6. Visual Style (Locked)

Reference:

**Dola Master Style**

All avatars should follow the same illustration language.

---

## Required Characteristics

✅ Flat illustration

✅ Warm colours

✅ Soft shapes

✅ Friendly appearance

✅ Head-and-shoulders composition

✅ Circular presentation

✅ Minimal visual noise

---

## Preferred Palette

```text
Cream
Peach
Soft Orange
Terracotta
Sage
Warm Brown
```

---

## Avoid

❌ Photorealism

❌ Harsh outlines

❌ Gradients

❌ Metallic effects

❌ Neon colours

❌ Gaming aesthetics

❌ Medical imagery

❌ Status indicators

---

# 7. Current Visual Review

## Avatar 01

Long dark hair.

✅ Approved

---

## Avatar 02

Wavy brown hair.

✅ Approved

---

## Avatar 03

Short dark hair.

✅ Approved

---

## Avatar 04

Auburn / ginger hair.

✅ Approved

---

## Avatar 05

Short golden hair.

🟡 Approved with minor style note.

Current version contains a thin outline.

Future refresh may optionally bring it into the softer no-outline style used by the other avatars.

---

# 8. Asset Structure

Folder:

```text
assets/
└── avatars/
```

Naming:

```text
avatar_01.png
avatar_02.png
avatar_03.png
avatar_04.png
avatar_05.png
avatar_06.png
avatar_07.png
avatar_08.png
```

---

## Naming Rule

Use neutral IDs only.

Never:

```text
mum.png
dad.png
daughter.png
grandad.png
```

Identity belongs to the user profile.

Not the file name.

---

# 9. Asset Specification

## Format

```text
PNG
```

Preferred.

```text
WebP
```

Allowed.

---

## Size

Recommended:

```text
512 × 512
```

Acceptable:

```text
256 × 256
```

---

## Target File Size

```text
50–80 KB
```

per avatar where practical.

---

## Canvas

```text
Square
```

Application will display avatars inside circular crops.

---

# 10. Avatar Set Size

## MVP Target

```text
6–8 avatars
```

Total.

Small.

Curated.

Deliberate.

---

## Recommended Additions

- Older adult option
- Additional adult option
- Additional hairstyle variation

Avoid hundreds of avatars.

Choice should feel simple.

Not overwhelming.

---

# 11. Default Avatar Rule

The first available avatar may be preselected.

However:

> The avatar picker should always be visible during onboarding.

Users should be encouraged to select an avatar before continuing.

This improves recognition inside family circles.

---

# 12. User Interface Sizes

| Location | Size |
|----------|----------|
| Invite Screen Hero | 64–88 |
| Profile Picker | 56–64 |
| People List | 44 |
| Header Avatar | 32 |
| Task Snapshot | 18–20 |

---

# 13. Rendering Rules

Always:

✅ Circular crop

✅ Consistent sizing

✅ Display name nearby

✅ Asset-based rendering

---

Never:

❌ Borders

❌ Glow effects

❌ Status rings

❌ Animation

❌ Particles

❌ Notification indicators

---

# 14. Widget Contract

```dart
AvatarChip(
  avatarId: 'avatar_02',
  size: 44,
)
```

Responsibilities:

- Resolve avatar ID
- Load correct asset
- Render circular crop
- Apply fallback if missing

---

# 15. Data Model

## Members

```text
id
circle_code
display_name
avatar_id
created_at
```

---

## Tasks

```text
created_by_member_id
created_by_name
created_by_avatar

claimed_by_member_id
claimed_by_name
claimed_by_avatar
```

---

## Activity

```text
member_id
member_name
member_avatar

action
task_id
task_text

timestamp
```

---

# 16. Snapshot Rule

Avatar IDs are stored as historical snapshots.

Examples:

```text
created_by_avatar

claimed_by_avatar

member_avatar
```

must not be rewritten later.

If a user:

- Changes avatar
- Changes name
- Leaves a circle

existing records remain unchanged.

History is preserved.

---

# 17. Create & Join Flow

## Create Circle

1. Enter circle name.
2. Enter display name.
3. Select avatar.
4. Create circle.
5. Continue.

---

## Join Circle

1. Enter invite code.
2. Enter display name.
3. Select avatar.
4. Join circle.
5. Continue.

---

# 18. Profile Editing

Users may edit:

```text
Display Name
Avatar
```

from:

```text
People → Edit Profile
```

Changes affect future activity only.

Historical snapshots remain unchanged.

---

# 19. Not Allowed In v0.1

The following are explicitly rejected:

❌ Photo uploads

❌ Camera integration

❌ Avatar marketplace

❌ AI avatar generation

❌ Avatar achievements

❌ Unlockable frames

❌ Animated avatars

❌ Online indicators

❌ Status rings

❌ Custom drawing tools

---

# 20. Accessibility

## Missing Avatar

Fallback:

```text
Soft Peach Circle
+
First Initial
```

Example:

```text
D
```

for Dan.

---

## Screen Readers

Screen readers should announce:

```text
Display Name
```

not the image description.

The avatar itself is decorative.

---

## Text Scaling

Avatar sizes remain fixed.

Names scale naturally beside them.

---

# 21. Build Policy

Sprites are stored locally within the repository.

Workflow:

```text
Upload
      ↓
assets/avatars/
      ↓
pubspec.yaml
      ↓
Flutter Build
```

No network dependency is required.

---

## pubspec.yaml

```yaml
flutter:
  assets:
    - assets/avatars/
```

---

# 22. Golden Rule Check

| Rule | Status |
|----------|----------|
| People = Avatars | ✅ |
| Tasks = Plain Text | ✅ |
| Warm Visual Style | ✅ |
| No Task Icons | ✅ |
| No Gamification | ✅ |
| No Particles | ✅ |
| Snapshot History | ✅ |
| Bundled Assets | ✅ |

---

# 23. Future Considerations

Possible future additions:

- Additional avatar packs
- Accessibility variants
- More age representation

Only if they maintain:

```text
Warm
Simple
Recognisable
```

and do not increase onboarding complexity.

---

# 24. Authority

If this document conflicts with:

```text
docs/KINLY_CARE_CODEMAP.md
```

then:

```text
AVATAR_CODEMAP overrides avatar implementation details only.
```

If this document conflicts with:

```text
docs/GRAPHIC_USER_INTERFACE.md
```

then:

```text
GRAPHIC_USER_INTERFACE.md controls visual styling.
AVATAR_CODEMAP controls avatar system behaviour.
```

---

# Final Principle

> Avatars exist to help family members recognise each other quickly and warmly.

> They are not a feature to play with.

> They are a gentle tool for connection.

🤍

---

**Target File**

```text
docs/AVATAR_CODEMAP.md
```

**Status:** Approved for implementation.

---

**End of AVATAR_CODEMAP**
