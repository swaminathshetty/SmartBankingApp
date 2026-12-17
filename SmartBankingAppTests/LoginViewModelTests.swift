import XCTest
@testable import SmartBankingApp
import BankingDomain

@MainActor
final class LoginViewModelTests: XCTestCase {
    
    var sut: LoginViewModel!
    var mockUseCase = MockLoginUseCase(shouldSucceed: true)

    override func setUp() {
        super.setUp()
        sut = LoginViewModel(loginUseCase: mockUseCase)
    }
    
    override func tearDown() {
        super.tearDown()
        sut = nil
    }
    
    // MARK: - Login Success
    func testLoginSuccess() async {
        
        // Arrange
        let mockUseCase = MockLoginUseCase(
            shouldSucceed: true
        )
        
        let viewModel = LoginViewModel(
            loginUseCase: mockUseCase
        )
        
        viewModel.username = "admin"
        viewModel.password = "12345"
        
        // Act
        await viewModel.login()
        
        // Assert
        XCTAssertTrue(viewModel.isLoginSuccessful)
        XCTAssertNil(viewModel.errorMessage)
        XCTAssertFalse(viewModel.isLoading)
    }

    // MARK: - Login Failure
    func testLoginFailure() async {
        
        // Arrange
        let mockUseCase = MockLoginUseCase(
            shouldSucceed: false
        )
        
        let viewModel = LoginViewModel(
            loginUseCase: mockUseCase
        )
        
        viewModel.username = "wrong"
        viewModel.password = "wrong"
        
        // Act
        await viewModel.login()
        
        // Assert
        XCTAssertFalse(viewModel.isLoginSuccessful)
        
        XCTAssertEqual(
            viewModel.errorMessage,
            "Invalid username or password."
        )
        
        XCTAssertFalse(viewModel.isLoading)
    }
}

struct MockLoginUseCase: LoginUseCaseProtocol {

    let shouldSucceed: Bool

    func execute(
        username: String,
        password: String
    ) async throws {

        if shouldSucceed {
            return
        }

        throw AuthenticationError.invalidCredentials
    }
}

public enum AuthenticationError: Error, Sendable {
    case invalidCredentials
}
