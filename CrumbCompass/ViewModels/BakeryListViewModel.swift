import Foundation
import SwiftUI

@MainActor
class BakeryListViewModel: ObservableObject {
    @Published var bakeries: [Bakery] = []
    @Published var isLoading: Bool = false
    @Published var errorMessage: String?

    // Pagination
    @Published var currentPage: Int = 1
    @Published var totalPages: Int = 1
    private let pageSize: Int = 20

    // Filtering
    @Published var searchText: String = ""
    @Published var selectedCity: String?
    @Published var selectedZipCode: String?

    func fetchBakeries(refresh: Bool = false) async {
        if refresh {
            currentPage = 1
            bakeries = []
        }

        isLoading = true
        errorMessage = nil

        var endpoint = "/api/v1/bakeries/?page=\(currentPage)&limit=\(pageSize)"

        // Add filters if set
        if !searchText.isEmpty {
            endpoint += "&search=\(searchText)"
        }
        if let city = selectedCity {
            endpoint += "&city=\(city)"
        }
        if let zipCode = selectedZipCode {
            endpoint += "&zip_code=\(zipCode)"
        }

        do {
            let response: PaginatedBakeriesResponse = try await APIClient.shared.request(
                endpoint: endpoint,
                method: .get,
                requiresAuth: false
            )

            if refresh {
                bakeries = response.items
            } else {
                bakeries.append(contentsOf: response.items)
            }

            totalPages = response.pages
        } catch {
            errorMessage = error.localizedDescription
        }

        isLoading = false
    }

    func loadNextPage() async {
        guard currentPage < totalPages, !isLoading else { return }
        currentPage += 1
        await fetchBakeries()
    }

    func fetchTopBakeries() async {
        isLoading = true
        errorMessage = nil

        do {
            bakeries = try await APIClient.shared.request(
                endpoint: "/api/v1/bakeries/top?limit=10",
                method: .get,
                requiresAuth: false
            )
        } catch {
            errorMessage = error.localizedDescription
        }

        isLoading = false
    }
}
