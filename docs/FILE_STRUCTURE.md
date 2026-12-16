# 📁 FILE_STRUCTURE

> **Version:** v1.5 (local-first P2P)
> **Aligned To:** docs/KINLY_CARE_CODEMAP.md (v1.5 draft)
> **Principle:** Simple, maintainable, GitHub-web friendly, MatePad-first

---

# Root Structure

kinly-care-2/
├── README.md
├── pubspec.yaml
├── analysis_options.yaml
├── .gitignore
│
├── docs/
│   ├── KINLY_CARE_CODEMAP.md
│   ├── FILE_STRUCTURE.md
│   ├── GRAPHIC_USER_INTERFACE.md
│   ├── CHANGELOG.md
│   ├── GUARDRAILS.md
│   ├── MONETIZATION_MAP.md
│   ├── AVATAR_CODEMAP.md
│   ├── AVATAR_SPECS.md
│   ├── AVATAR_PORTRAIT_STANDARDS.md
│   ├── AVATAR_AGE_GROUPS.md
│   ├── AVATAR_BACKGROUND_RULES.md
│   ├── STORIES_1.md
│   ├── STORIES_2.md
│   ├── STORIES_3.md
│   ├── STORIES_5.md
│   ├── STORIES_6.md
│   │
│   ├── architecture/
│   │   ├── README.md
│   │   ├── P2P_MODEL.md
│   │   ├── TRANSPORT_OPTIONS.md
│   │   ├── CASCADING_MODEL.md
│   │   ├── SYNC_MODEL.md
│   │   ├── PAIRING_AND_SHARING.md
│   │   ├── GROUP_TOPOLOGY.md
│   │   ├── CLOUD_HOSTING.md
│   │   ├── SCALING_AND_COSTS.md
│   │   └── OPEN_QUESTIONS.md
│   │
│   └── archive/            # historical rationale only — never spec
│       ├── demands_and_communication.md
│       ├── supabase_charges.md
│       ├── balence.md      # REJECTED proposal
│       ├── design_brief.md # REJECTED proposal
│       ├── comparisons.md
│       └── list.md
│
├── assets/
│   ├── fonts/
│   │   └── README.md
│   ├── icons/
│   │   ├── heart_logo.png
│   │   └── app_icon.png
│   └── avatars/
│       ├── avatar_01.png
│       ├── … avatar_20.png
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
│   │   │   ├── activity.dart
│   │   │   └── sync_op.dart
│   │   │
│   │   ├── services/
│   │   │   ├── local_db_service.dart
│   │   │   ├── sync_queue_service.dart
│   │   │   ├── p2p_service.dart
│   │   │   ├── pairing_service.dart
│   │   │   ├── sync_service.dart
│   │   │   ├── export_import_service.dart
│   │   │   ├── invite_code_service.dart
│   │   │   └── task_service.dart
│   │   │
│   │   └── utils/
│   │       ├── validators.dart
│   │       └── date_utils.dart
│   │
│   ├── features/
│   │   ├── welcome/
│   │   │   ├── welcome_screen.dart
│   │   │   ├── create_circle_sheet.dart
│   │   │   └── join_circle_sheet.dart
│   │   │
│   │   ├── invite_code/
│   │   │   ├── invite_code_screen.dart
│   │   │   ├── invite_code_controller.dart
│   │   │   └── pairing_helpers.dart
│   │   │
│   │   ├── hub/
│   │   │   ├── family_hub_screen.dart
│   │   │   ├── add_task_sheet.dart
│   │   │   ├── task_list.dart
│   │   │   ├── task_tile.dart
│   │   │   ├── history_sheet.dart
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
│       │   ├── avatar_picker.dart
│       │   ├── empty_state.dart
│       │   └── loading_indicator.dart
│       │
│       └── layouts/
│           └── app_scaffold.dart
│
├── test/
│   ├── widget_tests.dart
│   ├── task_service_test.dart
│   ├── invite_code_test.dart
│   ├── sync_queue_test.dart
│   └── export_import_test.dart
│
└── .github/
    └── workflows/
        ├── build-apk.yml
        └── release.yml

---

# Key Files

## docs/KINLY_CARE_CODEMAP.md
Single source of truth. Scope, Golden Rules, data model, lifecycle, v1.5 P2P summary.
Any feature proposal is checked here first.

## lib/main.dart
Init Flutter → load local store → read active_circle_code pointer → launch app.
No cloud configuration. No network required to start.

## lib/core/services/local_db_service.dart
Authoritative local store: circles, members, tasks, activity, sync queue, peer info.
Sole owner of schema. No other file issues SQL.

## lib/core/services/p2p_service.dart
Tier 1 WebRTC (STUN) connect/offer/answer/ICE. No task storage on any server.
Tier 2 LAN optional (v0.2 unless Q1 says otherwise).

## lib/core/services/sync_service.dart
Runs the cascade on gentle triggers only (open / foreground / pull / debounced change).
Applies conflict rules; clears acknowledged ops. Failures are silent.

## lib/core/services/export_import_service.dart
Tier 3 always-works fallback: write `.kinly` bundle → OS share sheet → import → merge.

## lib/features/hub/
Heart of the app. Add, display, claim, Done, quiet History, Today/This Week toggle.

## .github/workflows/build-apk.yml
Push → pinned Flutter → signed APK → artifact. Keystore from GitHub Secrets.

## .github/workflows/release.yml
Tag → build APK → GitHub Release → attach APK.

---

# MVP Feature Mapping

| Screen | Folder |
|---|---|
| Welcome (+ Create/Join sheets) | lib/features/welcome |
| Invite Code (+ pairing helpers) | lib/features/invite_code |
| Family Hub (+ History sheet) | lib/features/hub |
| People in Circle | lib/features/people |

---

# Architectural Rules

## Rule 1
One feature, one folder, one controller.

## Rule 2
No business logic in widgets. Logic lives in services/ and controllers/.

## Rule 3
Do not add folders for future features: chat/, calendar/, notifications/, ai/, medication/.

## Rule 4
CODEMAP overrides everything. On conflict, CODEMAP wins.

## Rule 5
No `supabase/`. No polling service. No central task database.
Task text never leaves the family's phones except via a direct or manual channel the family chose.

---

# Build Goal

GitHub Web → Commit → GitHub Actions → Signed APK → GitHub Release → Install on phone.

**End of FILE_STRUCTURE**