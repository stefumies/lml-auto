# Dependabot & Dependency Update Strategy

Configuration and GitHub setup guide for automated dependency security updates across the repository's 4 root projects (`lumoral_api`, `lumoral_functions`, `lumoral_mobile_app`, `lumoral_shopify_app`).

> **Scope note:** Automated **Webhooks and AI workflows** are planned for a later phase and are **not enabled yet**.

---

## Goals

1. Monitor all supported dependency files across the 4 root application projects in `.github/dependabot.yml`.
2. Group updates per project folder (not by semver update level).
3. Open PRs only when a **High** or **Critical** vulnerability exists, and later bundle non-essential updates into those PRs via the upcoming Webhooks + AI phase.

---

## Steps Performed

### 1. Audited Dependency Files Across the 4 Root Projects

Configured **10 Dependabot `updates` blocks** covering **14 manifest locations** across the 4 projects:

| Root Project (Group) | Directory | Ecosystem (`dependabot.yml`) | Alert Ecosystem (GitHub Rules) | Manifest / Lock Files |
| :--- | :--- | :--- | :--- | :--- |
| **`lumoral_api`** (`lumoral-api`) | `/lumoral_api` | `npm` | `npm` | `package.json`, `package-lock.json` |
| **`lumoral_api`** (`lumoral-api`) | `/lumoral_api` | `docker` | — | `dockerfile` *(matched case-insensitively)* |
| **`lumoral_api`** (`lumoral-api`) | `/lumoral_api` | `docker-compose` | — | `docker-compose.yml` |
| **`lumoral_functions`** (`lumoral-functions`) | `/lumoral_functions/schedule` | `npm` | `npm` | `package.json`, `package-lock.json` |
| **`lumoral_functions`** (`lumoral-functions`) | `/lumoral_functions/update_store` | `npm` | `npm` | `package.json`, `package-lock.json` |
| **`lumoral_mobile_app`** (`lumoral-mobile-app`) | `/lumoral_mobile_app` | `pub` | `Pub` | `pubspec.yaml`, `pubspec.lock` |
| **`lumoral_mobile_app`** (`lumoral-mobile-app`) | `/lumoral_mobile_app/android` | `gradle` | `Maven` | `build.gradle`, `app/build.gradle`, `settings.gradle`, `gradle-wrapper.properties` |
| **`lumoral_mobile_app`** (`lumoral-mobile-app`) | `/lumoral_mobile_app/android` | `bundler` | `RubyGems` | `Gemfile`, `Gemfile.lock` *(Fastlane)* |
| **`lumoral_mobile_app`** (`lumoral-mobile-app`) | `/lumoral_mobile_app/ios` | `bundler` | `RubyGems` | `Gemfile`, `Gemfile.lock` *(Fastlane)* |
| **`lumoral_shopify_app`** (`lumoral-shopify-app`) | `/lumoral_shopify_app` | `npm` | `npm` | `package.json`, `package-lock.json` |
| **`lumoral_shopify_app`** (`lumoral-shopify-app`) | `/lumoral_shopify_app/web` | `npm` | `npm` | `package.json`, `package-lock.json` |
| **`lumoral_shopify_app`** (`lumoral-shopify-app`) | `/lumoral_shopify_app/web/frontend` | `npm` | `npm` | `package.json` *(lockfile gitignored — see notes)* |
| **`lumoral_shopify_app`** (`lumoral-shopify-app`) | `/lumoral_shopify_app` | `docker` | — | `Dockerfile` |
| **`lumoral_shopify_app`** (`lumoral-shopify-app`) | `/lumoral_shopify_app` | `docker-compose` | — | `docker-compose.yml` |

#### Excluded Files

| Path | Reason |
| :--- | :--- |
| `infra/**/*.tf` (`dev`, `prod`, `shared`) | Intentionally excluded — Terraform infrastructure is managed manually. |
| `.github/workflows/*.yml` | Intentionally excluded — scoped strictly to the 4 application projects. |
| `lumoral_mobile_app/ios/Podfile`, `Podfile.lock`, `macos/Podfile` | CocoaPods is not natively supported by Dependabot and is Flutter-managed via `pubspec.yaml`. |
| `lumoral_mobile_app/package-lock.json` | Empty orphan lockfile (`"packages": {}`) with no `package.json`. |
| `lumoral_shopify_app/.github/dependabot.yml`, `lumoral_shopify_app/web/frontend/.github/dependabot.yml` | Unused Shopify template leftovers; GitHub only reads the root `.github/dependabot.yml`. |

