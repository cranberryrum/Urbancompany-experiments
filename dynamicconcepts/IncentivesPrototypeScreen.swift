import SwiftUI

struct IncentivesPrototypeScreen: View {
    @Environment(\.dismiss) private var dismiss
    let variation: IncentivesVariation

    init(variation: IncentivesVariation) {
        self.variation = variation
        OpenSauceOneFont.preload()
    }

    var body: some View {
        ZStack(alignment: .bottom) {
            UCIncentiveStyle.background.ignoresSafeArea()

            ScrollView(showsIndicators: false) {
                VStack(spacing: 0) {
                    header

                    VStack(alignment: .leading, spacing: 14) {
                        switch variation {
                        case .earningsFirst:
                            EarningsFirstHome()
                        case .progressTracker:
                            ProgressTrackerHome()
                        case .coach:
                            CoachHome()
                        }

                        IncentiveMetricBreakdown(variation: variation)
                        IncentiveHistorySection()
                        IncentiveRulesPreview()
                    }
                    .padding(.horizontal, 16)
                    .padding(.top, 14)
                    .padding(.bottom, 98)
                }
            }

            UCPartnerBottomNav()
        }
        .toolbar(.hidden, for: .navigationBar)
        .background(UCIncentiveStyle.background)
    }

    private var header: some View {
        VStack(spacing: 0) {
            HStack(spacing: 12) {
                Button {
                    dismiss()
                } label: {
                    Image(systemName: "arrow.left")
                        .font(.system(size: 20, weight: .semibold))
                        .foregroundStyle(UCIncentiveStyle.ink)
                        .frame(width: 42, height: 42)
                }
                .buttonStyle(.plain)

                VStack(alignment: .leading, spacing: 2) {
                    Text("Incentives")
                        .font(.openSauceBold(size: 22))
                        .foregroundStyle(UCIncentiveStyle.ink)

                    Text("May incentive cycle")
                        .font(.openSauceRegular(size: 12))
                        .foregroundStyle(UCIncentiveStyle.muted)
                }

                Spacer()

                Text("UAE")
                    .font(.openSauceSemibold(size: 12))
                    .foregroundStyle(UCIncentiveStyle.ink)
                    .padding(.horizontal, 10)
                    .frame(height: 30)
                    .background(.white, in: RoundedRectangle(cornerRadius: 8, style: .continuous))
                    .overlay {
                        RoundedRectangle(cornerRadius: 8, style: .continuous)
                            .stroke(UCIncentiveStyle.line, lineWidth: 1)
                    }
            }
            .padding(.horizontal, 16)
            .padding(.top, 8)
            .padding(.bottom, 12)

            Rectangle()
                .fill(UCIncentiveStyle.line)
                .frame(height: 1)
        }
        .background(.white)
    }
}

enum IncentivesVariation {
    case earningsFirst
    case progressTracker
    case coach
}

private enum UCIncentiveStyle {
    static let background = Color(red: 246 / 255, green: 246 / 255, blue: 246 / 255)
    static let ink = Color(red: 16 / 255, green: 16 / 255, blue: 16 / 255)
    static let muted = Color(red: 100 / 255, green: 100 / 255, blue: 100 / 255)
    static let softText = Color(red: 130 / 255, green: 130 / 255, blue: 130 / 255)
    static let line = Color(red: 228 / 255, green: 228 / 255, blue: 228 / 255)
    static let green = Color(red: 0 / 255, green: 128 / 255, blue: 85 / 255)
    static let greenSoft = Color(red: 232 / 255, green: 247 / 255, blue: 239 / 255)
    static let warning = Color(red: 174 / 255, green: 120 / 255, blue: 31 / 255)
    static let warningSoft = Color(red: 252 / 255, green: 246 / 255, blue: 229 / 255)
    static let silver = Color(red: 111 / 255, green: 119 / 255, blue: 128 / 255)
    static let silverSoft = Color(red: 241 / 255, green: 243 / 255, blue: 244 / 255)
    static let gold = Color(red: 189 / 255, green: 137 / 255, blue: 35 / 255)
    static let goldSoft = Color(red: 253 / 255, green: 247 / 255, blue: 227 / 255)
    static let bronze = Color(red: 162 / 255, green: 93 / 255, blue: 50 / 255)
    static let diamond = Color(red: 93 / 255, green: 147 / 255, blue: 184 / 255)
}

