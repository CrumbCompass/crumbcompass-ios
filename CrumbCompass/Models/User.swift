import Foundation

// MARK: - User Model

struct User: Codable, Identifiable, Hashable {
    let id: Int
    let email: String
    let username: String
    let createdAt: Date
    let isActive: Bool
    let isAdmin: Bool
    let supabaseId: String?
}

// MARK: - User Update Request

struct UserUpdateRequest: Codable {
    let username: String?
    let email: String?
}

// MARK: - Change Password Request

struct ChangePasswordRequest: Codable {
    let currentPassword: String
    let newPassword: String
}
