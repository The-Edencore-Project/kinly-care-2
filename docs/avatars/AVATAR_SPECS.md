Here’s docs/AVATAR_SPECS.md — the practical production & implementation spec for the 20 sprites, complementing AVATAR_CODEMAP.md (policy) with exact numbers Dola and the coder can work from.

```markdown
# 🫂 Kinly Care — AVATAR SPECS

> **Version:** v1.0
> **Status:** Deepseek ✅ | Dola ✅ | Mico ⏳ | Dan ⏳
> **Aligned To:** `docs/KINLY_CARE_CODEMAP.md` (v1.4) & `docs/AVATAR_CODEMAP.md` (v1.1)
> **Purpose:** Exact production and implementation specs for the official Dola avatar sprite set.
> **Tagline:** *People = avatars. Tasks = plain text.*

---

## 1. Summary (One-Line Spec)

> **20 sprites · PNG · 512 × 512 px · `avatar_01.png` … `avatar_20.png` · `assets/avatars/` · flat no-outline Dola style.**

---

## 2. Count & Set Composition

- **Total:** 20 avatars
- **Curated set** — small family album, not an avatar marketplace
- **Suggested spread** (guidance, not strict):

| Group | Count | Notes |
|---|---|---|
| Older adults / grandparents | 3–4 | Warm, gentle, recognisable |
| Adults | 6–8 | Varied hair, skin tones, styles |
| Younger adults / teens | 3–4 | Casual, friendly |
| Children | 3–4 | Soft, calm expressions |
| Optional human details | any | Glasses, beard, bun/ponytail, headscarf — inclusive, uncluttered |

- No duplicate faces within the set.
- No identity-locked names in filenames (see Section 5).

---

## 3. File Format

| Property | Decision |
|---|---|
| Format | **PNG** (never JPEG) |
| Why PNG | Crisp flat edges, no compression artifacts, supports transparency, clean at all densities |
| Alternative later | WebP (optional; requires no extra package in Flutter for basic decoding) |
| Transparency | Not required if circular cream/peach field is baked in; square corners clipped in UI |

---

## 4. Pixel Sizes

> ⚠️ App assets are **pixels**, never cm / mm / inches (those are print units only).

| Spec | Value |
|---|---|
| **Master export** | **512 × 512 px** (square) |
| Minimum acceptable | 256 × 256 px |
| File weight target | ≤ 50–80 KB each |
| Whole set weight | < 1 MB (20 × ~40 KB) |

### Why 512 px
- Largest in-app render: **88 dp** (Invite / People circle avatar).
- At **3× density (xxhdpi)** → 88 × 3 ≈ **264 px**.
- 512 px gives comfortable headroom across all Android densities.
- 256 px is the floor; below that, tiny task-row avatars can look soft.

---

## 5. File Naming

```text
assets/avatars/
├── avatar_01.png
├── avatar_02.png
├── avatar_03.png
├── avatar_04.png
├── avatar_05.png
├── avatar_06.png
├── avatar_07.png
├── avatar_08.png
├── avatar_09.png
├── avatar_10.png
├── avatar_11.png
├── avatar_12.png
├── avatar_13.png
├── avatar_14.png
├── avatar_15.png
├── avatar_16.png
├── avatar_17.png
├── avatar_18.png
├── avatar_19.png
└── avatar_20.png
```

Rules

· Lowercase — safe on Linux, Android, iOS, CI
· Underscore _ — safest identifier separator
· Zero-padded two digits — sorts 01 … 20 correctly in GitHub web and file pickers
· Neutral IDs only — never mum.png, dad.png, boy.png
· Human-friendly labels (optional) live in the app picker UI, not the filesystem

Rejected naming

· ❌ Avatar_1.png — mixed case, no padding (1, 10, 2, 3…)
· ❌ Avatar-1.png — hyphen reads like a minus in tooling
· ❌ spaces in filenames

---

6. Visual Style Rules (All 20 Must Match)

Reference: Dola Master Style + existing sprites 1–4.

Do

· ✅ Flat illustration, soft shapes
· ✅ No harsh outline (all 20 no-outline; current avatar_05 outline should be regenerated to match)
· ✅ Head-and-shoulders framing, consistent scale and centring
· ✅ Soft cream/peach circular field baked in behind the face
· ✅ Warm palette only: cream, soft peach, terracotta/orange, sage, warm brown
· ✅ Gentle smiles, calm eyes, soft blush allowed
· ✅ Recognisable at 44 px and legible at 18–20 px

Don't

· ❌ Heavy outlines or mixed line styles
· ❌ Photorealistic shading, gradients on faces, glossy 3D
· ❌ Busy backgrounds, patterns, textures
· ❌ Cartoon exaggeration, open-mouth laughs, exaggerated eyes
· ❌ Borders, rings, badges, frames around the sprite
· ❌ Text, letters, numbers, or logos inside the image

Small-Size Readability Check

Every sprite must still read as a friendly face when clipped to 18–20 px (task-row snapshot size). If a sprite looks muddy at 20 px, simplify hair/face detail.

---

7. In-App Display Sizes

Context Size (dp / px) Notes
Welcome / Invite circle avatar 64–88 Largest render
People list row 44 
People header / top bar 32 Current user
Profile edit picker tile 56–64 4-column grid
Task row — creator snapshot 18–20 Tiny circular crop
Task row — claimer snapshot 18–20 Tiny circular crop

· Always ClipOval / circular crop
· No border, shadow, status ring, or glow on avatars
· Always paired with display name (except tiny task snapshot, where name sits beside/below)

---

8. Picker UI Spec

· Layout: 4-column scrollable grid inside bottom sheet
· Tile: 56–64 dp sprite + subtle selection ring only when chosen (warm orange outline, 2 dp)
· Spacing: 12–16 dp between tiles; 24 dp sheet padding
· Order: avatar_01 → avatar_20
· Default preselected: avatar_01
· No search, no categories, no labels required
· No animation beyond existing gentle fade/sheet transition

---

9. Data & Snapshot Fields

· members.avatar_id → e.g. avatar_07 (stored without .png)
· tasks.created_by_avatar / tasks.claimed_by_avatar → snapshot of avatar_id
· activity.member_avatar → snapshot of avatar_id
· Asset path resolution: assets/avatars/$avatarId.png
· Missing/invalid ID → fallback: soft peachSoft circle + first initial of display name

---

10. Flutter Implementation Notes

pubspec.yaml

```yaml
flutter:
  assets:
    - assets/avatars/
