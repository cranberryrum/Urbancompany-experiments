import SwiftUI

struct CustomerInsightsPrototypeScreen: View {
    @Environment(\.dismiss) private var dismiss

    private let backgroundColor = Color(red: 246 / 255, green: 246 / 255, blue: 246 / 255)
    private let textColor = Color(red: 15 / 255, green: 15 / 255, blue: 15 / 255)
    private let secondaryTextColor = Color(red: 92 / 255, green: 92 / 255, blue: 92 / 255)
    private let hairlineColor = Color(red: 229 / 255, green: 229 / 255, blue: 229 / 255)
    private let purpleColor = Color(red: 110 / 255, green: 66 / 255, blue: 229 / 255)
    private let greenColor = Color(red: 0 / 255, green: 127 / 255, blue: 83 / 255)

    private let spaces = [
        InsightPill(title: "Study wall", value: "14 views", progress: 0.92),
        InsightPill(title: "Living room", value: "9 views", progress: 0.64),
        InsightPill(title: "TV unit wall", value: "5 views", progress: 0.38)
    ]

    private let themes = [
        InsightPill(title: "Warm neutral", value: "52%", progress: 0.72),
        InsightPill(title: "Wood + fluted", value: "31%", progress: 0.54),
        InsightPill(title: "Soft marble", value: "17%", progress: 0.32)
    ]

    private let savedLooks = [
        LookInsight(title: "Vanilla line", subtitle: "Study wall", price: "₹17,599", style: .warmStudy),
        LookInsight(title: "Sable canvas", subtitle: "Study wall", price: "₹18,599", style: .canvasPanel),
        LookInsight(title: "Mist grid", subtitle: "Living room", price: "₹9,399", style: .mistGrid)
    ]

    init() {
        OpenSauceOneFont.preload()
    }

    var body: some View {
        ZStack(alignment: .bottom) {
            backgroundColor
                .ignoresSafeArea()

            ScrollView(showsIndicators: false) {
                VStack(spacing: 0) {
                    topBar

                    VStack(alignment: .leading, spacing: 18) {
                        customerHeader
                        intentStrip
                        sectionDivider
                        exploredSpacesSection
                        themeSection
                        priceSection
                        savedLooksSection
                        pitchSection
                    }
                    .padding(.horizontal, 16)
                    .padding(.top, 16)
                    .padding(.bottom, 112)
                }
            }

            actionBar
        }
        .toolbar(.hidden, for: .navigationBar)
        .background(backgroundColor)
    }

    private var topBar: some View {
        HStack(spacing: 16) {
            Button {
                dismiss()
            } label: {
                Image(systemName: "arrow.left")
                    .font(.system(size: 20, weight: .semibold))
                    .foregroundStyle(textColor)
                    .frame(width: 44, height: 44)
            }
            .buttonStyle(.plain)

            Text("Customer insights")
                .font(.openSauceBold(size: 22))
                .foregroundStyle(textColor)

            Spacer()
        }
        .padding(.horizontal, 16)
        .padding(.top, 10)
        .padding(.bottom, 12)
        .background(.white)
        .overlay(alignment: .bottom) {
            Rectangle()
                .fill(hairlineColor)
                .frame(height: 1)
        }
    }

    private var customerHeader: some View {
        VStack(alignment: .leading, spacing: 16) {
            HStack(alignment: .top, spacing: 14) {
                Circle()
                    .fill(Color(red: 236 / 255, green: 231 / 255, blue: 222 / 255))
                    .frame(width: 52, height: 52)
                    .overlay {
                        Text("AS")
                            .font(.openSauceBold(size: 17))
                            .foregroundStyle(textColor)
                    }

                VStack(alignment: .leading, spacing: 5) {
                    Text("Aarav Sharma")
                        .font(.openSauceBold(size: 24))
                        .foregroundStyle(textColor)

                    Text("Home makeover consultation today, 5:30 PM")
                        .font(.openSauceRegular(size: 13))
                        .foregroundStyle(secondaryTextColor)
                        .lineLimit(2)
                }

                Spacer()
            }

            HStack(spacing: 8) {
                metricChip(icon: "eye.fill", title: "31 looks viewed")
                metricChip(icon: "heart.fill", title: "6 saved")
            }
        }
        .padding(16)
        .background(.white, in: RoundedRectangle(cornerRadius: 12, style: .continuous))
    }

