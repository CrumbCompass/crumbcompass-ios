import Foundation

enum Configuration {
    // MARK: - Build Configuration

    enum BuildConfiguration {
        case debug
        case release
        case staging

        static var current: BuildConfiguration {
            #if DEBUG
            return .debug
            #else
            return .release
            #endif
        }
    }

    // MARK: - API Configuration

    static var apiBaseURL: String {
        switch BuildConfiguration.current {
        case .debug:
            return "http://localhost:8000"
        case .staging:
            return "https://staging-api.crumbcompass.com"
        case .release:
            return "https://api.crumbcompass.com"
        }
    }

    // MARK: - App Information

    static var appVersion: String {
        Bundle.main.infoDictionary?["CFBundleShortVersionString"] as? String ?? "1.0.0"
    }

    static var buildNumber: String {
        Bundle.main.infoDictionary?["CFBundleVersion"] as? String ?? "1"
    }

    static var bundleIdentifier: String {
        Bundle.main.bundleIdentifier ?? "com.crumbcompass.ios"
    }

    // MARK: - Feature Flags

    static var enableAnalytics: Bool {
        BuildConfiguration.current == .release
    }

    static var enableCrashReporting: Bool {
        BuildConfiguration.current != .debug
    }
}
