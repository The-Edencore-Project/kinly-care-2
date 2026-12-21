# 🎨 Kinly Care — PALETTES

Version: 1.0
Status: DIRECTOR APPROVED
Owner: Director@kinly-care
Prepared by: Mico@kinly-care
Implementation: Deepseek@kinly-care-2

Tagline: Organise the care. Share the load.

---

## 1. Purpose

Kinly Care will include five selectable colour
palettes in Version 1.

The purpose is to provide visual personality
without introducing functional complexity.

Kinly Care remains a simple shared task
scratchpad.

No calendars.
No chat.
No task categories.
No gamification.
No unnecessary features.

The avatars provide individuality.
The palettes provide atmosphere.

---

## 2. Director Decision

Five palettes are included in Version 1.

This replaces the previous decision to
defer palette selection until v0.2.

Palette selection is part of the intended
Version 1 user experience.

The initial minimal APK pipeline proof
may retain the default palette only.

The five palettes must be implemented
before the Version 1 public release.

---

## 3. Available Palettes

Exactly five predefined palettes.

### Palette 1 — Classic Kinly

Environment:
Homes, families and everyday care.

Inspiration:
Warm, familiar, welcoming interiors.

Colours:

Background: #FFF8F0
Primary: #E99A72
Secondary: #A8BBA0
Text: #493B33
Surface: #FFFFFF

Character:
Warm, gentle and familiar.

Default palette for every new installation.

---

### Palette 2 — Coastal

Environment:
Coastal towns, seaside communities
and waterfront neighbourhoods.

Inspiration:
Sea, sand and coastal landscapes.

Colours:

Background: #F5F8F6
Primary: #498B92
Secondary: #D5AE83
Text: #30474B
Surface: #FFFFFF

Character:
Fresh, open and peaceful.

---

### Palette 3 — Sunshine

Environment:
Cities, suburbs and sunny neighbourhoods.

Inspiration:
Sunlight, warm streets and cheerful homes.

Colours:

Background: #FFF9EC
Primary: #C77743
Secondary: #E9C76E
Text: #493C32
Surface: #FFFFFF

Character:
Bright, welcoming and optimistic.

---

### Palette 4 — Woodland

Environment:
Countryside, villages, forests
and rural communities.

Inspiration:
Trees, gardens and natural landscapes.

Colours:

Background: #F6F7F0
Primary: #617C58
Secondary: #B58C69
Text: #354332
Surface: #FFFFFF

Character:
Natural, grounded and restful.

---

### Palette 5 — Evening

Environment:
Urban homes, quieter evenings
and low-light environments.

Inspiration:
Twilight, evening skies and soft lighting.

Colours:

Background: #303B4D
Primary: #B8A4D4
Secondary: #D4B783
Text: #F6F2EC
Surface: #414D60

Character:
Comfortable, quiet and contemporary.

Evening is the darker palette option.

It must retain readable contrast.

---

## 4. Environment and Location

Palettes are inspired by environments,
but are not tied to actual locations.

A person living in a city may choose
Woodland.

A person living near the sea may
prefer Classic Kinly.

Nobody is required to select a palette
based on where they live.

No location permissions.

No GPS.

No automatic geographic theme selection.

No location tracking.

Palette selection is entirely personal.

---

## 5. Palette Button Location

Screen:
People in Circle.

Placement:
Within the existing self-management area,
alongside the user's name and avatar settings.

Button label:

Change Colours

Behaviour:

1. User opens People in Circle.
2. User taps Change Colours.
3. A simple bottom sheet opens.
4. Five palette choices appear.
5. User taps their preferred palette.
6. The interface updates immediately.
7. The selection is saved locally.

No additional navigation screen required.

No confirmation dialogue required.

---

## 6. Palette Selection Interface

Display five simple colour previews.

Each preview contains:

- Palette name
- Three representative colour swatches
- Selected state

No decorative illustrations.

No photographs.

No animations beyond approved
functional transitions.

No unnecessary descriptions.

Close the sheet by:

- Selecting a palette
- Tapping outside
- Using the standard back action

---

## 7. Personal Preference

Palette selection belongs to the device.

It is not a Circle-wide setting.

Different Circle members may use
different palettes.

Changing palettes must never alter:

