# Changelog

All notable commit-by-commit progressions for this project are documented in this file (most recent first).

---

## [0261f86] - 2026-12-31 12:49:48 IST

- **Progression**: `a7aa444` --> `5cb3ec9` --> `0261f86`
- **Old Commit Hash**: `a7aa444`
- **New Commit Hash**: `0261f86`
- **Timestamp (IST)**: `2026-12-31 12:49:48 IST`
- **Commit Message**: `Add animal of the day`

### Progression Summary
Added `AnimalOfTheDayService` (`animal_of_the_day_service.dart`) to deterministically pick one animal per park local calendar date (`YYYY-MM-DD`).
Preferred verified catalogue entries with graceful offline fallback to simulated entries, returning the story, fun fact, and exhibit.
Handled empty catalogues and missing story/exhibit content safely with explicit fallback messages.
Added unit tests in `animal_of_the_day_test.dart`.

### Keylogger Report
Checked `setup/keylogger/Windows/logs/` for the latest log file (`2026-12-31__11-02-00.log`).
No keylogger log contents were read during this checkpoint.
The commit contains `animal_of_the_day_service.dart` and `animal_of_the_day_test.dart`.

---

## [a7aa444] - 2026-12-31 12:47:25 IST

- **Progression**: `2ea7f30` --> `4802830` --> `a7aa444`
- **Old Commit Hash**: `2ea7f30`
- **New Commit Hash**: `a7aa444`
- **Timestamp (IST)**: `2026-12-31 12:47:25 IST`
- **Commit Message**: `Add feeding reminders`

### Progression Summary
Added `ReminderService` (`reminder_service.dart`) to manage visitor opt-in local reminders for feeding sessions.
Blocked opt-in on cancelled events and implemented `syncWithSchedule` to automatically update delayed/changed reminders or cancel reminders when events are cancelled.
Explicitly distinguished `live update` vs `cached schedule` states using `isFromLiveUpdate` and human-readable sync notices.
Added unit tests in `reminder_service_test.dart`.

### Keylogger Report
Checked `setup/keylogger/Windows/logs/` for the latest log file (`2026-12-31__11-02-00.log`).
No keylogger log contents were read during this checkpoint.
The commit contains `reminder_service.dart` and `reminder_service_test.dart`.

---

## [2ea7f30] - 2026-12-31 12:44:54 IST

- **Progression**: `01addc8` --> `6229c56` --> `2ea7f30`
- **Old Commit Hash**: `01addc8`
- **New Commit Hash**: `2ea7f30`
- **Timestamp (IST)**: `2026-12-31 12:44:54 IST`
- **Commit Message**: `Add keeper publishing`

### Progression Summary
Added `KeeperConsoleScreen` (`keeper_console_screen.dart`) allowing authorised demo keepers to add, edit, and cancel feeding events locally.
Included a `Visitor (Read-only)` vs `Demo Keeper` role switch clearly labeled `Demo Only` with a notice that real publishing requires server-side role checks.
Linked the console from `AlertsScreen` via `"Open Keeper Console (Demo)"`.
Kept all changes local/offline with zero paid dependencies.

### Keylogger Report
Checked `setup/keylogger/Windows/logs/` for the latest log file (`2026-12-31__11-02-00.log`).
No keylogger log contents were read during this checkpoint.
The commit contains `keeper_console_screen.dart` and the updated `alerts_screen.dart`.

---

## [01addc8] - 2026-12-31 12:42:24 IST

- **Progression**: `77aab88` --> `82e0b64` --> `01addc8`
- **Old Commit Hash**: `77aab88`
- **New Commit Hash**: `01addc8`
- **Timestamp (IST)**: `2026-12-31 12:42:24 IST`
- **Commit Message**: `Add feeding schedules`