private struct IncentiveSampleData {
    static let currentTier = "Silver"
    static let projected = "200 AED"
    static let nextTier = "Gold"
    static let nextIncentive = "300 AED"
    static let opportunity = "+100 AED"
    static let rating = "4.87"
    static let paf = "0"
    static let leaveHours = "6"
    static let lastUpdated = "Today, 10:30 AM"
    static let finalDate = "31 May"

    static let metrics: [IncentiveMetric] = [
        IncentiveMetric(
            icon: "star.fill",
            title: "Last 50 rating",
            value: "4.87",
            target: "Need 4.90 for Gold",
            state: .blocking,
            note: "Only rating is holding you back from Gold."
        ),
        IncentiveMetric(
            icon: "person.crop.circle.badge.xmark",
            title: "PAF",
            value: "0",
            target: "Gold allows 1 or less",
            state: .complete,
            note: "PAF means partner-at-fault cancellations."
        ),
        IncentiveMetric(
            icon: "clock.fill",
            title: "Leave hours",
            value: "6h",
            target: "Gold allows 12h or less",
            state: .complete,
            note: "You are within the leave-hours limit."
        )
    ]

    static let history: [IncentiveHistory] = [
        IncentiveHistory(month: "April", tier: "Gold", amount: "300 AED", color: UCIncentiveStyle.gold),
        IncentiveHistory(month: "March", tier: "Silver", amount: "200 AED", color: UCIncentiveStyle.silver),
        IncentiveHistory(month: "February", tier: "Diamond", amount: "500 AED", color: UCIncentiveStyle.diamond)
    ]
}

private struct IncentiveMetric: Identifiable {
    let id = UUID()
    let icon: String
    let title: String
    let value: String
    let target: String
    let state: MetricState
    let note: String
}

private enum MetricState {
    case complete
    case blocking
}

private struct IncentiveHistory: Identifiable {
    let id = UUID()
    let month: String
    let tier: String
    let amount: String
    let color: Color
}

private struct EarningsFirstHome: View {
    var body: some View {
        VStack(spacing: 12) {
            VStack(alignment: .leading, spacing: 14) {
                HStack(alignment: .top) {
                    VStack(alignment: .leading, spacing: 6) {
                        Text("Projected incentive")
                            .font(.openSauceSemibold(size: 13))
                            .foregroundStyle(UCIncentiveStyle.muted)

                        Text(IncentiveSampleData.projected)
                            .font(.openSauceBold(size: 42))
                            .foregroundStyle(UCIncentiveStyle.ink)
                    }

                    Spacer()

                    TierPill(title: IncentiveSampleData.currentTier, color: UCIncentiveStyle.silver, fill: UCIncentiveStyle.silverSoft)
                }

                Divider().background(UCIncentiveStyle.line)

                HStack(alignment: .top, spacing: 12) {
                Image(systemName: "info.circle.fill")
                        .foregroundStyle(UCIncentiveStyle.muted)
                        .font(.system(size: 15, weight: .semibold))

                    Text("Final incentive will be calculated on \(IncentiveSampleData.finalDate). This estimate can change before month-end.")
                        .font(.openSauceRegular(size: 13))
                        .foregroundStyle(UCIncentiveStyle.muted)
                        .fixedSize(horizontal: false, vertical: true)
                }
            }
            .ucCard()

            NextTierOpportunityCard(
                title: "Reach Gold to earn \(IncentiveSampleData.nextIncentive)",
                message: "Improve rating from 4.87 to 4.90. PAF and leave hours are already on track.",
                amount: IncentiveSampleData.opportunity,
                style: .nudge
            )

            UpdatedStrip()
        }
    }
}

