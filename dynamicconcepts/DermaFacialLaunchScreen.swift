import SwiftUI

struct DermaFacialLaunchScreen: View {
    @Environment(\.dismiss) private var dismiss
    @State private var selectedConcern = "All"

    private let backgroundColor = Color(red: 245 / 255, green: 250 / 255, blue: 249 / 255)
    private let inkColor = Color(red: 18 / 255, green: 37 / 255, blue: 43 / 255)
    private let mutedColor = Color(red: 91 / 255, green: 109 / 255, blue: 114 / 255)
    private let mintColor = Color(red: 86 / 255, green: 174 / 255, blue: 154 / 255)
    private let blueColor = Color(red: 71 / 255, green: 136 / 255, blue: 191 / 255)
    private let blushColor = Color(red: 238 / 255, green: 191 / 255, blue: 181 / 255)
    private let lineColor = Color(red: 221 / 255, green: 234 / 255, blue: 232 / 255)

    private let concerns = ["All", "Acne", "Pigmentation", "Dryness", "Aging"]
    private let steps = [
        FacialStep(icon: "drop.fill", title: "Cleanse", detail: "Skin is assessed and prepared with a gentle medical-grade cleanse."),
        FacialStep(icon: "sparkles", title: "Exfoliate", detail: "Dead cells are lifted with controlled microdermabrasion or enzyme polishing."),
        FacialStep(icon: "wand.and.rays", title: "Treat", detail: "Targeted actives and LED or oxygen therapy address the main concern."),
        FacialStep(icon: "leaf.fill", title: "Hydrate", detail: "Barrier-supporting serums seal in calm, lasting glow.")
    ]

    private let benefits = [
        Benefit(icon: "scope", title: "Targeted treatments", detail: "Plans are built around acne, pigmentation, wrinkles, dullness, or sensitivity."),
        Benefit(icon: "checkmark.shield.fill", title: "Safe for sensitive skin", detail: "Intensity and ingredients are tailored to your skin type and tolerance."),
        Benefit(icon: "sun.max.fill", title: "Visible results", detail: "Expect a fresh glow immediately and smoother texture with regular sessions."),
        Benefit(icon: "bandage.fill", title: "Non-invasive", detail: "No needles or injections, just professional tools and active ingredients.")
    ]

    private let facialTypes = [
        FacialType(title: "Hydration Facial", concern: "Dryness", detail: "Hyaluronic acid, oxygen infusion, and barrier support for tight or flaky skin."),
        FacialType(title: "Brightening Facial", concern: "Pigmentation", detail: "Vitamin C, gentle exfoliation, and LED care for spots and uneven tone."),
        FacialType(title: "Anti-aging Facial", concern: "Aging", detail: "Peptides, firming massage, and red LED therapy for texture and fine lines."),
        FacialType(title: "Acne Treatment Facial", concern: "Acne", detail: "Deep cleansing, blue LED, and calming actives for congested, breakout-prone skin.")
    ]

    private let skus = [
        FacialSKU(title: "Hydration Derma Facial", concern: "Dryness", duration: "50 min", price: "₹2,499", detail: "Deep hydration, oxygen glow, and barrier recovery for dry or dehydrated skin.", accent: Color(red: 94 / 255, green: 166 / 255, blue: 196 / 255)),
        FacialSKU(title: "Acne Treatment Facial", concern: "Acne", duration: "60 min", price: "₹2,999", detail: "Pore cleansing, blue LED support, and soothing actives for breakouts.", accent: Color(red: 92 / 255, green: 174 / 255, blue: 138 / 255)),
        FacialSKU(title: "Brightening Derma Facial", concern: "Pigmentation", duration: "55 min", price: "₹3,199", detail: "Radiance-focused exfoliation and antioxidants for dullness and spots.", accent: Color(red: 226 / 255, green: 165 / 255, blue: 107 / 255)),
        FacialSKU(title: "Anti-aging Derma Facial", concern: "Aging", duration: "70 min", price: "₹3,799", detail: "Peptides, red LED, and firming care for smoother, fresher-looking skin.", accent: Color(red: 176 / 255, green: 128 / 255, blue: 184 / 255))
    ]

