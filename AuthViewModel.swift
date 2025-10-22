

import Foundation
import Combine


@MainActor
final class AuthViewModel: ObservableObject {
    @Published var email = ""
    @Published var password = ""
    @Published var isLoading = false
    @Published var errorMessage: String?
    @Published var isLoggedIn = false

    func login() async {
        errorMessage = nil
        isLoading = true
        let req = AuthRequest(email: email, password: password)

        do {
            let resp: AuthResponse = try await APIService.shared.post(path: "/auth/login", body: req)
            isLoading = false

            if let token = resp.token, !token.isEmpty {
                AuthStorage.save(token: token)
                isLoggedIn = true
            } else {
                // fallback: show message if provided, otherwise generic
                errorMessage = resp.message ?? "Login failed: no token"
            }
        } catch {
            isLoading = false
            // Provide a readable message
            if let apiErr = error as? APIError {
                switch apiErr {
                case .invalidURL: errorMessage = "Invalid URL"
                case .invalidResponse: errorMessage = "Invalid response"
                case .httpError(let code, let data):
                    if let d = data, let s = String(data: d, encoding: .utf8) {
                        errorMessage = "HTTP \(code): \(s)"
                    } else { errorMessage = "HTTP \(code)" }
                case .decodingError(let e): errorMessage = "Decode error: \(e.localizedDescription)"
                case .other(let e): errorMessage = e.localizedDescription
                }
            } else {
                errorMessage = error.localizedDescription
            }
        }
    }

    func checkSavedToken() {
        if let _ = AuthStorage.read() { isLoggedIn = true }
    }

    func logout() {
        AuthStorage.remove()
        isLoggedIn = false
    }
}