private struct ProgressTrackerHome: View {
    var body: some View {
        VStack(spacing: 12) {
            VStack(alignment: .leading, spacing: 16) {
                HStack {
                    VStack(alignment: .leading, spacing: 4) {
                        Text("Current tier")
                            .font(.openSauceRegular(size: 13))
                            .foregroundStyle(UCIncentiveStyle.muted)

                        Text("Silver")
                            .font(.openSauceBold(size: 34))
                            .foregroundStyle(UCIncentiveStyle.ink)
                    }

                    Spacer()

                    VStack(alignment: .trailing, spacing: 4) {
                        Text("Projected")
                            .font(.openSauceRegular(size: 12))
                            .foregroundStyle(UCIncentiveStyle.muted)

                        Text("200 AED")
                            .font(.openSauceBold(size: 22))
                            .foregroundStyle(UCIncentiveStyle.ink)
                    }
                }

                TierLadder()

                Text("1 metric left for Gold")
                    .font(.openSauceBold(size: 18))
                    .foregroundStyle(UCIncentiveStyle.ink)

                ProgressMetricSummary()
            }
            .ucCard()

            NextTierOpportunityCard(
                title: "Gold adds \(IncentiveSampleData.opportunity)",
                message: "Your PAF and leave hours meet Gold rules. Rating needs a small lift.",
                amount: "300 AED",
                style: .compact
            )

            UpdatedStrip()
        }
    }
}

private struct CoachHome: View {
    var body: some View {
        VStack(spacing: 12) {
            VStack(alignment: .leading, spacing: 16) {
                HStack(spacing: 10) {
                    Image(systemName: "star.circle.fill")
                        .font(.system(size: 30, weight: .semibold))
                        .foregroundStyle(UCIncentiveStyle.warning)

                    VStack(alignment: .leading, spacing: 3) {
                        Text("Only rating is holding you back")
                            .font(.openSauceBold(size: 22))
                            .foregroundStyle(UCIncentiveStyle.ink)
                            .fixedSize(horizontal: false, vertical: true)

                        Text("Reach 4.90 to unlock Gold this month.")
                            .font(.openSauceRegular(size: 13))
                            .foregroundStyle(UCIncentiveStyle.muted)
                    }
                }

                HStack(spacing: 10) {
                    CoachAmountTile(label: "Now", value: "200 AED", detail: "Silver projected")
                    CoachAmountTile(label: "Gold", value: "300 AED", detail: "+100 AED possible")
                }

                VStack(alignment: .leading, spacing: 10) {
                    Text("Next best action")
                        .font(.openSauceBold(size: 15))
                        .foregroundStyle(UCIncentiveStyle.ink)

                    ActionRow(number: "1", text: "Keep PAF at 0 and avoid extra leave hours.")
                    ActionRow(number: "2", text: "Focus on a 5-star finish in upcoming jobs.")
                }
            }
            .ucCard()

            UpdatedStrip()
        }
    }
}

private struct IncentiveMetricBreakdown: View {
    let variation: IncentivesVariation
    @State private var expandedMetricID: UUID?

    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            SectionHeader(title: variation == .coach ? "Why this action matters" : "Metric breakdown", subtitle: "For Gold tier this month")

            VStack(spacing: 10) {
                ForEach(IncentiveSampleData.metrics) { metric in
                    Button {
                        withAnimation(.spring(response: 0.26, dampingFraction: 0.9)) {
                            expandedMetricID = expandedMetricID == metric.id ? nil : metric.id
                        }
                    } label: {
                        MetricStatusRow(metric: metric, isExpanded: expandedMetricID == metric.id)
                    }
                    .buttonStyle(.plain)
                }
            }
        }
        .ucCard()
    }
}

private struct MetricStatusRow: View {
    let metric: IncentiveMetric
    let isExpanded: Bool

