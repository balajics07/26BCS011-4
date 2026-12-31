# ZooTrail — Flutter & Dart Development Plan

## 1. Guiding Priorities
1. **Offline-first by default:** Every core visitor flow (interactive park map, feeding schedule, animal-of-the-day stories, simulated audio guides with transcripts, and conservation pledges) works immediately with zero network connection.
2. **Optional live enhancements:** Live keeper updates and official donation links are strictly additive and never block or break offline use.
3. **Clear simulated-data labeling:** Any bundled sample data, demo keeper posts, simulated audio playback, or community pledge counts must display a visible `Simulated` / `Sample Data` badge.
4. **Zero paid dependencies:** Stick to Flutter/Dart SDK APIs and free, open-source packages (`shared_preferences` is already installed).

---

## 2. Phase 1 — Offline-First Core (Primary Deliverable)

| Module | Dart Files | Responsibilities |
|---|---|---|
| **Models** | `lib/models/{exhibit,feeding_alert,animal_story,pledge}.dart` | Immutable Dart classes with `toJson()` / `fromJson()` for local storage. |
| **Seed Data** | `lib/data/sample_data.dart` | Bundled offline datasets for exhibits, feeding alerts, stories, and pledges (`isSimulated = true`). |
| **Persistence** | `lib/services/storage_service.dart` | Typed wrapper around `SharedPreferences` storing reminded alert IDs, completed/custom pledges, and theme preference. |
| **Theme & Shell** | `lib/theme/app_theme.dart`, `lib/app.dart` | Material 3 light/dark themes, 4-tab `NavigationBar` (`Map`, `Alerts`, `Stories`, `Pledges`), and global `SimulatedBadge` widget. |
| **Interactive Map** | `lib/screens/map_screen.dart`, `lib/widgets/exhibit_sheet.dart` | Pure Flutter `InteractiveViewer` park map with zone filters, search, and tappable exhibit pins opening detail bottom sheets. |
| **Feeding Alerts** | `lib/screens/alerts_screen.dart` | Chronological keeper feeding feed with status filters (`Upcoming`, `Live Soon`, `Completed`) and local "Remind me" toggles. |
| **Stories & Audio** | `lib/screens/stories_screen.dart`, `lib/widgets/audio_guide_card.dart` | Animal-of-the-day hero story, chapters, fun facts, archive, and simulated audio player with progress scrubber and full text transcript. |
| **Pledges** | `lib/screens/pledges_screen.dart` | Curated & custom conservation pledges with personal completion counter and local persistence. |

**State Management:** Built-in `StatefulWidget` + `ChangeNotifier` / `ValueNotifier` controllers (keeps the dependency tree light and easy to test).

---

## 3. Phase 2 — Optional Live Keeper Updates (Additive)

- **Repository abstraction:** Define a `FeedingAlertRepository` interface in `lib/services/feeding_alert_repository.dart`:
  - `LocalFeedingAlertRepository` (default, always works offline using `sample_data.dart` + `SharedPreferences`).
  - `RemoteFeedingAlertRepository` (optional future hook that fetches JSON from an approved free endpoint when online).
- **Graceful fallback:**
  - If offline, timed out, or unconfigured, automatically fall back to cached/local alerts.
  - Display a small status pill: `Offline Sample Feed` vs `Live Feed` (only when actually connected to a real backend).
- **Safety:** Never hardcode API keys or secrets; never invent fake "live" network calls.

---

## 4. Phase 3 — Official Donation Links (Additive)

- **Dedicated section in Pledges screen:** "Support Conservation" card listing verified partner/conservation causes.
- **Link handling:**
  - Use a safe external-link launcher only after confirming the real official URLs (no paid SDKs).
  - Until official zoo/charity URLs are provided, clearly label entries as **Sample / Placeholder Link — replace with official URL before release** and show a confirmation dialog showing the exact destination URL.
- **No in-app payment processing:** Directs visitors to official external pages only.

---

## 5. Simulated Data Labeling Rules
- Every screen showing bundled demo data includes a compact `SimulatedBadge` widget (`Sample Data` or `Simulated`).
- **Audio Guide:** Explicitly labeled `Simulated audio preview — transcript available`.
- **Community Pledge Counts:** Explicitly labeled `Simulated demo count` next to the visitor's real local completion count.
- **Keeper Updates:** Explicitly labeled `Simulated keeper post` when originating from `sample_data.dart` or local demo input.

---

## 6. Verification & Quality Strategy
- **Static analysis:** Run `flutter analyze` at every milestone (target: `0` errors).
- **Unit tests:** Test JSON serialization in `models/`, `StorageService` persistence logic, and filter/search helpers.
- **Widget tests:** Verify bottom navigation switching, map zone filtering, alert reminder toggling, audio transcript toggle, and pledge completion persistence.
- **Screenshots:** Capture Chrome preview screenshots (`assets/screenshots/01-app-shell.png` through `06-conservation-pledges.png`) for each milestone.
- **Git discipline:** Commit only after explicit approval via the two-commit progression workflow (`primary commit` + `docs(changelog): record progression for <hash>`).