### 2. Updated `.github/dependabot.yml`

- Organized all 10 `updates` blocks under the 4 root projects (`lumoral-api`, `lumoral-functions`, `lumoral-mobile-app`, `lumoral-shopify-app`), using `directories:` for multi-subfolder ecosystems (`lumoral_functions/schedule` + `update_store`, `lumoral_mobile_app/android` + `ios` Bundler, and `lumoral_shopify_app` + `web` + `web/frontend` npm).
- Set `open-pull-requests-limit: 0` on every block to suppress scheduled non-security PRs.
- Set a single project-named group per block with `applies-to: "security-updates"` and `patterns: ["*"]` (no semver update-level split; `applies-to: "security-updates"` is required by Dependabot so the group applies to security PRs).
- Verified YAML syntax, valid directory paths, and confirmed via `git status` that zero application source code files were changed.

---

## How PR Grouping Works Natively

- **When PRs open:** Zero PRs open unless a **High** or **Critical** alert matches your GitHub triage rules.
- **Within a directory + ecosystem:** All eligible security updates (direct & transitive, prod & dev, patch/minor/major) are combined into **1 grouped PR** (e.g., 5 npm CVEs in `/lumoral_api` → 1 PR under the `lumoral-api` group).
- **Native Dependabot security-update limits:**
  1. **Per sub-folder:** `directories:` evaluates each sub-folder independently for security updates (e.g., `/lumoral_functions/schedule` and `/lumoral_functions/update_store` open separate grouped PRs if both have alerts).
  2. **Per ecosystem:** Different ecosystems (`npm` vs `docker`, or `pub` vs `gradle` vs `bundler`) open separate security PRs natively.
  3. **Security updates only:** Dependabot strictly separates `security-updates` from `version-updates` and will not natively bundle non-CVE version updates into a security PR. Combining non-essential updates (and unifying across sub-folders/ecosystems if desired) belongs in the upcoming **Webhooks + AI** phase.

---

## GitHub Configuration Instructions

Apply these settings in **Repository Settings → Code security → Dependabot** after merging `.github/dependabot.yml` to `main`:

### 1. Repository Toggles

| Setting | Value | Why |
| :--- | :--- | :--- |
| **Dependency graph** | **Enabled** | Required to detect dependencies across manifests. |
| **Dependabot alerts** | **Enabled** | Generates vulnerability alerts for the 4 projects. |
| **Grouped security updates** | **Enabled** | Allows `.github/dependabot.yml` security groups to consolidate PRs. |
| **Dependabot security updates** *(global toggle)* | **Disabled** | **Critical:** If enabled globally, GitHub opens PRs for Low and Medium alerts too, bypassing your custom High/Critical rules. |

### 2. Custom Dependabot Triage Rules (High & Critical Only)

Under **Dependabot rules**, update your two existing custom rules (`Critical CVEs` and `High CVEs`) by removing `manifest:lumoral_mobile_app/pubspec.lock` and listing all 4 project ecosystems using **repeated `ecosystem:` keys** (commas are rejected; repeated keys evaluate as **OR**, while different keys evaluate as **AND**):

- **Critical CVEs** *(State: **Enabled**, Action: **Open a pull request**)*:
  ```text
  ecosystem:Pub ecosystem:npm ecosystem:Maven ecosystem:RubyGems severity:critical
  ```
- **High CVEs** *(State: **Enabled**, Action: **Open a pull request**)*:
  ```text
  ecosystem:Pub ecosystem:npm ecosystem:Maven ecosystem:RubyGems severity:high
  ```

