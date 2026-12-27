# Implementation Plan — ConfideCircle

> **Status:** Draft awaiting approval (Step 2 of `PROMPT.md`). No Flutter application code has been written yet.
> **Demo Notice:** All accounts, counsellor details, and journal entries in this prototype are **100% fictional** and created strictly for college demonstration.

---

## 1. Goal

- **App Name:** `ConfideCircle` (Dart package: `confide_circle`, suggested Android org: `com.example.confide_circle` — replaceable before Step 3)
- **Statement:** A private, offline-first teenage journal for reflecting on **studies**, **friends**, and **family** using guided writing prompts, with explicit, optional entry-level sharing with a trusted school counsellor.
- **Outcome:** Opening the app presents a calm, Material 3 private journal where teens can write freely or respond to categorized prompts, review mood and topic reflections over time, optionally protect access with a local PIN, and explicitly review/confirm before sharing a single entry (full text or summary) with a trusted counsellor—with **zero automatic sharing**.
- **Working Folder:** `Source-Code/` (`flutter create . --project-name confide_circle --org com.example --platforms=android,web`)

---

## 2. Clear Distinction: Local Journaling vs. Real Counsellor Sharing

This prototype intentionally keeps **all data strictly on-device**. The UI and architecture draw a hard, honest boundary between what is **implemented locally for the college demo** and what **real production counsellor sharing** would require.

| Dimension | Local Journaling & Demo Share (This Prototype) | Real Counsellor Sharing (Production — Out of Scope) |
|---|---|---|
| **Storage location** | On-device local storage only (`SharedPreferences` JSON payload, Android + Web compatible). | Encrypted cloud database + hardware-backed local cache (e.g., SQLCipher + Android Keystore). |
| **Accounts & identity** | **No login or backend accounts.** Uses a fictional local student profile (*Aarav Mehta — Demo Student*) and one fictional counsellor contact (*Ms. Priya Nair*). | Verified school SSO / OAuth accounts, role-based access control (student vs. counsellor), parental/guardian consent rules. |
| **Sharing transport** | `LocalDemoShareTransport`: generates a formatted share preview (Full or Summary), lets the user copy/export it manually, and records a **local share status (`Shared — Demo`)** with timestamp. | `RemoteEncryptedShareTransport` over HTTPS/TLS with end-to-end encryption or audited server-side encryption, authenticated delivery receipts, and rate limiting. |
| **Delivery guarantee** | **Not transmitted to any server or inbox.** Banner in the Share sheet clearly states: *"Demo mode — stored locally only; no message is sent over the network."* | Real-time delivery into a verified counsellor portal with status tracking (`Sent` → `Delivered` → `Read`). |
| **Revocation / deletion** | Removes the local `ShareRecord` and resets the entry badge to `Private` on this device only. UI explains it cannot recall text already copied/exported outside the app. | Server-side revocation invalidating counsellor read access (subject to school safeguarding/retention policy). |
| **Safety & crisis handling** | Static, non-emergency "Support & Immediate Help" info sheet with clearly labeled fictional/placeholder helpline guidance. No automated monitoring or alerts. | Institution-approved safeguarding policy, verified regional helplines, clear limits of confidentiality, and legal review (COPPA / GDPR-K / DPDP Act). |
| **Encryption & lock** | Optional 4-digit local PIN (SHA-256 salted hash stored locally) to prevent casual snooping. **Not forensic-grade security.** | OS biometrics, Android `FLAG_SECURE` screenshot blocking, disabled OS cloud backups, and audited key management. |

### Architectural Seam for Future Real Sharing
Sharing actions depend on an abstract interface (`ShareTransport`) injected through app state:
- **Prototype implementation:** `LocalDemoShareTransport` (offline, zero network calls, marks entries as `Demo Share` and formats clean shareable text).
- **Future production implementation:** Replace only the transport implementation with an authenticated API client—without rewriting Journal, Prompt, or Consent UI screens.

---

## 3. Fictional College Demonstration Dataset

All seed records are tagged `isDemoSeed = true` and loaded on first launch (with a Reset/Reload Demo Data option in Settings for live presentations).

### Fictional Accounts / Profiles
- **Student Profile (local display only, no password/login):** `Aarav Mehta` (Grade 11, Section B — fictional demo alias)
- **Trusted School Counsellor:**
  - Name: `Ms. Priya Nair`
  - Role: `School Counsellor (Fictional Demo Contact)`
  - Email: `counsellor.demo@oakridge-school.example` *(RFC 2606 `.example` reserved domain — non-deliverable)*
  - Availability Note: `Mon–Fri, 10:00 AM – 3:00 PM • Room 204 (Demo)`

