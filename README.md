# EchoMind Mobile

Flutter client for **EchoMind**, an AI-guided journaling app. This repository contains the cross-platform mobile UI and navigation. Backend and ML services are separate; the app is prepared for HTTP integration via `dio` and compile-time configuration.

## Table of contents

- [Requirements](#requirements)
- [Getting started](#getting-started)
- [Which branch to run](#which-branch-to-run)
- [Configuration](#configuration)
- [Project layout](#project-layout)
- [Quality checks](#quality-checks)
- [Dependencies](#dependencies-high-level)
- [Branching and documentation](#branching-and-documentation)
- [Current scope](#current-scope)
- [License and ownership](#license-and-ownership)

## Requirements

- [Flutter](https://docs.flutter.dev/get-started/install) (SDK **^3.10.7** as specified in `pubspec.yaml`)
- Dart (bundled with Flutter)
- **Platform tooling (pick what you actually run):**
  - **Windows (this machine):** Android Studio / Android SDK for **Android** emulators or devices; **no Xcode** (Xcode is macOS-only and required only for **iOS**). You can also run **Windows desktop** (`-d windows`) or **web** (`-d chrome`) without Android Studio if those targets are enabled.
  - **macOS:** add **Xcode** when you build or run on the **iOS** simulator or ship to the App Store.

Check your toolchain:

```bash
flutter doctor
```

## Getting started

From the repository root:

```bash
flutter pub get
flutter run
```

Use `-d` to pick a device, for example:

```bash
flutter devices
flutter run -d chrome
flutter run -d windows
```

## Which branch to run

Until every stacked feature branch is merged into `**main**`, use `**feat/tests**` as the **integration branch**: it carries the full `lib/features/` tree (auth, journal, profile, analysis, shell, etc.), so `**flutter run` works there**.

```bash
git checkout feat/tests
flutter pub get
flutter run -d chrome
```

## Configuration

API and ML base URLs are read from `--dart-define` at build time (see `lib/core/config/app_config.dart`).

**PowerShell (Android emulator hitting the host machine):**

```powershell
flutter run --dart-define=API_BASE_URL=http://10.0.2.2:8000 --dart-define=ML_BASE_URL=http://10.0.2.2:8081
```

**Defaults** if not set: `http://localhost:8000` (API) and `http://localhost:8081` (ML).

## Project layout


| Path                     | Role                                                      |
| ------------------------ | --------------------------------------------------------- |
| `lib/main.dart`          | App entry, `Provider` root                                |
| `lib/app.dart`           | `MaterialApp`, theme, initial route                       |
| `lib/core/`              | Theme, widgets, config, network client stub, app settings |
| `lib/features/auth/`     | Login, sign up, password reset                            |
| `lib/features/shell/`    | Bottom navigation shell                                   |
| `lib/features/home/`     | Dashboard                                                 |
| `lib/features/journal/`  | Journal flows (questions, compose, history, mood, etc.)   |
| `lib/features/profile/`  | Profile, settings, edit profile                           |
| `lib/features/analysis/` | Analysis screens                                          |
| `lib/features/extra/`    | Achievements, help, reminders                             |
| `test/`                  | Widget and unit tests                                     |


## Screen reference

Below, **Entry** is how a user typically reaches the screen from the running app (exact wiring lives in the listed Dart files). 

### Authentication


| Screen             | Purpose                                                                                             | Entry                       | Source                                         |
| ------------------ | --------------------------------------------------------------------------------------------------- | --------------------------- | ---------------------------------------------- |
| **Login**          | Email/password fields, forgot password, sign up link; starts the signed-in journey (UI only today). | App `home` (`EchoMindApp`). | `lib/features/auth/login_screen.dart`          |
| **Sign up**        | Create-account fields; returns to shell after submit (UI only).                                     | Login → “Sign Up”.          | `lib/features/auth/sign_up_screen.dart`        |
| **Reset password** | Email field for reset link; back to login.                                                          | Login → “Forgot Password?”. | `lib/features/auth/reset_password_screen.dart` |


### Shell and home


| Screen               | Purpose                                                                                                                                                  | Entry                                  | Source                                    |
| -------------------- | -------------------------------------------------------------------------------------------------------------------------------------------------------- | -------------------------------------- | ----------------------------------------- |
| **Main shell**       | Bottom navigation: **Home**, **Journal**, **Analysis**, **Profile** tabs (`IndexedStack`).                                                               | After login / sign up (replace route). | `lib/features/shell/main_shell.dart`      |
| **Dashboard (Home)** | Greeting, streak/weekly cards, preview of today’s questions, affirmation, shortcuts to free thoughts and mood entry; opens **Settings** from the header. | Shell → Home tab.                      | `lib/features/home/dashboard_screen.dart` |


### Journal


| Screen                   | Purpose                                                                       | Entry                                               | Source                                              |
| ------------------------ | ----------------------------------------------------------------------------- | --------------------------------------------------- | --------------------------------------------------- |
| **My journal (history)** | Search, category chips, grouped entries (sample data until API).              | Shell → Journal tab.                                | `lib/features/journal/journal_history_screen.dart`  |
| **Today’s questions**    | List of prompts (time, category, status); opens compose or read saved answer. | Dashboard → “Today’s Questions” / “View All”.       | `lib/features/journal/todays_questions_screen.dart` |
| **Compose entry**        | Long-form answer to a prompt; word/char counts; save returns (UI only).       | Today’s questions (pending item), or similar flows. | `lib/features/journal/compose_entry_screen.dart`    |
| **View answer**          | Read-only saved response for a completed prompt.                              | Today’s questions (completed item).                 | `lib/features/journal/view_answer_screen.dart`      |
| **View all entries**     | Broader journal list by day (sample content).                                 | From journal flows that push this route.            | `lib/features/journal/view_all_entries_screen.dart` |
| **Free thoughts**        | Open-ended journal editor with counts and toolbar placeholders.               | Dashboard → “Free Thoughts”.                        | `lib/features/journal/free_thoughts_screen.dart`    |
| **Mood tracker**         | Mood selection, intensity slider, optional notes; save returns (UI only).     | Dashboard → “Mood Entry”.                           | `lib/features/journal/mood_tracker_screen.dart`     |


**Widget:** `JournalEntryCard`  list tile for an entry preview (`lib/features/journal/widgets/journal_entry_card.dart`).

### Profile and settings


| Screen           | Purpose                                                                                                                      | Entry                                        | Source                                          |
| ---------------- | ---------------------------------------------------------------------------------------------------------------------------- | -------------------------------------------- | ----------------------------------------------- |
| **Profile**      | Avatar, name/email (sample), streak card, journey stats, achievement chips, edit profile CTA.                                | Shell → Profile tab; achievements from here. | `lib/features/profile/profile_screen.dart`      |
| **Settings**     | Account row, appearance (`ThemeMode` via `Provider`), notifications toggles (UI only), reminders link, help, logout → login. | Dashboard gear **or** Profile gear.          | `lib/features/profile/settings_screen.dart`     |
| **Edit profile** | Name, email, bio; save pops (sync message for future backend).                                                               | Settings / Profile → edit.                   | `lib/features/profile/edit_profile_screen.dart` |


### Analysis


| Screen                | Purpose                                                                             | Entry                         | Source                                                |
| --------------------- | ----------------------------------------------------------------------------------- | ----------------------------- | ----------------------------------------------------- |
| **Analysis (day)**    | Mood summary placeholder, mini stats, suggestions, progress bars; link to timeline. | Shell → Analysis tab.         | `lib/features/analysis/analysis_day_screen.dart`      |
| **Analysis timeline** | Scrollable timeline of days / badges (sample).                                      | Analysis day → open timeline. | `lib/features/analysis/analysis_timeline_screen.dart` |


### Extra


| Screen           | Purpose                                                                         | Entry                        | Source                                        |
| ---------------- | ------------------------------------------------------------------------------- | ---------------------------- | --------------------------------------------- |
| **Achievements** | Achievement list / share affordances (placeholders).                            | Profile → achievements area. | `lib/features/extra/achievements_screen.dart` |
| **Help & tips**  | Support / FAQ style content; contact button placeholder.                        | Settings → Help Center.      | `lib/features/extra/help_tips_screen.dart`    |
| **Reminders**    | Morning/evening toggles, notification types, custom reminder row (placeholder). | Settings → Daily Reminders.  | `lib/features/extra/reminders_screen.dart`    |


## Current scope

The client emphasizes **screens, navigation, and local UX**. Real authentication, persistence, and API calls are planned next; treat sensitive data and tokens according to your security model once the backend is integrated.

## License and ownership

**EchoMind** (including the product idea, journaling concept, and this mobile client) is **original work** of **Asmaa Atef**. The code is **proprietary**: it is **not** open source unless you separately publish a different license.

- Full terms: see [LICENSE](LICENSE) in this repository.
- **Copyright:** **Asmaa Atef** (see [`LICENSE`](LICENSE)). **EchoMind** is the product name.

