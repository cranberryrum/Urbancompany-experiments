import SwiftUI

struct DifferentIterationsScreen: View {
    @Environment(\.dismiss) private var dismiss
    @State private var selectedIteration: TierIteration = .splitComparison
    @State private var selectedTier: ServiceTier = .luxe
    @State private var sliderValue = 1.0
    @State private var revealedTooltip: ServiceTier?
    @State private var stepChoice: ServiceTier?

    private let backgroundColor = Color(red: 247 / 255, green: 247 / 255, blue: 242 / 255)
    private let inkColor = Color(red: 25 / 255, green: 30 / 255, blue: 35 / 255)
    private let mutedColor = Color(red: 94 / 255, green: 99 / 255, blue: 103 / 255)
    private let lineColor = Color(red: 224 / 255, green: 220 / 255, blue: 211 / 255)

    init() {
        OpenSauceOneFont.preload()
    }

    var body: some View {
        ZStack {
            backgroundColor
                .ignoresSafeArea()

            VStack(spacing: 0) {
                header

                ScrollView(showsIndicators: false) {
                    VStack(alignment: .leading, spacing: 16) {
                        titleBlock

                        switch selectedIteration {
                        case .splitComparison:
                            splitComparison
                        case .verticalTabs:
                            verticalTabs
                        case .interactiveSlider:
                            interactiveSlider
                        case .gridRatings:
                            gridRatings
                        case .stepBreakdown:
                            stepBreakdown
                        }
                    }
                    .padding(.horizontal, 16)
                    .padding(.top, 18)
                    .padding(.bottom, 34)
                }
            }
        }
        .toolbar(.hidden, for: .navigationBar)
        .background(backgroundColor)
    }

    private var header: some View {
        VStack(spacing: 12) {
            HStack(spacing: 12) {
                Button {
                    dismiss()
                } label: {
                    Image(systemName: "arrow.left")
                        .font(.system(size: 19, weight: .semibold))
                        .foregroundStyle(inkColor)
                        .frame(width: 42, height: 42)
                }
                .buttonStyle(.plain)

                VStack(alignment: .leading, spacing: 2) {
                    Text("different iterations")
                        .font(.openSauceBold(size: 21))
                        .foregroundStyle(inkColor)

                    Text("Prime vs Luxe tier selection")
                        .font(.openSauceRegular(size: 12))
                        .foregroundStyle(mutedColor)
                }

                Spacer()
            }

            ScrollView(.horizontal, showsIndicators: false) {
                HStack(spacing: 8) {
                    ForEach(TierIteration.allCases) { iteration in
                        Button {
                            withAnimation(.spring(response: 0.32, dampingFraction: 0.86)) {
                                selectedIteration = iteration
                            }
                        } label: {
                            Text(iteration.shortTitle)
                                .font(.openSauceSemibold(size: 12))
                                .foregroundStyle(selectedIteration == iteration ? .white : inkColor)
                                .frame(height: 34)
                                .padding(.horizontal, 12)
                                .background(
                                    selectedIteration == iteration ? inkColor : Color.white,
                                    in: RoundedRectangle(cornerRadius: 8, style: .continuous)
                                )
                                .overlay {
                                    RoundedRectangle(cornerRadius: 8, style: .continuous)
                                        .stroke(selectedIteration == iteration ? inkColor : lineColor, lineWidth: 1)
                                }
                        }
                        .buttonStyle(.plain)
                    }
                }
                .padding(.horizontal, 16)
            }
            .padding(.horizontal, -16)
        }
        .padding(.horizontal, 16)
        .padding(.top, 8)
        .padding(.bottom, 12)
        .background(.white)
        .overlay(alignment: .bottom) {
            Rectangle()
                .fill(lineColor)
                .frame(height: 1)
        }
    }

    private var titleBlock: some View {
        VStack(alignment: .leading, spacing: 8) {
            Text(selectedIteration.title)
                .font(.openSauceBold(size: 28))
                .foregroundStyle(inkColor)
                .fixedSize(horizontal: false, vertical: true)

            Text("A richer structure for helping users quickly understand what changes between everyday Prime services and premium Luxe results.")
                .font(.openSauceRegular(size: 14))
                .foregroundStyle(mutedColor)
                .lineSpacing(3)
                .fixedSize(horizontal: false, vertical: true)
        }
    }

