
import XCTest
@testable import SmartBankingApp
import BankingDomain

@MainActor
final class HomeViewModelTests: XCTestCase {

    private var mockUseCase: MockFetchCustomerUseCase!
    private var sut: HomeViewModel!

    override func setUp() {
        super.setUp()

        mockUseCase = MockFetchCustomerUseCase()
        sut = HomeViewModel(
            fetchCustomerUseCase: mockUseCase
        )
    }

    override func tearDown() {
        sut = nil
        mockUseCase = nil
        super.tearDown()
    }

    // MARK: - Success Scenario

    func testLoadCustomer_WhenAPISucceeds_ShouldUpdateCustomer() async {

        // Arrange
        let expectedCustomer = Customer.mock

        mockUseCase.result = .success(expectedCustomer)

        // Act
        await sut.loadCustomerIfNeeded()

        // Assert
        XCTAssertEqual(sut.customer, expectedCustomer)
        XCTAssertNil(sut.errorMessage)
        XCTAssertFalse(sut.isLoading)
        XCTAssertEqual(mockUseCase.executeCallCount, 1)
    }

    // MARK: - Failure Scenario

    func testLoadCustomer_WhenAPIFails_ShouldUpdateErrorMessage() async {

        // Arrange
        mockUseCase.result = .failure(MockError.apiFailure)

        // Act
        await sut.loadCustomerIfNeeded()

        // Assert
        XCTAssertNil(sut.customer)

        XCTAssertEqual(
            sut.errorMessage,
            "Unable to load customer information. Please try again."
        )

        XCTAssertFalse(sut.isLoading)
        XCTAssertEqual(mockUseCase.executeCallCount, 1)
    }

    // MARK: - Loading State

    func testLoadCustomer_WhenAPIIsRunning_ShouldSetLoadingTrue() async {

        // Arrange
        mockUseCase.shouldWait = true
        mockUseCase.result = .success(Customer.mock)

        // Act
        let task = Task {
            await sut.loadCustomerIfNeeded()
        }

        // Wait until the mock API starts.
        while !mockUseCase.didStartExecuting {
            await Task.yield()
        }

        // Assert
        XCTAssertTrue(sut.isLoading)

        // Complete API execution.
        mockUseCase.resume()

        await task.value

        XCTAssertFalse(sut.isLoading)
    }

    // MARK: - Prevent Duplicate API Calls

    func testLoadCustomerIfNeeded_WhenCustomerAlreadyExists_ShouldNotCallAPIAgain() async {

        // Arrange
        mockUseCase.result = .success(Customer.mock)

        await sut.loadCustomerIfNeeded()

        // Act
        await sut.loadCustomerIfNeeded()

        // Assert
        XCTAssertEqual(mockUseCase.executeCallCount, 1)
    }

    // MARK: - Retry

    func testRetry_WhenPreviousAPICallFails_ShouldFetchCustomerAgain() async {

        // Arrange
        mockUseCase.result = .failure(MockError.apiFailure)

        await sut.loadCustomerIfNeeded()

        XCTAssertNotNil(sut.errorMessage)

        // Configure successful retry.
        mockUseCase.result = .success(Customer.mock)

        // Act
        await sut.retry()

        // Assert
        XCTAssertEqual(sut.customer, Customer.mock)
        XCTAssertNil(sut.errorMessage)
        XCTAssertFalse(sut.isLoading)
        XCTAssertEqual(mockUseCase.executeCallCount, 2)
    }
}


@MainActor
final class MockFetchCustomerUseCase: FetchCustomerUseCaseProtocol {

    var result: Result<Customer, Error> = .failure(
        MockError.apiFailure
    )

    private(set) var executeCallCount = 0

    var shouldWait = false
    private(set) var didStartExecuting = false

    private var continuation: CheckedContinuation<Void, Never>?

    func execute() async throws -> Customer {

        executeCallCount += 1
        didStartExecuting = true

        if shouldWait {
            await withCheckedContinuation { continuation in
                self.continuation = continuation
            }
        }

        return try result.get()
    }

    func resume() {
        continuation?.resume()
        continuation = nil
    }
}

enum MockError: Error {
    case apiFailure
}


extension Customer {

    static var mock: Customer {
        Customer(
            id: 1,
            name: "John Doe",
            username: "johndoe",
            email: "john@example.com",
            phone: "9876543210",
            website: "johndoe.com"
        )
    }
}
