//
//  ReflectionCard.swift
//  InterviewPractice InterviewPractice InterviewPractice
//
//  Created by Kanishk thakur on 31/01/26.
//

import SwiftUI

struct ReflectionCard: View {

    let question: Question
    let userAnswer: String

    @State private var isExpanded = false

    var body: some View {
        VStack(alignment: .leading, spacing: 12) {

            Text(question.text)
                .font(.headline)

            Button {
                isExpanded.toggle()
            } label: {
                Text(isExpanded ? "Hide Answers" : "View Answers")
                    .font(.subheadline)
                    .foregroundColor(.green)
            }

            if isExpanded {
                VStack(alignment: .leading, spacing: 8) {

                    Text("Your Answer")
                        .font(.subheadline)
                        .fontWeight(.semibold)

                    Text(userAnswer)
                        .foregroundColor(.secondary)

                    Divider()

                    Text("Ideal Answer")
                        .font(.subheadline)
                        .fontWeight(.semibold)

                    Text(question.idealAnswer)
                        .foregroundColor(.secondary)
                }
                .padding(.top, 8)
            }
        }
        .padding()
        .background(Color(.systemBackground))
        .cornerRadius(12)
        .shadow(radius: 2)
    }
}
