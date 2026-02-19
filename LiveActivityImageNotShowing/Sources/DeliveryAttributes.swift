import ActivityKit
import Foundation

struct DeliveryAttributes: ActivityAttributes {
    var orderNumber: String

    struct ContentState: Codable, Hashable {
        var status: String
        var estimatedArrival: Date
    }
}