    private var intentStrip: some View {
        VStack(alignment: .leading, spacing: 12) {
            HStack {
                VStack(alignment: .leading, spacing: 4) {
                    Text("High intent")
                        .font(.openSauceBold(size: 20))
                        .foregroundStyle(textColor)

                    Text("Explored study wall looks repeatedly and applied ₹15K - ₹25K filter.")
                        .font(.openSauceRegular(size: 13))
                        .foregroundStyle(secondaryTextColor)
                        .fixedSize(horizontal: false, vertical: true)
                }

                Spacer(minLength: 12)

                Text("86")
                    .font(.openSauceBold(size: 30))
                    .foregroundStyle(greenColor)
                    .frame(width: 58, height: 58)
                    .background(Color(red: 231 / 255, green: 247 / 255, blue: 239 / 255), in: Circle())
            }

            HStack(spacing: 8) {
                signalChip("Study wall")
                signalChip("Warm neutrals")
                signalChip("₹15K - ₹25K")
            }
        }
        .padding(16)
        .background(.white, in: RoundedRectangle(cornerRadius: 12, style: .continuous))
    }

    private var sectionDivider: some View {
        Text("Browsing summary")
            .font(.openSauceBold(size: 22))
            .foregroundStyle(textColor)
            .padding(.top, 2)
    }

    private var exploredSpacesSection: some View {
        insightSection(title: "Spaces explored", subtitle: "Lead with study wall options first.") {
            VStack(spacing: 12) {
                ForEach(spaces) { item in
                    InsightProgressRow(item: item, accentColor: purpleColor)
                }
            }
        }
    }

    private var themeSection: some View {
        insightSection(title: "Themes they liked", subtitle: "Mostly calm, warm finishes with vertical panels.") {
            VStack(spacing: 12) {
                ForEach(themes) { item in
                    InsightProgressRow(item: item, accentColor: greenColor)
                }
            }
        }
    }

    private var priceSection: some View {
        insightSection(title: "Price filters applied", subtitle: "Use this range before showing premium upgrades.") {
            HStack(spacing: 10) {
                priceFilterPill(title: "Under ₹15K", subtitle: "2 taps", isSelected: false)
                priceFilterPill(title: "₹15K - ₹25K", subtitle: "7 taps", isSelected: true)
            }
        }
    }

    private var savedLooksSection: some View {
        VStack(alignment: .leading, spacing: 12) {
            HStack {
                VStack(alignment: .leading, spacing: 3) {
                    Text("Saved and revisited looks")
                        .font(.openSauceBold(size: 20))
                        .foregroundStyle(textColor)

                    Text("Open these first on the catalog.")
                        .font(.openSauceRegular(size: 13))
                        .foregroundStyle(secondaryTextColor)
                }

                Spacer()
            }

            ScrollView(.horizontal, showsIndicators: false) {
                HStack(spacing: 12) {
                    ForEach(savedLooks) { look in
                        SavedLookCard(look: look)
                    }
                }
                .padding(.horizontal, 16)
            }
            .padding(.horizontal, -16)
        }
        .padding(.vertical, 16)
        .background(.white, in: RoundedRectangle(cornerRadius: 12, style: .continuous))
    }

    private var pitchSection: some View {
        VStack(alignment: .leading, spacing: 14) {
            Text("Pitch starter")
                .font(.openSauceBold(size: 20))
                .foregroundStyle(textColor)

            VStack(alignment: .leading, spacing: 12) {
                pitchPoint(icon: "1.circle.fill", text: "Start with study wall makeovers in warm neutral finishes.")
                pitchPoint(icon: "2.circle.fill", text: "Keep the first quote near ₹18K for a 9.5 x 6 ft wall.")
                pitchPoint(icon: "3.circle.fill", text: "Carry Vanilla line and Sable canvas samples.")
            }
        }
        .padding(16)
        .background(.white, in: RoundedRectangle(cornerRadius: 12, style: .continuous))
    }

    private var actionBar: some View {
        VStack(spacing: 10) {
            Button {} label: {
                Text("Open matched catalog")
                    .font(.openSauceSemibold(size: 16))
                    .foregroundStyle(.white)
                    .frame(maxWidth: .infinity)
                    .frame(height: 54)
                    .background(purpleColor, in: RoundedRectangle(cornerRadius: 10, style: .continuous))
            }
            .buttonStyle(.plain)
        }
        .padding(.horizontal, 16)
        .padding(.top, 12)
        .padding(.bottom, 28)
        .background(.white)
        .shadow(color: .black.opacity(0.08), radius: 10, x: 0, y: -4)
    }

