import Foundation

// MARK: - Category Model

struct Category: Codable, Identifiable, Hashable {
    let id: Int
    let name: String
    let description: String?
    let createdAt: Date
    let updatedAt: Date?

    // Related entities
    var subcategories: [Subcategory]?
}

// MARK: - Subcategory Model

struct Subcategory: Codable, Identifiable, Hashable {
    let id: Int
    let categoryId: Int
    let name: String
    let description: String?
    let createdAt: Date
    let updatedAt: Date?

    // Related entities
    var category: Category?
}

// MARK: - Category Create Request

struct CategoryCreateRequest: Codable {
    let name: String
    let description: String?
}

// MARK: - Subcategory Create Request

struct SubcategoryCreateRequest: Codable {
    let categoryId: Int
    let name: String
    let description: String?
}

// MARK: - Category Update Request

struct CategoryUpdateRequest: Codable {
    let name: String?
    let description: String?
}
