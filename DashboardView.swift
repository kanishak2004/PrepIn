import SwiftUI

struct DashboardView: View {

    let roles: [Role] = [
        Role(title: "Frontend Developer", description: "UI, UX and client-side logic"),
        Role(title: "Backend Developer", description: "APIs, databases and servers"),
        Role(title: "AI Developer", description: "Artificial intelligence systems"),
        Role(title: "ML Engineer", description: "Machine learning pipelines"),
        Role(title: "Data Analyst", description: "Data insights and reporting"),
        Role(title: "Software Developer", description: "Full application development"),
        Role(title: "Product Manager", description: "Product strategy and execution")
    ]

    var body: some View {
        NavigationStack {
            List(roles) { role in
                NavigationLink {
                    RoleSelectionView(selectedRole: role)
                } label: {
                    VStack(alignment: .leading, spacing: 6) {
                        Text(role.title)
                            .font(.headline)
                        Text(role.description)
                            .font(.subheadline)
                            .foregroundColor(.secondary)
                    }
                    .padding(.vertical, 6)
                }
            }
            .navigationTitle("Dashboard")
        }
    }
}

#Preview {
    DashboardView()
}