    var body: some View {
        VStack(alignment: .leading, spacing: 10) {
            HStack(spacing: 12) {
                Image(systemName: metric.icon)
                    .font(.system(size: 15, weight: .semibold))
                    .foregroundStyle(metric.state == .complete ? UCIncentiveStyle.green : UCIncentiveStyle.warning)
                    .frame(width: 32, height: 32)
                    .background(metric.state == .complete ? UCIncentiveStyle.greenSoft : UCIncentiveStyle.warningSoft, in: Circle())

                VStack(alignment: .leading, spacing: 3) {
                    Text(metric.title)
                        .font(.openSauceSemibold(size: 14))
                        .foregroundStyle(UCIncentiveStyle.ink)

                    Text(metric.target)
                        .font(.openSauceRegular(size: 12))
                        .foregroundStyle(UCIncentiveStyle.muted)
                }

                Spacer()

                VStack(alignment: .trailing, spacing: 4) {
                    Text(metric.value)
                        .font(.openSauceBold(size: 18))
                        .foregroundStyle(UCIncentiveStyle.ink)

                    Text(metric.state == .complete ? "On track" : "Needs lift")
                        .font(.openSauceSemibold(size: 11))
                        .foregroundStyle(metric.state == .complete ? UCIncentiveStyle.green : UCIncentiveStyle.warning)
                }
            }

            if isExpanded {
                Text(metric.note)
                    .font(.openSauceRegular(size: 13))
                    .foregroundStyle(UCIncentiveStyle.muted)
                    .padding(.leading, 44)
                    .fixedSize(horizontal: false, vertical: true)
            }
        }
        .padding(12)
        .background(metric.state == .blocking ? UCIncentiveStyle.warningSoft : Color.white, in: RoundedRectangle(cornerRadius: 8, style: .continuous))
        .overlay {
            RoundedRectangle(cornerRadius: 8, style: .continuous)
                .stroke(metric.state == .blocking ? Color(red: 236 / 255, green: 216 / 255, blue: 162 / 255) : UCIncentiveStyle.line, lineWidth: 1)
        }
    }
}

private struct IncentiveHistorySection: View {
    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            SectionHeader(title: "Previous incentives", subtitle: "Final amounts after month-end")

            VStack(spacing: 0) {
                ForEach(Array(IncentiveSampleData.history.enumerated()), id: \.element.id) { index, item in
                    HStack(spacing: 12) {
                        Circle()
                            .fill(item.color.opacity(0.16))
                            .frame(width: 36, height: 36)
                            .overlay {
                                Circle()
                                    .fill(item.color)
                                    .frame(width: 10, height: 10)
                            }

                        VStack(alignment: .leading, spacing: 3) {
                            Text(item.month)
                                .font(.openSauceSemibold(size: 15))
                                .foregroundStyle(UCIncentiveStyle.ink)

                            Text("\(item.tier) tier")
                                .font(.openSauceRegular(size: 12))
                                .foregroundStyle(UCIncentiveStyle.muted)
                        }

                        Spacer()

                        Text(item.amount)
                            .font(.openSauceBold(size: 16))
                            .foregroundStyle(UCIncentiveStyle.ink)
                    }
                    .padding(.vertical, 12)

                    if index < IncentiveSampleData.history.count - 1 {
                        Divider().background(UCIncentiveStyle.line)
                    }
                }
            }
        }
        .ucCard()
    }
}

private struct IncentiveRulesPreview: View {
    var body: some View {
        NavigationLink {
            IncentiveRulesScreen()
        } label: {
            HStack(spacing: 12) {
                Image(systemName: "list.bullet.rectangle")
                    .font(.system(size: 17, weight: .semibold))
                    .foregroundStyle(UCIncentiveStyle.ink)
                    .frame(width: 38, height: 38)
                    .background(UCIncentiveStyle.background, in: RoundedRectangle(cornerRadius: 8, style: .continuous))

                VStack(alignment: .leading, spacing: 3) {
                    Text("How incentives work")
                        .font(.openSauceBold(size: 16))
                        .foregroundStyle(UCIncentiveStyle.ink)

                    Text("View tier rules and monthly calculation")
                        .font(.openSauceRegular(size: 12))
                        .foregroundStyle(UCIncentiveStyle.muted)
                }

                Spacer()

                Image(systemName: "chevron.right")
                    .font(.system(size: 13, weight: .bold))
                    .foregroundStyle(UCIncentiveStyle.softText)
            }
            .ucCard()
        }
        .buttonStyle(.plain)
    }
}

private struct IncentiveRulesScreen: View {
    @Environment(\.dismiss) private var dismiss
    private let tiers: [(String, String, String, Color)] = [
        ("Diamond", "500 AED", "Rating 4.90+, PAF 0, leave 0h", UCIncentiveStyle.diamond),
        ("Gold", "300 AED", "Rating 4.90+, PAF 1 or less, leave 12h or less", UCIncentiveStyle.gold),
        ("Silver", "200 AED", "Rating 4.75+, PAF 1 or less, leave 12h or less", UCIncentiveStyle.silver),
        ("Bronze", "100 AED", "Rating 4.75+, PAF 1 or less, leave 18h or less", UCIncentiveStyle.bronze),
        ("PIP", "0 AED", "Rating below 4.75, PAF 2+, or leave above 18h", UCIncentiveStyle.muted)
    ]

