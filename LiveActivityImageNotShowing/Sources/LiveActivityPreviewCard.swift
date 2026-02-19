import SwiftUI

struct LiveActivityPreviewCard: View {
    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            Text("Lock Screen Preview")
                .font(.caption)
                .foregroundStyle(.secondary)

            HStack {
                Image(systemName: "box.truck.fill")
                    .resizable()
                    .scaledToFit()
                    .frame(width: 36, height: 36)
                    .foregroundStyle(.blue)

                VStack(alignment: .leading) {
                    Text("Preparing your order")
                        .font(.headline)
                    Text("Arriving in 30 min")
                        .font(.caption)
                        .foregroundStyle(.secondary)
                }

                Spacer()
            }
            .padding()
            .background(.ultraThinMaterial, in: RoundedRectangle(cornerRadius: 16))
        }
    }
}

#Preview {
    LiveActivityPreviewCard()
        .padding()
}