# Changelog

All notable commit-by-commit progressions for this project are documented in this file (most recent first).

---

## [8f70baa] - 2026-12-27 22:36:00 IST

- **Progression**: `3babf94` --> `880131d` --> `8f70baa`
- **Old Commit Hash**: `3babf94`
- **New Commit Hash**: `8f70baa`
- **Timestamp (IST)**: `2026-12-27 22:36:00 IST`
- **Commit Message**: `feat(ui): add Help & Support screen with FAQs and contact support`

### Progression Summary
Added Help & Support screen with searchable, categorized FAQs and an interactive support section.
Built `HelpSupportScreen` with expandable FAQ cards (`Privacy`, `Account`, `Quizzes`, `App`), live keyword filtering, and a contact support modal sheet.
Added direct actions for sending a message, reporting a privacy issue, and viewing `support@traceva.app`.
Wired `Help & Support` into `UserProfileScreen`.

### Keylogger Report
`setup/keylogger/Windows/logs/2026-12-27__21-00-00.log` and current session input record prompt 24 requesting FAQs and a Help & Support section for Traceva.

---

## [3babf94] - 2026-12-27 22:34:00 IST

- **Progression**: `be88b8f` --> `3f77bcb` --> `3babf94`
- **Old Commit Hash**: `be88b8f`
- **New Commit Hash**: `3babf94`
- **Timestamp (IST)**: `2026-12-27 22:34:00 IST`
- **Commit Message**: `feat(ui): add User Profile screen with progress and settings`

### Progression Summary
Added User Profile with live progress summary and interactive app settings.
Created `UserSettingsStore` to manage display name, email, live `ThemeMode` switching, privacy alerts, weekly digest, and app lock.
Built `UserProfileScreen` with editable identity card, 2x2 progress grid (lessons, quizzes, checklist, saved articles), settings switches, and sign-out.
Wired `TracevaApp` in `main.dart` and `HomeDashboardScreen` Profile tab to `UserProfileScreen` and `UserSettingsStore`.

### Keylogger Report
`setup/keylogger/Windows/logs/2026-12-27__21-00-00.log` and current session input record prompt 23 requesting a user profile with progress and settings and pushing all changes to `https://github.com/abinivesh26j24-cmyk/app`.

---

## [be88b8f] - 2026-12-27 22:31:00 IST

- **Progression**: `b165b38` --> `091255c` --> `be88b8f`
- **Old Commit Hash**: `b165b38`
- **New Commit Hash**: `be88b8f`
- **Timestamp (IST)**: `2026-12-27 22:31:00 IST`
- **Commit Message**: `feat(ui): add Saved Articles bookmarking and library screen`

### Progression Summary
Added Saved Articles bookmarking and access across the Traceva learning library.
Created `SavedArticlesStore` to manage bookmarked article IDs reactively across screens.
Built `SavedArticlesScreen` with unbookmarking, undo snackbars, clear-all, empty state, and direct reader navigation.
Updated `LearningArticlesScreen` and `ArticleReaderScreen` with synchronized bookmark buttons and a `Saved` filter chip.

### Keylogger Report
`setup/keylogger/Windows/logs/2026-12-27__21-00-00.log` and current session input record prompt 22 requesting Saved Articles bookmarking and access, followed by pushing to `https://github.com/abinivesh26j24-cmyk/app`.

---

## [b165b38] - 2026-12-27 22:28:00 IST

- **Progression**: `dcb8fe7` --> `311489e` --> `b165b38`
- **Old Commit Hash**: `dcb8fe7`
- **New Commit Hash**: `b165b38`
- **Timestamp (IST)**: `2026-12-27 22:28:00 IST`
- **Commit Message**: `feat(ui): add Progress Tracking for lessons, quizzes, and tasks`

### Progression Summary
Added unified Progress Tracking across completed lessons, privacy quizzes, and digital footprint checklist tasks.
Created `ProgressTrackerStore` to aggregate lesson completion, quiz attempts with best score, and `TaskTrackerStore` task counts.
Built `ProgressTrackingScreen` with overall progress hero card, category metric cards, interactive lesson toggles, quiz history, and recent activity feed.
Wired `HomeDashboardScreen` and `PrivacyQuizScreen` to sync live progress.

### Keylogger Report
`setup/keylogger/Windows/logs/2026-12-27__21-00-00.log` and subsequent session activity cover building and pushing the Traceva screens, followed by prompt 21 requesting Progress Tracking for completed lessons, quizzes, and checklist tasks and pushing to GitHub.

---

## [9ad27e5] - 2026-12-27 21:39:31 IST

- **Progression**: `050b375` --> `9ad27e5`
- **Old Commit Hash**: `050b375`
- **New Commit Hash**: `9ad27e5`
- **Timestamp (IST)**: `2026-12-27 21:39:31 IST`
- **Commit Message**: `feat(app): build Traceva Flutter UI screens and flows`

### Progression Summary
Implemented the full Traceva Flutter app UI across 20 prompts in Material 3 light and dark themes. Added splash screen with purple footprint logo, welcome and onboarding flows, registration and login with forgot-password. Built the home dashboard, digital footprint guides, active/passive examples, digital rights, full-catalog search and grouped results. Added step-by-step privacy guide, security tips, interactive task-tracking checklist, learning articles, real-life scenarios, and privacy quiz with results review.

### Keylogger Report
setup/keylogger/Windows/logs/2026-12-27__21-00-00.log captures the session in VS Code and Chrome. It records prompts 2 through 20 requesting the welcome, onboarding, auth, dashboard, learning, search, checklist, and quiz screens, followed by the target GitHub repository URL and request to push all changes.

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