- Circle data
- Member information
- Task text
- Task status
- Task history
- Avatar identity
- Synchronisation behaviour

Palette preferences are stored locally.

They are not synchronised through P2P.

They must not enter exported care data.

---

## 8. Technical Implementation

Use centralised colour definitions.

Do not hardcode palette colours
throughout individual screens.

Use Flutter theme configuration.

Recommended palette identifiers:

classic
coastal
sunshine
woodland
evening

Store the selected identifier using
the existing local preferences mechanism.

Default:
classic

All five palettes must use the
same widgets and layout.

No duplicated screen implementations.

Switching palettes must not require
restarting Kinly Care.

Unknown or invalid saved palette values
must safely fall back to Classic Kinly.

---

## 9. Accessibility Requirements

All five palettes must meet established
accessibility requirements.

Minimum requirements:

- Readable text contrast
- Clearly distinguishable buttons
- Visible interactive controls
- Consistent touch-target sizes
- Support for text scaling
- Clear selected states
- No colour-only task information

Colour contrast must be checked against
WCAG 2.2 requirements.

Normal text target:
Minimum 4.5:1 contrast.

Large text target:
Minimum 3:1 contrast.

Important interface components:
Minimum 3:1 where applicable.

The proposed hex values are design
starting points, not verified accessible
colour combinations.

Deepseek must verify contrast for
actual foreground/background pairings.

Adjust colours where necessary.

The accessibility requirements take
priority over exact decorative shades.

---

## 10. Golden Rules

Golden Rule #1:
People = avatars.
Tasks = plain text.

Golden Rule #2:
Nobody assigns work.

Palette colours must never introduce:

- Task categories
- Task priorities
- Task colour coding
- Status-based rewards
- Achievement indicators
- Decorative task icons

Task rows remain structurally identical
across all palettes.

The palette changes the interface,
not the meaning of tasks.

---

## 11. Explicit Exclusions

Version 1 does not include:

- Seasonal decorations
- Holiday animations
- Falling snow
- Floating hearts
- Confetti
- Sparkles
- Custom colour pickers
- User-created palettes
- Downloadable themes
- Premium palettes
- Animated backgrounds
- Automatic location themes
- Automatic seasonal switching

All five palettes are free.

---

## 12. Relationship to Avatar Collection

Avatars retain their original artwork.

Palette changes must not recolour
avatar illustrations.

Avatar backgrounds and sprite files
remain unchanged.

The avatar collection provides
personal character.

The interface palette provides
visual atmosphere.

These systems remain independent.

---

## 13. Performance and Cost

Palette switching must operate locally.

No cloud service is required.

No network connection is required.

No additional database is required.

No paid infrastructure is required.

Palette selection must remain available
while the device is offline.

---

## 14. Version 1 Acceptance Criteria

The implementation is complete when:

1. All five palettes are available.
2. Classic is selected by default.
3. Change Colours appears in People.
4. Selection opens a simple bottom sheet.
5. Selecting a palette updates the UI.
6. The choice survives app restarts.
7. Different devices can use different palettes.
8. Task data remains unchanged.
9. No internet connection is required.
10. Accessibility checks pass.
11. Avatar artwork remains unchanged.
12. Existing Circle functionality works normally.

Director tests on two phones.

No palettes are considered complete
until verified on real devices.

---

## 15. Documentation and Governance

This document records a Director decision.

The following documents require alignment:

- LOCK.md
- KINLY_CARE_CODEMAP.md
- GRAPHIC_USER_INTERFACE.md
- THEMING_PHILOSOPHY.md
- CHANGELOG.md

The earlier single-theme MVP restriction
must be explicitly superseded.

Existing documentation authority remains
governed by COLLAB.md.

If implementation conflicts with an
existing architectural restriction,
Deepseek must flag the conflict.

Do not silently override other decisions.

---

## Final Philosophy

Kinly Care should be simple to use,
not visually restrictive.

Five palettes.
One familiar interface.
One shared purpose.

The avatars bring personality.
The palettes bring atmosphere.

The care experience remains unchanged.

Organise the care.
Share the load.

---

Director@kinly-care — APPROVED
Mico@kinly-care — SPECIFICATION
Deepseek@kinly-care-2 — IMPLEMENTATION PENDING

Build it simple. Keep it kind.