    private var filteredSKUs: [FacialSKU] {
        guard selectedConcern != "All" else { return skus }
        return skus.filter { $0.concern == selectedConcern }
    }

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

                    VStack(alignment: .leading, spacing: 22) {
                        heroSection
                        introSection
                        benefitsSection
                        processSection
                        rangeSection
                        expertSection
                        finalCTASection
                    }
                    .padding(.horizontal, 16)
                    .padding(.top, 16)
                    .padding(.bottom, 114)
                }
            }

            bookingBar
        }
        .toolbar(.hidden, for: .navigationBar)
        .background(backgroundColor)
    }

    private var topBar: some View {
        HStack(spacing: 14) {
            Button {
                dismiss()
            } label: {
                Image(systemName: "arrow.left")
                    .font(.system(size: 20, weight: .semibold))
                    .foregroundStyle(inkColor)
                    .frame(width: 44, height: 44)
            }
            .buttonStyle(.plain)

            VStack(alignment: .leading, spacing: 2) {
                Text("Derma facial launch")
                    .font(.openSauceBold(size: 21))
                    .foregroundStyle(inkColor)

                Text("Explainer brochure")
                    .font(.openSauceRegular(size: 12))
                    .foregroundStyle(mutedColor)
            }

            Spacer()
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

    private var heroSection: some View {
        VStack(alignment: .leading, spacing: 18) {
            TreatmentHeroVisual()
                .frame(height: 256)
                .clipShape(RoundedRectangle(cornerRadius: 8, style: .continuous))

            VStack(alignment: .leading, spacing: 10) {
                Text("Revolutionize Your Skin with Derma Facials")
                    .font(.openSauceBold(size: 34))
                    .foregroundStyle(inkColor)
                    .fixedSize(horizontal: false, vertical: true)

                Text("Advanced skincare treatments to address acne, dullness, pigmentation, and more. Safe, effective, and personalized for your skin.")
                    .font(.openSauceRegular(size: 16))
                    .foregroundStyle(mutedColor)
                    .lineSpacing(3)
                    .fixedSize(horizontal: false, vertical: true)
            }

            HStack(spacing: 10) {
                Button {} label: {
                    Label("Book Now", systemImage: "calendar.badge.plus")
                        .font(.openSauceSemibold(size: 15))
                        .foregroundStyle(.white)
                        .frame(maxWidth: .infinity)
                        .frame(height: 50)
                        .background(mintColor, in: RoundedRectangle(cornerRadius: 8, style: .continuous))
                }
                .buttonStyle(.plain)

                Button {} label: {
                    Label("Watch how a Derma Facial works", systemImage: "play.circle.fill")
                        .font(.openSauceSemibold(size: 13))
                        .foregroundStyle(inkColor)
                        .lineLimit(2)
                        .minimumScaleFactor(0.82)
                        .frame(maxWidth: .infinity)
                        .frame(height: 50)
                        .background(.white, in: RoundedRectangle(cornerRadius: 8, style: .continuous))
                        .overlay {
                            RoundedRectangle(cornerRadius: 8, style: .continuous)
                                .stroke(lineColor, lineWidth: 1)
                        }
                }
                .buttonStyle(.plain)
            }
        }
        .padding(16)
        .background(.white, in: RoundedRectangle(cornerRadius: 8, style: .continuous))
    }

    private var introSection: some View {
        brochureSection(title: "What are Derma Facials?") {
            VStack(alignment: .leading, spacing: 16) {
                Text("Derma facials are advanced, medical-grade skincare treatments that combine active ingredients with professional machines such as microdermabrasion, oxygen infusion, and LED therapy. Unlike regular facials, they are more targeted, structured, and personalized to treat specific skin concerns with expert supervision.")
                    .font(.openSauceRegular(size: 15))
                    .foregroundStyle(mutedColor)
                    .lineSpacing(4)
                    .fixedSize(horizontal: false, vertical: true)

                StepFlowView(steps: steps)
            }
        }
    }

    private var benefitsSection: some View {
        brochureSection(title: "Why Choose Derma Facials?") {
            VStack(spacing: 14) {
                BeforeAfterVisual()
                    .frame(height: 190)
                    .clipShape(RoundedRectangle(cornerRadius: 8, style: .continuous))

                ForEach(benefits) { benefit in
                    BenefitRow(benefit: benefit)
                }
            }
        }
    }

    private var processSection: some View {
        brochureSection(title: "How Do Derma Facials Work?") {
            VStack(alignment: .leading, spacing: 16) {
                Text("Each facial combines professional-grade tools with active ingredients to cleanse deeply, deliver treatment into the skin surface, and support long-term skin health. An expert consultation helps match the right facial to your skin type, concern, and comfort level.")
                    .font(.openSauceRegular(size: 15))
                    .foregroundStyle(mutedColor)
                    .lineSpacing(4)
                    .fixedSize(horizontal: false, vertical: true)

                VideoExplainerCard()
                    .frame(height: 202)

                VStack(spacing: 10) {
                    ForEach(facialTypes) { type in
                        FacialTypeRow(type: type)
                    }
                }
            }
        }
    }

    private var rangeSection: some View {
        VStack(alignment: .leading, spacing: 14) {
            VStack(alignment: .leading, spacing: 5) {
                Text("Our Derma Facial Range")
                    .font(.openSauceBold(size: 24))
                    .foregroundStyle(inkColor)

                Text("Explore our professionally crafted Derma Facial options, tailored to your needs.")
                    .font(.openSauceRegular(size: 14))
                    .foregroundStyle(mutedColor)
                    .fixedSize(horizontal: false, vertical: true)
            }

            ScrollView(.horizontal, showsIndicators: false) {
                HStack(spacing: 8) {
                    ForEach(concerns, id: \.self) { concern in
                        Button {
                            selectedConcern = concern
                        } label: {
                            Text(concern)
                                .font(.openSauceSemibold(size: 13))
                                .foregroundStyle(selectedConcern == concern ? .white : inkColor)
                                .padding(.horizontal, 13)
                                .frame(height: 36)
                                .background(selectedConcern == concern ? blueColor : Color.white, in: RoundedRectangle(cornerRadius: 8, style: .continuous))
                                .overlay {
                                    RoundedRectangle(cornerRadius: 8, style: .continuous)
                                        .stroke(selectedConcern == concern ? blueColor : lineColor, lineWidth: 1)
                                }
                        }
                        .buttonStyle(.plain)
                    }
                }
                .padding(.horizontal, 16)
            }
            .padding(.horizontal, -16)

            VStack(spacing: 12) {
                ForEach(filteredSKUs) { sku in
                    SKUCard(sku: sku)
                }
            }
        }
        .padding(16)
        .background(.white, in: RoundedRectangle(cornerRadius: 8, style: .continuous))
    }

    private var expertSection: some View {
        brochureSection(title: "Our Experts' Advice") {
            HStack(alignment: .top, spacing: 14) {
                ExpertPortrait()
                    .frame(width: 88, height: 112)
                    .clipShape(RoundedRectangle(cornerRadius: 8, style: .continuous))

                VStack(alignment: .leading, spacing: 8) {
                    Text("Dr. Nisha Mehra")
                        .font(.openSauceBold(size: 18))
                        .foregroundStyle(inkColor)

                    Text("Certified dermatologist")
                        .font(.openSauceSemibold(size: 12))
                        .foregroundStyle(blueColor)

                    Text("A derma facial works best when the exfoliation, active ingredients, and device intensity are chosen for the skin in front of us. Start with a consultation, then build consistency.")
                        .font(.openSauceRegular(size: 13))
                        .foregroundStyle(mutedColor)
                        .lineSpacing(3)
                        .fixedSize(horizontal: false, vertical: true)
                }
            }

            Button {} label: {
                Label("Consult with an Expert", systemImage: "person.text.rectangle")
                    .font(.openSauceSemibold(size: 15))
                    .foregroundStyle(inkColor)
                    .frame(maxWidth: .infinity)
                    .frame(height: 48)
                    .background(Color(red: 232 / 255, green: 246 / 255, blue: 243 / 255), in: RoundedRectangle(cornerRadius: 8, style: .continuous))
            }
            .buttonStyle(.plain)
        }
    }

    private var finalCTASection: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text("Ready to Transform Your Skin?")
                .font(.openSauceBold(size: 26))
                .foregroundStyle(inkColor)

            Text("Book a derma facial today and experience the difference.")
                .font(.openSauceRegular(size: 15))
                .foregroundStyle(mutedColor)

            HStack(spacing: 10) {
                Button {} label: {
                    Text("Book Now")
                        .font(.openSauceSemibold(size: 15))
                        .foregroundStyle(.white)
                        .frame(maxWidth: .infinity)
                        .frame(height: 48)
                        .background(inkColor, in: RoundedRectangle(cornerRadius: 8, style: .continuous))
                }
                .buttonStyle(.plain)

                Button {} label: {
                    Text("Expert Advice")
                        .font(.openSauceSemibold(size: 15))
                        .foregroundStyle(inkColor)
                        .frame(maxWidth: .infinity)
                        .frame(height: 48)
                        .background(.white.opacity(0.7), in: RoundedRectangle(cornerRadius: 8, style: .continuous))
                        .overlay {
                            RoundedRectangle(cornerRadius: 8, style: .continuous)
                                .stroke(.white, lineWidth: 1)
                        }
                }
                .buttonStyle(.plain)
            }
        }
        .padding(18)
        .background(
            LinearGradient(
                colors: [
                    Color(red: 209 / 255, green: 238 / 255, blue: 229 / 255),
                    Color(red: 222 / 255, green: 236 / 255, blue: 250 / 255),
                    Color(red: 250 / 255, green: 229 / 255, blue: 224 / 255)
                ],
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            ),
            in: RoundedRectangle(cornerRadius: 8, style: .continuous)
        )
    }

    private var bookingBar: some View {
        HStack(spacing: 10) {
            Button {} label: {
                Label("Book Now", systemImage: "calendar")
                    .font(.openSauceSemibold(size: 15))
                    .foregroundStyle(.white)
                    .frame(maxWidth: .infinity)
                    .frame(height: 52)
                    .background(mintColor, in: RoundedRectangle(cornerRadius: 8, style: .continuous))
            }
            .buttonStyle(.plain)

            Button {} label: {
                Image(systemName: "message.fill")
                    .font(.system(size: 18, weight: .semibold))
                    .foregroundStyle(inkColor)
                    .frame(width: 52, height: 52)
                    .background(Color(red: 232 / 255, green: 246 / 255, blue: 243 / 255), in: RoundedRectangle(cornerRadius: 8, style: .continuous))
            }
            .buttonStyle(.plain)
        }
        .padding(.horizontal, 16)
        .padding(.top, 12)
        .padding(.bottom, 28)
        .background(.white)
        .shadow(color: .black.opacity(0.08), radius: 12, x: 0, y: -4)
    }

    private func brochureSection<Content: View>(title: String, @ViewBuilder content: () -> Content) -> some View {
        VStack(alignment: .leading, spacing: 14) {
            Text(title)
                .font(.openSauceBold(size: 24))
                .foregroundStyle(inkColor)
                .fixedSize(horizontal: false, vertical: true)

            content()
        }
        .padding(16)
        .background(.white, in: RoundedRectangle(cornerRadius: 8, style: .continuous))
    }
}

