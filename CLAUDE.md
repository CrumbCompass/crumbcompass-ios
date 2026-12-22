# crumbcompass-ios

iOS app for CrumbCompass: SwiftUI + MVVM, talking to `crumbcompass-backend` over `/api/v1`.

@../crumbcompass-docs/claude/WORKFLOW.md

**Public repo: nothing attack-relevant.** Never put secrets, login details (usernames, login mechanics, lockout limits, code windows), internal IDs (Supabase, Render, Vercel, Cloudflare), the alert topic, database roles or hosts, or any config that maps out how to attack production in a file, commit message, PR or issue. Secret *names* are fine, values never. Details go in the private `crumbcompass-docs`; link to them by name. Full rule: `crumbcompass-docs/claude/WORKFLOW.md`.

## Status: out of scope until v1.0 launches

This is an early scaffold (models, API client, auth, a few views). v1.0 is the website and backend only. **Don't start work here unless a human asks for it.** If a task elsewhere seems to need an iOS change, note it in the PR instead.

## Layout

| Path | Holds |
|---|---|
| `CrumbCompass/App/` | App entry point and root view |
| `CrumbCompass/Views/` | SwiftUI screens |
| `CrumbCompass/ViewModels/` | `ObservableObject` view models |
| `CrumbCompass/Models/` | `Codable` types mirroring the backend schemas |
| `CrumbCompass/Services/` | `APIClient` (HTTP) and `AuthManager` (tokens) |
| `CrumbCompass/Utilities/` | Configuration (API base URL), network monitor |

## Pitfalls

- **There is no Xcode project in the repo** (no `.xcodeproj` / `Package.swift`), so it can't be built from a clone yet. Creating one is the first task when iOS work starts; agree on the setup (Xcode project vs Swift package, minimum iOS version) with a human first.
- Models must match `../crumbcompass-backend/app/schemas/`. The scaffold predates several backend changes, so expect drift.
- **Checks:** `swiftlint lint` (errors fail; config `.swiftlint.yml`) runs on every PR. `.github/workflows/ci.yml` also has a macOS "build and test" job (`xcodebuild test` on a simulator); it skips itself until an Xcode project exists, and after that runs only on PRs that touch Swift or project files, because macOS minutes cost about 10x Linux ones. Its scheme defaults to `CrumbCompass` (repo variable `IOS_SCHEME` to change it), and the scheme needs a test target.
- **Security** (`.github/workflows/security.yml`, every PR, Linux): `mobsfscan` (MobSF's iOS rules) and `gitleaks` (secrets in the whole history, plus our own rules in `.gitleaks.toml`: hard-coded passwords and internal ids fail the PR; the rules are general patterns, never exact values). Ignore a mobsfscan rule only in a `.mobsf` file with the reason.
- **TestFlight:** `.github/workflows/release-testflight.yml` is prepared but off until the repo variable `IOS_RELEASE_ENABLED` is `true` (setup: crumbcompass-docs `CI.md`).
