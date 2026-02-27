import Foundation

// MARK: - Product Model

struct Product: Codable, Identifiable, Hashable {
    let id: Int
    let bakeryId: Int
    let categoryId: Int
    let subcategoryId: Int?
    let name: String
    let price: Double
    let createdAt: Date
    let updatedAt: Date?

    // Optional fields
    let description: String?
    let imageUrl: String?
    let isAvailable: Bool

    // Computed stats
    var avgRating: Double?
    var totalReviews: Int?

    // Related entities (populated when needed)
    var bakery: Bakery?
    var category: Category?
    var subcategory: Subcategory?
}

// MARK: - Product Create Request

struct ProductCreateRequest: Codable {
    let bakeryId: Int
    let categoryId: Int
    let subcategoryId: Int?
    let name: String
    let price: Double
    let description: String?
    let imageUrl: String?
    let isAvailable: Bool
}

// MARK: - Product Update Request

struct ProductUpdateRequest: Codable {
    let name: String?
    let price: Double?
    let description: String?
    let imageUrl: String?
    let isAvailable: Bool?
    let categoryId: Int?
    let subcategoryId: Int?
}

// MARK: - Product Stats

struct ProductStats: Codable {
    let productId: Int
    let avgRating: Double?
    let totalReviews: Int
    let ratingDistribution: [String: Int]
}

// MARK: - Paginated Product Response

struct PaginatedProductsResponse: Codable {
    let items: [Product]
    let total: Int
    let page: Int
    let limit: Int
    let pages: Int
}