private struct FacialStep: Identifiable {
    let id = UUID()
    let icon: String
    let title: String
    let detail: String
}

private struct Benefit: Identifiable {
    let id = UUID()
    let icon: String
    let title: String
    let detail: String
}

private struct FacialType: Identifiable {
    let id = UUID()
    let title: String
    let concern: String
    let detail: String
}

private struct FacialSKU: Identifiable {
    let id = UUID()
    let title: String
    let concern: String
    let duration: String
    let price: String
    let detail: String
    let accent: Color
}

private struct TreatmentHeroVisual: View {
    var body: some View {
        GeometryReader { proxy in
            ZStack {
                LinearGradient(
                    colors: [
                        Color(red: 220 / 255, green: 241 / 255, blue: 236 / 255),
                        Color(red: 219 / 255, green: 233 / 255, blue: 249 / 255),
                        Color(red: 249 / 255, green: 226 / 255, blue: 220 / 255)
                    ],
                    startPoint: .topLeading,
                    endPoint: .bottomTrailing
                )

                Circle()
                    .fill(Color.white.opacity(0.7))
                    .frame(width: proxy.size.width * 0.55)
                    .offset(x: proxy.size.width * 0.22, y: -proxy.size.height * 0.2)

                RoundedRectangle(cornerRadius: 110, style: .continuous)
                    .fill(Color(red: 236 / 255, green: 199 / 255, blue: 185 / 255))
                    .frame(width: proxy.size.width * 0.42, height: proxy.size.height * 0.58)
                    .rotationEffect(.degrees(-12))
                    .offset(x: -proxy.size.width * 0.18, y: proxy.size.height * 0.05)
                    .overlay {
                        FaceLineArt()
                            .padding(26)
                    }

                VStack(spacing: 10) {
                    ToolCapsule(title: "LED therapy", icon: "lightbulb.max.fill")
                    ToolCapsule(title: "Active serums", icon: "cross.vial.fill")
                    ToolCapsule(title: "Micro polish", icon: "sparkle.magnifyingglass")
                }
                .frame(maxWidth: .infinity, alignment: .trailing)
                .padding(.trailing, 18)

                VStack(alignment: .leading, spacing: 5) {
                    Label("Professional treatment room", systemImage: "checkmark.seal.fill")
                        .font(.openSauceSemibold(size: 12))
                        .foregroundStyle(Color(red: 24 / 255, green: 103 / 255, blue: 89 / 255))

                    Text("Close-up facial care with visible glow")
                        .font(.openSauceBold(size: 16))
                        .foregroundStyle(Color(red: 18 / 255, green: 37 / 255, blue: 43 / 255))
                }
                .padding(12)
                .background(.white.opacity(0.84), in: RoundedRectangle(cornerRadius: 8, style: .continuous))
                .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .bottomLeading)
                .padding(14)
            }
        }
    }
}

