import SwiftUI

struct HomeView: View {

    @EnvironmentObject var authManager: AuthManager

    var body: some View {
        NavigationStack {
            VStack(spacing: 32) {

                Text("Interview Practice")
                    .font(.largeTitle)
                    .fontWeight(.bold)

                Text("Track your progress and practice interviews")
                    .foregroundColor(.secondary)

                NavigationLink {
                    DashboardView()
                } label: {
                    Text("Go to Dashboard")
                        .fontWeight(.semibold)
                        .frame(maxWidth: .infinity)
                        .padding()
                        .background(Color.green)
                        .foregroundColor(.white)
                        .cornerRadius(12)
                }

                Button {
                    authManager.logout()
                } label: {
                    Text("Logout")
                        .foregroundColor(.red)
                }

                Spacer()
            }
            .padding()
        }
    }
}

