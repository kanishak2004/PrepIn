//
//  AuthView.swift
//  InterviewPractice InterviewPractice InterviewPractice
//
//  Created by Kanishk thakur on 31/01/26.
//

import SwiftUI

struct AuthView: View {

    @StateObject private var authManager = AuthManager()

    var body: some View {
        if authManager.isLoggedIn {
            HomeView()
                .environmentObject(authManager)
        } else {
            LoginView()
                .environmentObject(authManager)
        }
    }
}