    private var splitComparison: some View {
        VStack(spacing: 12) {
            TierHeroCard(tier: .prime, emphasis: .light)
            TierHeroCard(tier: .luxe, emphasis: .rich)

            HStack(spacing: 10) {
                DifferencePill(icon: "tag.fill", title: "Price", prime: "From Rs 699", luxe: "From Rs 1,299")
                DifferencePill(icon: "star.fill", title: "Expertise", prime: "4.0-4.5", luxe: "4.5+")
            }

            HStack(spacing: 10) {
                DifferencePill(icon: "sparkle.magnifyingglass", title: "Service", prime: "General", luxe: "Specialized")
                DifferencePill(icon: "checkmark.seal.fill", title: "Best for", prime: "Everyday", luxe: "Visible results")
            }
        }
    }

    private var verticalTabs: some View {
        VStack(spacing: 12) {
            ForEach(ServiceTier.allCases) { tier in
                Button {
                    withAnimation(.spring(response: 0.28, dampingFraction: 0.84)) {
                        selectedTier = tier
                        revealedTooltip = revealedTooltip == tier ? nil : tier
                    }
                } label: {
                    VerticalTierTab(
                        tier: tier,
                        isSelected: selectedTier == tier,
                        showsTooltip: revealedTooltip == tier
                    )
                }
                .buttonStyle(.plain)
            }

            HStack(spacing: 10) {
                Text("Prime Rs 699")
                    .font(.openSauceSemibold(size: 15))
                    .foregroundStyle(selectedTier == .luxe ? mutedColor : inkColor)
                    .strikethrough(selectedTier == .luxe, color: mutedColor)

                Image(systemName: "arrow.right")
                    .font(.system(size: 14, weight: .bold))
                    .foregroundStyle(mutedColor)

                Text("Luxe Rs 1,299")
                    .font(.openSauceBold(size: 18))
                    .foregroundStyle(selectedTier == .luxe ? ServiceTier.luxe.accent : inkColor)

                Spacer()
            }
            .padding(14)
            .background(.white, in: RoundedRectangle(cornerRadius: 8, style: .continuous))
            .overlay {
                RoundedRectangle(cornerRadius: 8, style: .continuous)
                    .stroke(lineColor, lineWidth: 1)
            }
        }
    }

    private var interactiveSlider: some View {
        let luxeStrength = sliderValue
        let activeTier: ServiceTier = sliderValue < 0.5 ? .prime : .luxe

        return VStack(alignment: .leading, spacing: 16) {
            ZStack(alignment: .leading) {
                RoundedRectangle(cornerRadius: 8, style: .continuous)
                    .fill(
                        LinearGradient(
                            colors: [
                                ServiceTier.prime.background,
                                Color(red: 236 / 255, green: 227 / 255, blue: 209 / 255),
                                ServiceTier.luxe.background
                            ],
                            startPoint: .leading,
                            endPoint: .trailing
                        )
                    )
                    .frame(height: 190)

                HStack {
                    SliderTierVisual(tier: .prime, opacity: 1 - (luxeStrength * 0.45))
                    Spacer(minLength: 10)
                    SliderTierVisual(tier: .luxe, opacity: 0.35 + (luxeStrength * 0.65))
                }
                .padding(18)
            }

            VStack(alignment: .leading, spacing: 8) {
                Slider(value: $sliderValue, in: 0...1)
                    .tint(activeTier.accent)

                HStack {
                    Text("Best for functional, affordable services")
                    Spacer()
                    Text("Best for luxury, visible results")
                        .multilineTextAlignment(.trailing)
                }
                .font(.openSauceSemibold(size: 11))
                .foregroundStyle(mutedColor)
            }
            .padding(14)
            .background(.white, in: RoundedRectangle(cornerRadius: 8, style: .continuous))

            TierDetailPanel(tier: activeTier, complexity: luxeStrength)
        }
    }

