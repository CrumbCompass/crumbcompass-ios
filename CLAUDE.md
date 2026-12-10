# crumbcompass-ios

iOS app for CrumbCompass: SwiftUI + MVVM, talking to `crumbcompass-backend` over `/api/v1`.

@../crumbcompass-docs/claude/WORKFLOW.md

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
- Checks: none exist yet. When a project is added, add `xcodebuild test` here and in CI.