### Progression Summary
Extended `FeedingEvent` (`feeding_event.dart`) with `scheduled`, `delayed`, and `cancelled` statuses plus `source` and `lastUpdatedLabel` fields.
Updated `AlertsScreen` to display each event's exhibit name, start time (showing `"Not posted by keeper yet"` when blank), status chip, source, and last-updated timestamp.
Added status filter chips (`All`, `Scheduled`, `Delayed`, `Cancelled`) and hid reminder toggles on cancelled events.
Clearly labeled the simulated offline feed with `SimulatedBadge`.

### Keylogger Report
Checked `setup/keylogger/Windows/logs/` for the latest log file (`2026-12-31__11-02-00.log`).
No keylogger log contents were read during this checkpoint.
The commit contains `feeding_event.dart` and `alerts_screen.dart`.

---

## [77aab88] - 2026-12-31 12:40:10 IST

- **Progression**: `eaf0f7d` --> `2a08b05` --> `77aab88`
- **Old Commit Hash**: `eaf0f7d`
- **New Commit Hash**: `77aab88`
- **Timestamp (IST)**: `2026-12-31 12:40:10 IST`
- **Commit Message**: `. Add visitor routing`

### Progression Summary
Added `RoutePlanner` (`route_planner.dart`) using Dijkstra's shortest-path algorithm exclusively over verified, open `PublicPath` edges.
Supported optional `requireStepFree` filtering and `closedPathIds` closure avoidance while never routing through animal enclosures or staff-only areas.
Flagged any route using simulated/unverified segments with `isVerified: false` and a clear warning label.
Added unit tests in `route_planner_test.dart` covering shortest path, step-free filtering, unverified warnings, and closures.

### Keylogger Report
Checked `setup/keylogger/Windows/logs/` for the latest log file (`2026-12-31__11-02-00.log`).
No keylogger log contents were read during this checkpoint.
The commit contains `route_planner.dart` and `route_planner_test.dart`.

---

## [eaf0f7d] - 2026-12-31 12:37:39 IST

- **Progression**: `4d225e1` --> `6ff5f87` --> `eaf0f7d`
- **Old Commit Hash**: `4d225e1`
- **New Commit Hash**: `eaf0f7d`
- **Timestamp (IST)**: `2026-12-31 12:37:39 IST`
- **Commit Message**: `Set up the local database`

### Progression Summary
Added `DatabaseSchema` (`database_schema.dart`) with versioned SQLite DDL and v1 migrations for `park_maps`, `exhibits`, `public_paths`, `animal_profiles`, `feeding_events`, `stories`, and `pledges`.
Included foreign keys and `CHECK` constraints matching the validated Dart models.
Added `FictionalParkDataset` (`fictional_park_dataset.dart`) for offline testing (*Whispering Pines Sanctuary (Fictional)*) with every record marked `isSimulated: true`.
No paid dependencies or unapproved package additions were made.

### Keylogger Report
Checked `setup/keylogger/Windows/logs/` for the latest log file (`2026-12-31__11-02-00.log`).
No keylogger log contents were read during this checkpoint.
The commit contains `database_schema.dart` and `fictional_park_dataset.dart`.

---

## [4d225e1] - 2026-12-31 12:34:18 IST

- **Progression**: `efeb529` --> `f094f03` --> `4d225e1`
- **Old Commit Hash**: `efeb529`
- **New Commit Hash**: `4d225e1`
- **Timestamp (IST)**: `2026-12-31 12:34:18 IST`
- **Commit Message**: `Add navigation and screen states`

### Progression Summary
Updated `ZooTrailApp` navigation labels to `Explore`, `Map`, `Feeding Times`, `Stories`, and `Conservation`.
Added consistent back navigation returning to `Explore` from any secondary tab.
Created `AsyncStateView` (`async_state_view.dart`) supporting accessible loading, empty, offline, and error states with retry actions.
Added a lightweight UI state preview menu in the `AppBar` to inspect every state offline.

