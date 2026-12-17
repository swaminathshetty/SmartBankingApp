import Foundation
import BankingDomain
import BankingData

@MainActor
final class DependencyContainer {

    let loginUseCase: LoginUseCase
    let fetchCustomerUseCase: FetchCustomerUseCase

    init(apiClient: APIClient = APIClient()) {

        let customerRepository = CustomerRepositoryImpl(
            apiClient: apiClient
        )

        let authenticationRepository =
            MockAuthenticationRepository()

        self.loginUseCase = LoginUseCase(
            repository: authenticationRepository
        )

        self.fetchCustomerUseCase = FetchCustomerUseCase(
            repository: customerRepository
        )
    }
}
