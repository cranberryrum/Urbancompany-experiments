import SwiftUI

struct FacialFilterInteractionScreen: View {
    @Environment(\.dismiss) private var dismiss
    @State private var selectedCategory = "Packages"
    @State private var selectedFilters: Set<String> = []
    @State private var scrollOffset: CGFloat = 0
    @State private var isExploringFilters = false
    @State private var showAnimationSheet = false
    @State private var emilModeOn = false
    @Namespace private var filterChipNamespace

    private let ink = Color(hex: 0x0F0F0F)
    private let secondary = Color(hex: 0x545454)
    private let separator = Color(hex: 0xEDEDED)
    private let purple = Color(hex: 0x6E42E5)

    private let categories = FacialFilterData.categories
    private let primaryFilters = [
        FacialFilterOption(key: "primary-0", title: "Dry skin"),
        FacialFilterOption(key: "primary-1", title: "Dullness"),
        FacialFilterOption(key: "primary-2", title: "Dark spots"),
        FacialFilterOption(key: "primary-3", title: "O3+"),
        FacialFilterOption(key: "primary-4", title: "Glowing"),
        FacialFilterOption(key: "primary-5", title: "Tan removal"),
        FacialFilterOption(key: "primary-6", title: "Hydrating"),
        FacialFilterOption(key: "primary-7", title: "Deep clean")
    ]
    private let exploratoryFilters = [
        FacialFilterOption(key: "exploratory-0", title: "De-tan"),
        FacialFilterOption(key: "exploratory-1", title: "Sensitive skin"),
        FacialFilterOption(key: "exploratory-2", title: "Vitamin C"),
        FacialFilterOption(key: "exploratory-3", title: "Oil control"),
        FacialFilterOption(key: "exploratory-4", title: "Anti-aging"),
        FacialFilterOption(key: "exploratory-5", title: "Blackheads"),
        FacialFilterOption(key: "exploratory-6", title: "Brightening"),
        FacialFilterOption(key: "exploratory-7", title: "Pore cleanse"),
        FacialFilterOption(key: "exploratory-8", title: "Acne control")
    ]
    private let sections = FacialFilterData.sections

    private var categoryCollapseProgress: CGFloat {
        min(max(scrollOffset / 56, 0), 1)
    }

    private var shouldPinSelectedFilters: Bool {
        scrollOffset > 18 && !selectedFilters.isEmpty
    }

    private var topRowFilters: [FacialFilterOption] {
        guard shouldPinSelectedFilters else {
            return primaryFilters
        }

        let allFilters = primaryFilters + exploratoryFilters
        let selected = allFilters.filter { selectedFilters.contains($0.key) }
        let unselectedPrimary = primaryFilters.filter { !selectedFilters.contains($0.key) }
        return selected + unselectedPrimary
    }

    private var bottomRowFilters: [FacialFilterOption] {
        guard shouldPinSelectedFilters else {
            return exploratoryFilters
        }

        return exploratoryFilters.filter { !selectedFilters.contains($0.key) }
    }

    init() {
        OpenSauceOneFont.preload()
    }

    var body: some View {
        ZStack(alignment: .top) {
            Color.white.ignoresSafeArea()

            VStack(spacing: 0) {
                serviceHeader

                ScrollViewReader { proxy in
                    ScrollView(showsIndicators: false) {
                        LazyVStack(alignment: .leading, spacing: 0, pinnedViews: [.sectionHeaders]) {
                            scrollOffsetProbe

                            Section {
                                listContent
                            } header: {
                                stickyNavigation(proxy: proxy)
                            }
                        }
                    }
                    .coordinateSpace(name: "facial-scroll")
                    .onPreferenceChange(FacialScrollOffsetPreferenceKey.self) { offset in
                        scrollOffset = max(0, -offset)
                    }
                }
            }
        }
        .sheet(isPresented: $showAnimationSheet) {
            EmilAnimationSheet(emilModeOn: $emilModeOn)
                .presentationDetents([.height(172)])
                .presentationDragIndicator(.visible)
        }
        .toolbar(.hidden, for: .navigationBar)
        .background(.white)
    }

