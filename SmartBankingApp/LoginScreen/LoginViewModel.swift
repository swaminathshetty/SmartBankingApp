import Foundation
import BankingDomain

@MainActor
final class LoginViewModel: ObservableObject {

    @Published var username = ""
    @Published var password = ""

    @Published private(set) var isLoading = false
    @Published private(set) var isLoginSuccessful = false
    @Published private(set) var errorMessage: String?

    private let loginUseCase: any LoginUseCaseProtocol

    init(loginUseCase: any LoginUseCaseProtocol) {
        self.loginUseCase = loginUseCase
    }

    func login() async {

        errorMessage = nil

        guard !username.trimmingCharacters(
            in: .whitespacesAndNewlines
        ).isEmpty else {
            errorMessage = "Please enter username."
            return
        }

        guard !password.isEmpty else {
            errorMessage = "Please enter password."
            return
        }

        isLoading = true
        defer { isLoading = false }

        do {
            try await loginUseCase.execute(
                username: username,
                password: password
            )

            isLoginSuccessful = true

        } catch {
            errorMessage = "Invalid username or password."
            return
        }
    }
}
