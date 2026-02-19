import SwiftUI
import ActivityKit

struct ContentView: View {
    @State private var activityRunning = false
    @State private var currentActivity: Activity<DeliveryAttributes>?
    @State private var statusMessage = "Tap the button to start a Live Activity"

    var body: some View {
        NavigationStack {
            VStack(spacing: 24) {
                Text(statusMessage)
                    .font(.subheadline)
                    .foregroundStyle(.secondary)
                    .multilineTextAlignment(.center)
                    .padding(.horizontal)

                if activityRunning {
                    LiveActivityPreviewCard()
                        .padding(.horizontal)
                }

                VStack(spacing: 12) {
                    Button(action: startActivity) {
                        Label("Start Live Activity", systemImage: "play.fill")
                            .frame(maxWidth: .infinity)
                    }
                    .buttonStyle(.borderedProminent)
                    .disabled(activityRunning)

                    Button(action: updateActivity) {
                        Label("Update Status", systemImage: "arrow.clockwise")
                            .frame(maxWidth: .infinity)
                    }
                    .buttonStyle(.bordered)
                    .disabled(!activityRunning)

                    Button(role: .destructive, action: stopActivity) {
                        Label("End Live Activity", systemImage: "stop.fill")
                            .frame(maxWidth: .infinity)
                    }
                    .buttonStyle(.bordered)
                    .disabled(!activityRunning)
                }
                .padding(.horizontal)

                Spacer()

                ImageSizeTipView()
                    .padding(.horizontal)
            }
            .padding(.top)
            .navigationTitle("Live Activity Demo")
        }
    }

    private func startActivity() {
        guard ActivityAuthorizationInfo().areActivitiesEnabled else {
            statusMessage = "Live Activities are not enabled on this device."
            return
        }

        let attributes = DeliveryAttributes(orderNumber: "ORD-4829")
        let initialState = DeliveryAttributes.ContentState(
            status: "Preparing your order",
            estimatedArrival: Date.now.addingTimeInterval(30 * 60)
        )

        let content = ActivityContent(state: initialState, staleDate: nil)

        do {
            let activity = try Activity<DeliveryAttributes>.request(
                attributes: attributes,
                content: content
            )
            currentActivity = activity
            activityRunning = true
            statusMessage = "Live Activity started for order \(attributes.orderNumber)"
        } catch {
            statusMessage = "Failed to start: \(error.localizedDescription)"
        }
    }

    private func updateActivity() {
        guard let activity = currentActivity else { return }

        let updatedState = DeliveryAttributes.ContentState(
            status: "Out for delivery",
            estimatedArrival: Date.now.addingTimeInterval(15 * 60)
        )

        let content = ActivityContent(state: updatedState, staleDate: nil)

        Task {
            await activity.update(content)
            statusMessage = "Activity updated to: Out for delivery"
        }
    }

    private func stopActivity() {
        guard let activity = currentActivity else { return }

        let finalState = DeliveryAttributes.ContentState(
            status: "Delivered",
            estimatedArrival: .now
        )

        let content = ActivityContent(state: finalState, staleDate: nil)

        Task {
            await activity.end(content, dismissalPolicy: .immediate)
            currentActivity = nil
            activityRunning = false
            statusMessage = "Live Activity ended."
        }
    }
}

#Preview {
    ContentView()
}