private struct FaceLineArt: View {
    var body: some View {
        ZStack {
            Capsule()
                .stroke(Color.white.opacity(0.8), lineWidth: 5)
                .frame(width: 72, height: 112)
                .rotationEffect(.degrees(10))

            Circle()
                .fill(Color(red: 82 / 255, green: 54 / 255, blue: 48 / 255))
                .frame(width: 7, height: 7)
                .offset(x: -13, y: -16)

            Circle()
                .fill(Color(red: 82 / 255, green: 54 / 255, blue: 48 / 255))
                .frame(width: 7, height: 7)
                .offset(x: 17, y: -11)

            Capsule()
                .fill(Color.white.opacity(0.72))
                .frame(width: 42, height: 6)
                .offset(y: 25)
        }
    }
}

private struct ToolCapsule: View {
    let title: String
    let icon: String

    var body: some View {
        Label(title, systemImage: icon)
            .font(.openSauceSemibold(size: 12))
            .foregroundStyle(Color(red: 18 / 255, green: 37 / 255, blue: 43 / 255))
            .padding(.horizontal, 11)
            .frame(height: 34)
            .background(.white.opacity(0.78), in: RoundedRectangle(cornerRadius: 8, style: .continuous))
    }
}

private struct StepFlowView: View {
    let steps: [FacialStep]

