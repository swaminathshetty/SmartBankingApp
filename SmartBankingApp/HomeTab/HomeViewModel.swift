import Foundation
import BankingDomain

@MainActor
final class HomeViewModel: ObservableObject {

    @Published private(set) var customer: Customer?
    @Published private(set) var accounts: [BankAccount] =
        BankAccount.mockAccounts

    @Published private(set) var isLoading = false
    @Published private(set) var errorMessage: String?

    private let fetchCustomerUseCase: any FetchCustomerUseCaseProtocol

    init(fetchCustomerUseCase: any FetchCustomerUseCaseProtocol) {
        self.fetchCustomerUseCase = fetchCustomerUseCase
    }

    func loadCustomerIfNeeded() async {

        // Prevent unnecessary repeat API calls.
        guard customer == nil, !isLoading else {
            return
        }

        await fetchCustomer()
    }

    func retry() async {
        await fetchCustomer()
    }

    private func fetchCustomer() async {

        isLoading = true
        errorMessage = nil

        defer {
            isLoading = false
        }

        do {
            customer = try await fetchCustomerUseCase.execute()
        } catch {
            errorMessage = "Unable to load customer information. Please try again."
        }
    }
}
