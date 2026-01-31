//
//  RoleCard.swift
//  InterviewPractice InterviewPractice InterviewPractice
//
//  Created by Kanishk thakur on 31/01/26.
//

import SwiftUI

struct RoleCard: View {

    let role: Role

    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            Text(role.title)
                .font(.headline)

            Text(role.description)
                .font(.subheadline)
                .foregroundColor(.secondary)
        }
        .padding()
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(Color(.systemBackground))
        .cornerRadius(12)
        .shadow(radius: 3)
    }
}

#Preview {
    RoleCard(
        role: Role(
            title: "Frontend Developer",
            description: "UI, UX, and client-side logic"
        )
    )
}