### Fictional Sample Entries (6 total — 5 Private, 1 Demo-Shared)
1. **Studies / Stressed** *(Private)* — *"Pre-board math mock felt overwhelming"* — balancing revision timing and asking the teacher a doubt.
2. **Studies / Hopeful** *(Demo-Shared with Ms. Priya Nair — Summary Only)* — *"Built a realistic study timetable"* — small win, shared summary asking for exam-anxiety tips.
3. **Friends / Overwhelmed** *(Private)* — *"Left out of the weekend group chat"* — feeling unsure whether to talk to a close friend directly.
4. **Friends / Happy** *(Private)* — *"Library laugh after science lab"* — appreciation for a supportive classmate who shared notes.
5. **Family / Calm** *(Private)* — *"Evening walk with Dad after dinner"* — honest conversation about expectations without arguing.
6. **Family / Anxious** *(Private)* — *"Comparing marks with my cousin at dinner"* — wanting to express pressure respectfully at home.

### Guided Prompt Library (15 offline-bundled prompts)
- **Studies (5 prompts):** exam stress check-in, tiny progress win, asking for help, focus distraction trigger, ideal balanced study evening.
- **Friends (5 prompts):** feeling heard vs. misunderstood, boundary setting, gratitude for a friend, handling group-chat pressure, reconnecting gently.
- **Family (5 prompts):** expectations & pressure, one calm moment at home, what I wish they knew, navigating a disagreement, family tradition/support.

---

## 4. Screens & Bottom Navigation

### Bottom Navigation Bar (4 Tabs — Persistent Shell)
1. **Home** (`HomeScreen`) — Daily calm greeting for the demo profile, discreet private-vault badge, quick mood/category entry buttons, featured prompt card, and recent activity summary (no raw entry body previews exposed).
2. **Journal** (`JournalScreen`) — Searchable, filterable list of entries (`All` / `Studies` / `Friends` / `Family`, mood chips, `Private` vs. `Shared (Demo)` filter badge) with Floating Action Button to write a new entry.
3. **Prompts** (`PromptsScreen`) — Guided writing prompt cards grouped by `Studies`, `Friends`, and `Family`, shuffle button, favorites toggle, and one-tap **Write with this prompt**.
4. **Circle** (`CircleScreen`) — Fictional trusted counsellor profile card, list of demo-shared entries with local revoke action, on-device mood/category summary card, and Privacy & Settings controls (local PIN lock, light/dark theme, reload demo data, support/disclaimer sheet, wipe all data).

### Secondary Screens & Modal Sheets
- **Entry Editor** (`EntryEditorScreen`) — Create/edit entry with title, body, category selector, mood selector, optional prompt reference, custom short tags, auto-save draft indicator, and Save/Discard confirmation.
- **Entry Detail** (`EntryDetailScreen`) — Read-only view showing category/mood metadata, `Private` or `Shared (Demo)` badge, edit/delete actions, and **Share with Counsellor** button.
- **Share Preview & Consent Sheet** (`ShareConsentSheet`) — Mandatory review modal before sharing: displays recipient counsellor name, `Demo Mode (local only)` banner, toggle between **Full Entry** and **Short Summary**, editable summary field, explicit consent checkbox, non-recallability notice, Copy Preview Text button, and **Confirm Demo Share**.
- **Counsellor Profile Sheet** (`CounsellorProfileSheet`) — View/edit/remove the local fictional counsellor contact.
- **PIN Lock Screen / Overlay** (`PinLockScreen`) — Optional 4-digit PIN gate when lock is enabled, plus quick-lock button on Home/Circle and enable/change/disable flow in Settings.
- **Support & Immediate Help Sheet** (`SupportInfoSheet`) — Plain-language non-emergency disclaimer clarifying ConfideCircle is a reflective journal, not live monitoring, with placeholder demo helpline guidance and encouragement to contact a trusted adult.

---

## 5. Data Model & Offline-First Persistence

### Persistence Strategy
- **Package:** `shared_preferences` (JSON string serialization via `dart:convert`) behind an abstract `JournalStorage` interface.
- **Why this over SQLite for the prototype?** Works identically on **Android and Chrome Web** (`flutter run -d chrome --web-port=8080`) with zero native WASM/FFI setup—ideal for the template's Chrome screenshots, tests, and fast college demo builds.
- **Future production path:** Swap `LocalPrefsStorage` with an encrypted `SQLCipher` / `Drift` implementation behind `JournalStorage`.

