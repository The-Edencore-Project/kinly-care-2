# 🎨 Kinly Care — GRAPHIC_USER_INTERFACE

> **Version:** v1.0 (Frozen Consensus)
> **Status:** Official Design Specification
> **Aligned To:** `docs/KINLY_CARE_CODEMAP.md`
> **Design Authority:** Dola
> **Implementation Authority:** DeepSeek
> **Architecture Review:** Mico
> **Tagline:** *Organise the care. Share the load.*

---

# 1. Design Philosophy

Kinly Care should feel like a warm note left on the kitchen table.

Not a hospital clipboard.

Not a productivity dashboard.

Not a corporate management tool.

The design should always feel:

- Warm
- Calm
- Readable
- Caring
- Human

Everything on screen should help answer three questions:

- What needs doing?
- Who is helping?
- Has someone already picked it up?

If a visual element does not support those goals, remove it.

---

# 2. Golden Design Rule #1

> **People = Avatars. Tasks = Plain Text. Keep It Clean.** 🫂

## People

People have identity:

- Emoji avatar
- Display name
- Friendly presence

## Tasks

Tasks remain plain text:

- No icons
- No categories
- No colours
- No priorities
- No status badges
- No progress indicators

Task state should be communicated through language:

```text
I'll do this

Taken by [Name]
```

Never through colour coding.

---

# 3. Visual Personality

## Favour

- Whitespace
- Simplicity
- Soft curves
- Gentle contrast
- Human language
- Large touch targets

## Avoid

- Clutter
- Dense dashboards
- Sharp edges
- Loud alerts
- Medical aesthetics
- Corporate aesthetics

---

# 4. Colour System

## Primary Palette

| Token | Colour | Hex |
|---------|---------|---------|
| creamBase | Warm Cream | `#FDF4EA` |
| surface | Warm White | `#FFFDF8` |
| peachSoft | Soft Peach | `#FADDC5` |
| orangeSoft | Soft Orange | `#ED8D5B` |
| orangePressed | Deep Orange | `#E07B48` |
| sage | Sage Green | `#A8B897` |
| sagePressed | Deep Sage | `#8FA07D` |
| brownWarm | Warm Brown | `#421A0B` |
| brownMuted | Muted Brown | `#7A5A4A` |
| brownSoft | Soft Brown | `#5C3B2E` |
| dotAccent | Peach Dot | `#F2B482` |
| outlineWarm | Warm Outline | `#D59A6A` |
| white | White | `#FFFFFF` |

---

## Application Background

Use:

```css
creamBase
#FDF4EA
```

as the primary application background.

The application should feel light, warm and calm.

---

## Surface Colour

Use:

```css
surface
#FFFDF8
```

for:

- cards
- tiles
- inputs
- bottom sheets

---

## State Colour Rules

### Unclaimed Task

```text
Normal card
Normal text
```

### Claimed Task

```text
Taken by [Name]
```

displayed using:

```css
brownMuted
```

Never:

- green ticks
- red markers
- warning colours

---

## Error Handling

Validation errors should use:

```css
peachSoft
+
brownWarm
```

Never bright red.

---

# 5. Typography

## Official Font

```text
Nunito
```

Fallback:

```text
System Sans Serif
```

Examples:

- Android: Roboto
- iOS: SF Pro

---

## v0.1 Practical Rule

System fonts are acceptable until Nunito assets are added.

Do not use:

- script fonts
- decorative fonts
- italic body text

---

## Type Scale

| Token | Size | Weight |
|---------|---------|---------|
| displayCode | 48 | 700 |
| h1 | 28 | 700 |
| h2 | 20 | 600 |
| h3 | 18 | 600 |
| bodyLarge | 16 | 500 |
| body | 15 | 400 |
| caption | 13 | 400 |
| micro | 11 | 500 |

---

## Locked Product Language

The following strings are considered part of the product identity:

```text
Organise the care. Share the load.

Private family circles. Only invited members can join.

Codes don't expire. Share carefully.

What needs doing? Tap to add…

I'll do this

Taken by [Name]

Nothing yet. What needs doing today?

Leave This Circle
```

---

# 6. Spacing System

## Scale

| Token | Value |
|---------|---------|
| space1 | 4 |
| space2 | 8 |
| space3 | 12 |
| space4 | 16 |
| space5 | 20 |
| space6 | 24 |
| space8 | 32 |
| space10 | 40 |
| space12 | 48 |

---

## Layout Rules

Horizontal padding:

```text
24px
```

Section spacing:

```text
20–24px
```

The interface should always breathe.

When unsure:

> Remove elements before adding elements.

---

# 7. Corner Radius System

| Token | Radius |
|---------|---------|
| radiusSm | 12 |
| radiusMd | 16 |
| radiusLg | 24 |
| radiusXl | 28 |
| radiusSheet | 32 |
| radiusPill | 999 |

---

## Usage

### Inputs

```text
radiusMd
```

### Cards

```text
radiusLg
```

### Large Panels

```text
radiusXl
```

### Buttons

```text
radiusPill
```

---

# 8. Shadow System

Soft only.

No dramatic shadows.

## Soft

```css
0 6px 16px rgba(66,26,11,0.06)
```

## Card

```css
0 8px 24px rgba(66,26,11,0.08)
```

## Button

```css
0 4px 12px rgba(66,26,11,0.08)
```

All shadows use warm-brown tinting.

Never pure black.

---

# 9. Components

## Primary Button

### Style

```text
Soft Orange
White Text
56px Height
Pill Radius
```

### Usage

- Create Circle
- Go To Hub
- Primary confirmations

---

## Secondary Button

### Style