    private var gridRatings: some View {
        VStack(spacing: 12) {
            HStack(alignment: .top, spacing: 10) {
                GridTierColumn(tier: .prime)
                GridTierColumn(tier: .luxe)
            }

            HStack(spacing: 10) {
                HighlightCard(title: "Sensitive skin?", detail: "Luxe has a premium match with calmer actives and specialized tools.", icon: "face.smiling")
                HighlightCard(title: "Everyday needs?", detail: "Prime keeps the choice fast, familiar, and budget-aware.", icon: "clock.fill")
            }
        }
    }

    private var stepBreakdown: some View {
        VStack(alignment: .leading, spacing: 12) {
            StepQuestionCard(
                number: "1",
                title: "Do you want a basic facial or premium experience?",
                options: ["Basic facial", "Premium experience"],
                selectedTier: stepChoice
            ) { selected in
                stepChoice = selected == "Basic facial" ? .prime : .luxe
            }

            StepQuestionCard(
                number: "2",
                title: "Choose the tier that matches the outcome.",
                options: ["Prime for basic needs", "Luxe for enhanced results"],
                selectedTier: stepChoice
            ) { selected in
                stepChoice = selected.hasPrefix("Prime") ? .prime : .luxe
            }

            VStack(alignment: .leading, spacing: 12) {
                StepHeader(number: "3", title: "Final details")
                HStack(alignment: .top, spacing: 10) {
                    CompactSummaryCard(tier: .prime, isSelected: stepChoice == .prime)
                    CompactSummaryCard(tier: .luxe, isSelected: stepChoice == .luxe)
                }
            }
            .padding(14)
            .background(.white, in: RoundedRectangle(cornerRadius: 8, style: .continuous))
            .overlay {
                RoundedRectangle(cornerRadius: 8, style: .continuous)
                    .stroke(lineColor, lineWidth: 1)
            }
        }
    }
}

private enum TierIteration: String, CaseIterable, Identifiable {
    case splitComparison
    case verticalTabs
    case interactiveSlider
    case gridRatings
    case stepBreakdown

    var id: String { rawValue }

    var shortTitle: String {
        switch self {
        case .splitComparison: return "Split"
        case .verticalTabs: return "Tabs"
        case .interactiveSlider: return "Slider"
        case .gridRatings: return "Grid"
        case .stepBreakdown: return "Steps"
        }
    }

    var title: String {
        switch self {
        case .splitComparison: return "Select your service tier"
        case .verticalTabs: return "Choose your perfect facial experience"
        case .interactiveSlider: return "See the Luxe Difference"
        case .gridRatings: return "Prime vs Luxe: Choose the Best for You"
        case .stepBreakdown: return "Pick Your Perfect Facial Tier"
        }
    }
}

private enum ServiceTier: String, CaseIterable, Identifiable {
    case prime
    case luxe

    var id: String { rawValue }

    var name: String {
        switch self {
        case .prime: return "Prime"
        case .luxe: return "Luxe"
        }
    }

    var label: String {
        switch self {
        case .prime: return "Affordable"
        case .luxe: return "Premium"
        }
    }

    var price: String {
        switch self {
        case .prime: return "Rs 699"
        case .luxe: return "Rs 1,299"
        }
    }

    var rating: String {
        switch self {
        case .prime: return "4.0-4.5"
        case .luxe: return "4.5+"
        }
    }

    var duration: String {
        switch self {
        case .prime: return "35-45 min"
        case .luxe: return "60-75 min"
        }
    }

    var description: String {
        switch self {
        case .prime: return "Basic facials and affordable grooming for everyday maintenance."
        case .luxe: return "Premium skincare, specialized tools, and elevated service for visible results."
        }
    }

    var bestFor: String {
        switch self {
        case .prime: return "Best for everyday needs"
        case .luxe: return "Best for visible results"
        }
    }

    var brands: [String] {
        switch self {
        case .prime: return ["O3+", "RICA", "INVEDA"]
        case .luxe: return ["AINHOA", "CASMARA", "CIREPIL"]
        }
    }

    var features: [String] {
        switch self {
        case .prime:
            return ["Trusted brands", "Basic cleanup", "General facials", "Competitive pricing"]
        case .luxe:
            return ["4.5+ rated beauticians", "Specialized tools", "Premium skincare", "Massage add-ons"]
        }
    }

    var services: [String] {
        switch self {
        case .prime: return ["Cleanup", "Basic facial", "Threading", "Waxing"]
        case .luxe: return ["Derma facial", "Premium peel", "Massage", "Skin match"]
        }
    }