### Storage Keys (Versioned)
- `confide_circle.v1.entries` — JSON list of `JournalEntry`
- `confide_circle.v1.draft` — Optional unsaved draft `JournalEntry`
- `confide_circle.v1.favorite_prompts` — JSON list of prompt IDs
- `confide_circle.v1.counsellor` — JSON object of `CounsellorProfile` (nullable)
- `confide_circle.v1.share_records` — JSON list of `ShareRecord`
- `confide_circle.v1.settings` — JSON object of `AppSettings` (theme mode, student alias, PIN salt + hash, `pinEnabled`, `seedInitialized`)

### Dart Models (`lib/models/`)
- `enum JournalCategory { studies, friends, family }` (label, icon, accent tint helper)
- `enum MoodType { calm, happy, hopeful, stressed, overwhelmed, anxious }` (label, icon/color helper)
- `enum ShareScope { fullEntry, summaryOnly }`
- `class JournalEntry` — `id`, `title`, `body`, `category`, `mood`, `tags`, `promptId?`, `createdAt`, `updatedAt`, `isDemoSeed`
- `class WritingPrompt` — `id`, `category`, `title`, `question`, `hint`, `isFavorite` (favorite state persisted separately by ID)
- `class CounsellorProfile` — `id`, `displayName`, `role`, `email`, `availability`, `isFictionalDemo`
- `class ShareRecord` — `id`, `entryId`, `counsellorId`, `counsellorName`, `scope`, `sharedPreviewText`, `sharedAt`, `transportMode` (`'local_demo'` | `'remote_verified'`), `revokedAt?`
- `class AppSettings` — `studentDisplayName`, `themeMode`, `pinEnabled`, `pinSalt`, `pinHash`, `seedInitialized`

### Security Rules in Prototype Code
- Every new entry is **Private by default** (no `ShareRecord` exists until explicit confirmation).
- No plaintext PIN stored in preferences—uses a per-user random salt + SHA-256 hash (`package:crypto` — pure Dart, works on Android + Web).
- Zero network permissions needed beyond Flutter's debug/web defaults; zero telemetry/analytics calls.
- Deleting a `JournalEntry` also removes any linked local `ShareRecord` (with confirmation explaining externally copied text cannot be recalled).

---

## 6. Theme & Visual Design (Material 3, Light + Dark)

- **Design tone:** Calm, supportive, non-clinical, teenager-friendly (avoid harsh red alerts or childish mascots).
- **Color seed:** Soft sage-teal (`Color(0xFF3E7C74)`) with `ColorScheme.fromSeed` for both `Brightness.light` and `Brightness.dark`.
- **Category accents (subtle tinted chips/badges):**
  - `Studies` — Indigo/Blue tint
  - `Friends` — Soft Teal/Mint tint
  - `Family` — Warm Amber/Terracotta tint
- **Shared badge:** Clear pill badge (`Demo Shared` with subtle lock-open icon) vs. `Private` (lock icon).
- **Typography & layout:** Material 3 text scale, rounded cards (`16 px` radius), generous padding (`16 px` screen gutters), comfortable touch targets (`>= 48 dp`), high contrast in both light and dark modes.
- **Discreet UX:** Home screen shows counts, mood pill, and prompt teaser—not raw diary sentences—to minimize shoulder-surfing exposure.

---

## 7. Folder Structure (`Source-Code/`)

