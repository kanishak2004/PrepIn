//
//  RoleSelectionView.swift
//  InterviewPractice InterviewPractice InterviewPractice
//
//  Created by Kanishk thakur on 31/01/26.
//

import SwiftUI

struct RoleSelectionView: View {

    let selectedRole: Role

    var body: some View {
        VStack(spacing: 20) {

            Text(selectedRole.title)
                .font(.largeTitle)
                .fontWeight(.bold)
                .multilineTextAlignment(.center)

            Text(selectedRole.description)
                .font(.subheadline)
                .foregroundColor(.secondary)
                .multilineTextAlignment(.center)

            Spacer()

            NavigationLink {
                InterviewView(role: selectedRole)
            } label: {
                Text("Start Interview")
                    .font(.headline)
                    .frame(maxWidth: .infinity)
                    .padding()
                    .background(Color.green)
                    .foregroundColor(.white)
                    .cornerRadius(12)
            }
        }
        .padding()
        .navigationTitle("Role")
        .navigationBarTitleDisplayMode(.inline)
    }
}

#Preview {
    NavigationStack {
        RoleSelectionView(
            selectedRole: Role(
                title: "Frontend Developer",
                description: "UI, UX and client-side logic"
            )
        )
    }
}
