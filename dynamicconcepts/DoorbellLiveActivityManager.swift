import ActivityKit
import Combine
import Foundation

@MainActor
final class DoorbellLiveActivityManager: ObservableObject {
    @Published private(set) var hasActiveActivity = false
    @Published private(set) var statusMessage: String?

    private var currentActivity: Activity<DoorbellActivityAttributes>?

    init() {
        currentActivity = Activity<DoorbellActivityAttributes>.activities.first
        hasActiveActivity = currentActivity != nil
    }

    func start() async {
        guard ActivityAuthorizationInfo().areActivitiesEnabled else {
            statusMessage = "Live Activities are unavailable on this device."
            hasActiveActivity = false
            return
        }

        await endCurrentActivityIfNeeded(dismissalPolicy: .immediate)

        let attributes = DoorbellActivityAttributes(lockName: "Smart Lock")
        let contentState = DoorbellActivityAttributes.ContentState(
            title: "Visitor at door",
            subtitle: "Doorbell rung at 9:41 AM",
            imageName: "doorbellVisitor"
        )

        do {
            let activity = try Activity.request(
                attributes: attributes,
                content: ActivityContent(state: contentState, staleDate: nil),
                pushType: nil
            )

            currentActivity = activity
            hasActiveActivity = true
            statusMessage = "Live Activity sent to the Dynamic Island."
        } catch {
            hasActiveActivity = false
            statusMessage = "Could not start the Live Activity."
        }
    }

    func reset() async {
        await endCurrentActivityIfNeeded(dismissalPolicy: .immediate)
        statusMessage = nil
    }

    private func endCurrentActivityIfNeeded(dismissalPolicy: ActivityUIDismissalPolicy) async {
        guard let activity = currentActivity ?? Activity<DoorbellActivityAttributes>.activities.first else {
            currentActivity = nil
            hasActiveActivity = false
            return
        }

        let finalState = DoorbellActivityAttributes.ContentState(
            title: "Visitor at door",
            subtitle: "Doorbell rung at 9:41 AM",
            imageName: "doorbellVisitor"
        )

        await activity.end(
            ActivityContent(state: finalState, staleDate: nil),
            dismissalPolicy: dismissalPolicy
        )

        currentActivity = nil
        hasActiveActivity = false
    }
}
