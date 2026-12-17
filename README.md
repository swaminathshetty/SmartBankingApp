# Smart Banking iOS Application

## Overview

A simplified retail banking iOS application developed using Swift and SwiftUI. The application demonstrates Clean Architecture, MVVM, REST API integration, dependency injection, asynchronous programming, navigation, and unit testing.

## Features

- Native iOS Launch Screen.
- Mock username/password authentication.
- Home screen with customer information.
- Customer information retrieved from JSONPlaceholder REST API.
- Locally mocked Current Account, Savings Account, and Credit Card data.
- Loading and error states.
- Bottom tab navigation:
  - Home
  - Payments
  - Cards
  - Profile
- Logout functionality.
- Unit tests using XCTest.

## Demo Credentials

Username: `testuser`

Password: `Password123`

## API Integration

Endpoint:

`GET https://jsonplaceholder.typicode.com/users`

The first user returned by the API is selected as the mock signed-in customer.

Bank account numbers and balances are locally mocked.

## Architecture

Clean Architecture with MVVM.

### Presentation Layer
SwiftUI Views and ViewModels.

### Domain Layer
Business models, repository protocols, and use cases.

### Data Layer
URLSession API client, DTOs, repository implementations, and mock account data.

### Dependency Injection
Dependencies are provided through AppContainer using initializer injection.

## Technologies

- Swift
- SwiftUI
- URLSession
- async/await
- Combine / ObservableObject
- XCTest
- Swift Package Manager

No third-party dependencies are required.

## Build Instructions

1. Clone the repository.
2. Open `RetailBankingApp.xcodeproj` in Xcode.
3. Select an iOS simulator.
4. Build and run the application.
5. Login using the demo credentials.

## Unit Testing

Run all unit tests using:

`Command + U`

Tests cover login validation, successful login, invalid credentials, customer loading, API failure handling, and mock account data.

## Limitations

- Authentication is mocked and is not connected to a real banking authentication service.
- No passwords or authentication tokens are persisted.
- Customer information comes from JSONPlaceholder.
- Account information and balances are locally mocked.
- Payments and Cards are placeholder screens.
- This application is intended for demonstration and assessment purposes only.