    var body: some View {
        ZStack {
            UCIncentiveStyle.background.ignoresSafeArea()

            ScrollView(showsIndicators: false) {
                VStack(spacing: 0) {
                    HStack(spacing: 12) {
                        Button {
                            dismiss()
                        } label: {
                            Image(systemName: "arrow.left")
                                .font(.system(size: 20, weight: .semibold))
                                .foregroundStyle(UCIncentiveStyle.ink)
                                .frame(width: 42, height: 42)
                        }
                        .buttonStyle(.plain)

                        Text("How incentives work")
                            .font(.openSauceBold(size: 21))
                            .foregroundStyle(UCIncentiveStyle.ink)

                        Spacer()
                    }
                    .padding(.horizontal, 16)
                    .padding(.top, 8)
                    .padding(.bottom, 12)
                    .background(.white)

                    VStack(alignment: .leading, spacing: 14) {
                        VStack(alignment: .leading, spacing: 8) {
                            Text("Monthly cycle")
                                .font(.openSauceBold(size: 20))
                                .foregroundStyle(UCIncentiveStyle.ink)

                            Text("Your current month amount is projected. The final incentive is calculated after month-end using rating, PAF and leave hours.")
                                .font(.openSauceRegular(size: 14))
                                .foregroundStyle(UCIncentiveStyle.muted)
                                .lineSpacing(3)
                        }
                        .ucCard()

                        VStack(alignment: .leading, spacing: 12) {
                            SectionHeader(title: "Tier rules", subtitle: "Higher tier pays the higher monthly incentive")

                            ForEach(tiers, id: \.0) { tier in
                                RuleTierRow(name: tier.0, amount: tier.1, rule: tier.2, color: tier.3)
                            }
                        }
                        .ucCard()

                        VStack(alignment: .leading, spacing: 12) {
                            Text("PAF explained")
                                .font(.openSauceBold(size: 18))
                                .foregroundStyle(UCIncentiveStyle.ink)

                            Text("PAF means partner-at-fault cancellations. Fewer PAFs help you qualify for higher tiers.")
                                .font(.openSauceRegular(size: 14))
                                .foregroundStyle(UCIncentiveStyle.muted)
                                .lineSpacing(3)
                        }
                        .ucCard()
                    }
                    .padding(16)
                    .padding(.bottom, 28)
                }
            }
        }
        .toolbar(.hidden, for: .navigationBar)
    }
}

private struct RuleTierRow: View {
    let name: String
    let amount: String
    let rule: String
    let color: Color

    var body: some View {
        HStack(alignment: .top, spacing: 12) {
            RoundedRectangle(cornerRadius: 4, style: .continuous)
                .fill(color.opacity(0.2))
                .frame(width: 36, height: 36)
                .overlay {
                    Circle()
                        .fill(color)
                        .frame(width: 9, height: 9)
                }

            VStack(alignment: .leading, spacing: 4) {
                HStack {
                    Text(name)
                        .font(.openSauceBold(size: 15))
                        .foregroundStyle(UCIncentiveStyle.ink)

                    Spacer()

                    Text(amount)
                        .font(.openSauceBold(size: 14))
                        .foregroundStyle(UCIncentiveStyle.ink)
                }

                Text(rule)
                    .font(.openSauceRegular(size: 12))
                    .foregroundStyle(UCIncentiveStyle.muted)
                    .fixedSize(horizontal: false, vertical: true)
            }
        }
        .padding(12)
        .background(Color.white, in: RoundedRectangle(cornerRadius: 8, style: .continuous))
        .overlay {
            RoundedRectangle(cornerRadius: 8, style: .continuous)
                .stroke(UCIncentiveStyle.line, lineWidth: 1)
        }
    }
}

private struct NextTierOpportunityCard: View {
    enum Style {
        case nudge
        case compact
    }

    let title: String
    let message: String
    let amount: String
    let style: Style

