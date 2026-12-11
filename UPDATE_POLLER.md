# SDK Update Poller & Automated Migration System — Plan (Iteration 1)

> **Status:** Draft v2 (Refined Design — Metadata-Only Polling, Pin-Only Flutter Update, Active Android/iOS Native Updates, CI-First Verification)
> **Created:** 2026-12-11 | **Updated:** 2026-12-11
> **Iteration 1 Scope:** Flutter SDK only (`lumoral_mobile_app`) — local-first prototype, followed by GitHub Actions / Webhooks / Agent integration.
> **Future Scope:** Node.js (`lumoral_api`, `lumoral_functions`, `lumoral_shopify_app`) and Ruby/Fastlane (`lumoral_mobile_app/android`, `lumoral_mobile_app/ios`).

---

## 1. Objective & Operating Principles

Build an automated, isolated system that periodically polls for new official SDK releases, pins the new SDK version in the application without downloading heavy SDK binaries, updates any recommended/required Android and iOS native toolchain versions, scans and updates the codebase and unit tests, opens a Pull Request against `dev` so CI builds and verifies the app, and notifies the relevant developers.

### Core Principles
1. **No-Op Safety:** If no newer SDK release exists for the tracked channel, do nothing other than append a timestamped entry to the check log.
2. **Metadata-Only Polling (No Local SDK Binary Download):** Poll official release metadata and changelogs only. Never download or install ~1 GB+ Flutter SDK archives locally or commit SDK binaries to Git — pin the version in the application and let GitHub Actions CI (`client-app.yml`) install and verify it.
3. **Active Native Alignment (Triggered by Flutter Updates):** Android and iOS are **not** polled as separate SDKs, but whenever a new Flutter release requires or recommends updated Android SDK/NDK/Gradle/AGP/Kotlin or iOS deployment/Podfile/Xcode versions, the agent actively updates those files as part of the Flutter upgrade branch.
4. **Strict Source Isolation:** All poller code, state, and reports live completely outside application source directories (`lumoral_mobile_app/lib`, `lumoral_api/src`, etc.). Application files are only modified on dedicated upgrade branches.
5. **Local-First, GitHub-Ready:** Build and test polling, compatibility analysis, and dry-run change planning locally before integrating into GitHub Actions, webhooks, and CI-failure remediation loops.
6. **Idempotent & Auditable:** Every run logs timestamp, compared versions, and outcome, and avoids opening duplicate branches or PRs for an already-tracked SDK version.

---

## 2. Repository Baseline & Findings (Audit Notes)

### Flutter & Native Configuration in `lumoral_mobile_app`
| Location | Current State | Implication for Poller |
| :--- | :--- | :--- |
| `.github/workflows-disabled/client-app.yml` (line 7) | `FLUTTER_VERSION: 3.32.0` | **Currently the only exact Flutter version pin** in the repo. *(Temporarily parked in `workflows-disabled/` for the test repo; lives in `.github/workflows/client-app.yml` in production.)* |
| `lumoral_mobile_app/pubspec.yaml` | `sdk: ">=3.2.0 <4.0.0"`, `flutter: ">=3.16.9"` | Floor constraints only, not an exact pin. Contains 3 `dependency_overrides` (`path_provider_android`, `url_launcher`, `webview_flutter_android`) that must be audited during upgrades. |
| `lumoral_mobile_app/.metadata` | `channel: "stable"`, `revision: "41456452..."` | Confirms the app tracks the **`stable`** channel. |
| `lumoral_mobile_app/.gitignore` | Ignores `.fvm/` **and** `.fvmrc` | `.fvmrc` is currently gitignored. Decide whether to un-ignore `.fvmrc` as a local developer pin synced with `client-app.yml`. |
| `lumoral_mobile_app/android/app/build.gradle` | `ndkVersion "27.0.12077973"`, `minSdkVersion 23`, `compileSdk 36`, `targetSdkVersion 36`, Java 11, `desugar_jdk_libs:2.1.4` | Hardcoded values (not using `flutter.*` defaults) — agent must check and update these when a Flutter upgrade requires/recommends newer Android SDK/NDK/Java versions. |
| `lumoral_mobile_app/android/settings.gradle` & `gradle-wrapper.properties` | AGP `8.13.0`, Kotlin `2.1.0`, Google Services `4.3.14`, Crashlytics `2.8.1`, Gradle `9.7.1` | Agent must check and bump AGP/Kotlin/Gradle if Flutter raises minimum toolchain versions. |
| `lumoral_mobile_app/ios/Podfile` & `Runner.xcodeproj/project.pbxproj` | `Podfile`: `platform :ios, '15.0'` (with `DT_TOOLCHAIN_DIR` post_install patch); `project.pbxproj`: `IPHONEOS_DEPLOYMENT_TARGET = 12.0` (project) / `14.0` (Runner target), `SWIFT_VERSION = 5.0` | Existing drift between `Podfile` (`15.0`) and `project.pbxproj` (`12.0`/`14.0`). Agent must check and align iOS deployment target & Podfile/Xcode settings when Flutter updates iOS minimums. |
| `lumoral_mobile_app/lib/` | **138 Dart files**; `lib/env.g.dart` and `lib/firebase_options.dart` are **gitignored** and absent locally | In CI (`client-app.yml`), both files are generated automatically from GitHub secrets before running `flutter analyze` and `flutter test` — validating **Option A (CI-driven verification)**. |
| `lumoral_mobile_app/test/` | Currently 1 unit test (`test/example_test.dart`) | Small baseline suite; agent updates broken tests and can optionally propose regression unit tests for migrated files. |
| Git Branches | Test repo currently has `main` only; production repo uses `dev` (integration) → `main` (production) | Base branch (`dev` by default, overrideable for test repo) must be configurable. |

