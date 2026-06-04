import SwiftUI

struct TabSwitchInteractionPrototypeScreen: View {
    @Environment(\.dismiss) private var dismiss
    @State private var selectedSection: PackageSection = .waxing
    @State private var isProgrammaticScroll = false

    private let sections = PackageSection.allCases
    private let backgroundColor = Color(red: 245 / 255, green: 245 / 255, blue: 245 / 255)
    private let textColor = Color(red: 15 / 255, green: 15 / 255, blue: 15 / 255)
    private let secondaryTextColor = Color(red: 84 / 255, green: 84 / 255, blue: 84 / 255)
    private let hairlineColor = Color(red: 227 / 255, green: 227 / 255, blue: 227 / 255)
    private let purpleColor = Color(red: 110 / 255, green: 66 / 255, blue: 229 / 255)

    init() {
        OpenSauceOneFont.preload()
    }

    var body: some View {
        ZStack(alignment: .bottom) {
            servicePageBackground

            Color.black.opacity(0.64)
                .ignoresSafeArea()

            packageSheet
                .frame(maxHeight: .infinity, alignment: .bottom)
        }
        .background(backgroundColor)
        .toolbar(.hidden, for: .navigationBar)
    }

    private var servicePageBackground: some View {
        ScrollView(showsIndicators: false) {
            VStack(spacing: 0) {
                backdropHeader

                serviceHero

                quickActions

                recommendationSection

                benefitsSection

                Spacer()
                    .frame(height: 360)
            }
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
    }

    private var backdropHeader: some View {
        HStack {
            iconButton(systemName: "arrow.left") {
                dismiss()
            }

            Spacer()

            iconButton(systemName: "magnifyingglass") {}
            iconButton(systemName: "square.and.arrow.up") {}
        }
        .padding(.horizontal, 8)
        .padding(.top, 12)
    }

    private var serviceHero: some View {
        VStack(alignment: .leading, spacing: 16) {
            HStack {
                VStack(alignment: .leading, spacing: 8) {
                    Text("Salon for women")
                        .font(.openSauceBold(size: 28))
                        .foregroundStyle(textColor)

                    Text("Waxing, cleanup, manicure and more at home")
                        .font(.openSauceRegular(size: 13))
                        .foregroundStyle(secondaryTextColor)
                }

                Spacer()

                ZStack {
                    Circle()
                        .fill(Color(red: 232 / 255, green: 224 / 255, blue: 210 / 255))

                    Image(systemName: "sparkles")
                        .font(.system(size: 36, weight: .semibold))
                        .foregroundStyle(purpleColor.opacity(0.9))
                }
                .frame(width: 88, height: 88)
            }

            HStack(spacing: 8) {
                ratingPill("4.82", "1.2M bookings")
                ratingPill("60 mins", "avg arrival")
            }
        }
        .padding(.horizontal, 16)
        .padding(.top, 18)
        .padding(.bottom, 22)
    }

    private var quickActions: some View {
        VStack(alignment: .leading, spacing: 14) {
            Text("Popular services")
                .font(.openSauceBold(size: 20))
                .foregroundStyle(textColor)

            LazyVGrid(columns: Array(repeating: GridItem(.flexible(), spacing: 12), count: 3), spacing: 12) {
                backdropTile(icon: "drop.fill", title: "Waxing")
                backdropTile(icon: "face.smiling", title: "Cleanup")
                backdropTile(icon: "hand.raised.fill", title: "Manicure")
                backdropTile(icon: "figure.walk", title: "Pedicure")
                backdropTile(icon: "leaf.fill", title: "Facial")
                backdropTile(icon: "scissors", title: "Threading")
            }
        }
        .padding(16)
        .background(.white)
    }

    private var recommendationSection: some View {
        VStack(alignment: .leading, spacing: 14) {
            Text("Recommended packages")
                .font(.openSauceBold(size: 20))
                .foregroundStyle(textColor)

            VStack(spacing: 0) {
                backdropPackageRow(title: "Full arms + full legs", subtitle: "Chocolate wax", price: "₹1,099")
                Divider()
                backdropPackageRow(title: "Cleanup + threading", subtitle: "For instant glow", price: "₹899")
                Divider()
                backdropPackageRow(title: "Manicure + pedicure", subtitle: "Classic care", price: "₹1,199")
            }
            .background(.white, in: RoundedRectangle(cornerRadius: 12, style: .continuous))
        }
        .padding(16)
        .background(Color(red: 245 / 255, green: 245 / 255, blue: 245 / 255))
    }

    private var benefitsSection: some View {
        VStack(alignment: .leading, spacing: 14) {
            Text("Why choose UC")
                .font(.openSauceBold(size: 20))
                .foregroundStyle(textColor)

            HStack(spacing: 12) {
                benefitCard(icon: "checkmark.seal.fill", title: "Verified pros")
                benefitCard(icon: "clock.fill", title: "On-time service")
                benefitCard(icon: "shield.fill", title: "Hygiene first")
            }
        }
        .padding(16)
        .background(.white)
    }

    private func ratingPill(_ title: String, _ subtitle: String) -> some View {
        HStack(spacing: 6) {
            Image(systemName: "star.fill")
                .font(.system(size: 11, weight: .bold))
                .foregroundStyle(Color(red: 12 / 255, green: 122 / 255, blue: 73 / 255))

            Text(title)
                .font(.openSauceSemibold(size: 13))
                .foregroundStyle(textColor)

            Text(subtitle)
                .font(.openSauceRegular(size: 12))
                .foregroundStyle(secondaryTextColor)
        }
        .padding(.horizontal, 10)
        .frame(height: 32)
        .background(.white, in: RoundedRectangle(cornerRadius: 8, style: .continuous))
    }

    private func backdropTile(icon: String, title: String) -> some View {
        VStack(spacing: 10) {
            Image(systemName: icon)
                .font(.system(size: 22, weight: .semibold))
                .foregroundStyle(purpleColor)
                .frame(width: 48, height: 48)
                .background(Color(red: 245 / 255, green: 242 / 255, blue: 253 / 255), in: Circle())

            Text(title)
                .font(.openSauceSemibold(size: 12))
                .foregroundStyle(textColor)
                .lineLimit(1)
                .minimumScaleFactor(0.8)
        }
        .frame(maxWidth: .infinity)
        .frame(height: 98)
        .background(Color(red: 250 / 255, green: 250 / 255, blue: 250 / 255), in: RoundedRectangle(cornerRadius: 10, style: .continuous))
    }

    private func backdropPackageRow(title: String, subtitle: String, price: String) -> some View {
        HStack(spacing: 12) {
            RoundedRectangle(cornerRadius: 8, style: .continuous)
                .fill(Color(red: 236 / 255, green: 234 / 255, blue: 230 / 255))
                .frame(width: 64, height: 64)
                .overlay {
                    Image(systemName: "bag.fill")
                        .font(.system(size: 22, weight: .semibold))
                        .foregroundStyle(purpleColor.opacity(0.9))
                }

            VStack(alignment: .leading, spacing: 4) {
                Text(title)
                    .font(.openSauceSemibold(size: 15))
                    .foregroundStyle(textColor)

                Text(subtitle)
                    .font(.openSauceRegular(size: 12))
                    .foregroundStyle(secondaryTextColor)
            }

            Spacer()

            Text(price)
                .font(.openSauceSemibold(size: 14))
                .foregroundStyle(textColor)
        }
        .padding(12)
    }

    private func benefitCard(icon: String, title: String) -> some View {
        VStack(spacing: 10) {
            Image(systemName: icon)
                .font(.system(size: 20, weight: .semibold))
                .foregroundStyle(purpleColor)

            Text(title)
                .font(.openSauceSemibold(size: 12))
                .foregroundStyle(textColor)
                .multilineTextAlignment(.center)
                .lineLimit(2)
        }
        .frame(maxWidth: .infinity)
        .frame(height: 96)
        .background(Color(red: 250 / 255, green: 250 / 255, blue: 250 / 255), in: RoundedRectangle(cornerRadius: 10, style: .continuous))
    }

    private var packageSheet: some View {
        VStack(spacing: 0) {
            HStack {
                Spacer()

                Button {
                    dismiss()
                } label: {
                    Image(systemName: "xmark")
                        .font(.system(size: 18, weight: .semibold))
                        .foregroundStyle(textColor)
                        .frame(width: 48, height: 48)
                        .background(.white, in: Circle())
                        .shadow(color: .black.opacity(0.08), radius: 10, x: 0, y: 3)
                }
                .buttonStyle(.plain)
                .padding(.trailing, 16)
            }
            .padding(.bottom, 8)

            VStack(spacing: 0) {
                sheetHeader

                ScrollViewReader { proxy in
                    tabBar(proxy: proxy)

                    ScrollView(showsIndicators: false) {
                        LazyVStack(alignment: .leading, spacing: 0) {
                            ForEach(sections) { section in
                                packageSection(section)
                                    .id(section.scrollID)
                                    .background(alignment: .top) {
                                        SectionOffsetReader(section: section)
                                    }
                            }
                        }
                        .padding(.bottom, 96)
                    }
                    .coordinateSpace(name: "packageScroll")
                    .onPreferenceChange(SectionOffsetPreferenceKey.self) { offsets in
                        updateSelectedSection(with: offsets)
                    }
                    .safeAreaInset(edge: .bottom, spacing: 0) {
                        actionBar
                    }
                }
            }
            .background(.white)
            .clipShape(UnevenRoundedRectangle(topLeadingRadius: 18, topTrailingRadius: 18, style: .continuous))
        }
        .ignoresSafeArea(edges: .bottom)
    }

    private var sheetHeader: some View {
        Text("Make your own package")
            .font(.openSauceBold(size: 22))
            .foregroundStyle(textColor)
            .frame(maxWidth: .infinity, alignment: .leading)
            .padding(.horizontal, 16)
            .padding(.top, 30)
            .padding(.bottom, 24)
            .background(Color(red: 250 / 255, green: 250 / 255, blue: 250 / 255))
    }

    private func tabBar(proxy: ScrollViewProxy) -> some View {
        ScrollView(.horizontal, showsIndicators: false) {
            HStack(spacing: 0) {
                ForEach(sections) { section in
                    Button {
                        scrollToSection(section, with: proxy)
                    } label: {
                        VStack(spacing: 0) {
                            Spacer(minLength: 0)

                            Text(section.title)
                                .font(section == selectedSection ? .openSauceBold(size: 16) : .openSauceRegular(size: 15))
                                .foregroundStyle(section == selectedSection ? textColor : secondaryTextColor)
                                .frame(height: 20)

                            Spacer()
                                .frame(height: 15)

                            Rectangle()
                                .fill(section == selectedSection ? textColor : .clear)
                                .frame(height: 2.5)
                        }
                        .frame(width: section.tabWidth)
                        .frame(height: 51)
                        .contentShape(Rectangle())
                    }
                    .buttonStyle(.plain)
                }
            }
        }
        .background(.white)
        .overlay(alignment: .bottom) {
            Rectangle()
                .fill(hairlineColor)
                .frame(height: 1)
        }
    }

    private func scrollToSection(_ section: PackageSection, with proxy: ScrollViewProxy) {
        isProgrammaticScroll = true
        selectedSection = section

        withAnimation(.snappy(duration: 0.34)) {
            proxy.scrollTo(section.scrollID, anchor: .top)
        }

        DispatchQueue.main.asyncAfter(deadline: .now() + 0.38) {
            selectedSection = section
            isProgrammaticScroll = false
        }
    }

    private func packageSection(_ section: PackageSection) -> some View {
        VStack(alignment: .leading, spacing: 0) {
            if section != sections.first {
                Rectangle()
                    .fill(Color(red: 245 / 255, green: 245 / 255, blue: 245 / 255))
                    .frame(height: 8)
            }

            Text(section.title)
                .font(.openSauceBold(size: 18))
                .foregroundStyle(textColor)
                .padding(.horizontal, 16)
                .padding(.top, section == sections.first ? 20 : 22)
                .padding(.bottom, 8)

            ForEach(section.items) { item in
                PackageOptionRow(item: item)
            }
        }
        .background(.white)
    }

    private var actionBar: some View {
        HStack(spacing: 12) {
            Text("₹2,219")
                .font(.openSauceSemibold(size: 16))
                .foregroundStyle(textColor)
                .frame(maxWidth: .infinity, alignment: .leading)

            Button {} label: {
                Text("Add to cart")
                    .font(.openSauceSemibold(size: 14))
                    .foregroundStyle(.white)
                    .frame(maxWidth: .infinity)
                    .frame(height: 48)
                    .background(purpleColor, in: RoundedRectangle(cornerRadius: 8, style: .continuous))
            }
            .buttonStyle(.plain)
            .frame(maxWidth: .infinity)
        }
        .padding(.horizontal, 16)
        .padding(.top, 8)
        .padding(.bottom, 28)
        .background(.white)
        .shadow(color: .black.opacity(0.08), radius: 10, x: 0, y: -4)
    }

    private func iconButton(systemName: String, action: @escaping () -> Void) -> some View {
        Button(action: action) {
            Image(systemName: systemName)
                .font(.system(size: 17, weight: .semibold))
                .foregroundStyle(textColor)
                .frame(width: 40, height: 40)
        }
        .buttonStyle(.plain)
    }

    private func updateSelectedSection(with offsets: [PackageSection: CGFloat]) {
        guard !isProgrammaticScroll, !offsets.isEmpty else {
            return
        }

        let threshold: CGFloat = 28
        let visibleSections = offsets
            .filter { $0.value <= threshold }
            .sorted { $0.value > $1.value }

        if let activeSection = visibleSections.first?.key {
            selectedSection = activeSection
        } else if let nearestSection = offsets.min(by: { abs($0.value) < abs($1.value) })?.key {
            selectedSection = nearestSection
        }
    }
}

private struct PackageOptionRow: View {
    let item: PackageItem

