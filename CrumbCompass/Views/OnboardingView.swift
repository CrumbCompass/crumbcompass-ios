import SwiftUI

struct OnboardingView: View {
    @State private var showLogin = false

    var body: some View {
        NavigationView {
            VStack(spacing: 30) {
                Spacer()

                // App Logo/Icon
                Image(systemName: "birthday.cake")
                    .resizable()
                    .scaledToFit()
                    .frame(width: 120, height: 120)
                    .foregroundColor(.orange)

                // App Title
                VStack(spacing: 10) {
                    Text("CrumbCompass")
                        .font(.largeTitle)
                        .fontWeight(.bold)

                    Text("Discover the best bakeries")
                        .font(.title3)
                        .foregroundColor(.secondary)
                }

                Spacer()

                // Action Buttons
                VStack(spacing: 15) {
                    NavigationLink(destination: LoginView()) {
                        Text("Sign In")
                            .font(.headline)
                            .foregroundColor(.white)
                            .frame(maxWidth: .infinity)
                            .padding()
                            .background(Color.orange)
                            .cornerRadius(10)
                    }

                    NavigationLink(destination: RegisterView()) {
                        Text("Create Account")
                            .font(.headline)
                            .foregroundColor(.orange)
                            .frame(maxWidth: .infinity)
                            .padding()
                            .background(Color.orange.opacity(0.1))
                            .cornerRadius(10)
                    }

                    Button("Browse as Guest") {
                        // TODO: Implement guest browsing
                    }
                    .font(.subheadline)
                    .foregroundColor(.secondary)
                    .padding(.top, 10)
                }
                .padding(.horizontal, 30)
                .padding(.bottom, 40)
            }
        }
    }
}

struct OnboardingView_Previews: PreviewProvider {
    static var previews: some View {
        OnboardingView()
    }
}