    private func insightSection<Content: View>(
        title: String,
        subtitle: String,
        @ViewBuilder content: () -> Content
    ) -> some View {
        VStack(alignment: .leading, spacing: 14) {
            VStack(alignment: .leading, spacing: 3) {
                Text(title)
                    .font(.openSauceBold(size: 20))
                    .foregroundStyle(textColor)

                Text(subtitle)
                    .font(.openSauceRegular(size: 13))
                    .foregroundStyle(secondaryTextColor)
                    .fixedSize(horizontal: false, vertical: true)
            }

            content()
        }
        .padding(16)
        .background(.white, in: RoundedRectangle(cornerRadius: 12, style: .continuous))
    }

    private func metricChip(icon: String, title: String) -> some View {
        HStack(spacing: 7) {
            Image(systemName: icon)
                .font(.system(size: 12, weight: .semibold))
                .foregroundStyle(textColor)

            Text(title)
                .font(.openSauceSemibold(size: 13))
                .foregroundStyle(textColor)
                .lineLimit(1)
                .minimumScaleFactor(0.85)
        }
        .padding(.horizontal, 10)
        .frame(height: 32)
        .background(Color(red: 247 / 255, green: 247 / 255, blue: 247 / 255), in: RoundedRectangle(cornerRadius: 8, style: .continuous))
    }

    private func signalChip(_ title: String) -> some View {
        Text(title)
            .font(.openSauceSemibold(size: 12))
            .foregroundStyle(textColor)
            .lineLimit(1)
            .minimumScaleFactor(0.82)
            .padding(.horizontal, 10)
            .frame(height: 30)
            .background(Color(red: 247 / 255, green: 247 / 255, blue: 247 / 255), in: RoundedRectangle(cornerRadius: 8, style: .continuous))
    }

    private func priceFilterPill(title: String, subtitle: String, isSelected: Bool) -> some View {
        VStack(alignment: .leading, spacing: 5) {
            Text(title)
                .font(.openSauceSemibold(size: 15))
                .foregroundStyle(textColor)
                .lineLimit(1)
                .minimumScaleFactor(0.82)

            Text(subtitle)
                .font(.openSauceRegular(size: 12))
                .foregroundStyle(secondaryTextColor)
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding(12)
        .background(
            isSelected ? Color(red: 247 / 255, green: 243 / 255, blue: 255 / 255) : Color(red: 248 / 255, green: 248 / 255, blue: 248 / 255),
            in: RoundedRectangle(cornerRadius: 10, style: .continuous)
        )
        .overlay {
            RoundedRectangle(cornerRadius: 10, style: .continuous)
                .stroke(isSelected ? purpleColor : hairlineColor, lineWidth: isSelected ? 1.4 : 1)
        }
    }

    private func pitchPoint(icon: String, text: String) -> some View {
        HStack(alignment: .top, spacing: 10) {
            Image(systemName: icon)
                .font(.system(size: 16, weight: .semibold))
                .foregroundStyle(purpleColor)
                .frame(width: 22)

            Text(text)
                .font(.openSauceRegular(size: 14))
                .foregroundStyle(textColor)
                .fixedSize(horizontal: false, vertical: true)
        }
    }
}

private struct InsightPill: Identifiable {
    let id = UUID()
    let title: String
    let value: String
    let progress: CGFloat
}

private struct LookInsight: Identifiable {
    let id = UUID()
    let title: String
    let subtitle: String
    let price: String
    let style: WallLookStyle
}

private enum WallLookStyle {
    case warmStudy
    case canvasPanel
    case mistGrid
}

private struct InsightProgressRow: View {
    let item: InsightPill
    let accentColor: Color

    private let textColor = Color(red: 15 / 255, green: 15 / 255, blue: 15 / 255)
    private let secondaryTextColor = Color(red: 92 / 255, green: 92 / 255, blue: 92 / 255)

    var body: some View {
        VStack(spacing: 8) {
            HStack {
                Text(item.title)
                    .font(.openSauceSemibold(size: 15))
                    .foregroundStyle(textColor)

                Spacer()

                Text(item.value)
                    .font(.openSauceSemibold(size: 13))
                    .foregroundStyle(secondaryTextColor)
            }

            GeometryReader { proxy in
                ZStack(alignment: .leading) {
                    Capsule()
                        .fill(Color(red: 239 / 255, green: 239 / 255, blue: 239 / 255))

                    Capsule()
                        .fill(accentColor)
                        .frame(width: max(8, proxy.size.width * item.progress))
                }
            }
            .frame(height: 7)
        }
    }
}

private struct SavedLookCard: View {
    let look: LookInsight