    var body: some View {
        VStack(spacing: 10) {
            ForEach(Array(steps.enumerated()), id: \.element.id) { index, step in
                HStack(alignment: .top, spacing: 12) {
                    VStack(spacing: 7) {
                        Image(systemName: step.icon)
                            .font(.system(size: 15, weight: .semibold))
                            .foregroundStyle(.white)
                            .frame(width: 34, height: 34)
                            .background(Color(red: 86 / 255, green: 174 / 255, blue: 154 / 255), in: Circle())

                        if index < steps.count - 1 {
                            Rectangle()
                                .fill(Color(red: 221 / 255, green: 234 / 255, blue: 232 / 255))
                                .frame(width: 2, height: 28)
                        }
                    }

                    VStack(alignment: .leading, spacing: 4) {
                        Text(step.title)
                            .font(.openSauceBold(size: 16))
                            .foregroundStyle(Color(red: 18 / 255, green: 37 / 255, blue: 43 / 255))

                        Text(step.detail)
                            .font(.openSauceRegular(size: 13))
                            .foregroundStyle(Color(red: 91 / 255, green: 109 / 255, blue: 114 / 255))
                            .fixedSize(horizontal: false, vertical: true)
                    }

                    Spacer(minLength: 0)
                }
            }
        }
        .padding(14)
        .background(Color(red: 247 / 255, green: 252 / 255, blue: 251 / 255), in: RoundedRectangle(cornerRadius: 8, style: .continuous))
    }
}

