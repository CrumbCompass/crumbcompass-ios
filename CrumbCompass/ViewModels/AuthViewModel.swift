import Foundation
import SwiftUI

@MainActor
class AuthViewModel: ObservableObject {
    @Published var isAuthenticated: Bool = false
    @Published var currentUser: User?
    @Published var isLoading: Bool = false
    @Published var errorMessage: String?

    private let authManager = AuthManager.shared

    init() {
        // Observe auth manager changes
        isAuthenticated = authManager.isAuthenticated
        currentUser = authManager.currentUser
    }

    func checkAuthState() async {
        isLoading = true
        authManager.checkAuthState()
        isAuthenticated = authManager.isAuthenticated
        currentUser = authManager.currentUser
        isLoading = false
    }

    func login(email: String, password: String) async {
        isLoading = true
        errorMessage = nil

        do {
            let response = try await authManager.login(email: email, password: password)
            isAuthenticated = true
            currentUser = response.user
        } catch {
            errorMessage = error.localizedDescription
        }

        isLoading = false
    }

    func register(email: String, password: String, username: String) async {
        isLoading = true
        errorMessage = nil

        do {
            let response = try await authManager.register(
                email: email,
                password: password,
                username: username
            )
            isAuthenticated = true
            currentUser = response.user
        } catch {
            errorMessage = error.localizedDescription
        }

        isLoading = false
    }

    func logout() async {
        await authManager.logout()
        isAuthenticated = false
        currentUser = nil
    }
}
