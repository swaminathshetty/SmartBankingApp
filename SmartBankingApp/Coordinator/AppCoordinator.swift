import Foundation

@MainActor
final class AppCoordinator: ObservableObject {

    @Published var currentRoute: AppRoute = .login

    func login() {
        currentRoute = .main
    }

    func logout() {
        currentRoute = .login
    }
}

enum AppRoute {
    case login
    case main
}
