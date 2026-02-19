import SwiftUI
import WidgetKit

struct DeliveryActivityBundle: WidgetBundle {
    var body: some Widget {
        DeliveryActivityWidget()
    }
}

struct DeliveryActivityWidget: Widget {
    var body: some WidgetConfiguration {
        ActivityConfiguration(for: DeliveryAttributes.self) { context in
            DeliveryActivityView(context: context)
        } dynamicIsland: { context in
            DynamicIsland {
                DynamicIslandExpandedRegion(.leading) {
                    Image(systemName: "box.truck.fill")
                        .font(.title2)
                }
                DynamicIslandExpandedRegion(.center) {
                    VStack(alignment: .leading) {
                        Text(context.state.status)
                            .font(.headline)
                        Text(context.state.estimatedArrival, style: .timer)
                            .font(.caption)
                    }
                }
            } compactLeading: {
                Image(systemName: "box.truck.fill")
            } compactTrailing: {
                Text(context.state.estimatedArrival, style: .timer)
                    .font(.caption)
            } minimal: {
                Image(systemName: "box.truck.fill")
            }
        }
    }
}