    private var scrollOffsetProbe: some View {
        GeometryReader { proxy in
            Color.clear
                .preference(
                    key: FacialScrollOffsetPreferenceKey.self,
                    value: proxy.frame(in: .named("facial-scroll")).minY
                )
        }
        .frame(height: 0)
    }

    private var serviceHeader: some View {
        VStack(spacing: 0) {
            HStack(spacing: 12) {
                Button {
                    dismiss()
                } label: {
                    Image(systemName: "chevron.left")
                        .font(.system(size: 18, weight: .medium))
                        .foregroundStyle(ink)
                        .frame(width: 36, height: 36)
                }
                .buttonStyle(.plain)

                VStack(alignment: .leading, spacing: 4) {
                    Text("Salon Prime")
                        .font(.openSauceSemibold(size: 16))
                        .foregroundStyle(ink)
                        .frame(height: 24, alignment: .leading)

                    HStack(spacing: 4) {
                        Image(systemName: "clock.fill")
                            .font(.system(size: 9, weight: .bold))
                        Text("Earliest slot: Fri, 3:00 PM")
                            .font(.openSauceRegular(size: 10))
                    }
                    .foregroundStyle(secondary)
                    .frame(height: 14)
                }

                Spacer(minLength: 0)

                Image(systemName: "magnifyingglass")
                    .font(.system(size: 21, weight: .regular))
                    .frame(width: 36, height: 36)

                Button {
                    showAnimationSheet = true
                } label: {
                    Image(systemName: "square.and.arrow.up")
                        .font(.system(size: 20, weight: .semibold))
                        .foregroundStyle(ink)
                        .frame(width: 36, height: 36)
                }
                .buttonStyle(.plain)
            }
            .padding(.horizontal, 8)
            .padding(.vertical, 12)

            Rectangle()
                .fill(separator)
                .frame(height: 1)
        }
        .background(.white)
    }

    private func stickyNavigation(proxy: ScrollViewProxy) -> some View {
        VStack(spacing: 0) {
            categoryStrip(proxy: proxy)

            Rectangle()
                .fill(separator)
                .frame(height: 1)

            filterStrip

            Rectangle()
                .fill(separator)
                .frame(height: 1)
        }
        .background(.white)
        .zIndex(2)
    }

    private func categoryStrip(proxy: ScrollViewProxy) -> some View {
        let progress = categoryCollapseProgress
        let imageSize = 48 * (1 - progress)
        let imageOpacity = Double(1 - progress)
        let itemSpacing = 8 * (1 - progress)
        let topPadding = 16 - (8 * progress)
        let rowHeight = 98 - (56 * progress)

        return ScrollView(.horizontal, showsIndicators: false) {
            HStack(alignment: .top, spacing: 0) {
                ForEach(categories) { category in
                    Button {
                        selectedCategory = category.title
                        withAnimation(.snappy(duration: 0.45)) {
                            proxy.scrollTo(category.anchor, anchor: .top)
                        }
                    } label: {
                        VStack(spacing: itemSpacing) {
                            if imageSize > 0.5 {
                                Image(category.imageName)
                                    .resizable()
                                    .scaledToFill()
                                    .frame(width: imageSize, height: imageSize)
                                    .clipShape(RoundedRectangle(cornerRadius: 4, style: .continuous))
                                    .opacity(imageOpacity)
                                    .scaleEffect(1 - progress, anchor: .center)
                            }

                            Text(category.shortTitle)
                                .font(selectedCategory == category.title ? .openSauceSemibold(size: 12) : .openSauceRegular(size: 12))
                                .foregroundStyle(selectedCategory == category.title ? ink : secondary)
                                .lineLimit(1)
                                .frame(width: 80)

                            Rectangle()
                                .fill(selectedCategory == category.title ? ink : .clear)
                                .frame(height: 2)
                        }
                        .frame(width: 80)
                        .padding(.top, topPadding)
                    }
                    .buttonStyle(.plain)
                }
            }
            .padding(.trailing, 8)
        }
        .frame(height: rowHeight)
        .background(.white)
    }

