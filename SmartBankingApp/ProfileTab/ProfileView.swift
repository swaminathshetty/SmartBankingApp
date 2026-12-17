import SwiftUI
import BankingDomain

struct ProfileView: View {

    @ObservedObject var viewModel: HomeViewModel

    let onLogout: () -> Void

    var body: some View {

        NavigationStack {

            VStack(spacing: 24) {

                if let customer = viewModel.customer {

                    Image(systemName: "person.circle.fill")
                        .font(.system(size: 80))
                        .foregroundStyle(.blue)

                    Text(customer.name)
                        .font(.title2.bold())

                    profileRow(
                        title: "Username",
                        value: customer.username
                    )

                    profileRow(
                        title: "Email",
                        value: customer.email
                    )

                } else if viewModel.isLoading {

                    ProgressView("Loading profile...")

                } else if let error = viewModel.errorMessage {

                    Text(error)
                        .foregroundStyle(.red)
                }

                Spacer()

                Button(role: .destructive) {
                    onLogout()
                } label: {

                    Text("Logout")
                        .fontWeight(.semibold)
                        .frame(maxWidth: .infinity)
                        .padding()
                        .background(.red.opacity(0.1))
                        .clipShape(RoundedRectangle(cornerRadius: 12))
                }
            }
            .padding()
            .navigationTitle("Profile")
        }
    }

    private func profileRow(
        title: String,
        value: String
    ) -> some View {

        VStack(alignment: .leading, spacing: 6) {

            Text(title)
                .font(.caption)
                .foregroundStyle(.secondary)

            Text(value)
                .font(.body)
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding()
        .background(Color(.secondarySystemBackground))
        .clipShape(RoundedRectangle(cornerRadius: 12))
    }
}
