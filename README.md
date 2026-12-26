# CrumbCompass iOS

Native iOS app for CrumbCompass bakery review system built with SwiftUI.

**Status**: 🏗️ **In Development** - Phase 4 scaffolding complete

---

## 📱 Tech Stack

### Core
- **Swift 5.9+**
- **SwiftUI** - Modern declarative UI framework
- **iOS 16.0+** - Minimum deployment target

### Architecture
- **MVVM Pattern** - Clean separation of concerns
- **Async/Await** - Modern concurrency
- **Combine** - Reactive programming for state management

### Networking
- **URLSession** - Native HTTP client
- **Codable** - Type-safe JSON encoding/decoding
- **Keychain** - Secure token storage

---

## 🏗️ Project Structure

```
CrumbCompass/
├── App/
│   ├── CrumbCompassApp.swift      # App entry point
│   └── ContentView.swift           # Root view with auth routing
│
├── Models/                         # Data models matching backend API
│   ├── Auth.swift                  # Login/Register requests
│   ├── Bakery.swift                # Bakery model + CRUD requests
│   ├── Product.swift               # Product model + CRUD requests
│   ├── Review.swift                # Review models (Bakery + Product)
│   ├── User.swift                  # User model + update requests
│   └── Category.swift              # Category + Subcategory models
│
├── ViewModels/                     # Business logic layer
│   ├── AuthViewModel.swift         # Authentication state
│   └── BakeryListViewModel.swift   # Bakery list with pagination
│
├── Views/                          # SwiftUI views
│   ├── LoadingView.swift           # Loading spinner
│   ├── OnboardingView.swift        # Landing page for unauthenticated users
│   ├── LoginView.swift             # Sign in form
│   ├── RegisterView.swift          # Sign up form
│   └── MainTabView.swift           # Main app navigation (4 tabs)
│
├── Services/                       # API layer
│   ├── APIClient.swift             # Generic HTTP client
│   └── AuthManager.swift           # Token management + auth operations
│
└── Utilities/                      # Helper modules
    ├── Configuration.swift         # Environment configuration
    └── NetworkMonitor.swift        # Internet connectivity monitoring
```

---

## 🚀 Getting Started

### Prerequisites
- **Xcode 15.0+**
- **iOS 16.0+ Simulator or Device**
- **Backend API running** (see [crumbcompass-backend](../crumbcompass-backend))

### Setup

1. **Clone the repository**
   ```bash
   git clone https://github.com/CrumbCompass/crumbcompass-ios.git
   cd crumbcompass-ios
   ```

2. **Open in Xcode**
   ```bash
   open CrumbCompass.xcodeproj
   ```

3. **Configure API Endpoint**

   By default, the app points to `http://localhost:8000` in debug mode.

   To change this, edit [CrumbCompass/Utilities/Configuration.swift](CrumbCompass/Utilities/Configuration.swift:17):
   ```swift
   static var apiBaseURL: String {
       switch BuildConfiguration.current {
       case .debug:
           return "http://localhost:8000"  // Your local backend
       case .staging:
           return "https://staging-api.crumbcompass.com"
       case .release:
           return "https://api.crumbcompass.com"
       }
   }
   ```

4. **Build and Run**
   - Select a simulator or connected device
   - Press `Cmd + R` to build and run

---

## 📋 Features Implemented

### ✅ Phase 4 Scaffolding (Current)
- [x] Project structure created
- [x] MVVM architecture setup
- [x] API client with type-safe networking
- [x] All data models matching backend schemas
- [x] Authentication flow (login/register/logout)
- [x] Keychain token storage
- [x] Network connectivity monitoring
- [x] Environment configuration
- [x] Basic UI views (onboarding, auth, main tabs)

### 🔜 Phase 5 - Full Implementation (Planned)
- [ ] Bakery list view with search and filters
- [ ] Bakery detail view with reviews
- [ ] Product browsing and details
- [ ] Create/edit/delete reviews
- [ ] User profile management
- [ ] Favorites functionality
- [ ] Image upload and display
- [ ] Pagination for lists
- [ ] Pull-to-refresh
- [ ] Error handling UI
- [ ] Loading states
- [ ] Offline support

---

## 🔐 Authentication

Uses **Supabase Auth** via the FastAPI backend:

### Flow
1. User enters credentials in `LoginView` or `RegisterView`
2. `AuthViewModel` calls `AuthManager.login()` or `AuthManager.register()`
3. `AuthManager` sends request to backend `/api/v1/auth/login` or `/api/v1/auth/register`
4. Backend validates with Supabase and returns JWT tokens
5. Tokens stored securely in iOS Keychain
6. `AuthViewModel` updates `@Published` state
7. `ContentView` observes state and shows `MainTabView`

### Token Management
- **Access Token**: Stored in Keychain, sent with all authenticated requests
- **Refresh Token**: Stored in Keychain, used to get new access tokens
- **Auto-Refresh**: Handled by backend (tokens expire after 1 hour)

---

## 🌐 API Integration

All backend communication goes through `APIClient.swift`:

### Example Usage