    private var filterStrip: some View {
        return ScrollView(.horizontal, showsIndicators: false) {
            VStack(alignment: .leading, spacing: 0) {
                HStack(spacing: 8) {
                    Button {
                        selectedFilters.removeAll()
                    } label: {
                        Image(systemName: "slider.horizontal.3")
                            .font(.system(size: 15, weight: .regular))
                            .foregroundStyle(secondary)
                            .frame(width: 40, height: 32)
                            .background(.white, in: RoundedRectangle(cornerRadius: 8, style: .continuous))
                            .overlay(filterBorder(false))
                    }
                    .buttonStyle(.plain)

                    ForEach(topRowFilters) { filter in
                        filterChip(filter)
                    }
                }

                if emilModeOn && !bottomRowFilters.isEmpty {
                    // Emil mode: frame collapses to 0 when hidden so first row stays
                    // at correct padding; chips stagger in on reveal
                    HStack(spacing: 8) {
                        ForEach(Array(bottomRowFilters.enumerated()), id: \.element.id) { index, filter in
                            filterChip(filter)
                                .opacity(isExploringFilters ? 1 : 0)
                                .blur(radius: isExploringFilters ? 0 : 3)
                                .scaleEffect(isExploringFilters ? 1.0 : 0.9, anchor: .center)
                                .offset(y: isExploringFilters ? 0 : -6)
                                .animation(
                                    .spring(duration: 0.3, bounce: 0.1).delay(Double(index) * 0.04),
                                    value: isExploringFilters
                                )
                        }
                    }
                    .padding(.vertical, 8)
                    .frame(height: isExploringFilters ? 48 : 0, alignment: .top)
                    .clipped()
                } else if isExploringFilters && !bottomRowFilters.isEmpty {
                    // Original: whole-row transition
                    HStack(spacing: 8) {
                        ForEach(bottomRowFilters) { filter in
                            filterChip(filter)
                        }
                    }
                    .padding(.top, 8)
                    .transition(.filterRowReveal())
                }
            }
            .padding(.horizontal, 16)
            .padding(.vertical, 10)
        }
        .onScrollGeometryChange(for: CGFloat.self) { geometry in
            geometry.contentOffset.x
        } action: { _, offset in
            withAnimation(emilModeOn ? .easeOut(duration: 0.24) : .easeInOut(duration: 0.38)) {
                isExploringFilters = offset > 4
            }
        }
        .frame(height: isExploringFilters ? 100 : 52)
        .background(.white)
        .animation(emilModeOn ? .easeOut(duration: 0.24) : .easeInOut(duration: 0.38), value: isExploringFilters)
        .animation(emilModeOn ? .spring(duration: 0.28, bounce: 0.05) : .easeIn(duration: 0.46), value: shouldPinSelectedFilters)
        .animation(emilModeOn ? .spring(duration: 0.28, bounce: 0.05) : .easeIn(duration: 0.46), value: selectedFilters)
    }

    private func filterChip(_ filter: FacialFilterOption) -> some View {
        let isSelected = selectedFilters.contains(filter.key)

        return Button {
            withAnimation(emilModeOn ? .spring(duration: 0.3, bounce: 0.1) : .easeIn(duration: 0.46)) {
                if isSelected {
                    selectedFilters.remove(filter.key)
                } else {
                    selectedFilters.insert(filter.key)
                }
            }
        } label: {
            Text(filter.title)
                .font(.openSauceRegular(size: 13))
                .foregroundStyle(isSelected ? purple : secondary)
                .padding(.horizontal, 13)
                .frame(height: 32)
                .background(isSelected ? purple.opacity(0.08) : .white, in: RoundedRectangle(cornerRadius: 8, style: .continuous))
                .overlay(filterBorder(isSelected))
        }
        .buttonStyle(.plain)
        .matchedGeometryEffect(id: filter.key, in: filterChipNamespace)
    }

    private func filterBorder(_ selected: Bool) -> some View {
        RoundedRectangle(cornerRadius: 8, style: .continuous)
            .stroke(selected ? purple.opacity(0.35) : Color(hex: 0xDDDDDD), lineWidth: 1)
    }