```text
Source-Code/
├── pubspec.yaml                       # Minimal deps: shared_preferences, crypto, intl
├── lib/
│   ├── main.dart                      # App bootstrap, storage init, ThemeMode wiring
│   ├── app.dart                       # MaterialApp, light/dark themes, PIN gate, NavigationBar shell
│   ├── theme/
│   │   └── app_theme.dart             # Material 3 light/dark ColorScheme, typography, category/mood colors
│   ├── models/
│   │   ├── enums.dart                 # JournalCategory, MoodType, ShareScope
│   │   ├── journal_entry.dart         # JournalEntry + JSON serialization
│   │   ├── writing_prompt.dart        # WritingPrompt
│   │   ├── counsellor_profile.dart    # CounsellorProfile + JSON serialization
│   │   ├── share_record.dart          # ShareRecord + JSON serialization
│   │   └── app_settings.dart          # AppSettings + JSON serialization
│   ├── data/
│   │   ├── prompt_library.dart        # 15 curated offline prompts (Studies / Friends / Family)
│   │   └── demo_seed_data.dart        # Fictional student profile, counsellor & 6 sample entries
│   ├── services/
│   │   ├── journal_storage.dart       # Abstract storage interface + LocalPrefsStorage impl
│   │   ├── share_transport.dart       # Abstract ShareTransport + LocalDemoShareTransport impl
│   │   └── pin_hasher.dart            # Salted SHA-256 pure-Dart helper for optional local PIN
│   ├── state/
│   │   └── journal_controller.dart    # ChangeNotifier managing entries, filters, prompts, shares, settings
│   ├── screens/
│   │   ├── home_screen.dart           # Daily check-in, discreet summary, featured prompt
│   │   ├── journal_screen.dart        # Searchable/filterable entry list + FAB
│   │   ├── entry_editor_screen.dart   # Create/edit entry + draft auto-save
│   │   ├── entry_detail_screen.dart   # Read entry, private/shared badge, share/edit/delete
│   │   ├── prompts_screen.dart        # Categorized prompts, shuffle, favorites, write CTA
│   │   ├── circle_screen.dart         # Counsellor card, shared history, insights, privacy/settings
│   │   └── pin_lock_screen.dart       # Optional 4-digit PIN entry & setup screen
│   └── widgets/
│       ├── category_chip.dart         # Reusable Studies / Friends / Family chip
│       ├── mood_badge.dart            # Mood indicator pill
│       ├── privacy_badge.dart         # "Private" vs "Demo Shared" indicator
│       ├── entry_card.dart            # Discreet journal list card
│       ├── prompt_card.dart           # Guided prompt card with favorite & write buttons
│       ├── insights_summary_card.dart # On-device entry count, category balance, mood breakdown
│       ├── share_consent_sheet.dart   # Explicit Full/Summary preview & local demo consent modal
│       ├── counsellor_profile_sheet.dart # View/edit/remove fictional counsellor contact
│       └── support_info_sheet.dart    # Non-emergency disclaimer & help guidance
└── test/
    ├── models_test.dart               # JSON round-trip serialization tests
    ├── controller_test.dart           # CRUD, filtering, prompt favorites, share/revoke, wipe data
    ├── pin_hasher_test.dart           # Salted hash verification & mismatch tests
    └── widget_smoke_test.dart         # Navigation shell, prompt-to-entry flow, consent gate checks
```

*(Note: `Source-Code/pubspec.yaml` will target standard Flutter SDK + `shared_preferences`, `crypto`, and `intl`—all pure-Dart/cross-platform for Android & Web.)*

---

## 8. Milestones, Acceptance Criteria & Verification

Each milestone produces one working, compilable, tested increment, one Chrome screenshot (`flutter run -d chrome --web-port=8080`), and one commit checkpoint (`primary commit` + `docs(changelog)` commit).

### M1 — Foundation, Material 3 Theme & Navigation Shell
- **Deliverables:** `app_theme.dart`, `models/enums.dart`, `data/demo_seed_data.dart` (display constants), `app.dart` 4-tab `NavigationBar` (`Home`, `Journal`, `Prompts`, `Circle`), initial `HomeScreen` with discreet greeting for *Aarav Mehta (Demo)*, quick action buttons, featured prompt placeholder, and `Local Only` privacy indicator.
- **Acceptance Criteria:**
  - App compiles and launches cleanly on Chrome Web and Android without errors.
  - All 4 bottom-navigation tabs switch smoothly and retain clear Material 3 styling.
  - Both light and dark `ThemeData` definitions exist with readable contrast.
  - Home screen displays fictional demo label and **does not** show raw private journal text.
- **Verification:** `flutter analyze` (0 errors), `flutter test` (`widget_smoke_test.dart` verifies all 4 tabs render).
- **Screenshot:** `assets/screenshots/01-home.png`

### M2 — Data Models, Offline Persistence & Journal List
- **Deliverables:** All model classes (`models/`), `JournalStorage` + `LocalPrefsStorage`, `demo_seed_data.dart` (6 fictional entries + fictional counsellor), `JournalController`, `JournalScreen` with `EntryCard`, `CategoryChip`, `MoodBadge`, `PrivacyBadge`.
- **Acceptance Criteria:**
  - Seed data loads automatically only on first launch (`seedInitialized == false`) and persists across restarts.
  - Journal list displays category (`Studies` / `Friends` / `Family`), mood, date, and `Private` vs. `Demo Shared` badges.
  - Model `toJson()` / `fromJson()` round-trips preserve all fields losslessly.
  - Creating/deleting entries updates persistent storage immediately.