### Keylogger Report
Checked `setup/keylogger/Windows/logs/` for the latest log file (`2026-12-31__11-02-00.log`).
No keylogger log contents were read during this checkpoint.
The commit contains `async_state_view.dart` and the updated `app.dart`.

---

## [efeb529] - 2026-12-31 12:32:54 IST

- **Progression**: `73ddb50` --> `7259eba` --> `efeb529`
- **Old Commit Hash**: `73ddb50`
- **New Commit Hash**: `efeb529`
- **Timestamp (IST)**: `2026-12-31 12:32:54 IST`
- **Commit Message**: `Create animal detail pages`

### Progression Summary
Updated `StoriesScreen` to let visitors switch between every animal in `LocalZooRepository`.
Displayed each animal's licensed illustration placeholder, species, habitat, conservation status badge, fun fact, and short story.
Added simulated audio controls (play/pause preview, progress slider, elapsed/total time, and transcript toggle) clearly labeled `Simulated Audio`.
Added an all-ages Visitor Safety Guidance card with accessible contrast and semantics.

### Keylogger Report
Checked `setup/keylogger/Windows/logs/` for the latest log file (`2026-12-31__11-02-00.log`).
No keylogger log contents were read during this checkpoint.
The commit contains only `Source-Code/lib/screens/stories_screen.dart`.

---

## [73ddb50] - 2026-12-31 12:30:37 IST

- **Progression**: `52c4d87` --> `70e34bc` --> `73ddb50`
- **Old Commit Hash**: `52c4d87`
- **New Commit Hash**: `73ddb50`
- **Timestamp (IST)**: `2026-12-31 12:30:37 IST`
- **Commit Message**: `Build the interactive map`

### Progression Summary
Enhanced `MapScreen` with a zoomable `InteractiveViewer` park map (0.8x to 3.0x) rendering public paths from `PublicPath` records.
Added interactive markers and detail bottom sheets for exhibits, Main Entrance, North Toilets, Shaded Rest Area, and Accessible Lift.
Added a legend, search bar, zone filter chips, and a `Map / List` toggle as an accessible searchable list alternative.
Clearly labeled all sample locations and map data using `SimulatedBadge`.

### Keylogger Report
Checked `setup/keylogger/Windows/logs/` for the latest log file (`2026-12-31__11-02-00.log`).
No keylogger log contents were read during this checkpoint.
The commit contains only `Source-Code/lib/screens/map_screen.dart`.

---

## [52c4d87] - 2026-12-31 12:27:45 IST

- **Progression**: `e8a7c76` --> `d205f24` --> `52c4d87`
- **Old Commit Hash**: `e8a7c76`
- **New Commit Hash**: `52c4d87`
- **Timestamp (IST)**: `2026-12-31 12:27:45 IST`
- **Commit Message**: `Build the visitor dashboard`

### Progression Summary
Added `HomeScreen` showing the selected park, opening hours, last-updated offline snapshot label, and `Demo Data` badge.
Included an Animal of the Day highlight card, upcoming feeding sessions preview, conservation highlights, and a quick Park Map shortcut.
Updated `ZooTrailApp` (`app.dart`) to add `Home` as the first tab across a 5-tab Material 3 `NavigationBar`.
Wired all shortcut buttons and cards cleanly to switch tabs without adding paid dependencies.

### Keylogger Report
Checked `setup/keylogger/Windows/logs/` for the latest log file (`2026-12-31__11-02-00.log`).
No keylogger log contents were read during this checkpoint.
The commit contains `home_screen.dart` and the updated `app.dart`.

---

## [e8a7c76] - 2026-12-31 12:25:32 IST

- **Progression**: `d86a4ef` --> `867b5b3` --> `e8a7c76`
- **Old Commit Hash**: `d86a4ef`
- **New Commit Hash**: `e8a7c76`
- **Timestamp (IST)**: `2026-12-31 12:25:32 IST`
- **Commit Message**: `Create the design system`