    private var listContent: some View {
        VStack(alignment: .leading, spacing: 0) {
            ForEach(sections) { section in
                VStack(alignment: .leading, spacing: 16) {
                    Text(section.title)
                        .font(.openSauceBold(size: 20))
                        .foregroundStyle(ink)
                        .padding(.horizontal, 16)
                        .padding(.top, 27)

                    if let banner = section.banner {
                        FacialBannerCard(banner: banner)
                            .padding(.horizontal, 16)
                    }

                    VStack(spacing: 0) {
                        ForEach(section.items) { item in
                            FacialSKUListItem(item: item)

                            if item.id != section.items.last?.id {
                                Divider()
                                    .padding(.horizontal, 16)
                            }
                        }
                    }
                }
                .id(section.anchor)
            }
        }
        .padding(.bottom, 28)
    }
}

private struct FacialBannerCard: View {
    let banner: FacialBanner

    var body: some View {
        ZStack(alignment: .leading) {
            if let localImageName = banner.localImageName {
                Image(localImageName)
                    .resizable()
                    .scaledToFill()
            } else {
                LinearGradient(colors: banner.gradient, startPoint: .leading, endPoint: .trailing)

                RemoteFigmaImage(url: banner.imageURL)
                    .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .trailing)
                    .opacity(0.96)

                VStack(alignment: .leading, spacing: 18) {
                    Text("NEW LAUNCH")
                        .font(.openSauceSemibold(size: 10))
                        .foregroundStyle(.white)
                        .padding(.horizontal, 8)
                        .frame(height: 20)
                        .background(Color.black.opacity(0.45), in: RoundedRectangle(cornerRadius: 3, style: .continuous))

                    Text(banner.title)
                        .font(.openSauceBold(size: 24))
                        .foregroundStyle(Color(hex: 0x15242A))
                        .lineSpacing(1)
                        .fixedSize(horizontal: false, vertical: true)
                        .frame(width: 150, alignment: .leading)

                    Text(banner.caption)
                        .font(.openSauceSemibold(size: 9))
                        .foregroundStyle(Color(hex: 0x334247))
                        .lineSpacing(1)
                        .frame(width: 126, alignment: .leading)
                }
                .padding(.leading, 14)
                .padding(.vertical, 10)
            }
        }
        .frame(height: 181)
        .clipShape(RoundedRectangle(cornerRadius: 8, style: .continuous))
    }
}

private struct FacialSKUListItem: View {
    let item: FacialSKUFilterItem

    private let ink = Color(hex: 0x0F0F0F)
    private let secondary = Color(hex: 0x545454)
    private let purple = Color(hex: 0x6E42E5)

