# ZooTrail — Implementation Plan

## 1. Goal & Statement
- **App Name:** ZooTrail
- **Target Audience:** Zoo visitors of all ages (families, kids, students, seniors, and casual explorers).
- **Statement:** ZooTrail is an accessible, offline-first mobile companion that helps visitors navigate the park, catch keeper-posted feeding times, explore animal-of-the-day stories, listen to audio guides, and commit to conservation pledges.
- **Outcome:** Opening the app shows a clean Material 3 light/dark interface with bottom navigation across the Interactive Park Map, Feeding Alerts, Animal-of-the-Day Stories & Audio, and Conservation Pledges—persisted locally with zero paid dependencies and clearly labeled simulated/sample content.

---

## 2. Core Feature Requirements

### 2.1 Interactive Park Map
- Visual zone-based park map (Savanna, Rainforest, Aquatic Cove, Arctic Ridge, Bird Sanctuary, Entrance/Cafe) built with pure Flutter widgets (`InteractiveViewer` / custom layout) — no paid map SDKs.
- Pan & zoom support with tappable exhibit pins color-coded by zone and accessibility status.
- Zone filter chips and search bar to quickly locate animals, restrooms, first aid, and feeding stations.
- Tapping a pin opens a bottom sheet with animal summary, next feeding time, audio guide shortcut, and "Open Story" action.
- *Simulated content label:* Park layout, walking times, and exhibit coordinates are clearly labeled as sample/simulated data.

### 2.2 Keeper-Posted Feeding Alerts
- Chronological feed of feeding & enrichment announcements posted by keepers (simulated/sample feed).
- Filter by status (`Upcoming`, `Live Soon`, `Completed`) and zone.
- Local reminder toggle ("Remind me") persisted via `shared_preferences` with visual badge state.
- Optional "Keeper Post" preview/simulation mode (local only, clearly marked **Simulated**) so reviewers can test adding a new alert offline.

### 2.3 Animal-of-the-Day Stories
- Featured daily animal hero card with habitat, diet, conservation status badge (e.g., Vulnerable, Endangered), and fun facts for kids & adults.
- Short, readable story chapters with large-font toggle for accessibility.
- Archive list of past featured stories to browse offline.
- *Simulated content label:* Stories and dates are clearly marked as curated sample content.

### 2.4 Audio Guides & Narration
- Accessible audio player bar / sheet attached to exhibits and animal stories with play/pause, progress scrubber, elapsed/remaining time, and transcript toggle.
- Clearly indicates simulated playback when real MP3 assets are not bundled (no paid streaming APIs).
- Full text transcript provided for accessibility (hearing-impaired & quiet-zone visitors).

### 2.5 Conservation Pledges
- Curated list of age-friendly conservation pledges (e.g., "Skip single-use plastic", "Support pollinator gardens", "Turn off unused lights").
- One-tap pledge toggle with personal impact counter, progress ring, and local completion history persisted via `shared_preferences`.
- Option to add a custom personal pledge (stored locally).
- Clear badge noting community totals are simulated demo counts while personal pledges are saved locally on device.

---

## 3. Screens & Bottom Navigation

Bottom Navigation Bar (4 destinations):
1. **Map** (`lib/screens/map_screen.dart`) — Interactive zoomable park map with zone filters, search, and exhibit detail sheets.
2. **Alerts** (`lib/screens/alerts_screen.dart`) — Keeper-posted feeding alerts with status filters and local reminder toggles.
3. **Stories** (`lib/screens/stories_screen.dart`) — Animal-of-the-day hero story, archive list, and integrated audio guide player + transcript.
4. **Pledges** (`lib/screens/pledges_screen.dart`) — Conservation pledges tracker, personal progress summary, and custom pledge creation.

Additional shared UI:
- **App Shell** (`lib/app.dart`) — Material 3 `NavigationBar`, theme mode toggle (light/dark), and simulated-data indicator banner where appropriate.

---

## 4. Data Model & Offline-First Persistence

Local storage via `shared_preferences` (already installed, zero paid dependencies):

