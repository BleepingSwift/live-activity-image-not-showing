import SwiftUI

struct ImageSizeTipView: View {
    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            Label("Image Size Tip", systemImage: "lightbulb.fill")
                .font(.subheadline.bold())
                .foregroundStyle(.orange)

            Text("Live Activities have strict memory limits. If your image shows as a grey box, resize it to be under 4KB and use the widget image asset catalog, not the main app bundle.")
                .font(.caption)
                .foregroundStyle(.secondary)
        }
        .padding()
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(Color.orange.opacity(0.1), in: RoundedRectangle(cornerRadius: 12))
    }
}

#Preview {
    ImageSizeTipView()
        .padding()
}