### Existing CI/CD Pipeline Audit (`.github/workflows-disabled/client-app.yml`)
Checked all 7 workflows in `.github/workflows-disabled/`. Only `client-app.yml` touches Flutter (the other 6 cover `lumoral_api` and `lumoral_shopify_app` on Node 22). Once restored to `.github/workflows/client-app.yml`, it **already provides full verification and Firebase App Distribution**:

1. **On `pull_request` to `dev` (`opened`, `synchronize`, `reopened`):**
   - `lint_check_and_unit_tests` (`ubuntu-latest`): installs `FLUTTER_VERSION` via `subosito/flutter-action@v2.10.0`, generates `lib/env.g.dart` + Firebase config (`koite-app-dev`), and runs `flutter pub get`, `flutter analyze .`, and `flutter test`.
   - `deploy_feature_branch_android` (`ubuntu-latest`, Java 17): compiles the Android development APK with the pinned `FLUTTER_VERSION` and uploads to **Firebase App Distribution** (`groups: "developers"`).
   - `deploy_feature_branch_ios` (`macos-26`, CocoaPods + Fastlane): compiles the iOS development IPA with the pinned `FLUTTER_VERSION` and uploads to **Firebase App Distribution** (`groups: "developers"`).
2. **On `push` (merge) to `dev`:**
   - `deploy_dev_branch_android` & `deploy_dev_branch_ios` rebuild and distribute the running app via **Firebase App Distribution** (`groups: "developers, testers"`).
3. **On `push` (merge) to `main`:**
   - `deploy_prod_android` & `deploy_prod_ios` deploy to Google Play & TestFlight.

> **Important CI Auth Note for Phase 2:** Because updating `FLUTTER_VERSION` edits `.github/workflows/client-app.yml`, the GitHub integration must use a **GitHub App token or fine-grained PAT with `workflows: write`** (GitHub blocks default `GITHUB_TOKEN` from modifying `.github/workflows/*` files and suppresses downstream `pull_request` workflow triggers on PRs opened by `GITHUB_TOKEN`).

### Local Machine Environment Observed
- **Node.js:** `v24.18.0` + `npm` installed natively (`C:\nodejs\node.exe`)
- **Python:** Not installed (Windows Store alias only)
- **Flutter:** `3.50.3` (`stable`, Dart `3.14.3`) installed at `C:\develop\flutter\bin\flutter.bat` *(not required or mutated by the poller)*
- **FVM / `gh` CLI:** Not installed (API calls via `@octokit/rest` avoid requiring `gh`)
- **Git:** Installed

---

## 3. Language & Stack Selection

### Decision: **TypeScript on Node.js (Node 22+ / 24)**