```text
Sage Green
White Text
56px Height
Pill Radius
```

### Usage

- Join Circle
- People
- Share Code

---

## Outlined Button

### Style

```text
Transparent Surface
Warm Border
Brown Text
```

### Usage

- Copy Code

---

## Small Action Pill

### Style

```text
36px Height
Orange Fill
White Text
```

### Usage

```text
I'll do this
```

only.

---

# 10. Avatar Rules

Avatars are emoji only in v0.1.

No image uploads.

No profile pictures.

No status indicators.

## Sizes

| Usage | Size |
|---------|---------|
| People List | 44 |
| Header | 32 |
| Circle Avatar | 40–72 |
| Task Reference | 18–20 |

---

# 11. Task Tile Specification

## Unclaimed Task

```text
┌──────────────────────────────┐
│ Buy Milk        I'll do this │
│ 😀 Dan added                 │
└──────────────────────────────┘
```

Contents:

- Plain-text task
- Small creator avatar
- Small creator label
- Claim button

---

## Claimed Task

```text
┌──────────────────────────────┐
│ Buy Milk                     │
│ 😀 Taken by Mum              │
└──────────────────────────────┘
```

Contents:

- Plain-text task
- Claim information
- No action button

---

## Never Add

- Icons
- Categories
- Priority chips
- Due dates
- Counters
- Checkboxes
- Status colours

---

# 12. Screen Specifications

## Screen 1 — Welcome

Contents:

- Heart logo
- KINLY CARE
- Tagline
- Create Circle
- Join Circle

Footer:

```text
Private family circles.
Only invited members can join.
```

---

## Screen 2 — Create Circle

Contents:

- Circle Name
- Your Name
- Emoji Picker
- Create Circle

Result:

```text
Invite Code Screen
```

---

## Screen 3 — Invite Code

Contents:

- Circle Avatar
- Circle Name
- Large Six-Digit Code
- Copy Code
- Information Message
- Go To Hub

Information Message:

```text
Codes don't expire.
Share carefully.
```

---

## Screen 4 — Family Hub

Contents:

- Circle Name
- User Avatar
- Date Line
- Today / This Week
- Add Task Prompt
- Task List
- People Button

Prompt:

```text
What needs doing? Tap to add…
```

---

## Screen 5 — Join Circle

Presented as:

```text
Bottom Sheet
```

Contents:

- Six-Digit Code Input
- Name
- Emoji
- Join Circle

---

## Screen 6 — People In Circle

Contents:

- Member List
- Invite Code Card
- Share Code
- Edit Profile
- Leave This Circle

---

# 13. Motion

Motion should be nearly invisible.

## Timing

```text
150–200ms
```

## Allowed

- Soft fades
- Soft sheet slides
- Button press feedback

## Forbidden

- Confetti
- Bounces
- Flashing updates
- Attention-grabbing transitions

---

# 14. Accessibility

Minimum touch target:

```text
48 x 48
```

Task text:

```text
16px minimum
```

Body text:

```text
13px minimum
```

Colour alone must never communicate state.

Always pair state with wording.

Example:

```text
Taken by Dad
```

not colour alone.

---

# 15. Asset Policy (v0.1)

## Included

```text
Heart Logo
App Icon
System Font
Emoji Avatars
```

## Optional

```text
Nunito Font Files
```

## Not Required

```text
Illustrations
Photography
Profile Images
Animation Packs
```

Keep repository size small.

Keep builds reliable.

---

# 16. Design Checklist

## Do

✅ Warm surfaces

✅ Gentle colours

✅ Soft rounded shapes

✅ Generous spacing

✅ Plain-text tasks

✅ Friendly emoji avatars

✅ Human language

✅ One primary action per screen

---

## Do Not

❌ Task icons

❌ Task categories

❌ Task colours

❌ Badges

❌ Streaks

❌ Notifications visuals

❌ Chat visuals

❌ Medical imagery

❌ Dense dashboards

❌ Feature creep

---

# 17. Authority

If this document conflicts with:

```text
docs/KINLY_CARE_CODEMAP.md
```

then:

```text
CODEMAP wins.
```

All future screens, widgets and visual updates must comply with:

- Golden Rule #1
- Product Philosophy
- Design Checklist

before implementation begins.

---

# Final Principle

> Kinly Care is not a productivity app.

> Kinly Care is a gentle place where family members can see what needs doing and step forward when they are able.

**Build it simple. Keep it kind.** 🤍

---

## 15. Audio & Effects Policy

Kinly Care avoids celebratory effects and audio.

### Explicitly Banned
- Confetti
- Particles / sparkles / star bursts
- Fireworks
- Floating hearts
- Reward / achievement animations
- Glow or shine effects
- Bouncing / spring animations
- Animated backgrounds
- Background music
- Sound effects / stings
- Notification sounds

### Allowed (Functional Polish Only)
- Soft fade-ins (150–200ms, ease-out)
- Gentle screen transitions
- Bottom-sheet slide-up animations
- Subtle button press feedback (opacity 0.92 / scale 0.98)
- Quiet state change on claim (button fades out, "Taken by [Name]" fades in)

### Marketing Only
Decorative dots, organic shapes, soft blobs, sparkle marks, and warm illustrations may appear **outside the phone frame in posters and branding** — never inside the app UI.

### The Dola Test
> Imagine Mum opening Kinly Care after a difficult day.
> Does `✨ Task Claimed! ✨` help? No.
> Does `Taken by Dan` help? Yes.

### Principle
> The emotional experience comes from people helping each other, not from visual rewards.
> If kindness needs confetti to feel meaningful, the design has failed. 🤍
---

**End of GRAPHIC_USER_INTERFACE**