    private let textColor = Color(red: 15 / 255, green: 15 / 255, blue: 15 / 255)
    private let secondaryTextColor = Color(red: 84 / 255, green: 84 / 255, blue: 84 / 255)
    private let borderColor = Color(red: 227 / 255, green: 227 / 255, blue: 227 / 255)

    var body: some View {
        HStack(spacing: 16) {
            RoundedRectangle(cornerRadius: 1.5, style: .continuous)
                .stroke(Color(red: 84 / 255, green: 84 / 255, blue: 84 / 255), lineWidth: 1.4)
                .frame(width: 18, height: 18)

            VStack(alignment: .leading, spacing: 4) {
                Text(item.title)
                    .font(.openSauceSemibold(size: 15))
                    .foregroundStyle(textColor)
                    .lineLimit(1)

                Text(item.price)
                    .font(.openSauceRegular(size: 12))
                    .foregroundStyle(secondaryTextColor)
            }
            .frame(maxWidth: .infinity, alignment: .leading)

            Button {} label: {
                HStack(spacing: 10) {
                    Text(item.variant)
                        .font(.openSauceSemibold(size: 14))
                        .foregroundStyle(textColor)
                        .lineLimit(1)
                        .minimumScaleFactor(0.82)

                    Image(systemName: "chevron.down")
                        .font(.system(size: 12, weight: .semibold))
                        .foregroundStyle(textColor)
                }
                .padding(.horizontal, 14)
                .frame(height: 38)
                .background(.white, in: RoundedRectangle(cornerRadius: 8, style: .continuous))
                .overlay {
                    RoundedRectangle(cornerRadius: 8, style: .continuous)
                        .stroke(borderColor, lineWidth: 1)
                }
            }
            .buttonStyle(.plain)
        }
        .padding(.horizontal, 16)
        .padding(.vertical, 13)
    }
}

private struct SectionOffsetReader: View {
    let section: PackageSection

