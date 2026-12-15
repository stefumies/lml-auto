# Flutter SDK Update Agent — Setup & Usage Guide

## What Is This?

The **Flutter SDK Update Agent** is an automated, AI-driven GitHub Actions workflow that keeps `lumoral_mobile_app` up to date with official **Flutter stable** releases without requiring developers to manually track SDK versions, upgrade Android build files, or hunt down breaking API changes.

There is **no separate application or server** to install or host — the entire system lives in two files inside `.github/`:

| File | Purpose |
| :--- | :--- |
| `.github/workflows/flutter-sdk-update-agent.yml` | GitHub Actions workflow that polls for Flutter releases, installs the target SDK, runs the Gemini CLI agent, runs tests, and opens a PR. |
| `.github/prompts/flutter-sdk-upgrade.md` | Version-controlled instructions given to the Gemini CLI agent describing what it may edit, how to upgrade Android dependencies, how to refactor code, and how to write the PR summary. |

### What the Agent Does Automatically
1. **Polls** Google's official Flutter release feed (`releases_linux.json`) and compares the latest `stable` release against the `FLUTTER_VERSION` pinned in `client-app.yml`.
2. **Skips at zero cost** if the repo is already up to date or an upgrade PR/branch already exists (no Flutter download, no AI tokens used).
3. **Pins** the new `FLUTTER_VERSION` in `client-app.yml` (and updates `pubspec.yaml` SDK constraints if required).
4. **Updates Android Flutter dependencies** in `lumoral_mobile_app/android/` (`build.gradle`, `settings.gradle`, `gradle-wrapper.properties`) to match the new Flutter release.
5. **Checks for backward-compatibility issues & refactors** affected Dart code (`lumoral_mobile_app/lib/`) and unit tests (`lumoral_mobile_app/test/`).
6. **Tests** the app (`flutter pub get`, `flutter analyze .`, `flutter test`) on the GitHub Actions runner before pushing.
7. **Opens a Pull Request against `dev`** — marked **Ready for review** if all checks pass, or **Draft** (with the `needs-manual-review` label) if manual fixes are still needed.

### What It Does *Not* Touch
- **`lumoral_mobile_app/ios/`** — Deferred to a later iteration (strictly blocked by both the prompt and a workflow scope guardrail).
- **Other projects** (`lumoral_api/`, `lumoral_functions/`, `lumoral_shopify_app/`, `infra/`) — Never modified.
- **Secrets & generated config files** (`env.g.dart`, `firebase_options.dart`, `firebase-adminsdk.json`, `keystore.properties`, `local.properties`) — Deleted before staging so they can never be committed.

---

## How It Runs

### Triggers
The workflow runs in two ways:

1. **Automatic Schedule:** Every **Monday at 08:00 UTC** (`cron: '0 8 * * 1'`).
   > **Note:** GitHub Actions only executes scheduled (`cron`) workflows from the repository's **default branch**.
2. **Manual Run (`workflow_dispatch`):**
   - In GitHub, go to **Actions → Flutter SDK Update Agent → Run workflow**.
   - Optional inputs:
     | Input | Default | Description |
     | :--- | :--- | :--- |
     | `base_branch` | `dev` | Target branch to branch from and open the PR against. |
     | `target_version` | *(empty)* | Override the target Flutter version (e.g. `3.35.0`). Leave blank to automatically use the latest `stable` release. |
     | `dry_run` | `false` | If `true`, runs polling, AI upgrade, and tests, prints `git diff --stat` to the Job Summary, and exits **without** pushing a branch or opening a PR. |
     | `poll_only` | `false` | If `true`, runs only Job 1 (`poll_flutter_release`), writes the poll summary table, and skips Job 2 completely (no Flutter download, no AI tokens, no PR). |
     | `skip_ai` | `false` | If `true`, skips Gemini CLI (no `GEMINI_API_KEY` needed), deterministically bumps `FLUTTER_VERSION`, runs Flutter checks, and opens the PR (unless `dry_run` is also `true`). |

### Execution Flow (2 Jobs)

1. **Job 1 — `poll_flutter_release` (`ubuntu-latest`, ~5 seconds, 0 LLM tokens)**
   - Checks out `base_branch` (`dev`).
   - Reads `FLUTTER_VERSION` from `.github/workflows/client-app.yml` (automatically falls back to `.github/workflows-disabled/client-app.yml` if workflows are parked in a test repo).
   - Queries `https://storage.googleapis.com/flutter_infra_release/releases/releases_linux.json` (metadata only — does not download the Flutter SDK).
   - Checks whether the latest `stable` version is newer than the pinned version and verifies no open PR or branch named `chore/sdk-flutter-<version>` already exists.
   - Writes a timestamped poll summary table to the workflow's **Summary** tab. If no update is needed, the run stops here.

