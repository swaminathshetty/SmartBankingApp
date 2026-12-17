
import SwiftUI
import BankingDomain

struct HomeView: View {

    @ObservedObject var viewModel: HomeViewModel

    var body: some View {

        NavigationStack {

            ScrollView {

                VStack(alignment: .leading, spacing: 24) {
                    customerHeader
                    accountSection
                }
                .padding()
            }
            .background(Color(.systemGroupedBackground))
            .navigationTitle("Home")
        }
        .task {
            await viewModel.loadCustomerIfNeeded()
        }
    }

    // MARK: - Customer Header

    private var customerHeader: some View {

        VStack(alignment: .leading, spacing: 8) {

            Text("Welcome back!")

                .font(.title2.bold())

            if viewModel.isLoading {

                ProgressView("Loading customer details...")
                    .padding(.vertical)

            } else if let error = viewModel.errorMessage {

                VStack(alignment: .leading, spacing: 12) {

                    Text(error)
                        .foregroundStyle(.red)

                    Button("Retry") {
                        Task {
                            await viewModel.retry()
                        }
                    }
                }

            } else if let customer = viewModel.customer {

                Text(customer.name)
                    .font(.title3.bold())

                Text("@\(customer.username)")
                    .foregroundStyle(.secondary)

                Text(customer.email)
                    .font(.subheadline)
                    .foregroundStyle(.secondary)
            }
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding()
        .background(.white)
        .clipShape(RoundedRectangle(cornerRadius: 16))
    }

    // MARK: - Accounts

    private var accountSection: some View {

        VStack(alignment: .leading, spacing: 16) {

            Text("My Accounts")
                .font(.title2.bold())

            ForEach(viewModel.accounts) { account in

                accountCard(account)
            }
        }
    }

    private func accountCard(
        _ account: BankAccount
    ) -> some View {

        VStack(alignment: .leading, spacing: 12) {

            HStack {

                Text(account.accountType)
                    .font(.headline)

                Spacer()

                Image(systemName: "creditcard")
                    .foregroundStyle(.blue)
            }

            Text(account.maskedNumber)
                .font(.subheadline)
                .foregroundStyle(.secondary)

            Divider()

            VStack(alignment: .leading, spacing: 4) {

                Text("Available Balance")
                    .font(.caption)
                    .foregroundStyle(.secondary)

                Text(
                    account.balance,
                    format: .currency(code: "GBP")
                )
                .font(.title2.bold())
            }
        }
        .padding()
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(.white)
        .clipShape(RoundedRectangle(cornerRadius: 16))
    }
}