| Criterion | TypeScript / Node.js (Selected) | Python | Dart |
| :--- | :--- | :--- | :--- |
| **Local readiness** | Ready today (`node v24.18.0` installed) | Not installed on machine | Installed, but coupled to the SDK being updated |
| **Repo alignment** | Matches `lumoral_api`, `lumoral_functions`, `lumoral_shopify_app` | Only 1 small helper script (`update_gql_assets.py`) | Only `lumoral_mobile_app` |
| **GitHub / Webhook ecosystem** | First-class (`@octokit/rest`, `@octokit/webhooks`, GitHub Actions JS/TS runtime) | Good (`PyGithub`, FastAPI) | Weak GitHub SDK / webhook ecosystem |
| **SDK self-update isolation** | Completely independent of Flutter/Dart & Ruby runtimes | Independent | Risky — poller runtime would depend on Flutter/Dart |
| **AI Agent integration** | Native TypeScript SDKs for LLM APIs & structured JSON tool-calling | Strong | Limited |

### Isolated Directory Layout (Zero Application `src` Changes)

All poller code, state, and local dry-run reports live in a dedicated top-level folder (`sdk-poller/`):

```text
sdk-poller/
├── package.json
├── tsconfig.json
├── config/
│   └── poller.config.json          # Tracked SDKs, channels, target base branch, reviewer handles, paths
├── state/
│   ├── poll-history.jsonl          # Append-only dated check log (every poll, including no-ops)
│   └── last-known.json             # Last seen / last PR'd SDK version + HTTP ETags
├── .cache/                         # Gitignored! Ephemeral git worktrees & cached release-notes text only (NO SDK binaries)
│   ├── metadata/                   # Cached release notes / breaking-changes JSON
│   └── worktrees/
├── reports/                        # Local dry-run compatibility & impact reports (gitignored or archived)
└── src/
    ├── index.ts                    # CLI entry point (poll, inspect, dry-run, apply)
    ├── core/
    │   ├── types.ts                # SdkProvider interface, ReleaseInfo, CompatibilityReport, ImpactPlan
    │   ├── logger.ts               # Structured timestamped check logger (poll-history.jsonl + console)
    │   ├── state-store.ts          # Reads/writes last-known versions & prevents duplicate PRs
    │   ├── git-worktree.ts         # Isolated git worktree + branch management
    │   └── github-client.ts        # Octokit PR creation, reviewer assignment, webhook notifications
    ├── providers/
    │   ├── flutter/
    │   │   ├── manifest-client.ts  # Polls Flutter releases JSON + release notes / breaking changes (metadata only)
    │   │   ├── version-reader.ts   # Reads currently pinned Flutter version from repo
    │   │   ├── pin-updater.ts      # Updates FLUTTER_VERSION (client-app.yml), optional .fvmrc, pubspec floor
    │   │   ├── compatibility.ts    # Evaluates Flutter release notes, Android/iOS matrix, pub.dev constraints
    │   │   ├── native-updater.ts   # Updates required/recommended Android (SDK/NDK/AGP/Gradle/Kotlin) & iOS (Podfile/pbxproj) files
    │   │   ├── scanner.ts          # Static + agent scan of lumoral_mobile_app/lib & pubspec.yaml against breaking changes
    │   │   ├── migrator.ts         # Applies pin updates, native Android/iOS updates, and Dart/pubspec edits on branch
    │   │   └── tester.ts           # Scans & updates unit tests in lumoral_mobile_app/test/ as required
    │   ├── node/                   # [Iteration 2] Placeholder adapter
    │   └── ruby/                   # [Iteration 3] Placeholder adapter
    └── agent/
        └── migration-agent.ts      # LLM layer for breaking-change interpretation, native version reasoning & code/test migrations
```

---

## 4. End-to-End Architecture & Refined 7-Step Lifecycle (Flutter — Iteration 1)

