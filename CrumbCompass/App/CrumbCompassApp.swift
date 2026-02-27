import SwiftUI

@main
struct CrumbCompassApp: App {
    @StateObject private var authViewModel = AuthViewModel()
    @StateObject private var networkMonitor = NetworkMonitor()

    var body: some Scene {
        WindowGroup {
            ContentView()
                .environmentObject(authViewModel)
                .environmentObject(networkMonitor)
                .onAppear {
                    // Initialize app on startup
                    Task {
                        await authViewModel.checkAuthState()
                    }
                }
        }
    }
}
