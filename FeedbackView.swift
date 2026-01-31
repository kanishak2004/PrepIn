//
//  FeedbackView.swift
//  InterviewPractice InterviewPractice InterviewPractice
//
//  Created by Kanishk thakur on 31/01/26.
//

import SwiftUI

struct FeedbackView: View {

    let isPositive: Bool
    let message: String
    let onNext: () -> Void

    var body: some View {
        VStack(spacing: 24) {

            Image(systemName: isPositive ? "hand.thumbsup.fill" : "hand.thumbsdown.fill")
                .font(.system(size: 48))
                .foregroundColor(isPositive ? .green : .red)

            Text(message)
                .font(.title3)
                .fontWeight(.semibold)
                .multilineTextAlignment(.center)

            Button(action: {
                onNext()
            }) {
                Text("Next")
                    .font(.headline)
                    .frame(maxWidth: .infinity)
                    .padding()
                    .background(isPositive ? Color.green : Color.red)
                    .foregroundColor(.white)
                    .cornerRadius(12)
            }
        }
        .padding()
    }
}

#Preview {
    FeedbackView(
        isPositive: true,
        message: "Good answer 👍",
        onNext: {}
    )
}