    var body: some View {
        HStack(alignment: .top, spacing: 24) {
            VStack(alignment: .leading, spacing: 12) {
                VStack(alignment: .leading, spacing: 4) {
                    Text(item.title)
                        .font(.openSauceSemibold(size: 16))
                        .foregroundStyle(ink)
                        .lineSpacing(2)
                        .fixedSize(horizontal: false, vertical: true)

                    HStack(spacing: 4) {
                        Image(systemName: "star.fill")
                            .font(.system(size: 10, weight: .semibold))
                        Text("4.8 (2.7 lakhs)")
                            .font(.openSauceRegular(size: 12))
                            .overlay(alignment: .bottom) {
                                Rectangle()
                                    .stroke(style: StrokeStyle(lineWidth: 0.8, dash: [2, 2]))
                                    .foregroundStyle(Color(hex: 0x757575))
                                    .frame(height: 1)
                                    .offset(y: 2)
                            }
                    }
                    .foregroundStyle(secondary)

                    HStack(spacing: 0) {
                        Text(item.price)
                            .foregroundStyle(ink)
                        Text("  •  \(item.duration)")
                            .foregroundStyle(secondary)
                    }
                    .font(.openSauceRegular(size: 12))
                }

                VStack(alignment: .leading, spacing: 8) {
                    ForEach(item.details, id: \.self) { detail in
                        HStack(alignment: .top, spacing: 8) {
                            Text("•")
                            Text(detail)
                                .fixedSize(horizontal: false, vertical: true)
                        }
                        .font(.openSauceRegular(size: 12))
                        .foregroundStyle(secondary)
                        .lineSpacing(4)
                    }
                }

                Button {} label: {
                    Text("View details")
                        .font(.openSauceSemibold(size: 14))
                        .foregroundStyle(purple)
                        .frame(height: 36)
                }
                .buttonStyle(.plain)
            }
            .frame(maxWidth: .infinity, alignment: .leading)

            VStack(spacing: 0) {
                Spacer()
                    .frame(height: 24)

                ZStack(alignment: .top) {
                    productImage
                        .frame(width: 96, height: 96)
                        .background(Color(hex: 0xECEAE6))
                        .clipShape(RoundedRectangle(cornerRadius: 8, style: .continuous))

                    Button {} label: {
                        Text("Add")
                            .font(.openSauceSemibold(size: 14))
                            .foregroundStyle(purple)
                            .frame(width: 80, height: 32)
                            .background(.white, in: RoundedRectangle(cornerRadius: 8, style: .continuous))
                            .overlay {
                                RoundedRectangle(cornerRadius: 8, style: .continuous)
                                    .stroke(Color(hex: 0xEDEDED), lineWidth: 1)
                            }
                    }
                    .buttonStyle(.plain)
                    .offset(y: 80)
                }
                .frame(width: 96, height: 112, alignment: .top)
            }
        }
        .padding(.horizontal, 16)
        .padding(.vertical, 16)
    }

    @ViewBuilder
    private var productImage: some View {
        if let localImageName = item.localImageName {
            Image(localImageName)
                .resizable()
                .scaledToFill()
        } else {
            RemoteFigmaImage(url: item.imageURL)
        }
    }
}

private struct FacialScrollOffsetPreferenceKey: PreferenceKey {
    static var defaultValue: CGFloat = 0

    static func reduce(value: inout CGFloat, nextValue: () -> CGFloat) {
        value = nextValue()
    }
}

private struct FilterRowRevealModifier: ViewModifier {
    let progress: CGFloat
    let blurRadius: CGFloat

    func body(content: Content) -> some View {
        content
            .opacity(progress)
            .blur(radius: (1 - progress) * blurRadius)
            .offset(y: (1 - progress) * -6)
    }
}

private extension AnyTransition {
    static func filterRowReveal(blurRadius: CGFloat = 8) -> AnyTransition {
        .asymmetric(
            insertion: .modifier(
                active: FilterRowRevealModifier(progress: 0, blurRadius: blurRadius),
                identity: FilterRowRevealModifier(progress: 1, blurRadius: blurRadius)
            ),
            removal: .opacity
        )
    }
}

private struct RemoteFigmaImage: View {
    let url: URL

    var body: some View {
        AsyncImage(url: url) { phase in
            switch phase {
            case .success(let image):
                image
                    .resizable()
                    .scaledToFill()
            default:
                LinearGradient(
                    colors: [Color(hex: 0xF5E5DC), Color(hex: 0xDCECF3)],
                    startPoint: .topLeading,
                    endPoint: .bottomTrailing
                )
            }
        }
        .clipped()
    }
}

private struct FacialCategory: Identifiable {
    let title: String
    let shortTitle: String
    let imageName: String
    let anchor: String

    var id: String { title }
}

private struct FacialFilterOption: Identifiable {
    let key: String
    let title: String

    var id: String { key }
}

private struct FacialSection: Identifiable {
    let title: String
    let anchor: String
    let banner: FacialBanner?
    let items: [FacialSKUFilterItem]

    var id: String { title }
}

private struct FacialBanner {
    let title: String
    let caption: String
    let localImageName: String?
    let imageURL: URL
    let gradient: [Color]

    init(
        title: String,
        caption: String,
        localImageName: String? = nil,
        imageURL: URL,
        gradient: [Color]
    ) {
        self.title = title
        self.caption = caption
        self.localImageName = localImageName
        self.imageURL = imageURL
        self.gradient = gradient
    }
}