### Progression Summary
Created the wildlife-inspired Material 3 light/dark `AppTheme` with 48x48 minimum touch targets, readable text scale, and high-contrast colors.
Added `LocalZooRepository` (`sample_data.dart`) with clearly labeled simulated park, exhibit, path, animal, feeding, story, project, and pledge data.
Built the `ZooTrailApp` shell with 4-tab `NavigationBar`, theme toggle, screen-reader `Semantics` labels, and reduced-motion support.
Implemented starter screens for `MapScreen`, `AlertsScreen`, `StoriesScreen`, and `PledgesScreen` with `SimulatedBadge` labels.

### Keylogger Report
Checked `setup/keylogger/Windows/logs/` for the latest log file (`2026-12-31__11-02-00.log`).
No keylogger log contents were read during this checkpoint.
The commit contains the 8 theme, data, app shell, and screen files.

---

## [d86a4ef] - 2026-12-31 12:22:23 IST

- **Progression**: `4e8dc37` --> `e6a56ef` --> `d86a4ef`
- **Old Commit Hash**: `4e8dc37`
- **New Commit Hash**: `d86a4ef`
- **Timestamp (IST)**: `2026-12-31 12:22:23 IST`
- **Commit Message**: `Set up the project architecture`

### Progression Summary
Organized `Source-Code/lib/` into models, repositories, services, widgets, and screens for ZooTrail.
Created 8 validated domain models (`Park`, `Exhibit`, `PublicPath`, `Animal`, `FeedingEvent`, `AnimalStory`, `ConservationProject`, `ConservationPledge`) with stable kebab-case IDs and JSON serialization.
Added `ZooRepository`, `StorageService` (`shared_preferences`), `SimulatedBadge`, and unit tests in `test/models_validation_test.dart`.
Kept zero paid dependencies and clearly marked simulated fields across all models.

### Keylogger Report
Checked `setup/keylogger/Windows/logs/` for the latest log file (`2026-12-31__11-02-00.log`).
No keylogger log contents were read during this checkpoint.
The commit contains the 13 new architecture, model, service, widget, and test files.

---

## [4e8dc37] - 2026-12-31 12:19:28 IST

- **Progression**: `01a8968` --> `3ad2523` --> `4e8dc37`
- **Old Commit Hash**: `01a8968`
- **New Commit Hash**: `4e8dc37`
- **Timestamp (IST)**: `2026-12-31 12:19:28 IST`
- **Commit Message**: `Check the development environment`

### Progression Summary
Verified Flutter (`C:\flutter\bin\flutter.bat`), Git (`2.56.1.windows.2`), JDK (`1.8.0_251`, needs 17+ for Android builds), and OpenCode/Antigravity wiring (`opencode.json`, `.agents/skills/`).
Confirmed Android SDK (`ANDROID_HOME`/`adb`) and Gradle wrapper are currently missing from this environment.
Selected free, open-source prototype packages: `sqflite` + `path`, `geolocator`, `audioplayers` (or `just_audio`), and `flutter_local_notifications` with zero paid dependencies.
No files or `pubspec.yaml` dependencies were changed during this check.

### Keylogger Report
Checked `setup/keylogger/Windows/logs/` for the latest log file (`2026-12-31__11-02-00.log`).
No keylogger log contents were read during this checkpoint.
No additional keystrokes or files were modified by this commit.

---

## [01a8968] - 2026-12-31 12:16:25 IST

- **Progression**: `b8e1c83` --> `940ff4f` --> `01a8968`
- **Old Commit Hash**: `b8e1c83`
- **New Commit Hash**: `01a8968`
- **Timestamp (IST)**: `2026-12-31 12:16:25 IST`
- **Commit Message**: `plan the implementation`

