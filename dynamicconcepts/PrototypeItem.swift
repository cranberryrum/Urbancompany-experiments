import Foundation

struct PrototypeItem: Identifiable, Hashable {
    let id: String
    let title: String
    let kind: PrototypeKind
}

enum PrototypeKind: Hashable {
    case incentivesEarningsFirst
    case incentivesProgressTracker
    case incentivesCoach
    case smartLockDoorbellDynamicIsland
    case twoWayTalk
    case tabSwitchInteraction
    case customerInsights
    case dermaFacialLaunch
    case facialFilterInteraction
    case differentIterations
}

extension PrototypeItem {
    static let all: [PrototypeItem] = [
        PrototypeItem(
            id: "incentives-variant-1",
            title: "Incentives variant 1",
            kind: .incentivesEarningsFirst
        ),
        PrototypeItem(
            id: "incentives-variant-2",
            title: "Incentives variant 2",
            kind: .incentivesProgressTracker
        ),
        PrototypeItem(
            id: "incentives-variant-3",
            title: "Incentives variant 3",
            kind: .incentivesCoach
        ),
        PrototypeItem(
            id: "smart-lock-doorbell-dynamic-island",
            title: "Smart Lock \u{2014} Doorbell Dynamic Island",
            kind: .smartLockDoorbellDynamicIsland
        ),
        PrototypeItem(
            id: "two-way-talk",
            title: "two way talk",
            kind: .twoWayTalk
        ),
        PrototypeItem(
            id: "tab-switch-interaction",
            title: "tab switch interaction",
            kind: .tabSwitchInteraction
        ),
        PrototypeItem(
            id: "customer-insights",
            title: "Customer insights",
            kind: .customerInsights
        ),
        PrototypeItem(
            id: "derma-facial-launch",
            title: "Derma facial launch",
            kind: .dermaFacialLaunch
        ),
        PrototypeItem(
            id: "facial-filter-interaction",
            title: "Facial filter interaction",
            kind: .facialFilterInteraction
        ),
        PrototypeItem(
            id: "different-iterations",
            title: "different iterations",
            kind: .differentIterations
        )
    ]
}
