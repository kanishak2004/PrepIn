//
//  StageCompleteView.swift
//  InterviewPractice InterviewPractice InterviewPractice
//
//  Created by Kanishk thakur on 31/01/26.
//


import SwiftUI

struct StageCompleteView: View {

    let stage: Difficulty
    let onContinue: () -> Void

    var body: some View {
        VStack(spacing: 24) {

            Image(systemName: "star.fill")
                .font(.system(size: 50))
                .foregroundColor(.green)

            Text("\(stage.rawValue) Stage Completed 🎉")
                .font(.title2)
                .fontWeight(.bold)
                .multilineTextAlignment(.center)

            Text("Great work! Keep the momentum going.")
                .foregroundColor(.secondary)
                .multilineTextAlignment(.center)

            Button(action: {
                onContinue()
            }) {
                Text("Continue")
                    .font(.headline)
                    .frame(maxWidth: .infinity)
                    .padding()
                    .background(Color.green)
                    .foregroundColor(.white)
                    .cornerRadius(12)
            }
        }
        .padding()
    }
}

#Preview {
    StageCompleteView(stage: .easy) { }
}
