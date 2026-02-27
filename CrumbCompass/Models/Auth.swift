import Foundation

// MARK: - Login Request

struct LoginRequest: Codable {
    let email: String
    let password: String
}

// MARK: - Register Request

struct RegisterRequest: Codable {
    let email: String
    let password: String
    let username: String
}

// MARK: - Auth Response

struct AuthResponse: Codable {
    let accessToken: String
    let refreshToken: String
    let expiresIn: Int
    let tokenType: String
    let user: User
}

// MARK: - Refresh Token Request

struct RefreshTokenRequest: Codable {
    let refreshToken: String
}