private struct BeforeAfterVisual: View {
    var body: some View {
        HStack(spacing: 0) {
            SkinResultPanel(title: "Before", subtitle: "Dullness + texture", color: Color(red: 229 / 255, green: 205 / 255, blue: 192 / 255), spots: true)
            SkinResultPanel(title: "After", subtitle: "Brighter, hydrated glow", color: Color(red: 246 / 255, green: 214 / 255, blue: 204 / 255), spots: false)
        }
        .overlay(alignment: .center) {
            Circle()
                .fill(.white)
                .frame(width: 42, height: 42)
                .overlay {
                    Image(systemName: "arrow.left.and.right")
                        .font(.system(size: 15, weight: .semibold))
                        .foregroundStyle(Color(red: 71 / 255, green: 136 / 255, blue: 191 / 255))
                }
                .shadow(color: .black.opacity(0.1), radius: 8, x: 0, y: 3)
        }
    }
}

private struct SkinResultPanel: View {
    let title: String
    let subtitle: String
    let color: Color
    let spots: Bool

    var body: some View {
        ZStack {
            color

            Circle()
                .fill(Color.white.opacity(spots ? 0.25 : 0.45))
                .frame(width: 110, height: 110)

            if spots {
                ForEach(0..<8, id: \.self) { index in
                    Circle()
                        .fill(Color(red: 126 / 255, green: 86 / 255, blue: 78 / 255).opacity(0.32))
                        .frame(width: CGFloat([7, 5, 9, 4, 6, 5, 8, 4][index]))
                        .offset(x: CGFloat([-34, -8, 26, 39, 6, -24, 18, -42][index]), y: CGFloat([-25, -4, -20, 9, 26, 31, 38, 9][index]))
                }
            } else {
                Image(systemName: "sparkles")
                    .font(.system(size: 35, weight: .medium))
                    .foregroundStyle(.white.opacity(0.85))
            }

            VStack(alignment: .leading, spacing: 3) {
                Text(title)
                    .font(.openSauceBold(size: 15))
                    .foregroundStyle(Color(red: 18 / 255, green: 37 / 255, blue: 43 / 255))

                Text(subtitle)
                    .font(.openSauceRegular(size: 11))
                    .foregroundStyle(Color(red: 91 / 255, green: 109 / 255, blue: 114 / 255))
                    .lineLimit(2)
            }
            .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .bottomLeading)
            .padding(12)
        }
    }
}

private struct BenefitRow: View {
    let benefit: Benefit

    var body: some View {
        HStack(alignment: .top, spacing: 12) {
            Image(systemName: benefit.icon)
                .font(.system(size: 16, weight: .semibold))
                .foregroundStyle(Color(red: 71 / 255, green: 136 / 255, blue: 191 / 255))
                .frame(width: 34, height: 34)
                .background(Color(red: 232 / 255, green: 242 / 255, blue: 250 / 255), in: RoundedRectangle(cornerRadius: 8, style: .continuous))

            VStack(alignment: .leading, spacing: 4) {
                Text(benefit.title)
                    .font(.openSauceBold(size: 16))
                    .foregroundStyle(Color(red: 18 / 255, green: 37 / 255, blue: 43 / 255))

                Text(benefit.detail)
                    .font(.openSauceRegular(size: 13))
                    .foregroundStyle(Color(red: 91 / 255, green: 109 / 255, blue: 114 / 255))
                    .fixedSize(horizontal: false, vertical: true)
            }

            Spacer(minLength: 0)
        }
    }
}

