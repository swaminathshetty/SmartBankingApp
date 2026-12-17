import SwiftUI

@main
struct SmartBankingApp: App {

    @StateObject private var coordinator = AppCoordinator()

    private let container = DependencyContainer()

    var body: some Scene {
        WindowGroup {
            RootView(
                coordinator: coordinator,
                container: container
            )
        }
    }
}

struct RootView: View {

    @ObservedObject var coordinator: AppCoordinator

    let container: DependencyContainer

    var body: some View {

        Group {
            switch coordinator.currentRoute {
                
            case .login:
                LoginView(
                    viewModel: LoginViewModel(
                        loginUseCase: container.loginUseCase
                    ),
                    onLoginSuccess: {
                        coordinator.login()
                    }
                )
                
            case .main:
                
                MainTabView(
                    container: container,
                    onLogout: {
                        coordinator.logout()
                    }
                )
            }
        }
    }
}