> **Notes on these rules:**
> - **`Maven`** covers Android Gradle dependencies (`lumoral_mobile_app/android`); **`RubyGems`** covers Fastlane (`android/Gemfile.lock` & `ios/Gemfile.lock`). Drop `ecosystem:RubyGems` if you prefer not to receive Fastlane gem PRs.
> - **`GitHub Actions`** is intentionally omitted so `.github/workflows/*.yml` alerts do not trigger PRs.
> - You can alternatively combine both into a single rule by repeating `severity:` (`... severity:critical severity:high`).
> - Custom auto-triage rules are free on public repositories and require GitHub Code Security / GHAS on private repositories.

### 3. Verify After Merging

1. Open **Insights → Dependency graph → Dependabot**.
2. Confirm all 14 monitored manifest locations appear without configuration errors.
3. Spot-check **Recent update jobs** for:
   - `/lumoral_mobile_app/android` (`gradle`) — confirm static parsing succeeds without a local `local.properties`.
   - `/lumoral_shopify_app/web/frontend` (`npm`) — confirm `package.json` parses cleanly.

### 4. Optional Repository Hygiene (Later)

- **Commit `lumoral_shopify_app/web/frontend/package-lock.json`:** Un-ignore `package-lock.json` in `lumoral_shopify_app/web/frontend/.gitignore` and commit a lockfile for full transitive CVE visibility (and alignment with `lumoral_shopify_app/Dockerfile`'s `npm ci`).
- **Delete empty orphan lockfile:** Remove `lumoral_mobile_app/package-lock.json`.
- **Delete unused template configs:** Remove `lumoral_shopify_app/.github/dependabot.yml` and `lumoral_shopify_app/web/frontend/.github/dependabot.yml`.
- **Docker base images:** Per `README.md`, `node:22-bookworm-slim` intentionally floats with `--pull` during deploys; Docker PRs will only open if tags are pinned or a major base changes.

---

## Auto-Merge Setup (Active in Test Repo)

Auto-merge **cannot** be configured inside `.github/dependabot.yml` and **does not require AI**. It is now configured via `.github/workflows/dependabot-auto-merge.yml`.

### What Was Done for the Test Repo

1. **Temporarily disabled existing CI/deploy workflows:** Moved the 7 pre-existing workflows (`api.yml`, `client-app.yml`, `deploy-api.yml`, `deploy-shopify-app.yml`, `shopify-app.yml`, `shopify-config-dev.yml`, `shopify-config-prod.yml`) from `.github/workflows/` to `.github/workflows-disabled/` so they will not run or trigger deployments while testing.
2. **Created `.github/workflows/dependabot-auto-merge.yml`:**
   - Triggers on `pull_request_target` (`opened`, `synchronize`, `reopened`) exclusively when `github.event.pull_request.user.login == 'dependabot[bot]'` (checking PR author rather than `github.actor` so manually reopening a Dependabot PR also triggers it).
   - Uses `dependabot/fetch-metadata@v2` to read the ecosystem, directory, dependencies, and highest semver bump (`update-type`).
   - Approves and merges **`semver-patch`** and **`semver-minor`** PRs (`gh pr merge --auto --squash "$PR_URL" || gh pr merge --squash "$PR_URL"` so it works both with branch protection enabled and in a test repo without branch protection).
   - Skips **`semver-major`** bumps (for grouped PRs, if *any* package in the group is a major bump, `update-type` is `semver-major` and it waits for manual/AI review).

### GitHub Settings to Enable Auto-Merge in the Test Repo

1. **Re-enable GitHub Actions:**
   - Go to **Settings → Actions → General → Actions permissions** → select **Allow all actions and reusable workflows**.
   - Under **Workflow permissions** → select **Read and write permissions** and check **Allow GitHub Actions to create and approve pull requests**.
   - *(Public repos only)* Go to **Settings → Actions → Policies** and add an Actions event policy allowing `pull_request_target` for `.github/workflows/dependabot-auto-merge.yml` (GitHub blocks `pull_request_target` on public repos by default; private repos do not need this).
2. **Enable repository auto-merge:**
   - Go to **Settings → General → Pull Requests** → check **Allow auto-merge**.
3. **Trigger on any already-open Dependabot PRs:**
   - Newly opened Dependabot PRs trigger automatically. For PRs that were already open before enabling Actions, comment `@dependabot rebase` on the PR to trigger `synchronize`.

### Before Promoting to Production (Important Safety Steps)

> **Warning:** Before restoring the disabled workflows in production, add `pull_request` test/build checks on `main` and require them in Branch Protection / Rulesets:
> - `api.yml` and `shopify-app.yml` currently only trigger on `push` (not `pull_request`), and merging to `main` triggers **production deployments**.
> - `client-app.yml` currently only runs `pull_request` checks against `dev`, whereas Dependabot security PRs target the default branch (`main`).
> - To restore the disabled workflows later: `mv .github/workflows-disabled/*.yml .github/workflows/ && rmdir .github/workflows-disabled`.

---

## Future Phase: Webhooks & AI (Not Enabled Yet)

1. **Webhook / Action Trigger (`dependabot_alert`):** Listen for `created` / `reopened` alerts with `severity` in `["high", "critical"]` and map `manifest_path` to its root project (`lumoral_api`, `lumoral_functions`, `lumoral_mobile_app`, `lumoral_shopify_app`).
2. **Bundle Non-Essential Updates:** On a High/Critical trigger, check out the PR branch and apply non-essential updates across that project (and its sub-folders, e.g., both `schedule` and `update_store`) in the same PR.
3. **AI-Assisted Triage & Major-Bump Handling:** Run project test/build suites, summarize CVEs and changelogs, and assist with `major` / breaking updates that deterministic auto-merge leaves for review.

---

## Current Checkpoint (Resume Here)

<!-- Conversation ID: c232f8de-bef0-4fc2-b3a4-66279a43c573 | Commit: 24417cb95b9654961c6e04a1f6d901beaf5f7a4d | Date: 2026-12-10 -->

- **Conversation ID:** `c232f8de-bef0-4fc2-b3a4-66279a43c573`
- **Last Local Commit Before Checkpoint:** `24417cb95b9654961c6e04a1f6d901beaf5f7a4d` *(note: PR `#30` merged on remote `main` after this commit; run `git pull` before continuing)*
- **What Is Working & Verified on Test Repo (`stefumies/lml-auto`):**
  - `.github/dependabot.yml` covers the 4 root projects (`lumoral_api`, `lumoral_functions`, `lumoral_mobile_app`, `lumoral_shopify_app`), with Terraform (`infra/`) and `github-actions` excluded and `open-pull-requests-limit: 0`.
  - GitHub custom Dependabot triage rules (`Critical CVEs` and `High CVEs`) are active with `ecosystem:Pub ecosystem:npm ecosystem:Maven ecosystem:RubyGems`, and the global Dependabot security updates toggle is disabled.
  - GitHub Actions policy (`Allow Dependabot Auto-Merge`) is active allowing `pull_request_target` for `.github/workflows/dependabot-auto-merge.yml`.
  - Old CI/deploy workflows are temporarily parked in `.github/workflows-disabled/`.
  - **Verified live results:**
    - **PR `#30`** (`Bump the lumoral-functions group across 2 directories with 6 updates`) — grouped across `schedule` + `update_store`, triggered `Dependabot Auto-Merge`, and **auto-merged**.
    - **PR `#31`** (`Bump the lumoral-shopify-app group across 3 directories with 16 updates`) — grouped across all 3 Shopify npm directories, triggered `Dependabot Auto-Merge`, and **intentionally stayed open** (contains a `semver-major` bump).
    - **Known failure to decide on next:** `bundler` (`lumoral_mobile_app/android` & `ios` Fastlane `Gemfile.lock`) failed in Dependabot Updates (`arm64-darwin-23` platform / `Pluginfile`) — decide whether to remove `bundler` / `ecosystem:RubyGems` or fix the lockfiles.
- **Next Steps When Resuming:**
  1. Run `git pull` to sync merged PR `#30`.
  2. Decide whether to drop `bundler` (Fastlane Ruby gems) from `.github/dependabot.yml` and `ecosystem:RubyGems` from the triage rules.
  3. Piggyback non-essential updates onto High/Critical PRs (either via a workflow step before auto-merge or via Webhooks + AI) so a single High/Critical release also catches up on safe smaller updates.
  4. Add AI review/triage for `major` bumps (like PR `#31`) and restore `.github/workflows-disabled/` with `pull_request` checks on `main` + branch protection before moving to production.