private struct FacialSKUFilterItem: Identifiable {
    let id = UUID()
    let title: String
    let price: String
    let duration: String
    let details: [String]
    let localImageName: String?
    let imageURL: URL

    init(
        title: String,
        price: String,
        duration: String,
        details: [String],
        localImageName: String? = nil,
        imageURL: URL
    ) {
        self.title = title
        self.price = price
        self.duration = duration
        self.details = details
        self.localImageName = localImageName
        self.imageURL = imageURL
    }
}

private enum FacialFilterData {
    static let categories = [
        FacialCategory(title: "Packages", shortTitle: "Packages", imageName: "FacialTabPackages", anchor: "packages"),
        FacialCategory(title: "Waxing", shortTitle: "Waxing", imageName: "FacialTabWaxing", anchor: "waxing"),
        FacialCategory(title: "Facials & cleanup", shortTitle: "Facials & cl...", imageName: "FacialTabFace", anchor: "facials"),
        FacialCategory(title: "Manicure", shortTitle: "Manicure", imageName: "FacialTabManicure", anchor: "manicure"),
        FacialCategory(title: "Threading", shortTitle: "Threading", imageName: "FacialTabThreading", anchor: "threading")
    ]

    static let sections = [
        FacialSection(
            title: "Korean facial",
            anchor: "packages",
            banner: FacialBanner(
                title: "Boost\nyour skin's\nmoisture",
                caption: "Papaya Extracts exfoliate\n& renew skin surface",
                localImageName: "KoreanGlassHydrationFacialSKU",
                imageURL: asset("2ac2021a-c5a3-4dab-baf4-00f90f5b436b"),
                gradient: [Color(hex: 0xB9DCEA), Color(hex: 0x8EC8DD)]
            ),
            items: [
                FacialSKUFilterItem(
                    title: "Korean Glass Hydration Facial",
                    price: "₹1,699",
                    duration: "1 hr 20 mins",
                    details: [
                        "Boosts collagen & deeply hydrates the skin",
                        "10 mins of shoulder, leg & back massage included"
                    ],
                    localImageName: "FacialTabPackages",
                    imageURL: asset("0b6169e4-007b-46c4-92d3-c625dcebe466")
                ),
                FacialSKUFilterItem(
                    title: "Korean Rice Water Facial",
                    price: "₹1,599",
                    duration: "1 hr 10 mins",
                    details: [
                        "Rice water enriched formula for ageless glow",
                        "Hydrates tired skin and softens fine lines"
                    ],
                    localImageName: "FacialTabFace",
                    imageURL: asset("9ee58158-4f0e-48d2-956e-d5c5352b552e")
                )
            ]
        ),
        FacialSection(
            title: "Facials & cleanup",
            anchor: "facials",
            banner: nil,
            items: [
                FacialSKUFilterItem(
                    title: "O3+ Shine & Glow Facial",
                    price: "₹1,499",
                    duration: "1 hr",
                    details: [
                        "Vitamin B5 and jojoba oil to reduce pigmentation and brighten skin",
                        "Suitable for all skin types"
                    ],
                    imageURL: asset("e9f7ca36-b5ca-4498-a92e-2a0e064ffaa8")
                ),
                FacialSKUFilterItem(
                    title: "O3+ Tan Clear Cleanup",
                    price: "₹900",
                    duration: "40 mins",
                    details: [
                        "Witch Hazel and grape oil extract to clarify skin and reduce tan",
                        "Suitable for oily skin"
                    ],
                    imageURL: asset("7f988eee-3261-4895-a625-a9245dbc3ebe")
                )
            ]
        ),
        FacialSection(
            title: "Waxing",
            anchor: "waxing",
            banner: nil,
            items: [
                FacialSKUFilterItem(
                    title: "Sara Fruit Cleanup",
                    price: "₹900",
                    duration: "40 mins",
                    details: [
                        "Citrus extracts for skin nourishment and protection from UV damage",
                        "Suitable for all skin types"
                    ],
                    imageURL: asset("e17ca723-524f-4d17-a9cf-ca1bfa843490")
                ),
                FacialSKUFilterItem(
                    title: "Elysian Pinacolada Hydration Cleanup",
                    price: "₹900",
                    duration: "40 mins",
                    details: [
                        "Enriched with Avocado oil to replenish skin and boost hydration",
                        "Suitable for all skin types"
                    ],
                    imageURL: asset("606fe428-fdfa-4f08-838a-5edbf040f42b")
                )
            ]
        ),
        FacialSection(
            title: "Manicure",
            anchor: "manicure",
            banner: nil,
            items: [
                FacialSKUFilterItem(
                    title: "Classic Manicure",
                    price: "₹599",
                    duration: "35 mins",
                    details: ["Cuticle care, hand massage and nail shaping", "Best paired with a cleanup"],
                    imageURL: asset("97c235f3-00bc-4b3b-ad5f-c79aae489548")
                )
            ]
        ),
        FacialSection(
            title: "Threading",
            anchor: "threading",
            banner: nil,
            items: [
                FacialSKUFilterItem(
                    title: "Threading refresh",
                    price: "₹149",
                    duration: "10 mins",
                    details: ["Quick brow cleanup by trained professionals", "Can be added with any facial package"],
                    imageURL: asset("b7ed6523-2527-4954-ace3-f7b41e1f5ca2")
                ),
                FacialSKUFilterItem(
                    title: "Upper lip threading",
                    price: "₹79",
                    duration: "5 mins",
                    details: ["Fast finishing for small areas", "Gentle technique for sensitive skin"],
                    imageURL: asset("81effc43-917d-4fde-a05a-92ddb955a14d")
                )
            ]
        )
    ]

