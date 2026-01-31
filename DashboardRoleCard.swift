//
//  DashboardRoleCard.swift
//  InterviewPractice InterviewPractice InterviewPractice
//
//  Created by Kanishk thakur on 31/01/26.
//

import SwiftUI

struct DashboardRoleCard: View {

    let role: Role

    // Simulated status (we’ll make this real in Step 11)
    let status: String = "Not Started"

    var body: some View {
        HStack {
            VStack(alignment: .leading, spacing: 6) {
                Text(role.title)
                    .font(.headline)

                Text(status)
                    .font(.subheadline)
                    .foregroundColor(.secondary)
            }

            Spacer()

            Image(systemName: status == "Completed" ? "checkmark.seal.fill" : "circle")
                .foregroundColor(status == "Completed" ? .green : .gray)
        }
        .padding()
        .background(Color(.systemBackground))
        .cornerRadius(12)
        .shadow(radius: 2)
    }
}