```mermaid
flowchart TD
    T["Trigger: Local CLI / Scheduled GitHub Action / Webhook"] --> S1["1. Poll Official Flutter Release Metadata & Changelogs (No Binary Download)"]
    S1 --> D1{"Newer stable release > pinned version?"}
    D1 -- "No" --> LOG["Log check result + ISO-8601 date to poll-history.jsonl & Exit 0"]
    D1 -- "Yes" --> D2{"Open PR or processed state already exists for version?"}
    D2 -- "Yes" --> LOG2["Log 'already tracked' + date & Exit 0"]
    D2 -- "No" --> S2["2. Resolve Flutter SDK Pin Targets (client-app.yml, optional .fvmrc, pubspec floor)"]
    S2 --> S3["3. Compatibility Audit: Android SDK/NDK/AGP/Gradle/Kotlin + iOS Podfile/Xcode + pubspec"]
    S3 --> S4["4. Static & Agent Codebase Scan (lumoral_mobile_app/lib + test against breaking changes)"]
    S4 --> MODE{"Execution Mode?"}
    MODE -- "Dry-Run / Local Test" --> REP["Write Markdown/JSON Impact Plan to sdk-poller/reports/ & Log Check"]
    MODE -- "Apply / PR Mode" --> S5["5. Create Branch from dev: Pin Flutter + Apply Android/iOS Native Updates + Dart Changes"]
    S5 --> S6["6. Update Unit Tests as Required (lumoral_mobile_app/test/)"]
    S6 --> S7["7. Open PR to dev + Notify Developers"]
    S7 --> CI["GitHub Actions CI (client-app.yml): flutter pub get, analyze, test, Android APK & iOS IPA -> Firebase"]
    CI --> LOG3["Record version + PR URL + date in state & poll-history.jsonl"]
```

---

### Step 1: Identify & Poll Remote Flutter Release Metadata (No Binary Download)

#### Official Remote Sources (Metadata Only)
1. **Primary Machine-Readable Release Feed (Official Google Cloud Storage):**
   - `https://storage.googleapis.com/flutter_infra_release/releases/releases_linux.json` *(or `releases_windows.json` / `releases_macos.json` — all publish identical `stable` version numbers, commit hashes, release dates, and bundled `dart_sdk_version`)*
   - Extract **metadata only** (`version`, `channel`, `hash`, `release_date`, `dart_sdk_version`) — **do not** download the `.zip` / `.tar.xz` archive.
   - Use HTTP `ETag` / `If-None-Match` stored in `state/last-known.json` for fast conditional polling.
2. **Release Notes, Breaking Changes & Toolchain Compatibility Sources:**
   - GitHub Releases / Tags API: `https://api.github.com/repos/flutter/flutter/releases`
   - Official Flutter Release Notes: `https://docs.flutter.dev/release/release-notes`
   - Official Breaking Changes & Migration Guides: `https://docs.flutter.dev/release/breaking-changes`
   - Flutter Supported Platforms / Toolchain Minimums (Android SDK, NDK, AGP, Gradle, Kotlin, Java, iOS deployment target, Xcode): `https://docs.flutter.dev/reference/supported-platforms` & `flutter/flutter` release commits/templates (e.g., `packages/flutter_tools/gradle/` minimum AGP/Gradle/Kotlin constants in the target git tag!).
   - Dart SDK Changelog: `https://github.com/dart-lang/sdk/blob/main/CHANGELOG.md`

> **Clever Metadata Trick (Zero Binary Download):** Because the Flutter release manifest gives us the exact Git commit `hash` / tag (e.g., `3.50.3`) on `github.com/flutter/flutter`, we can fetch Flutter's own authoritative Gradle/Android/iOS version constants directly via GitHub raw/API (e.g., `packages/flutter_tools/gradle/src/main/kotlin/dependency_version_checker.kts` or `FlutterPluginConstants.kt` and iOS template `Podfile` / `project.pbxproj`) — giving us **exact, ground-truth** minimum and recommended Android SDK, NDK, AGP, Gradle, Kotlin, and iOS versions without downloading the 1 GB SDK!

#### Determining the Current Repo Version
- Read the active Flutter pin in priority order:
  1. `.github/workflows/client-app.yml` (fallback: `.github/workflows-disabled/client-app.yml`) → `env.FLUTTER_VERSION`
  2. `lumoral_mobile_app/.fvmrc` *(if adopted and un-ignored)*
  3. `lumoral_mobile_app/pubspec.yaml` → `environment.flutter` (floor fallback)
- Compare `latestStable.version` vs `repoPinnedVersion` with SemVer (`semver.gt(latest, current)`), classifying the bump as `patch`, `minor`, or `major`.