2. **Job 2 — `upgrade_and_open_pr` (runs only when an update is available)**
   - Creates branch `chore/sdk-flutter-<target_version>` from `base_branch`.
   - Installs **Java 17** and the **target Flutter SDK** (`subosito/flutter-action@v2`).
   - If optional dev secrets are configured, generates `lib/env.g.dart` and `lib/firebase_options.dart` (matching `client-app.yml`).
   - Runs **Gemini CLI (`google-github-actions/run-gemini-cli@v0`)** with the prompt in `.github/prompts/flutter-sdk-upgrade.md` (`maxSessionTurns: 40`, restricted to core file/shell tools).
   - Runs a deterministic verification gate (`flutter pub get`, `flutter analyze .`, `flutter test`), removes any temporary secret files, and verifies only allowed paths were edited.
   - Commits, pushes `chore/sdk-flutter-<target_version>`, and opens a Pull Request against `dev` with labels `sdk-update`, `flutter`, `automated` (plus `--draft` and `needs-manual-review` if any verification step failed).

---

## Required Keys, Secrets & Settings

All secrets are configured in GitHub under:
**Repository → Settings → Secrets and variables → Actions → Repository secrets → New repository secret**

### 1. Required Secrets

| Secret Name | Where to Get It | What It's Used For |
| :--- | :--- | :--- |
| **`GEMINI_API_KEY`** | [Google AI Studio](https://aistudio.google.com/apikey) → **Create API key** | Authenticates `google-github-actions/run-gemini-cli@v0` to run the AI upgrade agent. |
| **`SDK_POLLER_PAT`** | GitHub **Fine-grained Personal Access Token** (steps below) | Pushes commits that edit `.github/workflows/client-app.yml` and opens PRs that automatically trigger downstream `pull_request` CI checks. *(GitHub's default `GITHUB_TOKEN` is blocked from pushing workflow file edits and does not trigger downstream workflows on PRs it opens.)* |

#### How to Create `SDK_POLLER_PAT`
1. In GitHub, click your avatar (top-right) → **Settings**.
2. In the left sidebar, scroll to **Developer settings** → **Personal access tokens** → **Fine-grained tokens** → **Generate new token**.
3. Give it a name (e.g., `lumoral-flutter-sdk-agent`) and choose an expiration period.
4. Under **Repository access**, select **Only select repositories** and choose this repository.
5. Under **Permissions → Repository permissions**, grant:
   - **Contents:** `Read and write`
   - **Pull requests:** `Read and write`
   - **Workflows:** `Read and write`
   - **Issues:** `Read and write` *(allows creating PR labels automatically)*
   - **Metadata:** `Read-only` *(selected automatically)*
6. Click **Generate token**, copy the token immediately, and save it as the repository secret **`SDK_POLLER_PAT`**.

> **Alternative for Organizations:** If your organization prefers not to use a personal PAT, you can use a GitHub App with the same permissions and pass its installation token into the workflow.

---

### 2. Optional Secrets (Recommended for Full `flutter analyze` Verification)

Because `lumoral_mobile_app/lib/env.g.dart` and `lumoral_mobile_app/lib/firebase_options.dart` are gitignored, the workflow will automatically generate them before running `flutter analyze .` if these two secrets exist (the same secrets already used by `client-app.yml`):

| Secret Name | Value | Behavior If Omitted |
| :--- | :--- | :--- |
| **`DEV_ENV_G_DART_BASE64`** | Base64-encoded contents of `lumoral_mobile_app/lib/env.g.dart` (single line, no newlines) | Skipped — `flutter analyze .` may report missing `env.g.dart` imports and open the PR as a **Draft** for developer review. |
| **`DEV_GOOGLE_APPLICATION_CREDENTIALS_BASE64`** | Base64-encoded Firebase Admin SDK service account JSON for `koite-app-dev` | Skipped — `flutterfire configure` is not run and `firebase_options.dart` is not generated. |

---

### 3. Repository Prerequisites Checklist

Before your first run, confirm these three repository settings:
- [ ] **`dev` branch exists** on GitHub (or pass a different `base_branch` when triggering manually).
- [ ] **GitHub Actions are enabled:** **Settings → Actions → General → Actions permissions → Allow all actions and reusable workflows**.
- [ ] **Workflow is on the default branch** (required for the weekly Monday `schedule` trigger to fire; manual `workflow_dispatch` runs work from any branch containing the workflow file).

---

## Integration with `client-app.yml` (Once Un-Archived)

When `.github/workflows-disabled/client-app.yml` is restored to `.github/workflows/client-app.yml`, every PR opened by this agent against `dev` automatically flows through the existing mobile CI/CD pipeline:

1. **Trigger:** Opening the PR with `SDK_POLLER_PAT` fires `pull_request` (`opened`) against `dev` matching both `.github/workflows/client-app.yml` and `lumoral_mobile_app/**`.
2. **Jobs executed automatically with the new `FLUTTER_VERSION`:**
   - `lint_check_and_unit_tests` — runs `flutter pub get`, `flutter analyze .`, and `flutter test` using real `env.g.dart` and Firebase dev secrets.
   - `deploy_feature_branch_android` — compiles the signed development Android APK (`--flavor development --release`) and uploads it to Firebase App Distribution (`developers` group).
   - `deploy_feature_branch_ios` — runs `pod install`, builds the iOS development IPA on `macos-26`, and uploads it to Firebase App Distribution (`developers` group).
3. **After merge to `dev`:** `deploy_dev_branch_android` and `deploy_dev_branch_ios` rebuild and distribute to Firebase App Distribution (`developers, testers`).

### Notes When Restoring `client-app.yml`
- **iOS PR job (`deploy_feature_branch_ios`) runs on every PR to `dev`:** Because Iteration 1 defers editing `lumoral_mobile_app/ios/`, watch `deploy_feature_branch_ios` on upgrade PRs in case a new Flutter release requires a Podfile or `IPHONEOS_DEPLOYMENT_TARGET` bump (planned for Iteration 2).
- **Recommended minor cleanups when un-archiving `client-app.yml`:**
  - Add `ready_for_review` to `pull_request.types` (`[opened, synchronize, reopened, ready_for_review]`) so converting a Draft agent PR to Ready automatically re-runs CI without needing a dummy commit.
  - Upgrade `subosito/flutter-action@v2.10.0` → `subosito/flutter-action@v2` and `actions/setup-java@v3` → `actions/setup-java@v4` to stay current with newer Flutter releases and GitHub runner Node versions.

---

## First-Time Verification (Recommended Steps)

1. **Poll-Only Check (Zero-Token Smoke Test):**
   - Go to **Actions → Flutter SDK Update Agent → Run workflow**.
   - Set `base_branch: dev` and `poll_only: true`, then click **Run workflow**.
   - Open the completed run and check the **Summary** tab: confirm Job 1 detected the pinned and latest stable Flutter versions and Job 2 was skipped.
2. **Dry Run (Full Upgrade Without Pushing):**
   - Trigger **Run workflow** with `base_branch: dev`, `poll_only: false`, and `dry_run: true`.
   - Open the completed run and check the **Summary** tab: confirm Job 1 detected the newer Flutter version, Job 2 ran Gemini CLI + Flutter checks, and no branch/PR was created.
3. **Live PR Run:**
   - Trigger **Run workflow** again with `base_branch: dev`, `poll_only: false`, and `dry_run: false`.
   - Confirm a new Pull Request (`chore(mobile): upgrade Flutter SDK from <old> to <new>`) opens against `dev` with the version pin, Android updates, refactoring summary, and test results.
4. **No-Op / Idempotency Check:**
   - While that PR is open, trigger **Run workflow** one more time.
   - Confirm Job 1 finishes in ~5 seconds with `"Already tracked in open PR"` and Job 2 is skipped completely.

---

## Troubleshooting

| Symptom | Likely Cause | Fix |
| :--- | :--- | :--- |
| Push fails with `refusing to allow a Personal Access Token to create or update workflow` | `SDK_POLLER_PAT` is missing or lacks **Workflows: Read and write** permission. | Verify `SDK_POLLER_PAT` is set in **Actions secrets** and has **Workflows: Read and write** enabled. |
| PR opens as **Draft** with `needs-manual-review` | `flutter pub get`, `flutter analyze .`, or `flutter test` returned a non-zero exit code (often due to missing `DEV_ENV_G_DART_BASE64` in a test repo, or a complex breaking change). | Check the **Deterministic verification gate** step logs in GitHub Actions and review the PR's **Additional notes** section. |
| Job 1 skips with `"Branch chore/sdk-flutter-X.Y.Z already exists on origin"` | A previous upgrade PR was closed without deleting its remote branch. | Delete the old remote branch (`chore/sdk-flutter-X.Y.Z`) on GitHub and re-run the workflow. |
| Weekly schedule doesn't trigger automatically | Workflow file has not been merged into the repository's default branch yet. | Merge `.github/workflows/flutter-sdk-update-agent.yml` into the default branch. |
| Scope guardrail fails with `"Agent modified files outside allowed scope"` | The AI agent edited a file outside `lumoral_mobile_app/` (or touched `lumoral_mobile_app/ios/`). | Inspect the step log to see which file was flagged and tighten instructions in `.github/prompts/flutter-sdk-upgrade.md` if needed. |