    private let textColor = Color(red: 15 / 255, green: 15 / 255, blue: 15 / 255)
    private let secondaryTextColor = Color(red: 92 / 255, green: 92 / 255, blue: 92 / 255)

    var body: some View {
        VStack(alignment: .leading, spacing: 9) {
            WallLookThumbnail(style: look.style)
                .frame(width: 154, height: 124)
                .clipShape(RoundedRectangle(cornerRadius: 10, style: .continuous))

            Text(look.title)
                .font(.openSauceBold(size: 15))
                .foregroundStyle(textColor)
                .lineLimit(1)

            Text("\(look.subtitle) · \(look.price)")
                .font(.openSauceRegular(size: 12))
                .foregroundStyle(secondaryTextColor)
                .lineLimit(1)
                .minimumScaleFactor(0.86)
        }
        .frame(width: 154, alignment: .leading)
    }
}

private struct WallLookThumbnail: View {
    let style: WallLookStyle

    var body: some View {
        ZStack {
            background

            VStack(spacing: 0) {
                Spacer()

                HStack(alignment: .bottom, spacing: 0) {
                    VStack(alignment: .leading, spacing: 10) {
                        shelf
                        desk
                    }
                    .padding(.leading, 22)

                    Spacer()

                    curtain
                }
                .padding(.bottom, 14)
            }

            wallTreatment
        }
    }

    private var background: some View {
        Rectangle()
            .fill(
                LinearGradient(
                    colors: [
                        Color(red: 235 / 255, green: 230 / 255, blue: 220 / 255),
                        Color(red: 211 / 255, green: 204 / 255, blue: 194 / 255)
                    ],
                    startPoint: .topLeading,
                    endPoint: .bottomTrailing
                )
            )
    }

    @ViewBuilder
    private var wallTreatment: some View {
        switch style {
        case .warmStudy:
            HStack(spacing: 3) {
                ForEach(0..<8, id: \.self) { _ in
                    Rectangle()
                        .fill(Color(red: 82 / 255, green: 67 / 255, blue: 54 / 255).opacity(0.86))
                        .frame(width: 4)
                }
            }
            .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .trailing)
            .padding(.trailing, 20)
        case .canvasPanel:
            Rectangle()
                .fill(Color(red: 179 / 255, green: 166 / 255, blue: 145 / 255).opacity(0.55))
                .frame(width: 72)
                .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .center)
                .overlay {
                    VStack(spacing: 5) {
                        ForEach(0..<7, id: \.self) { _ in
                            Rectangle()
                                .fill(.white.opacity(0.35))
                                .frame(height: 1)
                        }
                    }
                    .padding(.horizontal, 8)
                }
        case .mistGrid:
            VStack(spacing: 8) {
                ForEach(0..<5, id: \.self) { _ in
                    Rectangle()
                        .fill(.white.opacity(0.5))
                        .frame(height: 2)
                }
            }
            .frame(maxWidth: .infinity, maxHeight: .infinity)
            .padding(.horizontal, 18)
        }
    }

    private var shelf: some View {
        RoundedRectangle(cornerRadius: 2, style: .continuous)
            .fill(Color(red: 84 / 255, green: 64 / 255, blue: 49 / 255))
            .frame(width: 78, height: 7)
            .overlay(alignment: .topTrailing) {
                Circle()
                    .fill(Color(red: 238 / 255, green: 221 / 255, blue: 183 / 255))
                    .frame(width: 16, height: 16)
                    .offset(x: -5, y: -18)
            }
    }

    private var desk: some View {
        VStack(spacing: 0) {
            RoundedRectangle(cornerRadius: 2, style: .continuous)
                .fill(Color(red: 74 / 255, green: 54 / 255, blue: 42 / 255))
                .frame(width: 88, height: 9)

            Rectangle()
                .fill(Color(red: 94 / 255, green: 70 / 255, blue: 53 / 255))
                .frame(width: 72, height: 28)
        }
    }

    private var curtain: some View {
        HStack(spacing: 2) {
            ForEach(0..<5, id: \.self) { _ in
                RoundedRectangle(cornerRadius: 3, style: .continuous)
                    .fill(Color.white.opacity(0.56))
                    .frame(width: 4, height: 94)
            }
        }
        .padding(.trailing, 12)
    }
}

#Preview {
    CustomerInsightsPrototypeScreen()
}
