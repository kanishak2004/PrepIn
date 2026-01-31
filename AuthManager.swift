import Foundation
import Combine

class AuthManager: ObservableObject {

    @Published var isLoggedIn: Bool = false
    @Published var errorMessage: String? = nil   // ✅ REQUIRED

    init() {
        self.isLoggedIn = UserDefaults.standard.bool(forKey: "isLoggedIn")
    }

    func login(email: String, password: String) {
        guard !email.isEmpty, !password.isEmpty else {
            errorMessage = "Email and password cannot be empty"
            return
        }

        UserDefaults.standard.set(true, forKey: "isLoggedIn")
        errorMessage = nil
        isLoggedIn = true
    }

    func signup(email: String, password: String) {
        guard !email.isEmpty, !password.isEmpty else {
            errorMessage = "Please fill all fields"
            return
        }

        UserDefaults.standard.set(email, forKey: "userEmail")
        UserDefaults.standard.set(password, forKey: "userPassword")
        login(email: email, password: password)
    }

    func logout() {
        UserDefaults.standard.set(false, forKey: "isLoggedIn")
        isLoggedIn = false
    }
}