- **Verification:** `flutter analyze`, `flutter test` (`models_test.dart` + initial `controller_test.dart` persistence checks).
- **Screenshot:** `assets/screenshots/02-journal-list.png`

### M3 — Entry Editor, Detail View, Draft Auto-Save & Search/Filter
- **Deliverables:** `EntryEditorScreen`, `EntryDetailScreen`, keyword search bar, category/mood/shared-status filters on `JournalScreen`, draft auto-save/restore, delete confirmation dialog.
- **Acceptance Criteria:**
  - Users can create, read, edit, and permanently delete entries in all 3 categories.
  - Unsaved edits auto-save to a local draft key and offer recovery if re-opened.
  - New entries default strictly to `Private` (no `ShareRecord`).
  - Filtering by `Studies`, `Friends`, `Family`, mood, `Shared (Demo)`, and search query returns accurate results and a friendly empty state when none match.
  - Deleting an entry removes linked local share records after confirmation.
- **Verification:** `flutter analyze`, `flutter test` (CRUD, search/filter combinations, draft save/clear).
- **Screenshot:** `assets/screenshots/03-entry-editor.png`

### M4 — Guided Writing Prompts Library & Prompt-to-Entry Flow
- **Deliverables:** `data/prompt_library.dart` (15 curated prompts), `PromptCard`, `PromptsScreen` with category tabs/filter, shuffle prompt control, favorite bookmarking (persisted), and **Write with this prompt** launching `EntryEditorScreen` pre-filled with category, title, and prompt reference.
- **Acceptance Criteria:**
  - All 3 life areas (`Studies`, `Friends`, `Family`) have 5 distinct offline prompts each.
  - Favoriting a prompt persists across app restarts and appears in a Favorites filter.
  - Shuffle displays a different prompt without repeating back-to-back when alternatives exist.
  - Tapping **Write with this prompt** opens the editor pre-categorized with the guiding question visible.
- **Verification:** `flutter analyze`, `flutter test` (prompt count per category, favorite persistence, prompt-to-entry prefill widget test).
- **Screenshot:** `assets/screenshots/04-prompts.png`

### M5 — Optional Counsellor Sharing (Explicit Local Demo Flow)
- **Deliverables:** `ShareTransport` + `LocalDemoShareTransport`, `CounsellorProfileSheet`, `ShareConsentSheet` (Full Entry vs. Summary Only toggle, editable summary, consent checkbox, explicit **Demo Mode — Not Sent Over Network** notice, non-recallability notice, copy-to-clipboard formatted preview), `Share` button on `EntryDetailScreen`, demo-shared history & local revoke action on `CircleScreen`.
- **Acceptance Criteria:**
  - Confirm button stays **disabled** until the user checks the explicit consent checkbox.
  - Users can switch between **Full Entry** and **Short Summary** and inspect exact preview text before confirming.
  - No bulk-share option exists; every share targets a single entry.
  - Confirmed demo share creates a local `ShareRecord` (`transportMode: 'local_demo'`), shows timestamp + fictional counsellor name, and updates the entry badge to `Demo Shared`.
  - Copy Preview copies clean formatted text to clipboard (with snackbar confirmation).
  - Revoking a demo share removes the local share record and restores `Private` status with a clear notice that externally copied text is not recalled.
  - Editing/removing the fictional counsellor profile persists locally; if no counsellor is set, the share sheet guides the user to add one first.
- **Verification:** `flutter analyze`, `flutter test` (consent gate blocks confirm, full vs. summary payload test, share/revoke state transitions, no-counsellor guard).
- **Screenshot:** `assets/screenshots/05-counsellor-share.png`

### M6 — Privacy Controls, Optional PIN Lock, Insights & Release Readiness
- **Deliverables:** `pin_hasher.dart`, `PinLockScreen` (enable/verify/change/disable 4-digit local PIN + quick-lock button), `InsightsSummaryCard` (on-device counts, category breakdown, recent mood tally), `SupportInfoSheet` (non-emergency disclaimer), `CircleScreen` settings (light/dark theme toggle, reload fictional demo data, wipe all local data with confirmation).
- **Acceptance Criteria:**
  - PIN is stored as a salted SHA-256 hash—never plaintext.
  - Wrong PIN shows a calm error message and does not unlock; correct PIN unlocks cleanly.
  - Theme switch toggles Material 3 light/dark mode immediately and persists across restarts.
  - Insights card computes totals and breakdowns strictly on-device from local entries.
  - Support sheet clearly states ConfideCircle is **not an emergency monitoring service**.
  - Wipe All Local Data requires confirmation and clears entries, drafts, favorites, share records, counsellor profile, and PIN.
  - Reload Demo Data restores the fictional college-demo dataset for repeat presentations.
