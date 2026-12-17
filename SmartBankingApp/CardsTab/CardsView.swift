import SwiftUI

struct CardsView: View {

    var body: some View {

        NavigationStack {

            VStack(spacing: 16) {

                Image(systemName: "creditcard")
                    .font(.system(size: 50))
                    .foregroundStyle(.blue)

                Text("Cards")
                    .font(.title.bold())

                Text("Card management coming soon.")
                    .foregroundStyle(.secondary)
            }
            .navigationTitle("Cards")
        }
    }
}
