import SwiftUI
// import BankingDomain

struct MainTabView: View {

    @State private var selectedTab: MainTab = .home

    @StateObject private var homeViewModel: HomeViewModel

    let onLogout: () -> Void

    init(
        container: DependencyContainer,
        onLogout: @escaping () -> Void
    ) {

        self.onLogout = onLogout

        _homeViewModel = StateObject(
            wrappedValue: HomeViewModel(
                fetchCustomerUseCase: container.fetchCustomerUseCase
            )
        )
    }

    var body: some View {

        TabView(selection: $selectedTab) {

            HomeView(viewModel: homeViewModel)
                .tabItem {
                    Label("Home", systemImage: "house")
                }
                .tag(MainTab.home)

            PaymentsView()
                .tabItem {
                    Label("Payments", systemImage: "arrow.left.arrow.right")
                }
                .tag(MainTab.payments)

            CardsView()
                .tabItem {
                    Label("Cards", systemImage: "creditcard")
                }
                .tag(MainTab.cards)

            ProfileView(
                viewModel: homeViewModel,
                onLogout: onLogout
            )
            .tabItem {
                Label("Profile", systemImage: "person")
            }
            .tag(MainTab.profile)
        }
        .tint(.blue)
    }
}

enum MainTab: String, Hashable {
    case home
    case payments
    case cards
    case profile
}
