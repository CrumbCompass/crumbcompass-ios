import Foundation

// MARK: - Bakery Model

struct Bakery: Codable, Identifiable, Hashable {
    let id: Int
    let name: String
    let address: String
    let zipCode: String
    let city: String
    let createdAt: Date
    let updatedAt: Date?

    // Optional fields
    let description: String?
    let phoneNumber: String?
    let email: String?
    let website: String?
    let openingHours: String?
    let imageUrl: String?

    // Computed stats (populated when fetching from stats endpoint)
    var avgRating: Double?
    var totalReviews: Int?
}

// MARK: - Bakery Create Request

struct BakeryCreateRequest: Codable {
    let name: String
    let address: String
    let zipCode: String
    let city: String
    let description: String?
    let phoneNumber: String?
    let email: String?
    let website: String?
    let openingHours: String?
    let imageUrl: String?
}

// MARK: - Bakery Update Request

struct BakeryUpdateRequest: Codable {
    let name: String?
    let address: String?
    let zipCode: String?
    let city: String?
    let description: String?
    let phoneNumber: String?
    let email: String?
    let website: String?
    let openingHours: String?
    let imageUrl: String?
}

// MARK: - Bakery Stats

struct BakeryStats: Codable {
    let bakeryId: Int
    let avgRating: Double?
    let totalReviews: Int
    let ratingDistribution: [String: Int]
}

// MARK: - Paginated Bakery Response

struct PaginatedBakeriesResponse: Codable {
    let items: [Bakery]
    let total: Int
    let page: Int
    let limit: Int
    let pages: Int
}
