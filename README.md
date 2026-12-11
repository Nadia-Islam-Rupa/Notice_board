# Notice 101

A single-screen Flutter notice board application built with Feature-First Clean Architecture, Riverpod code generation, Dio mock networking, local persistence, and English/Bangla localization.

## Features

### Mandatory Features
- **Single-screen Notice Board**: Header, unread count badge, `All` / `Unread` filter chips, and pull-to-refresh.
- **In-place Expansion**: Tapping a notice expands it in place to reveal the full message body and marks it as read immediately (only one notice expanded at a time).
- **Clear Read/Unread Visual Distinction**: Unread notices stand out with a left accent bar, indicator dot, bold title, tinted surface, and a `New` pill badge—never relying on color alone. Read notices fade back smoothly.
- **Optimistic Updates & Kind Rollback**:
  - Single-notice mark-as-read and bulk **Mark all read** update the UI and unread count immediately.
  - Double-tap and concurrent request protection prevent duplicate mutations.
  - On simulated save failure, the previous read state and unread count are restored and a friendly snackbar with **RETRY** appears.
- **Mock API (`Dio` Interceptor)**:
  - `GET /notices`
  - `GET /notices?filter=unread`
  - `POST /notices/{id}/read`
  - `POST /notices/{id}/unread`
  - `POST /notices/read-all`
  - Configurable artificial latency (5s default for loading-state verification per brief, switchable to 500ms in debug mode) and a `kDebugMode`-only debug menu (`Fail next load once`, `Fail next save once`, `Return empty list once`). Because the app uses an in-process Dio mock interceptor with no live backend, turning off device Wi-Fi does not trigger a network error—use the debug switch instead.
- **Local Persistence (`SharedPreferences`)**:
  - Read/unread states survive app restarts.
  - Initial server data never overwrites previously saved local read states.
  - Missing or corrupted stored JSON is handled safely.
- **All Required UI States**: Loading skeletons, Empty ("No notices yet"), Unread empty ("You're all caught up"), Error ("Couldn't load notices" + Retry), and Save failure rollback snackbar.
- **Localization & Theming**: English (`en-US`) and Bangla (`bn-BD`) via `easy_localization`, plus Light and Dark themes using a centralized color, typography, and spacing system.

### Bonus Features
- **Category Filter Chips**: `Exams`, `Classes`, and `General` filter pills.
- **Swipe to Toggle Read/Unread with Undo**: Horizontal swipe on any notice card toggles its read state with an **UNDO** snackbar.
- **Attachment Chip**: Notices containing an `attachment_url` render a clickable attachment chip when expanded.

## Technology Stack

- **Flutter** (Dart 3)
- **State Management**: `flutter_riverpod`, `riverpod_annotation`, `riverpod_generator`
- **Routing**: `go_router`
- **Networking**: `dio` (with custom `MockNoticeInterceptor`)
- **Models & Immutability**: `freezed`, `freezed_annotation`, `json_serializable`, `json_annotation`
- **Localization**: `easy_localization` (`en-US`, `bn-BD`)
- **Persistence**: `shared_preferences`
- **Testing**: `flutter_test`, `mocktail`

## Folder Architecture

```text
lib/
├── app/
│   ├── app.dart
│   ├── providers/app_providers.dart
│   └── router/app_router.dart
├── core/
│   ├── constants/
│   ├── error/
│   ├── localization/
│   ├── network/
│   ├── storage/
│   ├── theme/
│   └── utils/
├── features/
│   └── notices/
│       ├── data/
│       │   ├── datasources/
│       │   ├── models/
│       │   └── repositories/
│       ├── domain/
│       │   ├── entities/
│       │   ├── repositories/
│       │   └── usecases/
│       └── presentation/
│           ├── providers/
│           ├── screens/
│           ├── state/
│           └── widgets/
└── main.dart
```

## Installation & How to Run

1. **Install dependencies**:
   ```bash
   flutter pub get
   ```
2. **Generate Freezed, JSON, and Riverpod code**:
   ```bash
   dart run build_runner build --delete-conflicting-outputs
   ```
3. **Run static analysis & tests**:
   ```bash
   flutter analyze
   flutter test
   ```
4. **Run the app**:
   ```bash
   flutter run
   ```

> **Tip for Evaluators**: In debug builds (`kDebugMode`), tap the bug icon in the header to switch between the 5-second verification delay and 500ms demo delay, or arm one-shot simulated failures (`Fail next load once`, `Fail next save once`, `Return empty list once`).

## Architecture Decisions

- **Feature-First Clean Architecture**: `domain` contains pure Dart entities, repository contracts, and use cases without Flutter UI or data dependencies. `presentation` interacts only with `domain` and its own `@riverpod` dependency providers, never importing `data` directly in screens or widgets.
- **Pass-through Layers (`NoticeLocalDataSource` & Use Cases)**: Kept intentionally thin to preserve strict boundary contracts between `domain` and `data` so local storage or individual business rules can evolve independently without touching the UI.
- **ThemeExtension (`NoticeColors`)**: All light/dark notice surface, border, and accent colors are provided via `Theme.of(context).extension<NoticeColors>()` rather than hardcoded `isDark` checks in widgets.
- **Dio Mock Interceptor**: Using a real `Dio` client with `MockNoticeInterceptor` preserves realistic HTTP request/response shapes, headers, and error handling (`DioException` -> `NetworkException`) without requiring a live backend.

## Optimistic Update & Rollback Strategy

1. When a user taps an unread notice (or taps **Mark all read**), `NoticeController` records the previous notice state.
2. The UI state and unread badge update immediately, while `pendingNoticeIds` / `isBulkMarking` prevents duplicate requests.
3. The repository calls the mock API and, on success, persists the new state to `SharedPreferences`.
4. If the API call fails, `NoticeController` restores the previous read state and emits a typed `NoticeActionError`, prompting the screen to display a localized snackbar with a **RETRY** action.

## Local Persistence Strategy

`LocalStorage` stores a JSON map of `noticeId -> isRead` overrides in `SharedPreferences`. When `NoticeRepositoryImpl.getNotices()` fetches notices from the mock API, it merges local overrides on top of the server payload so previously saved read states are never overwritten by initial server defaults. Corrupted JSON falls back safely to an empty map.

## Intentionally Omitted

- Real remote backend or authentication (per assessment rules, mock JSON + Dio interceptor only).
- Separate notice detail screen (notices expand in place per brief).
- External URL launcher package for attachment chips (shows a localized confirmation snackbar with the URL to keep dependencies lean).

## Possible Future Improvements

- Add pagination / infinite scroll for larger notice archives.
- Support search by keyword across English and Bangla notice content.
- Add `url_launcher` for opening external attachment links in a browser or PDF viewer.
- Add golden tests for light/dark themes and Bangla/English layouts.