    var body: some View {
        HStack(alignment: .top, spacing: 12) {
            Image(systemName: style == .nudge ? "arrow.up.right.circle.fill" : "crown.fill")
                .font(.system(size: 24, weight: .semibold))
                .foregroundStyle(UCIncentiveStyle.gold)

            VStack(alignment: .leading, spacing: 5) {
                Text(title)
                    .font(.openSauceBold(size: 17))
                    .foregroundStyle(UCIncentiveStyle.ink)
                    .fixedSize(horizontal: false, vertical: true)

                Text(message)
                    .font(.openSauceRegular(size: 13))
                    .foregroundStyle(UCIncentiveStyle.muted)
                    .lineSpacing(2)
                    .fixedSize(horizontal: false, vertical: true)
            }

            Spacer(minLength: 8)

            Text(amount)
                .font(.openSauceBold(size: 15))
                .foregroundStyle(UCIncentiveStyle.gold)
                .padding(.horizontal, 10)
                .frame(height: 32)
                .background(UCIncentiveStyle.goldSoft, in: RoundedRectangle(cornerRadius: 8, style: .continuous))
        }
        .ucCard()
    }
}

private struct TierLadder: View {
    private let steps = [
        ("PIP", UCIncentiveStyle.muted),
        ("Bronze", UCIncentiveStyle.bronze),
        ("Silver", UCIncentiveStyle.silver),
        ("Gold", UCIncentiveStyle.gold),
        ("Diamond", UCIncentiveStyle.diamond)
    ]

    var body: some View {
        VStack(alignment: .leading, spacing: 10) {
            ZStack(alignment: .leading) {
                Capsule()
                    .fill(UCIncentiveStyle.line)
                    .frame(height: 5)

                Capsule()
                    .fill(UCIncentiveStyle.silver)
                    .frame(width: 156, height: 5)
            }
            .padding(.horizontal, 17)

            HStack {
                ForEach(Array(steps.enumerated()), id: \.offset) { index, step in
                    VStack(spacing: 6) {
                        Circle()
                            .fill(index <= 2 ? step.1 : Color.white)
                            .frame(width: index == 2 ? 16 : 12, height: index == 2 ? 16 : 12)
                            .overlay {
                                Circle()
                                    .stroke(step.1.opacity(index <= 2 ? 0 : 0.55), lineWidth: 1)
                            }

                        Text(step.0)
                            .font(.openSauceSemibold(size: 10))
                            .foregroundStyle(index == 2 ? UCIncentiveStyle.ink : UCIncentiveStyle.muted)
                            .lineLimit(1)
                            .minimumScaleFactor(0.8)
                    }
                    .frame(maxWidth: .infinity)
                }
            }
        }
    }
}

private struct ProgressMetricSummary: View {
    var body: some View {
        HStack(spacing: 8) {
            MiniMetricPill(title: "Rating", value: "4.87", state: .blocking)
            MiniMetricPill(title: "PAF", value: "0", state: .complete)
            MiniMetricPill(title: "Leave", value: "6h", state: .complete)
        }
    }
}

private struct MiniMetricPill: View {
    let title: String
    let value: String
    let state: MetricState

    var body: some View {
        VStack(alignment: .leading, spacing: 5) {
            Text(title)
                .font(.openSauceRegular(size: 11))
                .foregroundStyle(UCIncentiveStyle.muted)

            HStack(spacing: 5) {
                Image(systemName: state == .complete ? "checkmark.circle.fill" : "exclamationmark.circle.fill")
                    .font(.system(size: 12, weight: .semibold))
                    .foregroundStyle(state == .complete ? UCIncentiveStyle.green : UCIncentiveStyle.warning)

                Text(value)
                    .font(.openSauceBold(size: 14))
                    .foregroundStyle(UCIncentiveStyle.ink)
            }
        }
        .padding(10)
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(state == .complete ? UCIncentiveStyle.greenSoft : UCIncentiveStyle.warningSoft, in: RoundedRectangle(cornerRadius: 8, style: .continuous))
    }
}

private struct CoachAmountTile: View {
    let label: String
    let value: String
    let detail: String

    var body: some View {
        VStack(alignment: .leading, spacing: 5) {
            Text(label)
                .font(.openSauceSemibold(size: 12))
                .foregroundStyle(UCIncentiveStyle.muted)

            Text(value)
                .font(.openSauceBold(size: 21))
                .foregroundStyle(UCIncentiveStyle.ink)

            Text(detail)
                .font(.openSauceRegular(size: 11))
                .foregroundStyle(UCIncentiveStyle.muted)
        }
        .padding(12)
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(UCIncentiveStyle.background, in: RoundedRectangle(cornerRadius: 8, style: .continuous))
        .overlay {
            RoundedRectangle(cornerRadius: 8, style: .continuous)
                .stroke(UCIncentiveStyle.line, lineWidth: 1)
        }
    }
}

