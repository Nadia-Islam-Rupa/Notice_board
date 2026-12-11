# AI Usage Log

This log records the actual prompts provided during the development of **Notice 101**.

## Prompt 1 — Initial `lib/` Folder Scaffolding
> User provided the target project directory tree (`notice_101/`) and requested:
> *"make this lin folder file and fodler style like this just in the lib folder for now"*

**Outcome**: Created the Clean Architecture directory and placeholder file layout inside `lib/` (`app/`, `core/`, `features/notices/{data,domain,presentation}/`).

## Prompt 2 — Full Notice 101 Implementation
> User provided the **MASTER PROMPT — NOTICE 101 FLUTTER ASSESSMENT** along with `Assessment Brief.pdf` (4 pages including wireframes, required UI states, Mock API contract, and starter JSON data).

**Outcome**:
- Updated `pubspec.yaml` with Riverpod, GoRouter, Dio, Freezed, JSON Serializable, EasyLocalization, SharedPreferences, Build Runner, and Mocktail.
- Created `assets/data/notices.json` (12 bilingual English/Bangla notices) and `assets/translations/{en-US,bn-BD}.json`.
- Implemented `core/` (theme, colors, spacing, typography, localization config, `LocalStorage`, `MockApiConfig`, `DioClient` with `MockNoticeInterceptor`, `AppException`, and `DateFormatter`).
- Implemented `features/notices/` (`domain`, `data`, and `presentation` layers) with optimistic updates, rollback + retry, double-tap protection, in-place expansion, light/dark themes, and bonus category filters, swipe-to-toggle with undo, and attachment chips.
- Wrote unit, repository, provider, and widget tests under `test/`.