- **Verification:** `flutter analyze` (0 errors), `flutter test` (PIN hash/verify tests, wipe/reset tests, theme toggle & insights calculation tests, full smoke test).
- **Screenshot:** `assets/screenshots/06-circle-privacy.png`

---

## 9. Checkpoint & Commit Map (Template Target: 20 Commits)

Following `PROMPT.md` and `setup/AGENTS.md` (2 commits per checkpoint: primary commit + `docs(changelog): record progression for <hash>`):

| Checkpoint | Deliverable | Commits | Screenshot |
|---|---|---|---|
| Step 1 | Audit & baseline report | 2 | — |
| Step 2 | `IMPLEMENTATION_PLAN.md` | 2 | — |
| Step 3 | `Source-Code/` Flutter scaffold + `lib/` skeleton + first push | 2 | — |
| M1 | Theme, 4-tab shell, Home | 2 | `01-home.png` |
| M2 | Models, local storage, Journal list | 2 | `02-journal-list.png` |
| M3 | Editor, detail, draft auto-save, search/filter | 2 | `03-entry-editor.png` |
| M4 | Guided prompts library & prompt-to-entry | 2 | `04-prompts.png` |
| M5 | Optional counsellor demo-share flow | 2 | `05-counsellor-share.png` |
| M6 | PIN lock, insights, privacy/settings, support sheet | 2 | `06-circle-privacy.png` |
| Step 5 | Final analyze/test, APK & AAB build report, keylogger check | 2 | — |
| **Total** | | **20** | **6 screenshots** |

---

## 10. Risks, Limitations & Open Questions

### Technical & Template Risks
1. **Flutter / Dart & Python environment setup:** From Step 1 audit, `flutter`/`dart` are not currently resolvable on `PATH` (a checkout exists at `C:\flutter`, while `PATH` lists `C:\Users\Home\Documents\flutter\bin`), and standalone Python 3.10+ needs verification for `update_changelog.py`. Must be resolved before Step 3 / automated changelog commits.
2. **Git remote target:** `origin` currently points to `https://github.com/SOCS-Elite-WR-2027/Common-Template.git`. Step 3 must stop and confirm the destination repo URL before pushing ConfideCircle code.
3. **Branch name mismatch:** `PROMPT.md` mentions `master`, whereas this repository's active branch is `main`.
4. **Release signing:** `flutter build apk --release` / `appbundle --release` uses debug signing until a production keystore is configured (`apk/README.md`). Acceptable for college demo; not for Play Store.
5. **Keylogger script mismatch:** `setup/keylogger/Windows/*.ps1` expect `klog.exe`, whereas `klog_main.exe` exists locally without MSVC `cl.exe`.
6. **Local storage limits & Web preview:** `SharedPreferences` suits hundreds of text entries comfortably for a demo, not large media attachments or encrypted production databases.

### Privacy & Product Risks
- **Minors' privacy & compliance:** Before any real-world school rollout with actual student data, legal/safeguarding review, encrypted storage, biometric lock, Android `FLAG_SECURE`, and parental/institutional consent policies are mandatory.
- **Expectation management during demo:** Evaluators and test users must immediately see that "Share with Counsellor" is a **local simulated handoff** (copy/export preview), not a live messaging service.

### Open Questions to Confirm Before Step 3
1. **Org / package ID:** Keep `com.example.confide_circle`, or use a college/custom org identifier?
2. **Target Git remote URL:** Push to a new ConfideCircle repository URL or stay on the current remote?
3. **PIN default state:** Start with local PIN **disabled** by default (frictionless for demo evaluators) with an easy toggle in `Circle`, or prompt to set a demo PIN on first launch?
4. **Copy vs. native OS share sheet:** Keep pure-Flutter `Clipboard.setData` for copy preview (zero extra plugin issues on Android + Web), or also include `share_plus`?
5. **Seed data visibility:** Start pre-loaded with the 6 fictional entries + fictional counsellor *Ms. Priya Nair* (recommended for instant demo richness), with a one-tap **Wipe All Local Data** button?
