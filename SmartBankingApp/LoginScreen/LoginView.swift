import SwiftUI

struct LoginView: View {

    @StateObject var viewModel: LoginViewModel

    let onLoginSuccess: () -> Void

    var body: some View {

        NavigationStack {

            VStack(spacing: 24) {

                Spacer()

                Image(systemName: "building.columns.fill")
                    .font(.system(size: 65))
                    .foregroundStyle(.blue)

                Text("SmartBankingApp")
                    .font(.largeTitle.bold())

                Text("Welcome back")
                    .font(.title3)
                    .foregroundStyle(.secondary)

                VStack(spacing: 16) {

                    TextField(
                        "Username",
                        text: $viewModel.username
                    )
                    .textInputAutocapitalization(.never)
                    .autocorrectionDisabled()
                    .textFieldStyle(.roundedBorder)

                    SecureField(
                        "Password",
                        text: $viewModel.password
                    )
                    .textFieldStyle(.roundedBorder)

                    if let error = viewModel.errorMessage {
                        Text(error)
                            .font(.footnote)
                            .foregroundStyle(.red)
                            .frame(maxWidth: .infinity, alignment: .leading)
                    }

                    Button {
                        Task {
                            await viewModel.login()
                            if viewModel.isLoginSuccessful {
                                onLoginSuccess()
                            }
                        }
                    } label: {

                        if viewModel.isLoading {
                            ProgressView()
                                .tint(.white)
                                .frame(maxWidth: .infinity)
                        } else {
                            Text("Login")
                                .fontWeight(.semibold)
                                .frame(maxWidth: .infinity)
                        }
                    }
                    .padding()
                    .background(.blue)
                    .foregroundStyle(.white)
                    .clipShape(RoundedRectangle(cornerRadius: 12))
                    .disabled(viewModel.isLoading)
                }

                Spacer()

                Text("Demo: testuser / Password123")
                    .font(.caption)
                    .foregroundStyle(.secondary)
            }
            .padding(24)
        }
    }
}

//#Preview {
//    LoginView()
//}