private struct VideoExplainerCard: View {
    var body: some View {
        ZStack {
            LinearGradient(
                colors: [
                    Color(red: 28 / 255, green: 70 / 255, blue: 78 / 255),
                    Color(red: 76 / 255, green: 145 / 255, blue: 151 / 255),
                    Color(red: 230 / 255, green: 181 / 255, blue: 169 / 255)
                ],
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )

            HStack(spacing: 14) {
                VStack(alignment: .leading, spacing: 9) {
                    Text("Procedure video")
                        .font(.openSauceSemibold(size: 12))
                        .foregroundStyle(.white.opacity(0.82))

                    Text("Cleanse, exfoliate, LED therapy, serum infusion")
                        .font(.openSauceBold(size: 20))
                        .foregroundStyle(.white)
                        .fixedSize(horizontal: false, vertical: true)

                    HStack(spacing: 6) {
                        ForEach(["01", "02", "03", "04"], id: \.self) { item in
                            Text(item)
                                .font(.openSauceSemibold(size: 11))
                                .foregroundStyle(.white)
                                .frame(width: 32, height: 24)
                                .background(.white.opacity(0.18), in: RoundedRectangle(cornerRadius: 6, style: .continuous))
                        }
                    }
                }

                Spacer()

                Circle()
                    .fill(.white)
                    .frame(width: 62, height: 62)
                    .overlay {
                        Image(systemName: "play.fill")
                            .font(.system(size: 23, weight: .bold))
                            .foregroundStyle(Color(red: 71 / 255, green: 136 / 255, blue: 191 / 255))
                            .offset(x: 2)
                    }
            }
            .padding(18)
        }
        .clipShape(RoundedRectangle(cornerRadius: 8, style: .continuous))
    }
}

private struct FacialTypeRow: View {
    let type: FacialType

    var body: some View {
        HStack(alignment: .top, spacing: 10) {
            Text(type.concern)
                .font(.openSauceSemibold(size: 11))
                .foregroundStyle(Color(red: 24 / 255, green: 103 / 255, blue: 89 / 255))
                .padding(.horizontal, 9)
                .frame(height: 28)
                .background(Color(red: 232 / 255, green: 246 / 255, blue: 243 / 255), in: RoundedRectangle(cornerRadius: 8, style: .continuous))

            VStack(alignment: .leading, spacing: 4) {
                Text(type.title)
                    .font(.openSauceBold(size: 15))
                    .foregroundStyle(Color(red: 18 / 255, green: 37 / 255, blue: 43 / 255))

                Text(type.detail)
                    .font(.openSauceRegular(size: 13))
                    .foregroundStyle(Color(red: 91 / 255, green: 109 / 255, blue: 114 / 255))
                    .fixedSize(horizontal: false, vertical: true)
            }

            Spacer(minLength: 0)
        }
        .padding(12)
        .background(Color(red: 247 / 255, green: 252 / 255, blue: 251 / 255), in: RoundedRectangle(cornerRadius: 8, style: .continuous))
    }
}

private struct SKUCard: View {
    let sku: FacialSKU

    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            SKUVisual(accent: sku.accent)
                .frame(height: 116)
                .clipShape(RoundedRectangle(cornerRadius: 8, style: .continuous))

            HStack(alignment: .top) {
                VStack(alignment: .leading, spacing: 5) {
                    Text(sku.title)
                        .font(.openSauceBold(size: 18))
                        .foregroundStyle(Color(red: 18 / 255, green: 37 / 255, blue: 43 / 255))
                        .fixedSize(horizontal: false, vertical: true)

                    Text(sku.detail)
                        .font(.openSauceRegular(size: 13))
                        .foregroundStyle(Color(red: 91 / 255, green: 109 / 255, blue: 114 / 255))
                        .fixedSize(horizontal: false, vertical: true)
                }

                Spacer(minLength: 8)

                Text(sku.price)
                    .font(.openSauceBold(size: 16))
                    .foregroundStyle(sku.accent)
                    .lineLimit(1)
            }

