import Foundation

// MARK: - Bakery Review Model

struct BakeryReview: Codable, Identifiable, Hashable {
    let id: Int
    let bakeryId: Int
    let userId: Int?
    let rating: Int
    let comment: String?
    let createdAt: Date
    let updatedAt: Date?

    // Related entities
    var user: User?
    var bakery: Bakery?
}

// MARK: - Product Review Model

struct ProductReview: Codable, Identifiable, Hashable {
    let id: Int
    let productId: Int
    let userId: Int?
    let rating: Int
    let comment: String?
    let createdAt: Date
    let updatedAt: Date?

    // Related entities
    var user: User?
    var product: Product?
}

// MARK: - Bakery Review Create Request

struct BakeryReviewCreateRequest: Codable {
    let bakeryId: Int
    let rating: Int
    let comment: String?
}

// MARK: - Product Review Create Request

struct ProductReviewCreateRequest: Codable {
    let productId: Int
    let rating: Int
    let comment: String?
}

// MARK: - Review Update Request

struct ReviewUpdateRequest: Codable {
    let rating: Int?
    let comment: String?
}

// MARK: - Paginated Bakery Review Response

struct PaginatedBakeryReviewsResponse: Codable {
    let items: [BakeryReview]
    let total: Int
    let page: Int
    let limit: Int
    let pages: Int
}

// MARK: - Paginated Product Review Response

struct PaginatedProductReviewsResponse: Codable {
    let items: [ProductReview]
    let total: Int
    let page: Int
    let limit: Int
    let pages: Int
}