    var icon: String {
        switch self {
        case .prime: return "checkmark.seal.fill"
        case .luxe: return "sparkles"
        }
    }

    var accent: Color {
        switch self {
        case .prime: return Color(red: 72 / 255, green: 137 / 255, blue: 126 / 255)
        case .luxe: return Color(red: 125 / 255, green: 87 / 255, blue: 49 / 255)
        }
    }

    var background: Color {
        switch self {
        case .prime: return Color(red: 239 / 255, green: 247 / 255, blue: 244 / 255)
        case .luxe: return Color(red: 244 / 255, green: 234 / 255, blue: 218 / 255)
        }
    }
}

private struct TierHeroCard: View {
    let tier: ServiceTier
    let emphasis: TierEmphasis

    var body: some View {
        VStack(alignment: .leading, spacing: 14) {
            HStack(alignment: .top) {
                VStack(alignment: .leading, spacing: 8) {
                    Label(tier.label, systemImage: tier.icon)
                        .font(.openSauceSemibold(size: 12))
                        .foregroundStyle(tier.accent)

                    Text(tier.name)
                        .font(.openSauceBold(size: 30))
                        .foregroundStyle(Color(red: 25 / 255, green: 30 / 255, blue: 35 / 255))
                }

                Spacer()

                Text(tier.price)
                    .font(.openSauceBold(size: 25))
                    .foregroundStyle(tier.accent)
            }

            Text(tier.description)
                .font(.openSauceRegular(size: 14))
                .foregroundStyle(Color(red: 84 / 255, green: 88 / 255, blue: 90 / 255))
                .lineSpacing(3)
                .fixedSize(horizontal: false, vertical: true)

            BrandStrip(brands: tier.brands, tier: tier)

            VStack(spacing: 8) {
                ForEach(tier.features, id: \.self) { feature in
                    HStack(spacing: 8) {
                        Image(systemName: "checkmark.circle.fill")
                            .font(.system(size: 14, weight: .semibold))
                            .foregroundStyle(tier.accent)

                        Text(feature)
                            .font(.openSauceSemibold(size: 13))
                            .foregroundStyle(Color(red: 38 / 255, green: 42 / 255, blue: 45 / 255))

                        Spacer(minLength: 0)
                    }
                }
            }
        }
        .padding(16)
        .background(background, in: RoundedRectangle(cornerRadius: 8, style: .continuous))
        .overlay {
            RoundedRectangle(cornerRadius: 8, style: .continuous)
                .stroke(tier.accent.opacity(emphasis == .rich ? 0.35 : 0.16), lineWidth: 1)
        }
    }

    private var background: some ShapeStyle {
        switch emphasis {
        case .light:
            return AnyShapeStyle(tier.background)
        case .rich:
            return AnyShapeStyle(
                LinearGradient(
                    colors: [
                        tier.background,
                        Color(red: 248 / 255, green: 242 / 255, blue: 231 / 255),
                        Color(red: 234 / 255, green: 216 / 255, blue: 187 / 255)
                    ],
                    startPoint: .topLeading,
                    endPoint: .bottomTrailing
                )
            )
        }
    }
}

private enum TierEmphasis {
    case light
    case rich
}

private struct BrandStrip: View {
    let brands: [String]
    let tier: ServiceTier

    var body: some View {
        HStack(spacing: 8) {
            ForEach(brands, id: \.self) { brand in
                Text(brand)
                    .font(.openSauceBold(size: brand.count > 5 ? 11 : 12))
                    .foregroundStyle(tier.accent)
                    .lineLimit(1)
                    .minimumScaleFactor(0.72)
                    .frame(maxWidth: .infinity)
                    .frame(height: 34)
                    .background(.white.opacity(tier == .luxe ? 0.72 : 0.9), in: RoundedRectangle(cornerRadius: 8, style: .continuous))
                    .overlay {
                        RoundedRectangle(cornerRadius: 8, style: .continuous)
                            .stroke(tier.accent.opacity(0.16), lineWidth: 1)
                    }
            }
        }
    }
}

private struct DifferencePill: View {
    let icon: String
    let title: String
    let prime: String
    let luxe: String