            HStack(spacing: 8) {
                Label(sku.concern, systemImage: "target")
                Label(sku.duration, systemImage: "clock")
            }
            .font(.openSauceSemibold(size: 12))
            .foregroundStyle(Color(red: 91 / 255, green: 109 / 255, blue: 114 / 255))

            HStack(spacing: 10) {
                Button {} label: {
                    Text("Book Now")
                        .font(.openSauceSemibold(size: 14))
                        .foregroundStyle(.white)
                        .frame(maxWidth: .infinity)
                        .frame(height: 42)
                        .background(sku.accent, in: RoundedRectangle(cornerRadius: 8, style: .continuous))
                }
                .buttonStyle(.plain)

                Button {} label: {
                    Text("Learn More")
                        .font(.openSauceSemibold(size: 14))
                        .foregroundStyle(Color(red: 18 / 255, green: 37 / 255, blue: 43 / 255))
                        .frame(maxWidth: .infinity)
                        .frame(height: 42)
                        .background(.white, in: RoundedRectangle(cornerRadius: 8, style: .continuous))
                        .overlay {
                            RoundedRectangle(cornerRadius: 8, style: .continuous)
                                .stroke(Color(red: 221 / 255, green: 234 / 255, blue: 232 / 255), lineWidth: 1)
                        }
                }
                .buttonStyle(.plain)
            }
        }
        .padding(12)
        .background(Color(red: 250 / 255, green: 253 / 255, blue: 252 / 255), in: RoundedRectangle(cornerRadius: 8, style: .continuous))
        .overlay {
            RoundedRectangle(cornerRadius: 8, style: .continuous)
                .stroke(Color(red: 221 / 255, green: 234 / 255, blue: 232 / 255), lineWidth: 1)
        }
    }
}

private struct SKUVisual: View {
    let accent: Color

    var body: some View {
        ZStack {
            LinearGradient(
                colors: [
                    accent.opacity(0.22),
                    Color.white,
                    Color(red: 250 / 255, green: 229 / 255, blue: 224 / 255)
                ],
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )

            HStack(spacing: 16) {
                Image(systemName: "cross.vial.fill")
                    .font(.system(size: 36, weight: .medium))
                    .foregroundStyle(accent)
                    .frame(width: 70, height: 70)
                    .background(.white.opacity(0.8), in: RoundedRectangle(cornerRadius: 8, style: .continuous))

                VStack(alignment: .leading, spacing: 8) {
                    ForEach(["Active ingredients", "Professional tools", "Visible glow"], id: \.self) { text in
                        HStack(spacing: 7) {
                            Circle()
                                .fill(accent)
                                .frame(width: 7, height: 7)

                            Text(text)
                                .font(.openSauceSemibold(size: 12))
                                .foregroundStyle(Color(red: 18 / 255, green: 37 / 255, blue: 43 / 255))
                        }
                    }
                }

                Spacer(minLength: 0)
            }
            .padding(14)
        }
    }
}

private struct ExpertPortrait: View {
    var body: some View {
        ZStack {
            LinearGradient(
                colors: [
                    Color(red: 213 / 255, green: 235 / 255, blue: 241 / 255),
                    Color(red: 244 / 255, green: 218 / 255, blue: 211 / 255)
                ],
                startPoint: .top,
                endPoint: .bottom
            )

            VStack(spacing: 0) {
                Circle()
                    .fill(Color(red: 107 / 255, green: 85 / 255, blue: 75 / 255))
                    .frame(width: 38, height: 38)
                    .padding(.top, 16)

                RoundedRectangle(cornerRadius: 30, style: .continuous)
                    .fill(.white.opacity(0.92))
                    .frame(width: 58, height: 58)
                    .overlay(alignment: .top) {
                        Image(systemName: "stethoscope")
                            .font(.system(size: 19, weight: .semibold))
                            .foregroundStyle(Color(red: 71 / 255, green: 136 / 255, blue: 191 / 255))
                            .padding(.top, 14)
                    }
            }
        }
    }
}

#Preview {
    NavigationStack {
        DermaFacialLaunchScreen()
    }
}