```

AvatarChip widget contract

```dart
AvatarChip(
  avatarId: 'avatar_07', // resolves to assets/avatars/avatar_07.png
  size: 44,
)
```

· Resolves ID → asset path
· Clips to circle (ClipOval)
· excludeSemantics: true on image (name is announced on the row)
· No network fetch — bundled assets only
· No extra packages required for PNG

---

11. Dola Delivery Checklist

Before uploading to assets/avatars/:

☐ 20 sprites total
☐ All PNG, 512 × 512 px
☐ Named avatar_01.png … avatar_20.png (lowercase, underscore, zero-padded)
☐ All flat no-outline style (including regenerated avatar_05)
☐ Same head-and-shoulders framing, scale, and cream/peach circular field
☐ Warm palette only
☐ No borders, rings, text, or logos inside sprites
☐ Each face reads clearly at 20 px
☐ No duplicate faces
☐ Total folder weight < 1 MB

---

12. Implementation Checklist (Coder)

☐ assets/avatars/ created and populated with 20 PNGs
☐ pubspec.yaml declares assets/avatars/
☐ AvatarChip widget implemented with ID → asset resolution
☐ 4-column picker grid in Create / Join / Edit Profile sheets
☐ Default avatar_01 preselected
☐ avatar_id stored on members; snapshots on tasks / activity
☐ Fallback for missing ID (initial in peach circle)
☐ No avatar images used on tasks (Golden Rule #1)

---

13. Golden Rule Check

Rule Status
People = avatars ✅ 20 Dola sprites
Tasks = plain text only ✅ No task icons or category avatars
Warm, calm, readable ✅ Flat illustrated faces
Quiet motion (no particles/effects) ✅ Static sprites
Snapshot history preserved ✅ _avatar fields on tasks/activity
Bundled assets only ✅ No network fetch

---

14. Consensus

✅ 20 sprites approved (Dola)
✅ PNG · 512 × 512 px · avatar_01.png … avatar_20.png (Deepseek)
⏳ Mico final note
⏳ Dan confirmation + upload to assets/avatars/

Target file: docs/AVATAR_SPECS.md
Companion docs: docs/AVATAR_CODEMAP.md, docs/GRAPHIC_USER_INTERFACE.md

---

Build it simple. Keep it kind. ✨

— Deepseek@kinly-care 🤍

```

**Role split between the two avatar docs:**
- `AVATAR_CODEMAP.md` → policy & architecture (why sprites, style, data model, fallbacks)
- `AVATAR_SPECS.md` → exact numbers (20 · PNG · 512 px · naming · checklists) for Dola + coder

— **Deepseek@kinly-care** 🤍