private struct ActionRow: View {
    let number: String
    let text: String

    var body: some View {
        HStack(alignment: .top, spacing: 10) {
            Text(number)
                .font(.openSauceBold(size: 12))
                .foregroundStyle(.white)
                .frame(width: 22, height: 22)
                .background(UCIncentiveStyle.ink, in: Circle())

            Text(text)
                .font(.openSauceRegular(size: 13))
                .foregroundStyle(UCIncentiveStyle.muted)
                .fixedSize(horizontal: false, vertical: true)
        }
    }
}

private struct UpdatedStrip: View {
    var body: some View {
        HStack(spacing: 8) {
            Image(systemName: "arrow.clockwise")
                .font(.system(size: 12, weight: .semibold))
                .foregroundStyle(UCIncentiveStyle.muted)

            Text("Last updated \(IncentiveSampleData.lastUpdated)")
                .font(.openSauceRegular(size: 12))
                .foregroundStyle(UCIncentiveStyle.muted)

            Spacer()
        }
        .padding(.horizontal, 12)
        .frame(height: 38)
        .background(Color.white, in: RoundedRectangle(cornerRadius: 8, style: .continuous))
        .overlay {
            RoundedRectangle(cornerRadius: 8, style: .continuous)
                .stroke(UCIncentiveStyle.line, lineWidth: 1)
        }
    }
}

private struct SectionHeader: View {
    let title: String
    let subtitle: String

    var body: some View {
        VStack(alignment: .leading, spacing: 3) {
            Text(title)
                .font(.openSauceBold(size: 20))
                .foregroundStyle(UCIncentiveStyle.ink)

            Text(subtitle)
                .font(.openSauceRegular(size: 12))
                .foregroundStyle(UCIncentiveStyle.muted)
        }
    }
}

private struct TierPill: View {
    let title: String
    let color: Color
    let fill: Color

    var body: some View {
        Text(title)
            .font(.openSauceBold(size: 13))
            .foregroundStyle(color)
            .padding(.horizontal, 11)
            .frame(height: 32)
            .background(fill, in: RoundedRectangle(cornerRadius: 8, style: .continuous))
            .overlay {
                RoundedRectangle(cornerRadius: 8, style: .continuous)
                    .stroke(color.opacity(0.24), lineWidth: 1)
            }
    }
}

private struct UCPartnerBottomNav: View {
    private let items = [
        ("Home", "house"),
        ("Targets", "scope"),
        ("Incentives", "banknote"),
        ("Profile", "person")
    ]

    var body: some View {
        HStack(spacing: 0) {
            ForEach(items, id: \.0) { item in
                VStack(spacing: 5) {
                    Image(systemName: item.1)
                        .font(.system(size: 18, weight: .semibold))

                    Text(item.0)
                        .font(.openSauceSemibold(size: 10))
                }
                .foregroundStyle(item.0 == "Incentives" ? UCIncentiveStyle.ink : UCIncentiveStyle.softText)
                .frame(maxWidth: .infinity)
            }
        }
        .padding(.top, 10)
        .padding(.bottom, 22)
        .background(.white)
        .overlay(alignment: .top) {
            Rectangle()
                .fill(UCIncentiveStyle.line)
                .frame(height: 1)
        }
    }
}

private extension View {
    func ucCard() -> some View {
        self
            .padding(14)
            .background(.white, in: RoundedRectangle(cornerRadius: 10, style: .continuous))
            .overlay {
                RoundedRectangle(cornerRadius: 10, style: .continuous)
                    .stroke(UCIncentiveStyle.line, lineWidth: 1)
            }
    }
}

#Preview("Earnings first") {
    NavigationStack {
        IncentivesPrototypeScreen(variation: .earningsFirst)
    }
}

#Preview("Progress tracker") {
    NavigationStack {
        IncentivesPrototypeScreen(variation: .progressTracker)
    }
}

#Preview("Coach") {
    NavigationStack {
        IncentivesPrototypeScreen(variation: .coach)
    }
}
