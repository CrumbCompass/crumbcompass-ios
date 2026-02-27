import SwiftUI

struct MainTabView: View {
    @State private var selectedTab = 0

    var body: some View {
        TabView(selection: $selectedTab) {
            BakeryListView()
                .tabItem {
                    Label("Explore", systemImage: "map")
                }
                .tag(0)

            ProductListView()
                .tabItem {
                    Label("Products", systemImage: "basket")
                }
                .tag(1)

            FavoritesView()
                .tabItem {
                    Label("Favorites", systemImage: "heart")
                }
                .tag(2)

            ProfileView()
                .tabItem {
                    Label("Profile", systemImage: "person")
                }
                .tag(3)
        }
        .accentColor(.orange)
    }
}

// MARK: - Placeholder Views

struct BakeryListView: View {
    @StateObject private var viewModel = BakeryListViewModel()

    var body: some View {
        NavigationView {
            Text("Bakery List - TODO")
                .navigationTitle("Explore Bakeries")
        }
    }
}

struct ProductListView: View {
    var body: some View {
        NavigationView {
            Text("Product List - TODO")
                .navigationTitle("Products")
        }
    }
}

struct FavoritesView: View {
    var body: some View {
        NavigationView {
            Text("Favorites - TODO")
                .navigationTitle("Favorites")
        }
    }
}

struct ProfileView: View {
    @EnvironmentObject var authViewModel: AuthViewModel

    var body: some View {
        NavigationView {
            VStack(spacing: 20) {
                if let user = authViewModel.currentUser {
                    Text("Welcome, \(user.username)!")
                        .font(.title)

                    Text(user.email)
                        .font(.subheadline)
                        .foregroundColor(.secondary)

                    Button("Sign Out") {
                        Task {
                            await authViewModel.logout()
                        }
                    }
                    .foregroundColor(.red)
                    .padding()
                }

                Spacer()
            }
            .navigationTitle("Profile")
            .padding()
        }
    }
}

struct MainTabView_Previews: PreviewProvider {
    static var previews: some View {
        MainTabView()
            .environmentObject(AuthViewModel())
    }
}
