import SwiftUI

struct PaymentsView: View {

    var body: some View {

        NavigationStack {

            VStack(spacing: 16) {

                Image(systemName: "arrow.left.arrow.right")
                    .font(.system(size: 50))
                    .foregroundStyle(.blue)

                Text("Payments")
                    .font(.title.bold())

                Text("Payment functionality coming soon.")
                    .foregroundStyle(.secondary)
            }
            .navigationTitle("Payments")
        }
    }
}
