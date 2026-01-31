//
//  Question.swift
//  InterviewPractice InterviewPractice InterviewPractice
//
//  Created by Kanishk thakur on 31/01/26.
//

import Foundation

struct Question: Identifiable {
    let id = UUID()
    let role: String
    let difficulty: Difficulty
    let text: String
    let idealAnswer: String
}
