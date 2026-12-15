# 📁 FILE_STRUCTURE

> **Project:** Kinly Care 2
> **Repository:** kinly-care-2
> **Version:** v1.0
> **Aligned To:** KINLY_CARE_CODEMAP.md
> **Principle:** Simple, maintainable, GitHub-web friendly, MatePad-first development

---

# Root Structure

```text
kinly-care-2/
│
├── README.md
├── pubspec.yaml
├── analysis_options.yaml
├── .gitignore
│
├── docs/
│   ├── KINLY_CARE_CODEMAP.md
│   ├── FILE_STRUCTURE.md
│   └── CHANGELOG.md
│
├── assets/
│   ├── fonts/
│   │   └── README.md
│   │
│   ├── icons/
│   │   ├── heart_logo.png
│   │   └── app_icon.png
│   │
│   ├── illustrations/
│   │   ├── welcome_family.png
│   │   └── empty_state.png
│   │
│   └── avatars/
│       └── README.md
│
├── lib/
│   ├── main.dart
│   │
│   ├── app/
│   │   ├── app.dart
│   │   ├── router.dart
│   │   └── theme.dart
│   │
│   ├── core/
│   │   ├── constants/
│   │   │   ├── app_strings.dart
│   │   │   ├── colours.dart
│   │   │   └── dimensions.dart
│   │   │
│   │   ├── models/
│   │   │   ├── circle.dart
│   │   │   ├── member.dart
│   │   │   ├── task.dart
│   │   │   └── activity.dart
│   │   │
│   │   ├── services/
│   │   │   ├── supabase_service.dart
│   │   │   ├── polling_service.dart
│   │   │   ├── storage_service.dart
│   │   │   ├── invite_code_service.dart
│   │   │   └── task_service.dart
│   │   │
│   │   └── utils/
│   │       ├── validators.dart
│   │       └── date_utils.dart
│   │
│   ├── features/
│   │
│   │   ├── welcome/
│   │   │   ├── welcome_screen.dart
│   │   │   └── join_circle_sheet.dart
│   │   │
│   │   ├── create_circle/
│   │   │   ├── create_circle_screen.dart
│   │   │   └── create_circle_controller.dart
│   │   │
│   │   ├── invite_code/
│   │   │   ├── invite_code_screen.dart
│   │   │   └── invite_code_controller.dart
│   │   │
│   │   ├── hub/
│   │   │   ├── family_hub_screen.dart
│   │   │   ├── add_task_sheet.dart
│   │   │   ├── task_list.dart
│   │   │   ├── task_tile.dart
│   │   │   └── hub_controller.dart
│   │   │
│   │   └── people/
│   │       ├── people_screen.dart
│   │       ├── edit_profile_sheet.dart
│   │       ├── people_controller.dart
│   │       └── leave_circle_dialog.dart
│   │
│   └── shared/
│       ├── widgets/
│       │   ├── kinly_button.dart
│       │   ├── kinly_card.dart
│       │   ├── kinly_text_field.dart
│       │   ├── avatar_chip.dart
│       │   ├── empty_state.dart
│       │   └── loading_indicator.dart
│       │
│       └── layouts/
│           └── app_scaffold.dart
│
├── supabase/
│   ├── schema.sql
│   ├── seed.sql
│   ├── rls.sql
│   └── README.md
│
├── test/
│   ├── widget_tests.dart
│   ├── task_service_test.dart
│   └── invite_code_test.dart
│
└── .github/
    └── workflows/
        ├── build-apk.yml
        └── release.yml
```

---

# Key Files

## docs/KINLY_CARE_CODEMAP.md

Single source of truth.

Contains:

- Product philosophy
- MVP definition
- Golden Rules
- Data model
- Design language
- Release workflow

Any feature proposal must be checked against this file first.

---

## lib/main.dart

Application entry point.

Responsibilities:

- Initialise Flutter
- Load local storage
- Configure Supabase
- Launch app

---

## lib/app/theme.dart

Defines the Dola design language:

```text
Cream backgrounds
Soft orange CTAs
Sage accents
Warm brown typography
Large radii
Soft shadows
```

---

## supabase/schema.sql

Database structure:

```text
circles
members
tasks
activity
```

No extra tables allowed without CODEMAP review.

---

## lib/features/hub/

Most important feature folder.

Contains:

```text
Task creation
Task display
Task claiming
Polling updates
```

This is the heart of Kinly Care.

---

## .github/workflows/build-apk.yml

Automated APK pipeline.

```text
Push / Tag
      ↓
Flutter Build
      ↓
Signed APK
      ↓
Artifact
```

---

## .github/workflows/release.yml

Release automation.

```text
Tag v0.1.0
      ↓
Build APK
      ↓
GitHub Release
      ↓
Attach APK
```

---

# MVP Feature Mapping

| Screen | Folder |
|----------|----------|
| Welcome | lib/features/welcome |
| Create Circle | lib/features/create_circle |
| Invite Code | lib/features/invite_code |
| Family Hub | lib/features/hub |
| People | lib/features/people |

---

# Architectural Rules

## Rule 1

Keep features isolated.

```text
One feature
One folder
One controller
```

---

## Rule 2

No business logic in widgets.

Place logic in:

```text
services/
controllers/
```

---

## Rule 3

Do not add folders for future features.

Avoid:

```text
chat/
calendar/
notifications/
ai/
medication/
```

They are outside MVP scope.

---

## Rule 4

CODEMAP overrides everything.

If code conflicts with:

```text
docs/KINLY_CARE_CODEMAP.md
```

the CODEMAP wins.

---

# Build Goal

```text
GitHub Web
      ↓
Commit
      ↓
GitHub Actions
      ↓
Signed APK
      ↓
GitHub Release
      ↓
Install On Phone
```

Simple. Repeatable. Reliable.

---

**End of FILE_STRUCTURE**