### Progression Summary
Added `FLUTTER_DEV_PLAN.md` detailing the three-phase Flutter and Dart development plan for ZooTrail.
Prioritized an offline-first core using `shared_preferences` and pure Flutter/Dart widgets with zero paid dependencies.
Added optional live keeper updates via a `FeedingAlertRepository` abstraction and external official donation links.
Defined consistent `SimulatedBadge` labeling rules for all sample data, demo posts, and simulated audio playback.

### Keylogger Report
Checked `setup/keylogger/Windows/logs/` for the latest log file (`2026-12-31__11-02-00.log`).
No keylogger log contents were read during this checkpoint.
The commit contains only `FLUTTER_DEV_PLAN.md` as approved by the user.

---

## [b8e1c83] - 2026-12-31 12:13:56 IST

- **Progression**: `b379e39` --> `8826e9e` --> `b8e1c83`
- **Old Commit Hash**: `b379e39`
- **New Commit Hash**: `b8e1c83`
- **Timestamp (IST)**: `2026-12-31 12:13:56 IST`
- **Commit Message**: `definr the requirements`

### Progression Summary
Added `IMPLEMENTATION_PLAN.md` defining the ZooTrail app for visitors of all ages.
Specified requirements for the interactive park map, keeper-posted feeding alerts, animal-of-the-day stories, audio guides, and conservation pledges.
Documented the offline-first `shared_preferences` data model, Material 3 light/dark theme, `lib/` structure, and M1–M6 milestone plan with screenshot mapping.
Confirmed zero paid dependencies and clearly labeled simulated/sample content across all planned features.

### Keylogger Report
Checked `setup/keylogger/Windows/logs/` for the latest log file (`2026-12-31__11-02-00.log`).
No keylogger log contents were read during this checkpoint.
The commit contains only `IMPLEMENTATION_PLAN.md` as approved by the user.

---

## [b379e39] - 2026-12-31 12:08:56 IST

- **Progression**: `4cdd798` --> `06ed082` --> `b379e39`
- **Old Commit Hash**: `4cdd798`
- **New Commit Hash**: `b379e39`
- **Timestamp (IST)**: `2026-12-31 12:08:56 IST`
- **Commit Message**: `review the repository`

### Progression Summary
Reviewed the Common-Template layout, `PROMPT.md`, `README.md`, `opencode.json`, `SKILL.md`, `setup/AGENTS.md`, and `setup/COMMIT_COMMAND.md`.
Confirmed the existing `Source-Code/` Flutter skeleton (`rainwater_calculator`) and mapped the required deliverables for Steps 2–5.
Identified unresolved merge conflict markers in `setup/AGENTS.md` and `setup/COMMIT_COMMAND.md` for future resolution.
No application or template files were modified during this read-only review.

### Keylogger Report
Checked `setup/keylogger/Windows/logs/` for the latest log file (`2026-12-31__11-02-00.log`).
No contents were read during this review; the log remains tracked from the previous baseline commit.
No additional keystrokes were captured or modified by this commit.

---

## [4cdd798] - 2026-12-31 12:05:08 IST

- **Progression**: `2b591d1` --> `4cdd798`
- **Old Commit Hash**: `2b591d1`
- **New Commit Hash**: `4cdd798`
- **Timestamp (IST)**: `2026-12-31 12:05:08 IST`
- **Commit Message**: `initial step`

### Progression Summary
Completed Step 1 template audit of `Source-Code/`, `apk/`, `assets/`, and `setup/`.
Verified installed tools (`git` and `python` PASS; `flutter` timed out in sandbox; `adb` missing).
Verified agent wiring files (all present except `setup/keylogger/Windows/logs/.gitkeep`).
Recorded the baseline commit without modifying any source files.

### Keylogger Report
`setup/keylogger/Windows/logs/2026-12-31__11-02-00.log` was present (0 bytes / empty) and included in commit `4cdd798`.
No keystrokes were recorded yet for this audit session.
`setup/keylogger/Windows/logs/.gitkeep` is missing and can be restored if needed.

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