    var body: some View {
        VStack(alignment: .leading, spacing: 9) {
            Label(title, systemImage: icon)
                .font(.openSauceBold(size: 13))
                .foregroundStyle(Color(red: 25 / 255, green: 30 / 255, blue: 35 / 255))

            VStack(alignment: .leading, spacing: 5) {
                Text("Prime: \(prime)")
                Text("Luxe: \(luxe)")
            }
            .font(.openSauceRegular(size: 12))
            .foregroundStyle(Color(red: 84 / 255, green: 88 / 255, blue: 90 / 255))
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding(12)
        .background(.white, in: RoundedRectangle(cornerRadius: 8, style: .continuous))
    }
}

private struct VerticalTierTab: View {
    let tier: ServiceTier
    let isSelected: Bool
    let showsTooltip: Bool

    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            HStack(alignment: .top, spacing: 12) {
                Image(systemName: tier.icon)
                    .font(.system(size: 18, weight: .semibold))
                    .foregroundStyle(.white)
                    .frame(width: 42, height: 42)
                    .background(tier.accent, in: RoundedRectangle(cornerRadius: 8, style: .continuous))

                VStack(alignment: .leading, spacing: 5) {
                    Text(tier.name)
                        .font(.openSauceBold(size: 22))
                        .foregroundStyle(Color(red: 25 / 255, green: 30 / 255, blue: 35 / 255))

                    Text(tier.description)
                        .font(.openSauceRegular(size: 13))
                        .foregroundStyle(Color(red: 84 / 255, green: 88 / 255, blue: 90 / 255))
                        .fixedSize(horizontal: false, vertical: true)
                }

                Spacer(minLength: 4)

                Text(tier.price)
                    .font(.openSauceBold(size: 16))
                    .foregroundStyle(tier.accent)
            }

            BrandStrip(brands: tier.brands, tier: tier)

            HStack(spacing: 7) {
                ForEach(tier.features.prefix(3), id: \.self) { feature in
                    Text(feature)
                        .font(.openSauceSemibold(size: 10))
                        .foregroundStyle(tier.accent)
                        .lineLimit(2)
                        .minimumScaleFactor(0.72)
                        .frame(maxWidth: .infinity)
                        .frame(height: 40)
                        .background(.white.opacity(0.72), in: RoundedRectangle(cornerRadius: 8, style: .continuous))
                }
            }

            if showsTooltip {
                Text(tier.bestFor)
                    .font(.openSauceSemibold(size: 12))
                    .foregroundStyle(.white)
                    .padding(.horizontal, 12)
                    .frame(height: 32)
                    .background(tier.accent, in: RoundedRectangle(cornerRadius: 8, style: .continuous))
            }
        }
        .padding(15)
        .background(tier.background, in: RoundedRectangle(cornerRadius: 8, style: .continuous))
        .overlay {
            RoundedRectangle(cornerRadius: 8, style: .continuous)
                .stroke(isSelected ? tier.accent : Color(red: 224 / 255, green: 220 / 255, blue: 211 / 255), lineWidth: isSelected ? 2 : 1)
        }
    }
}

private struct SliderTierVisual: View {
    let tier: ServiceTier
    let opacity: Double

    var body: some View {
        VStack(alignment: .leading, spacing: tier == .luxe ? 10 : 7) {
            Text(tier.name)
                .font(.openSauceBold(size: tier == .luxe ? 25 : 21))
                .foregroundStyle(tier.accent)

            ForEach(tier.services.prefix(tier == .luxe ? 4 : 3), id: \.self) { service in
                Label(service, systemImage: tier == .luxe ? "sparkles" : "checkmark")
                    .font(.openSauceSemibold(size: 12))
                    .foregroundStyle(Color(red: 34 / 255, green: 38 / 255, blue: 40 / 255))
            }

            Text(tier.price)
                .font(.openSauceBold(size: tier == .luxe ? 22 : 17))
                .foregroundStyle(tier.accent)
        }
        .opacity(opacity)
        .frame(maxWidth: .infinity, alignment: .leading)
    }
}