#### No-Update Behavior
- If `latestStable.version <= repoPinnedVersion`, append a timestamped JSON line to `sdk-poller/state/poll-history.jsonl`:
  ```json
  {
    "timestamp": "2026-12-11T14:15:00.000Z",
    "sdk": "flutter",
    "channel": "stable",
    "currentVersion": "3.32.0",
    "latestVersion": "3.32.0",
    "status": "up-to-date",
    "actionTaken": "none"
  }
  ```
- Exit cleanly with status `0`.

*(Future Reference — Iterations 2 & 3 Endpoints:)*
- **Node.js:** `https://nodejs.org/dist/index.json` (filter LTS & tracked major line from `.nvmrc`) + security advisories.
- **Ruby:** `https://cache.ruby-lang.org/pub/ruby/index.txt` or `https://api.github.com/repos/ruby/ruby/releases`.

---

### Step 2: Pin the New Flutter SDK Version in the Application (No Download)

Rather than downloading or installing a Flutter binary locally, update only the repository's version declaration(s) (planned in dry-run mode, written on the change branch in Step 5):

1. **CI Workflow Pin (Primary):**
   - `.github/workflows/client-app.yml` (or `.github/workflows-disabled/client-app.yml` while disabled in test repo) → update `FLUTTER_VERSION: <new-version>`.
2. **Optional Developer Pin:**
   - `lumoral_mobile_app/.fvmrc` *(only if the team chooses to un-ignore and adopt `.fvmrc`)* → `{ "flutter": "<new-version>" }`.
3. **Pubspec Constraints (Conditional):**
   - `lumoral_mobile_app/pubspec.yaml` → update `environment.flutter` / `environment.sdk` **only if** the target Flutter release or required plugin bumps necessitate raising the minimum floor.

---

### Step 3: Check Compatibility & Identify Required/Recommended Android, iOS & Plugin Updates

Before editing application code, build a structured `CompatibilityReport` covering three domains:

1. **Android Native Compatibility & Updates (Active Agent Target):**
   - Compare the target Flutter release's official required/recommended Android versions against the repo's committed files:
     - `lumoral_mobile_app/android/app/build.gradle`: `compileSdk`, `targetSdkVersion`, `minSdkVersion`, `ndkVersion`, Java `sourceCompatibility` / `targetCompatibility`, `kotlinOptions.jvmTarget`, `desugar_jdk_libs`.
     - `lumoral_mobile_app/android/settings.gradle`: `com.android.application` (AGP), `org.jetbrains.kotlin.android` (Kotlin), `com.google.gms.google-services`, `com.google.firebase.crashlytics`.
     - `lumoral_mobile_app/android/gradle/wrapper/gradle-wrapper.properties`: Gradle wrapper `distributionUrl`.
     - `.github/workflows/client-app.yml`: `java-version` (currently `'17'`).
   - Flag each field as `up-to-date`, `recommended_update`, or `required_update`, with exact target value and source reference (Flutter tag constant / release note).

