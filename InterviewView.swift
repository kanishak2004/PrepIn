//
//  InterviewView.swift
//  InterviewPractice InterviewPractice InterviewPractice
//
//  Created by Kanishk thakur on 31/01/26.
//


import SwiftUI

struct InterviewView: View {

    // MARK: - Input
    let role: Role

    // MARK: - State
    @State private var questions: [Question] = []
    @State private var currentIndex: Int = 0
    @State private var answerText: String = ""
    @State private var showStageComplete = false

    // MARK: - Body
    var body: some View {
        VStack(alignment: .leading, spacing: 16) {

            // Progress
            Text("Question \(currentIndex + 1) of \(questions.count)")
                .font(.subheadline)
                .foregroundColor(.secondary)

            // Question text
            if !questions.isEmpty {
                Text(questions[currentIndex].text)
                    .font(.title3)
                    .fontWeight(.semibold)
            }

            // Answer field
            TextEditor(text: $answerText)
                .frame(height: 160)
                .padding(8)
                .overlay(
                    RoundedRectangle(cornerRadius: 8)
                        .stroke(Color.gray.opacity(0.3))
                )

            Spacer()

            // Submit / Finish button
            Button(action: submitAnswer) {
                Text(currentIndex < questions.count - 1 ? "Submit Answer" : "Finish")
                    .fontWeight(.semibold)
                    .frame(maxWidth: .infinity)
                    .padding()
                    .background(Color.green)
                    .foregroundColor(.white)
                    .cornerRadius(12)
            }
        }
        .padding()
        .navigationTitle(role.title)
        .navigationBarTitleDisplayMode(.inline)
        .onAppear {
            loadQuestions()
        }
        .alert("Stage Complete 🎉", isPresented: $showStageComplete) {
            Button("OK", role: .cancel) { }
        }
    }

    // MARK: - Functions

    private func loadQuestions() {
        // ✅ FILTER QUESTIONS BY ROLE
        questions = QuestionBank.questions.filter {
            $0.role == role.title
        }
        currentIndex = 0
    }

    private func submitAnswer() {
        guard !answerText.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty else {
            return
        }

        answerText = ""

        if currentIndex < questions.count - 1 {
            currentIndex += 1
        } else {
            showStageComplete = true
        }
    }
}