private struct TierDetailPanel: View {
    let tier: ServiceTier
    let complexity: Double

    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            HStack {
                Text(tier.bestFor)
                    .font(.openSauceBold(size: 18))
                    .foregroundStyle(Color(red: 25 / 255, green: 30 / 255, blue: 35 / 255))

                Spacer()

                Text(tier.rating)
                    .font(.openSauceBold(size: 15))
                    .foregroundStyle(tier.accent)
            }

            BrandStrip(brands: tier.brands, tier: tier)

            if complexity > 0.5 {
                HStack(spacing: 8) {
                    MiniMetric(title: "Massage", value: "Included")
                    MiniMetric(title: "Tools", value: "Specialized")
                    MiniMetric(title: "Results", value: "Visible")
                }
            } else {
                HStack(spacing: 8) {
                    MiniMetric(title: "Steps", value: "Basic")
                    MiniMetric(title: "Brands", value: "Trusted")
                    MiniMetric(title: "Time", value: "Fast")
                }
            }
        }
        .padding(15)
        .background(.white, in: RoundedRectangle(cornerRadius: 8, style: .continuous))
    }
}

private struct MiniMetric: View {
    let title: String
    let value: String

    var body: some View {
        VStack(spacing: 4) {
            Text(title)
                .font(.openSauceRegular(size: 10))
                .foregroundStyle(Color(red: 94 / 255, green: 99 / 255, blue: 103 / 255))
            Text(value)
                .font(.openSauceBold(size: 11))
                .foregroundStyle(Color(red: 25 / 255, green: 30 / 255, blue: 35 / 255))
                .lineLimit(1)
                .minimumScaleFactor(0.7)
        }
        .frame(maxWidth: .infinity)
        .frame(height: 48)
        .background(Color(red: 247 / 255, green: 247 / 255, blue: 242 / 255), in: RoundedRectangle(cornerRadius: 8, style: .continuous))
    }
}

private struct GridTierColumn: View {
    let tier: ServiceTier

    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            HStack {
                Text(tier.name)
                    .font(.openSauceBold(size: 21))
                    .foregroundStyle(Color(red: 25 / 255, green: 30 / 255, blue: 35 / 255))
                Spacer()
                Text(tier.price)
                    .font(.openSauceBold(size: 14))
                    .foregroundStyle(tier.accent)
            }

            BrandStrip(brands: tier.brands, tier: tier)

            VStack(spacing: 8) {
                ForEach(tier.services, id: \.self) { service in
                    HStack(spacing: 7) {
                        Image(systemName: tier == .luxe ? "plus.circle.fill" : "checkmark.circle.fill")
                            .font(.system(size: 13, weight: .semibold))
                            .foregroundStyle(tier.accent)

                        Text(service)
                            .font(.openSauceSemibold(size: 12))
                            .foregroundStyle(Color(red: 34 / 255, green: 38 / 255, blue: 40 / 255))
                            .lineLimit(1)
                            .minimumScaleFactor(0.72)

                        Spacer(minLength: 0)
                    }
                }
            }

            HStack(spacing: 2) {
                ForEach(0..<5, id: \.self) { index in
                    Image(systemName: index == 4 && tier == .prime ? "star.leadinghalf.filled" : "star.fill")
                        .font(.system(size: 12, weight: .semibold))
                        .foregroundStyle(tier.accent)
                }

                Text(tier.rating)
                    .font(.openSauceBold(size: 11))
                    .foregroundStyle(tier.accent)
                    .padding(.leading, 4)
            }
        }
        .frame(maxWidth: .infinity, alignment: .topLeading)
        .padding(13)
        .background(tier.background, in: RoundedRectangle(cornerRadius: 8, style: .continuous))
        .overlay {
            RoundedRectangle(cornerRadius: 8, style: .continuous)
                .stroke(tier.accent.opacity(0.22), lineWidth: 1)
        }
    }
}

private struct HighlightCard: View {
    let title: String
    let detail: String
    let icon: String

    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            Image(systemName: icon)
                .font(.system(size: 16, weight: .semibold))
                .foregroundStyle(Color(red: 125 / 255, green: 87 / 255, blue: 49 / 255))

            Text(title)
                .font(.openSauceBold(size: 14))
                .foregroundStyle(Color(red: 25 / 255, green: 30 / 255, blue: 35 / 255))