    private static func asset(_ id: String) -> URL {
        URL(string: "https://www.figma.com/api/mcp/asset/\(id)")!
    }
}

private extension Color {
    init(hex: UInt32) {
        self.init(
            red: Double((hex >> 16) & 0xFF) / 255,
            green: Double((hex >> 8) & 0xFF) / 255,
            blue: Double(hex & 0xFF) / 255
        )
    }
}

private struct EmilAnimationSheet: View {
    @Binding var emilModeOn: Bool

    private let ink = Color(hex: 0x0F0F0F)
    private let secondary = Color(hex: 0x545454)
    private let purple = Color(hex: 0x6E42E5)

    var body: some View {
        VStack(alignment: .leading, spacing: 0) {
            HStack(alignment: .center, spacing: 16) {
                VStack(alignment: .leading, spacing: 6) {
                    Text("Emil's animation skill")
                        .font(.openSauceBold(size: 17))
                        .foregroundStyle(ink)

                    Text(emilModeOn
                        ? "Springs · 3pt blur · stagger · tight scope"
                        : "easeIn · 8pt blur · simultaneous · broad scope")
                        .font(.openSauceRegular(size: 13))
                        .foregroundStyle(secondary)
                        .animation(.none, value: emilModeOn)
                }

                Spacer()

                Toggle("", isOn: $emilModeOn)
                    .tint(purple)
                    .labelsHidden()
            }
            .padding(.horizontal, 24)
            .padding(.top, 32)
            .padding(.bottom, 20)

            Rectangle()
                .fill(Color(hex: 0xEDEDED))
                .frame(height: 1)
                .padding(.horizontal, 24)

            HStack(spacing: 8) {
                Image(systemName: emilModeOn ? "checkmark.circle.fill" : "circle")
                    .font(.system(size: 13, weight: .semibold))
                    .foregroundStyle(emilModeOn ? purple : secondary)

                Text(emilModeOn
                    ? "Scroll the filter row to see chips drop in with stagger"
                    : "Scroll the filter row right to reveal the second row")
                    .font(.openSauceRegular(size: 13))
                    .foregroundStyle(secondary)
                    .animation(.none, value: emilModeOn)
            }
            .padding(.horizontal, 24)
            .padding(.top, 16)
        }
    }
}

#Preview {
    FacialFilterInteractionScreen()
}