| Model | File | Key Fields | Persistence |
|---|---|---|---|
| `Exhibit` | `lib/models/exhibit.dart` | `id`, `name`, `zone`, `x`, `y`, `nextFeeding`, `hasAudio`, `isAccessible`, `summary` | Bundled sample data |
| `FeedingAlert` | `lib/models/feeding_alert.dart` | `id`, `exhibitId`, `title`, `keeperName`, `timeLabel`, `zone`, `status`, `isSimulated` | Bundled + saved reminders (`remindedAlertIds`) & local demo posts |
| `AnimalStory` | `lib/models/animal_story.dart` | `id`, `animalName`, `species`, `status`, `summary`, `chapters`, `funFacts`, `audioDurationSec`, `transcript` | Bundled sample data |
| `ConservationPledge` | `lib/models/pledge.dart` | `id`, `title`, `category`, `description`, `isCompleted`, `completedAt`, `isCustom` | Saved JSON list in `shared_preferences` |

Service layer:
- `lib/services/storage_service.dart` — Typed wrapper around `SharedPreferences` for reminded alerts, completed pledges, custom pledges, and theme preference.
- `lib/data/sample_data.dart` — Single source of clearly labeled simulated ZooTrail seed data.

---

## 5. Theme & `lib/` Folder Structure

- **Theme:** Material 3 (`useMaterial3: true`), nature-inspired green/teal seed palette with high-contrast light and dark themes (`ThemeMode.system` default + in-app toggle).
- **Accessibility:** Minimum 48×48 touch targets, readable typography scale, semantic labels, and text transcripts for audio.

```text
Source-Code/lib/
├── main.dart
├── app.dart
├── theme/
│   └── app_theme.dart
├── models/
│   ├── exhibit.dart
│   ├── feeding_alert.dart
│   ├── animal_story.dart
│   └── pledge.dart
├── data/
│   └── sample_data.dart
├── services/
│   └── storage_service.dart
├── screens/
│   ├── map_screen.dart
│   ├── alerts_screen.dart
│   ├── stories_screen.dart
│   └── pledges_screen.dart
└── widgets/
    ├── audio_guide_card.dart
    ├── exhibit_sheet.dart
    └── simulated_badge.dart
```

---

## 6. Milestones (M1–M6) & Screenshots

| Milestone | Deliverable | Screenshot |
|---|---|---|
| **M1** | App shell, ZooTrail Material 3 light/dark theme, 4-tab bottom navigation, data models & `sample_data.dart` | `assets/screenshots/01-app-shell.png` |
| **M2** | Interactive park map with pan/zoom, zone filters, search, and exhibit bottom sheet | `assets/screenshots/02-park-map.png` |
| **M3** | Keeper-posted feeding alerts feed, status filters, reminder toggles & local persistence | `assets/screenshots/03-feeding-alerts.png` |
| **M4** | Animal-of-the-day story view, chapter cards, fun facts & offline story archive | `assets/screenshots/04-animal-stories.png` |
| **M5** | Simulated audio guide player with play/pause, progress scrubber & accessibility transcript | `assets/screenshots/05-audio-guide.png` |
| **M6** | Conservation pledges tracker, progress ring, custom pledge dialog & final polish | `assets/screenshots/06-conservation-pledges.png` |

---

## 7. Verification at Each Milestone
- `flutter analyze` → 0 errors
- `flutter test` → all widget/unit tests pass
- Chrome preview screenshot saved to `assets/screenshots/NN-short-name.png`
- Two-commit checkpoint via `commit-progression-changelog-builder` (primary commit + `docs(changelog): record progression for <hash>`)

---

## 8. Risks & Open Questions
- **Existing template files:** `Source-Code/` currently contains starter files named for `rainwater_calculator` (`calculator_screen.dart`, `dashboard_screen.dart`, `guide_screen.dart`, `history_screen.dart`). They will be replaced/migrated to ZooTrail screens in Step 3 upon approval.
- **Audio playback:** No audio plugin or MP3 files are bundled yet; audio guides will use a clearly labeled **Simulated Audio** player with full text transcripts (zero paid dependencies).
- **Package ID:** Confirm whether to keep `com.example.rainwater_calculator` or update the project/package identifier to `zootrail`.
- **Android build tools:** `adb` was not found in `PATH` during Step 1; web/Chrome previews and unit/widget tests remain available.