    var body: some View {
        GeometryReader { proxy in
            Color.clear
                .preference(
                    key: SectionOffsetPreferenceKey.self,
                    value: [section: proxy.frame(in: .named("packageScroll")).minY]
                )
        }
        .frame(height: 0)
    }
}

private struct SectionOffsetPreferenceKey: PreferenceKey {
    static var defaultValue: [PackageSection: CGFloat] = [:]

    static func reduce(value: inout [PackageSection: CGFloat], nextValue: () -> [PackageSection: CGFloat]) {
        value.merge(nextValue(), uniquingKeysWith: { _, new in new })
    }
}

private enum PackageSection: String, CaseIterable, Identifiable {
    case waxing
    case cleanup
    case manicure
    case pedicure

    var id: Self {
        self
    }

    var title: String {
        switch self {
        case .waxing:
            "Waxing"
        case .cleanup:
            "Cleanup"
        case .manicure:
            "Manicure"
        case .pedicure:
            "Pedicure"
        }
    }

    var scrollID: String {
        "package-section-\(rawValue)"
    }

    var tabWidth: CGFloat {
        switch self {
        case .waxing:
            92
        case .cleanup:
            96
        case .manicure:
            112
        case .pedicure:
            104
        }
    }

    var items: [PackageItem] {
        switch self {
        case .waxing:
            [
                PackageItem(title: "Full legs", price: "₹769", variant: "Chocolate"),
                PackageItem(title: "Back", price: "₹819", variant: "RICA aloe"),
                PackageItem(title: "Stomach", price: "₹819", variant: "Honey"),
                PackageItem(title: "Half legs", price: "₹424", variant: "Honey"),
                PackageItem(title: "Full body", price: "₹2,219", variant: "Honey"),
                PackageItem(title: "Underarms", price: "₹99", variant: "RICA"),
                PackageItem(title: "Bikini line", price: "₹499", variant: "Forest essentials"),
                PackageItem(title: "Full body wax", price: "₹999", variant: "Button"),
                PackageItem(title: "Half legs", price: "₹424", variant: "Honey")
            ]
        case .cleanup:
            [
                PackageItem(title: "Fruit cleanup", price: "₹599", variant: "Glow"),
                PackageItem(title: "Detan cleanup", price: "₹699", variant: "O3+"),
                PackageItem(title: "Acne control cleanup", price: "₹849", variant: "Sensi"),
                PackageItem(title: "Hydrating cleanup", price: "₹749", variant: "Lotus"),
                PackageItem(title: "Brightening cleanup", price: "₹899", variant: "RICA")
            ]
        case .manicure:
            [
                PackageItem(title: "Classic manicure", price: "₹399", variant: "Regular"),
                PackageItem(title: "Crystal spa manicure", price: "₹699", variant: "Premium"),
                PackageItem(title: "Gel polish removal", price: "₹299", variant: "Hands"),
                PackageItem(title: "Nail cut & file", price: "₹149", variant: "Basic"),
                PackageItem(title: "French polish", price: "₹349", variant: "Classic")
            ]
        case .pedicure:
            [
                PackageItem(title: "Classic pedicure", price: "₹499", variant: "Regular"),
                PackageItem(title: "Crystal spa pedicure", price: "₹799", variant: "Premium"),
                PackageItem(title: "Heel peel treatment", price: "₹999", variant: "Intense"),
                PackageItem(title: "Foot massage", price: "₹349", variant: "20 mins"),
                PackageItem(title: "Detan pedicure", price: "₹699", variant: "O3+"),
                PackageItem(title: "Luxury spa pedicure", price: "₹1,099", variant: "RICA"),
                PackageItem(title: "Gel polish removal", price: "₹299", variant: "Feet"),
                PackageItem(title: "Nail cut & file", price: "₹149", variant: "Basic"),
                PackageItem(title: "French polish", price: "₹349", variant: "Classic"),
                PackageItem(title: "Callus care", price: "₹599", variant: "Intense"),
                PackageItem(title: "Foot scrub", price: "₹249", variant: "Coffee"),
                PackageItem(title: "Paraffin wax treatment", price: "₹799", variant: "Moisture"),
                PackageItem(title: "Express pedicure", price: "₹399", variant: "Quick"),
                PackageItem(title: "Aroma pedicure", price: "₹899", variant: "Lavender")
            ]
        }
    }
}

private struct PackageItem: Identifiable {
    let id = UUID()
    let title: String
    let price: String
    let variant: String
}

#Preview {
    TabSwitchInteractionPrototypeScreen()
}