```swift
// GET request (public)
let bakeries: [Bakery] = try await APIClient.shared.request(
    endpoint: "/api/v1/bakeries/?page=1&limit=20",
    method: .get,
    requiresAuth: false
)

// POST request (authenticated)
let review = BakeryReviewCreateRequest(bakeryId: 1, rating: 5, comment: "Great!")
let created: BakeryReview = try await APIClient.shared.request(
    endpoint: "/api/v1/reviews/bakery",
    method: .post,
    body: review,
    requiresAuth: true
)

// PATCH request (authenticated)
let update = BakeryUpdateRequest(name: "New Name")
let updated: Bakery = try await APIClient.shared.request(
    endpoint: "/api/v1/bakeries/123",
    method: .patch,
    body: update,
    requiresAuth: true
)
```

### Error Handling

All API calls throw `APIError`:
```swift
do {
    let bakeries = try await APIClient.shared.request(...)
} catch APIError.unauthorized {
    // User needs to log in again
} catch APIError.notFound {
    // Resource doesn't exist
} catch {
    // Show generic error message
}
```

---

## 🎨 Design Patterns

### MVVM Architecture

**Model** → Data structures (Codable structs)
- `Bakery`, `Product`, `Review`, etc.
- Match backend Pydantic schemas exactly

**View** → SwiftUI views (pure UI)
- `BakeryListView`, `LoginView`, etc.
- No business logic, only display

**ViewModel** → Business logic (ObservableObject)
- `BakeryListViewModel`, `AuthViewModel`, etc.
- Fetch data, handle state, expose to views

### Dependency Injection

```swift
@main
struct CrumbCompassApp: App {
    @StateObject private var authViewModel = AuthViewModel()

    var body: some Scene {
        WindowGroup {
            ContentView()
                .environmentObject(authViewModel) // Injected into view hierarchy
        }
    }
}
```

---

## 🔧 Development

### Build Configurations

- **Debug**: Uses `http://localhost:8000`
- **Staging**: Uses staging API (to be deployed)
- **Release**: Uses production API (to be deployed)

### Xcode Schemes

Create custom schemes for each environment:
1. Edit Scheme → Duplicate "CrumbCompass"
2. Rename to "CrumbCompass (Staging)"
3. Build Settings → Add `STAGING` flag
4. Update `Configuration.swift` to check for flag

### Code Style

- **Swift Style Guide**: Follow [Ray Wenderlich Swift Style Guide](https://github.com/raywenderlich/swift-style-guide)
- **Formatting**: Use SwiftFormat (`.swiftformat` config included)
- **Linting**: Use SwiftLint (`.swiftlint.yml` config included)

---

## 🧪 Testing

### Unit Tests (Planned)
```bash
# Run all tests
Cmd + U in Xcode
```

### UI Tests (Planned)
```bash
# Record UI tests
Xcode → Product → Perform Action → Record UI Test
```

---

## 📦 Dependencies

**None** - This app uses only native iOS frameworks:
- SwiftUI
- Combine
- URLSession
- Keychain Services
- Network (for connectivity monitoring)

No external package dependencies = faster builds, smaller binary, fewer vulnerabilities.

---

## 🚢 Deployment

### App Store Preparation (Future)

1. **Set up App Store Connect**
   - Create app listing
   - Add screenshots and description
   - Configure pricing (free)

2. **Configure Signing**
   - Xcode → Signing & Capabilities
   - Select development team
   - Enable automatic signing

3. **Archive and Upload**
   ```bash
   # Archive for release
   Xcode → Product → Archive

   # Validate and upload to App Store Connect
   Organizer → Distribute App → App Store Connect
   ```

4. **TestFlight**
   - Invite beta testers
   - Gather feedback
   - Iterate on bugs

5. **Release**
   - Submit for App Review
   - Wait 1-3 days for approval
   - Release to App Store

---

## 🔗 Related Repositories

- **Backend**: [crumbcompass-backend](https://github.com/CrumbCompass/crumbcompass-backend) - FastAPI + PostgreSQL
- **Web**: [crumbcompass-web](https://github.com/CrumbCompass/crumbcompass-web) - React + Vite
- **Android**: [crumbcompass-android](https://github.com/CrumbCompass/crumbcompass-android) - Kotlin + Jetpack Compose

---

## 📧 Contact

- **Email**: support@crumbcompass.dk
- **GitHub**: [@MortenBeck](https://github.com/MortenBeck)
- **Organization**: [CrumbCompass](https://github.com/CrumbCompass)

---

## 📝 Notes for Developers

### Backend API Changes
If the backend API changes, update:
1. Models in `CrumbCompass/Models/` to match new schemas
2. API endpoints in ViewModels if paths change
3. Update error handling if new error codes added

### Adding New Features
1. Create Model in `Models/` (if needed)
2. Create ViewModel in `ViewModels/`
3. Create View in `Views/`
4. Wire up in `MainTabView.swift` or appropriate parent

### Debugging Network Calls
Enable network debugging in `APIClient.swift`:
```swift
private init() {
    let config = URLSessionConfiguration.default
    config.timeoutIntervalForRequest = 30

    // Add this for debugging
    if Configuration.BuildConfiguration.current == .debug {
        URLProtocol.registerClass(LoggingURLProtocol.self)
    }

    self.session = URLSession(configuration: config)
}
```

---

**Last Updated**: 2025-12-25
**Version**: 0.1.0 (Phase 4 - Scaffolding)
**Next Milestone**: Phase 5 - Full Implementation
