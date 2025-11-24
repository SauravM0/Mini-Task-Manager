# Mini Task Manager

## Project Overview
- Simple task tracker focused on adding, editing, and deleting personal tasks with light/dark theme support.

## Mini Task Manager App
- Launch to see a task list, pull to refresh, tap to view/update, and use the floating action button to create new tasks.

## Flutter version
- Built for Flutter 3.22.x (Dart 3.4.x) with SDK constraint `>=3.2.0 <4.0.0`.

## Setup Instructions
1) Clone the repo.
2) Run `flutter pub get`.
3) Run `flutter run` on a connected device or emulator.

## Architecture
- Layered structure: `lib/ui` (screens + theme) → `lib/viewmodel` (Cubit + states) → `lib/data/repositories` → `lib/data/services` → `lib/data/datasources` → `lib/data/models`.
- UI widgets stay lean while Cubits handle state transitions and repositories abstract data access.

## State Management Choice
- Bloc/Cubit is used for predictable, testable state transitions and easy UI reaction to loading/error/empty states without manual `setState` calls scattered through the UI.

## Mock API / Data Approach
- Uses an in-memory `TaskLocalDataSource` with simulated delays to mimic network calls; no external APIs or persistent storage are used.

## Time Taken
- ~6 hours.

## Build Output
- Generate a release APK with: `flutter build apk --release` (output at `build/app/outputs/flutter-apk/app-release.apk`).

## Optional iOS / Demo
- iOS quick actions are wired (Add Task, View Tasks) via `quick_actions`; a demo video is optional and not included here.
