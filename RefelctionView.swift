//
//  Refelction.swift
//  InterviewPractice InterviewPractice InterviewPractice
//
//  Created by Kanishk thakur on 31/01/26.
//

import SwiftUI

struct ReflectionView: View {

    let questions: [Question]
    let userAnswers: [Int: String]

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 20) {

                Text("Interview Reflection")
                    .font(.largeTitle)
                    .fontWeight(.bold)

                ForEach(Array(questions.enumerated()), id: \.offset) { index, question in
                    VStack(alignment: .leading, spacing: 8) {

                        Text("Q\(index + 1): \(question.text)")
                            .font(.headline)

                        Text("Your Answer:")
                            .font(.subheadline)
                            .foregroundColor(.secondary)

                        Text(userAnswers[index] ?? "No answer provided")
                            .padding()
                            .frame(maxWidth: .infinity, alignment: .leading)
                            .background(Color.gray.opacity(0.1))
                            .cornerRadius(8)

                        Text("Ideal Answer:")
                            .font(.subheadline)
                            .foregroundColor(.secondary)

                        Text(question.idealAnswer)
                            .padding()
                            .frame(maxWidth: .infinity, alignment: .leading)
                            .background(Color.green.opacity(0.1))
                            .cornerRadius(8)
                    }
                    .padding(.vertical, 8)
                }
            }
            .padding()
        }
        .navigationTitle("Reflection")
        .navigationBarTitleDisplayMode(.inline)
    }
}

#Preview {
    NavigationStack {
        ReflectionView(
            questions: QuestionBank.questions,
            userAnswers: [
                0: "HTML structures a webpage.",
                1: "Flexbox is one dimensional."
            ]
        )
    }
}