            Text(detail)
                .font(.openSauceRegular(size: 12))
                .foregroundStyle(Color(red: 84 / 255, green: 88 / 255, blue: 90 / 255))
                .fixedSize(horizontal: false, vertical: true)
        }
        .frame(maxWidth: .infinity, alignment: .topLeading)
        .padding(13)
        .background(.white, in: RoundedRectangle(cornerRadius: 8, style: .continuous))
    }
}

private struct StepQuestionCard: View {
    let number: String
    let title: String
    let options: [String]
    let selectedTier: ServiceTier?
    let onSelect: (String) -> Void

    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            StepHeader(number: number, title: title)

            HStack(spacing: 9) {
                ForEach(options, id: \.self) { option in
                    let mapsToLuxe = option.lowercased().contains("premium") || option.lowercased().contains("luxe")
                    let isSelected = selectedTier == (mapsToLuxe ? .luxe : .prime)

                    Button {
                        onSelect(option)
                    } label: {
                        Text(option)
                            .font(.openSauceSemibold(size: 12))
                            .foregroundStyle(isSelected ? .white : Color(red: 25 / 255, green: 30 / 255, blue: 35 / 255))
                            .lineLimit(2)
                            .minimumScaleFactor(0.75)
                            .frame(maxWidth: .infinity)
                            .frame(height: 48)
                            .background(isSelected ? (mapsToLuxe ? ServiceTier.luxe.accent : ServiceTier.prime.accent) : Color(red: 247 / 255, green: 247 / 255, blue: 242 / 255), in: RoundedRectangle(cornerRadius: 8, style: .continuous))
                    }
                    .buttonStyle(.plain)
                }
            }
        }
        .padding(14)
        .background(.white, in: RoundedRectangle(cornerRadius: 8, style: .continuous))
        .overlay {
            RoundedRectangle(cornerRadius: 8, style: .continuous)
                .stroke(Color(red: 224 / 255, green: 220 / 255, blue: 211 / 255), lineWidth: 1)
        }
    }
}

private struct StepHeader: View {
    let number: String
    let title: String

    var body: some View {
        HStack(alignment: .top, spacing: 10) {
            Text(number)
                .font(.openSauceBold(size: 13))
                .foregroundStyle(.white)
                .frame(width: 28, height: 28)
                .background(Color(red: 25 / 255, green: 30 / 255, blue: 35 / 255), in: Circle())

            Text(title)
                .font(.openSauceBold(size: 16))
                .foregroundStyle(Color(red: 25 / 255, green: 30 / 255, blue: 35 / 255))
                .fixedSize(horizontal: false, vertical: true)

            Spacer(minLength: 0)
        }
    }
}

private struct CompactSummaryCard: View {
    let tier: ServiceTier
    let isSelected: Bool

    var body: some View {
        VStack(alignment: .leading, spacing: 9) {
            Text(tier.name)
                .font(.openSauceBold(size: 19))
                .foregroundStyle(tier.accent)

            SummaryLine(title: "Duration", value: tier.duration)
            SummaryLine(title: "Brands", value: tier.brands.joined(separator: ", "))
            SummaryLine(title: "Price", value: tier.price)
            SummaryLine(title: "Rating", value: tier.rating)
            SummaryLine(title: "Types", value: tier == .luxe ? "Specialized" : "General")
        }
        .frame(maxWidth: .infinity, alignment: .topLeading)
        .padding(12)
        .background(tier.background, in: RoundedRectangle(cornerRadius: 8, style: .continuous))
        .overlay {
            RoundedRectangle(cornerRadius: 8, style: .continuous)
                .stroke(isSelected ? tier.accent : tier.accent.opacity(0.18), lineWidth: isSelected ? 2 : 1)
        }
    }
}

private struct SummaryLine: View {
    let title: String
    let value: String

    var body: some View {
        VStack(alignment: .leading, spacing: 2) {
            Text(title)
                .font(.openSauceRegular(size: 10))
                .foregroundStyle(Color(red: 94 / 255, green: 99 / 255, blue: 103 / 255))

            Text(value)
                .font(.openSauceSemibold(size: 11))
                .foregroundStyle(Color(red: 34 / 255, green: 38 / 255, blue: 40 / 255))
                .fixedSize(horizontal: false, vertical: true)
        }
    }
}

#Preview {
    DifferentIterationsScreen()
}
