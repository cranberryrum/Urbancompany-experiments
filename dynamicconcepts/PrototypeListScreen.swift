import SwiftUI

struct PrototypeListScreen: View {
    private let prototypes = PrototypeItem.all

    var body: some View {
        NavigationStack {
            List(prototypes) { prototype in
                NavigationLink(value: prototype) {
                    PrototypeRow(prototype: prototype)
                }
            }
            .navigationTitle("Prototypes")
            .navigationBarTitleDisplayMode(.large)
            .navigationDestination(for: PrototypeItem.self) { prototype in
                switch prototype.kind {
                case .incentivesEarningsFirst:
                    IncentivesPrototypeScreen(variation: .earningsFirst)
                case .incentivesProgressTracker:
                    IncentivesPrototypeScreen(variation: .progressTracker)
                case .incentivesCoach:
                    IncentivesPrototypeScreen(variation: .coach)
                case .smartLockDoorbellDynamicIsland:
                    SmartLockDoorbellPrototypeScreen()
                case .twoWayTalk:
                    TwoWayTalkPrototypeScreen()
                case .tabSwitchInteraction:
                    TabSwitchInteractionPrototypeScreen()
                case .customerInsights:
                    CustomerInsightsPrototypeScreen()
                case .dermaFacialLaunch:
                    DermaFacialLaunchScreen()
                case .facialFilterInteraction:
                    FacialFilterInteractionScreen()
                case .differentIterations:
                    DifferentIterationsScreen()
                }
            }
        }
    }
}

private struct PrototypeRow: View {
    let prototype: PrototypeItem

    var body: some View {
        VStack(alignment: .leading, spacing: 4) {
            Text(prototype.title)
                .font(.body.weight(.medium))
                .foregroundStyle(.primary)
        }
        .padding(.vertical, 6)
    }
}

#Preview {
    PrototypeListScreen()
}