2. **iOS Native Compatibility & Updates (Active Agent Target):**
   - Compare the target Flutter release's official required/recommended iOS versions against:
     - `lumoral_mobile_app/ios/Podfile`: `platform :ios, '<version>'` and compatibility hooks (e.g., whether the `DT_TOOLCHAIN_DIR` workaround is still required or deprecated).
     - `lumoral_mobile_app/ios/Runner.xcodeproj/project.pbxproj`: `IPHONEOS_DEPLOYMENT_TARGET` across project & Runner build configurations (currently `12.0` / `14.0` — out of sync with `Podfile`'s `15.0`) and `SWIFT_VERSION`.
     - `.github/workflows/client-app.yml`: macOS runner image (`macos-26`) vs Flutter's minimum required Xcode/macOS version.
   - Flag each item as `up-to-date`, `recommended_update`, or `required_update` with exact target values.

3. **Dart / Flutter Release Notes & Pub Package Constraints:**
   - Collect all breaking changes & deprecations published between `currentVersion` and `latestVersion`.
   - Query `pub.dev` package metadata API (`https://pub.dev/api/packages/<pkg>`) for dependencies in `lumoral_mobile_app/pubspec.yaml` and the 3 `dependency_overrides` (`path_provider_android`, `url_launcher`, `webview_flutter_android`) to check Dart/Flutter SDK constraint compatibility and flag any packages that need a compatible version bump.

---

### Step 4: Scan the Existing Codebase for Required Changes

Without needing a downloaded Flutter binary locally (Option A), perform a structured static + agent codebase scan across `lumoral_mobile_app/lib/` (138 Dart files) and `lumoral_mobile_app/test/`:

1. **Deterministic Pattern & Breaking-Change Scan:**
   - Parse all Dart files and match against known breaking-change / deprecation signatures extracted from Flutter & Dart release notes between `currentVersion` and `latestVersion` (e.g., removed widget parameters, renamed Theme/Color/Material 3 APIs, deprecated `dart:ui` / `BuildContext` / `Navigator` / `PopScope` APIs).
   - Inspect `pubspec.yaml`, `analysis_options.yaml`, `l10n.yaml`, and `build.yaml` for deprecated configuration keys.
2. **AI-Assisted Impact Analysis:**
   - Feed the compatibility report, breaking-change excerpts, and matched code slices to the migration agent to produce a structured `ImpactPlan` (JSON + Markdown):
     - **Category 1 — Flutter Version Pins:** exact files & lines to update.
     - **Category 2 — Android Native Updates:** exact Gradle/AGP/Kotlin/SDK/NDK updates to apply.
     - **Category 3 — iOS Native Updates:** exact `Podfile` / `project.pbxproj` deployment target & Xcode updates to apply.
     - **Category 4 — Dart / `pubspec.yaml` Code Changes:** categorized as `agent_fixable` (clear migration path) vs `manual_required` (architectural change or third-party plugin rewrite).

---

### Step 5: Open a Change Branch & Apply All Updates

1. **Idempotency Guard:**
   - Check Git/GitHub for an existing branch or open PR matching `chore/sdk-flutter-<version>`. If present, skip creating a duplicate and log the status.
2. **Isolated Worktree & Branch Creation:**
   - Fetch latest base branch (`dev` in production, configurable in `poller.config.json`).
   - Create branch `chore/sdk-flutter-<version>` in an isolated worktree (`sdk-poller/.cache/worktrees/flutter-<version>`) so the user's primary working copy is never disturbed.
3. **Ordered Application Pipeline:**
   1. **Pin Flutter SDK version** (`client-app.yml` `FLUTTER_VERSION`, optional `.fvmrc`, `pubspec.yaml` floor if required).
   2. **Apply Android native updates** (Agent updates required/recommended `compileSdk`, `targetSdkVersion`, `minSdkVersion`, `ndkVersion`, AGP, Kotlin, Gradle wrapper, and CI `java-version` where needed).
   3. **Apply iOS native updates** (Agent updates required/recommended `ios/Podfile` platform target, aligns `IPHONEOS_DEPLOYMENT_TARGET` in `ios/Runner.xcodeproj/project.pbxproj`, and updates `SWIFT_VERSION`/runner notes where needed).
   4. **Apply Dart / `pubspec.yaml` compatibility edits** (for `agent_fixable` breaking changes identified in Step 4).
4. **Pre-Commit Safety Guardrails:**
   - Confirm zero SDK binaries, zero `.cache/` artifacts, and zero secret/gitignored files (`.env`, `env.g.dart`, `firebase_options.dart`, `keystore.properties`) are staged.
   - Confirm all modified files fall strictly inside allowed paths (`lumoral_mobile_app/**`, `.github/workflows/client-app.yml`).

---

### Step 6: Update Unit Tests as Required

1. **Static & Agent Test Impact Check:**
   - Scan `lumoral_mobile_app/test/` (currently `test/example_test.dart`, plus any future tests) for usages of changed Flutter/Dart APIs or modified application functions from Step 5.
   - Update affected tests and optionally add focused regression unit tests for migrated Dart utilities/widgets (clearly marked in the PR diff for human review).
2. **Live Execution via CI (Option A):**
   - Because the poller does not download the Flutter binary locally, live execution of `flutter pub get`, `flutter analyze .`, and `flutter test` happens automatically when the PR opens against `dev` via `client-app.yml`'s `lint_check_and_unit_tests` job (with real `DEV_ENV_G_DART_BASE64` and `flutterfire configure`).
   - Once `lint_check_and_unit_tests` passes, `client-app.yml` also compiles full **Android APK** (`deploy_feature_branch_android`) and **iOS IPA** (`deploy_feature_branch_ios`) builds and publishes them to **Firebase App Distribution** for developers to test before merging to `dev`.

---

### Step 7: Open a PR to `dev` & Notify Relevant Developers

1. **Pull Request Creation (via `@octokit/rest`):**
   - **Base branch:** `dev` *(configurable in `poller.config.json`)*.
   - **Head branch:** `chore/sdk-flutter-<version>`.
   - **Title:** `chore(mobile): upgrade Flutter SDK from <old> to <new>`
   - **Ready vs. Draft:** Ready for review when all identified changes were applied cleanly; **Draft PR** if `manual_required` items remain.
   - **PR Body** (follows `.github/pull_request_template.md` sections):
     - Flutter & Dart version diff + links to official release notes & breaking changes.
     - **Android native updates table** (old → new for SDK/NDK/AGP/Gradle/Kotlin + rationale).
     - **iOS native updates table** (old → new for Podfile / `IPHONEOS_DEPLOYMENT_TARGET` / Xcode + rationale).
     - **Dart, `pubspec.yaml` & unit test changes** summary (and any remaining `manual_required` checklist items).
     - Note that `client-app.yml` CI will run `flutter analyze`, `flutter test`, and publish testable Android/iOS builds to Firebase App Distribution (`developers` group on PR; `developers, testers` after merge to `dev`).
   - **Labels:** `sdk-update`, `flutter`, `automated`, plus `needs-manual-review` if Draft.

2. **Developer Notification:**
   - **GitHub Native (Default):** Automatically request review from configured mobile maintainers (`reviewers` / `team_reviewers` in `poller.config.json`, or via `.github/CODEOWNERS`) and `@mention` them when manual action is needed.
   - **Optional External Webhook (Phase 2):** Slack / Microsoft Teams notification card containing SDK diff, Android/iOS native updates applied, risk tier, and PR link.

---

## 5. Phased Implementation & GitHub Transition Roadmap

### Phase 1A — Local Polling, Compatibility & Dry-Run Prototype (First Build Target)
- Scaffold `sdk-poller/` (TypeScript + Node.js, strictly isolated from app code).
- Implement **Step 1** (Flutter GCS metadata poller + GitHub tag/release notes fetcher + SemVer comparison + `poll-history.jsonl` dated logging).
- Implement **Step 2 & Step 3** (repo Flutter pin reader + Flutter tag native toolchain parser + Android/iOS config inspector + `pub.dev` constraint checker).
- Implement **Step 4** (dry-run report generator outputting `sdk-poller/reports/flutter-<version>.md` & `.json` detailing exact Flutter pins, Android SDK/NDK/AGP/Gradle/Kotlin updates, iOS Podfile/`project.pbxproj` updates, and Dart/test scan findings).
- **Verify locally:** Test both the *up-to-date* scenario (logs check + date, exits cleanly) and the *update-available* scenario (`3.32.0` → latest stable) without touching any app files.

### Phase 1B — Local End-to-End Branch, Agent Edits & PR Test
- Implement **Step 5** (isolated worktree branch + pin updates + Android/iOS native file updates + Dart edits), **Step 6** (unit test updates), and **Step 7** (`@octokit/rest` PR creation + reviewer assignment).
- Test end-to-end against a test `dev` branch in `stefumies/lml-auto` before wiring into GitHub Actions.

### Phase 2 — GitHub Integration (Scheduled Actions + Webhooks + CI-Feedback Agent)
- **Scheduled Polling (`.github/workflows/sdk-update-poller.yml`):**
  - Run on a cron schedule (daily/weekly) + `workflow_dispatch`.
  - Use a **GitHub App token or PAT (`workflows: write`, `contents: write`, `pull_requests: write`)** so the poller can edit `.github/workflows/client-app.yml` and trigger `client-app.yml` automatically on the opened PR.
  - Persist `poll-history.jsonl` / `last-known.json` on an orphan state branch (e.g., `chore/sdk-poller-state`), Actions cache/artifacts, or a pinned log issue so `dev`/`main` history stays clean.
- **CI-Failure Webhook Feedback Loop (Huge Synergy with Option A):**
  - When `client-app.yml` runs on the poller's PR (`lint_check_and_unit_tests`, `deploy_feature_branch_android`, or `deploy_feature_branch_ios`) and fails on a compiler, lint, Gradle/NDK, CocoaPods, or unit-test error, a `workflow_run` webhook triggers the migration agent to read the exact CI failure logs, push a targeted fix commit to the PR branch, and re-run CI (bounded retry limit, e.g., max 3 attempts, before converting to Draft & pinging developers).
  - Optional PR comment commands (`@sdk-poller retry`, `@sdk-poller rebase`, `@sdk-poller explain`) via `issue_comment` events.

### Phase 3 — Expand to Node.js & Ruby SDKs
- Plug in **Node.js** (`lumoral_api`, `lumoral_functions`, `lumoral_shopify_app`, `.nvmrc`, Dockerfiles, `api.yml` / `shopify-*.yml`) and **Ruby / Fastlane** (`lumoral_mobile_app/android/Gemfile*`, `ios/Gemfile*`) adapters against the shared `SdkProvider` interface.

---

## 6. Open Questions for Final Refinement

Before drafting the formal Phase 1A implementation plan, confirm any preferences on:

1. **Canonical Flutter Pin:** Should we keep `FLUTTER_VERSION` in `client-app.yml` as the sole pin, or also un-ignore and sync `lumoral_mobile_app/.fvmrc`?
2. **Test Repo Base Branch:** Should we create a `dev` branch in `stefumies/lml-auto` to mirror production, or target `main` during initial testing?
3. **Update Policy:** Open a PR for **every** new stable release (including patches like `3.50.2 → 3.50.3`), or apply a configurable filter (e.g., `minUpdateTier` or N-day cooldown after release)?
4. **Android/iOS Update Scope:** Should the agent apply both **required** (minimum) and **recommended** Android/iOS toolchain bumps (e.g., Flutter's recommended NDK / `compileSdk` / AGP / iOS target), or only **required** minimums?
5. **AI Provider:** Which LLM API/model should power the migration agent in Phase 1B/2 (e.g., Gemini API, Anthropic Claude, OpenAI)?
6. **Notification Targets:** Which GitHub usernames/teams should be requested as reviewers on `lumoral_mobile_app` PRs (and whether to include Slack/Teams webhooks in Phase 2)?

---

## 7. Thinking & Decision Log

| Date | Revision | Decision / Insight | Rationale |
| :--- | :--- | :--- | :--- |
| 2026-12-11 | v1 | Selected **TypeScript / Node.js** for `sdk-poller/` | Node v24 is installed locally (Python is not), matches 3 of 4 repo projects, decouples the poller from Flutter/Dart, and provides native Octokit/GitHub Actions/Webhook support. |
| 2026-12-11 | v1 | Designed `SdkProvider` adapter architecture from Day 1 | Keeps Iteration 1 strictly focused on Flutter while making Node.js (Iteration 2) and Ruby (Iteration 3) clean drop-in providers. |
| 2026-12-11 | v2 | **Dropped local Flutter SDK binary download** in favor of metadata-only polling + pin-only updates | Avoids downloading/managing ~1 GB OS-specific SDK archives locally; Flutter's official GCS manifest + GitHub release tag metadata provide exact versions, changelogs, and native toolchain constants directly. |
| 2026-12-11 | v2 | **Elevated Android & iOS native updates to active agent edits** (triggered by Flutter updates) | Flutter upgrades do not modify host `android/` or `ios/` files; `lumoral_mobile_app` hardcodes Android SDK/NDK/AGP/Kotlin/Gradle versions and already has iOS deployment target drift (`Podfile` 15.0 vs `project.pbxproj` 12.0/14.0). |
| 2026-12-11 | v2 | **Adopted Option A (CI-driven verification)** via existing `client-app.yml` | Auditing `.github/workflows-disabled/client-app.yml` confirmed it already runs `flutter pub get`, `flutter analyze .`, `flutter test` (with real Firebase/`env.g.dart` secrets) plus full Android APK and iOS IPA builds to Firebase App Distribution on every PR to `dev` (and to testers on merge). |
| 2026-12-11 | v2 | Documented **GitHub App / PAT (`workflows: write`)** requirement for Phase 2 | Editing `.github/workflows/client-app.yml` and triggering `client-app.yml` on the resulting PR cannot be done with the default `GITHUB_TOKEN`. |
