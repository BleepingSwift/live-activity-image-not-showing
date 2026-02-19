import SwiftUI
import WidgetKit

struct DeliveryActivityView: View {
    let context: ActivityViewContext<DeliveryAttributes>

    var body: some View {
        HStack {
            Image("delivery-icon")
                .resizable()
                .frame(width: 36, height: 36)
            VStack(alignment: .leading) {
                Text(context.state.status)
                    .font(.headline)
                Text(context.state.estimatedArrival, style: .timer)
                    .font(.caption)
            }
        }
        .padding()
    }
}