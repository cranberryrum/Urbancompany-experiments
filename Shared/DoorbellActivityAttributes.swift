import ActivityKit
import Foundation

struct DoorbellActivityAttributes: ActivityAttributes {
    public struct ContentState: Codable, Hashable {
        var title: String
        var subtitle: String
        var imageName: String
    }

    var lockName: String
}
