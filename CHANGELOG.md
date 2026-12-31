# Changelog

All notable commit-by-commit progressions for this project are documented in this file (most recent first).

---

## [dabfb2c] - 2026-12-31 12:04:40 IST

- **Progression**: `b6bd74f` --> `7a0c239` --> `dabfb2c`
- **Old Commit Hash**: `7a0c239`
- **New Commit Hash**: `dabfb2c`
- **Timestamp (IST)**: `2026-12-31 12:04:40 IST`
- **Commit Message**: `feat(subscription): add premium monthly/yearly plans with demo checkout flow`

### Progression Summary
Added `Source-Code/lib/models/subscription_plan.dart` defining free, monthly (`₹149/mo`), and yearly (`₹1,199/yr`, Save 33%) plans plus `SubscriptionStatus`.
Added `Source-Code/lib/providers/subscription_controller.dart` (`SubscriptionController` + `SubscriptionScope`) persisting simulated purchases, restores, and cancellations in `SharedPreferences`.
Added `Source-Code/lib/screens/subscription_screen.dart` with plan selection cards, active membership status, benefits list, demo checkout bottom sheet, restore, and cancel dialogs.
Added localized subscription strings across all 6 languages in `app_strings.dart`, wired `PRO` entry points on `dashboard_screen.dart`, updated `main.dart`/`app.dart`, and added a purchase flow widget test.

### Keylogger Report
Screenshot not captured (Flutter SDK is not installed on this machine).
Untracked keylogger log `setup/keylogger/Windows/logs/2026-12-31__11-07-39.log` is left unstaged and excluded from commits.

---

## [b6bd74f] - 2026-12-31 11:58:30 IST

- **Progression**: `a9d2f75` --> `c911822` --> `08f01ea` --> `b6bd74f`
- **Old Commit Hash**: `08f01ea`
- **New Commit Hash**: `b6bd74f`
- **Timestamp (IST)**: `2026-12-31 11:58:30 IST`
- **Commit Message**: `feat(i18n): add multi-language support (EN, TA, HI, TE, ML, ES)`

### Progression Summary
Added `Source-Code/lib/core/app_strings.dart` with translations for English, Tamil, Hindi, Telugu, Malayalam, and Spanish.
Added `Source-Code/lib/providers/language_controller.dart` (`LanguageController` + `LanguageScope`) to persist the chosen language in `SharedPreferences` and update the UI live.
Added `Source-Code/lib/widgets/language_picker_sheet.dart` (`LanguageButton` + modal bottom sheet) and placed the switcher on both Onboarding and Dashboard.
Localized `app.dart`, `onboarding_screen.dart`, `dashboard_screen.dart`, `calculator_screen.dart`, `history_screen.dart`, and `guide_screen.dart`, and added a widget test switching between English, Tamil, and Hindi.

### Keylogger Report
Screenshot not captured (Flutter SDK is not installed on this machine).
Untracked keylogger log `setup/keylogger/Windows/logs/2026-12-31__11-07-39.log` is left unstaged and excluded from commits.

---

## [a9d2f75] - 2026-12-31 11:52:45 IST

- **Progression**: `a95a8d8` --> `a9d2f75`
- **Old Commit Hash**: `a95a8d8`
- **New Commit Hash**: `a9d2f75`
- **Timestamp (IST)**: `2026-12-31 11:52:45 IST`
- **Commit Message**: `feat(ui): add 3-slide onboarding screen with skip, next, and get started`

### Progression Summary
Added `Source-Code/lib/screens/onboarding_screen.dart` with three Material 3 introduction slides (light and dark themes), animated page indicators, and Skip, Next, and Get Started buttons.
Updated `Source-Code/lib/app.dart` to show onboarding when `showOnboarding` is true and persist completion in `SharedPreferences` under `onboarding_completed`.
Updated `Source-Code/lib/main.dart` to load `onboarding_completed` before launching `RainWaterApp`.
Updated `Source-Code/test/widget_test.dart` to cover the app shell, the Next/Get Started slide flow, and the Skip shortcut.

### Keylogger Report
Screenshot not captured (Flutter SDK is not installed on this machine).
Untracked keylogger log `setup/keylogger/Windows/logs/2026-12-31__11-07-39.log` is left unstaged and excluded from commits.

---

## [a2b4a70] - 2026-12-10 23:51:22 IST

- **Progression**: `a46535e` --> `57bde24` --> `a2b4a70`
- **Old Commit Hash**: `a46535e`
- **New Commit Hash**: `a2b4a70`
- **Timestamp (IST)**: `2026-12-10 23:51:22 IST`
- **Commit Message**: `chore(template): single-copy agent layout and 5-step build prompt`

### Progression Summary
Removed the duplicate root .agents/, keylogger/ and .opencode/commands copies so setup/ is the single home for the agent.
Added a root opencode.json that registers the nested skill, loads setup/AGENTS.md and defines /commit from setup/COMMIT_COMMAND.md.
Renamed the app folder SRC/ to Source-Code/ and rewrote PROMPT.md as a five-step build plan with commit checkpoints, screenshots, APK and AAB output.
Deleted the 53.63 MB apk/app-release.apk artifact and repointed setup docs, SKILL.md and update_changelog.py to setup/ paths.

### Keylogger Report
setup/keylogger/Windows/logs/2026-12-10__22-20-26.log (6.8 KB) covers this session in VS Code on application-02.
It records the OpenCode chat asking which files matter, the request to stop duplicating the agent, and the SRC to Source-Code rename.
It also shows edits to PROMPT.md, README.md and COMMIT_COMMAND.md, plus typing /commit.
A newer log, 2026-12-10__23-00-00.log, is empty, and no root keylogger/ logs exist because that folder was removed.

---

## [a46535e] - 2026-12-10 22:34:40 IST

- **Progression**: `None (Initial Commit)` --> `a46535e`
- **Old Commit Hash**: `None (Initial Commit)`
- **New Commit Hash**: `a46535e`
- **Timestamp (IST)**: `2026-12-10 22:34:40 IST`
- **Commit Message**: `first commit on the opencode`

### Progression Summary
Added the commit-progression-changelog-builder skill and the /commit slash command.
Documented the mandatory two-commit changelog workflow in AGENTS.md and PROMPT.md.
Promoted the keylogger to keylogger/ with logs/.gitkeep tracked and binaries/logs ignored.
Captured the initial project template (docs, assets, APK) in the repository's first commit.

### Keylogger Report
keylogger/Windows/logs/ contains only .gitkeep; no promoted-keylogger .log exists for this session.
The active keylogger is klog_main.exe (pid 11636) running from setup/keylogger/Windows/, writing to setup logs.
Its newest log, 2026-12-10__22-20-26.log, records the VS Code edits and git add/commit typing behind this commit.
No root-path keylog matched this commit; start the promoted keylogger/Windows copy to populate that folder.

---
