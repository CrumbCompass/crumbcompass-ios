import Foundation
import Security

/// Manages authentication state and token storage
class AuthManager: ObservableObject {
    static let shared = AuthManager()

    @Published var currentUser: User?
    @Published var isAuthenticated: Bool = false

    private let keychainService = "com.crumbcompass.ios"
    private let accessTokenKey = "accessToken"
    private let refreshTokenKey = "refreshToken"

    private init() {
        checkAuthState()
    }

    // MARK: - Public Methods

    func login(email: String, password: String) async throws -> AuthResponse {
        let request = LoginRequest(email: email, password: password)
        let response: AuthResponse = try await APIClient.shared.request(
            endpoint: "/api/v1/auth/login",
            method: .post,
            body: request,
            requiresAuth: false
        )

        // Store tokens securely
        try saveAccessToken(response.accessToken)
        try saveRefreshToken(response.refreshToken)

        // Update state
        await MainActor.run {
            self.currentUser = response.user
            self.isAuthenticated = true
        }

        return response
    }

    func register(email: String, password: String, username: String) async throws -> AuthResponse {
        let request = RegisterRequest(email: email, password: password, username: username)
        let response: AuthResponse = try await APIClient.shared.request(
            endpoint: "/api/v1/auth/register",
            method: .post,
            body: request,
            requiresAuth: false
        )

        // Store tokens securely
        try saveAccessToken(response.accessToken)
        try saveRefreshToken(response.refreshToken)

        // Update state
        await MainActor.run {
            self.currentUser = response.user
            self.isAuthenticated = true
        }

        return response
    }

    func logout() async {
        // Clear tokens from keychain
        deleteAccessToken()
        deleteRefreshToken()

        // Clear state
        await MainActor.run {
            self.currentUser = nil
            self.isAuthenticated = false
        }
    }

    func refreshAccessToken() async throws {
        guard let refreshToken = try? getRefreshToken() else {
            throw AuthError.noRefreshToken
        }

        let request = RefreshTokenRequest(refreshToken: refreshToken)
        let response: AuthResponse = try await APIClient.shared.request(
            endpoint: "/api/v1/auth/refresh",
            method: .post,
            body: request,
            requiresAuth: false
        )

        // Update tokens
        try saveAccessToken(response.accessToken)
        try saveRefreshToken(response.refreshToken)

        await MainActor.run {
            self.currentUser = response.user
        }
    }

    func getCurrentUser() async throws -> User {
        let user: User = try await APIClient.shared.request(
            endpoint: "/api/v1/auth/profile",
            method: .get,
            requiresAuth: true
        )

        await MainActor.run {
            self.currentUser = user
        }

        return user
    }

    func checkAuthState() {
        // Check if we have a valid access token
        if let _ = try? getAccessToken() {
            isAuthenticated = true

            // Fetch user profile in background
            Task {
                try? await getCurrentUser()
            }
        } else {
            isAuthenticated = false
        }
    }

    // MARK: - Token Management

    func getAccessToken() throws -> String {
        guard let token = try? getKeychainValue(key: accessTokenKey) else {
            throw AuthError.noAccessToken
        }
        return token
    }

    private func getRefreshToken() throws -> String {
        guard let token = try? getKeychainValue(key: refreshTokenKey) else {
            throw AuthError.noRefreshToken
        }
        return token
    }

    private func saveAccessToken(_ token: String) throws {
        try saveToKeychain(key: accessTokenKey, value: token)
    }

    private func saveRefreshToken(_ token: String) throws {
        try saveToKeychain(key: refreshTokenKey, value: token)
    }

    private func deleteAccessToken() {
        deleteFromKeychain(key: accessTokenKey)
    }

    private func deleteRefreshToken() {
        deleteFromKeychain(key: refreshTokenKey)
    }

    // MARK: - Keychain Helpers

    private func saveToKeychain(key: String, value: String) throws {
        guard let data = value.data(using: .utf8) else {
            throw AuthError.keychainError
        }

        let query: [String: Any] = [
            kSecClass as String: kSecClassGenericPassword,
            kSecAttrAccount as String: key,
            kSecAttrService as String: keychainService,
            kSecValueData as String: data
        ]

        // Delete existing item first
        SecItemDelete(query as CFDictionary)

        // Add new item
        let status = SecItemAdd(query as CFDictionary, nil)
        guard status == errSecSuccess else {
            throw AuthError.keychainError
        }
    }

    private func getKeychainValue(key: String) throws -> String {
        let query: [String: Any] = [
            kSecClass as String: kSecClassGenericPassword,
            kSecAttrAccount as String: key,
            kSecAttrService as String: keychainService,
            kSecReturnData as String: true
        ]

        var result: AnyObject?
        let status = SecItemCopyMatching(query as CFDictionary, &result)

        guard status == errSecSuccess,
              let data = result as? Data,
              let value = String(data: data, encoding: .utf8) else {
            throw AuthError.keychainError
        }

        return value
    }

    private func deleteFromKeychain(key: String) {
        let query: [String: Any] = [
            kSecClass as String: kSecClassGenericPassword,
            kSecAttrAccount as String: key,
            kSecAttrService as String: keychainService
        ]

        SecItemDelete(query as CFDictionary)
    }
}

// MARK: - Auth Error

enum AuthError: Error, LocalizedError {
    case noAccessToken
    case noRefreshToken
    case keychainError
    case invalidCredentials

    var errorDescription: String? {
        switch self {
        case .noAccessToken:
            return "No access token found"
        case .noRefreshToken:
            return "No refresh token found"
        case .keychainError:
            return "Keychain operation failed"
        case .invalidCredentials:
            return "Invalid email or password"
        }
    }
}
