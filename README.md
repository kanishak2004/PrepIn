# PrepIn
InterviewPractice is a SwiftUI iOS app that helps users practice role-based interview questions for tech roles like Frontend, Backend, ML, AI, and Product Management using a structured, interactive interview flow.
🚀 InterviewPractice – iOS Interview Preparation App

InterviewPractice is a SwiftUI-based iOS application designed to help students, freshers, and professionals prepare for technical interviews through role-specific, structured interview practice.

The app simulates a real interview flow by presenting curated questions based on the selected role and guiding the user through progressive stages.

📱 App Overview

InterviewPractice focuses on practical interview readiness rather than theory.
Users choose a role, answer interview-style questions, and move through structured stages that mirror real interview rounds.

🎯 Supported Roles

Frontend Developer

Backend Developer

AI Developer

ML Engineer

Data Analyst

Software Developer

Product Manager

Each role has its own filtered question set, ensuring relevance and focused preparation.

✨ Core Features
🔹 Authentication Flow

Signup & Login screens

Simple local authentication logic (extendable to Firebase/Auth services)

🔹 Dashboard

Displays all available roles

Clean card-based UI

Easy navigation using NavigationStack

🔹 Role-Based Interview Flow

Questions loaded dynamically based on selected role

Large centralized question bank

No mixing of questions between roles

🔹 Interview Experience

One question at a time

Text-based answer input

Submit / Finish logic

Stage completion handling

🔹 Stage Completion Feedback

Visual confirmation when a stage is completed

Encouraging feedback for user motivation

🔹 Scalable Architecture

Clean separation of:

Models

Views

Components

Data

Managers

🧠 How the App Works (User Flow)

User opens the app

Signs up or logs in

Lands on the Dashboard

Selects an interview role

Starts the interview

Answers role-specific questions

Completes stages and receives feedback

Can return and practice other roles

🛠️ Tech Stack

Language: Swift

Framework: SwiftUI

Architecture: MVVM-inspired

Navigation: NavigationStack

Platform: iOS

Tools: Xcode, iOS Simulator

📂 Project Structure
InterviewPractice
│
├── Models
│   ├── Role.swift
│   ├── Question.swift
│   └── Difficulty.swift
│
├── Data
│   └── QuestionBank.swift
│
├── Views
│   ├── HomeView.swift
│   ├── LoginView.swift
│   ├── SignUpView.swift
│   ├── DashboardView.swift
│   ├── RoleSelectionView.swift
│   ├── InterviewView.swift
│   └── ReflectionView.swift
│
├── Components
│   ├── RoleCard.swift
│   ├── DashboardRoleCard.swift
│   ├── FeedbackView.swift
│   └── StageCompleteView.swift
│
├── Managers
│   └── AuthManager.swift
│
├── Assets.xcassets
├── ContentView.swift
└── InterviewPracticeApp.swift

🧪 Testing

Tested on iOS Simulator

Compatible with real iPhone devices

Supports hot reload via SwiftUI previews

🚀 Future Enhancements

AI-based answer evaluation

Difficulty-wise progression (Easy → Medium → Hard)

Timed interview rounds

User performance analytics

Cloud-based authentication

Question randomization

App Store & TestFlight deployment

📦 Files to Upload on GitHub
✅ Upload These

InterviewPractice.xcodeproj

InterviewPractice/ source folder

README.md

.gitignore

❌ Do NOT Upload

DerivedData

xcuserdata

.DS_Store

Simulator files

🧾 Sample .gitignore
DerivedData
xcuserdata
*.xcuserstate
.DS_Store

👨‍💻 Author

Kanishak Thakur
B.Tech IT Student
iOS & Full-Stack Developer

⭐ Final Note

InterviewPractice is built with clean SwiftUI architecture, scalable design, and real-world interview preparation in mind.
It is ideal for showcasing iOS development skills in resumes, portfolios, and internships.
