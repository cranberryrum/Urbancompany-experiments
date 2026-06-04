import SwiftUI

struct TwoWayTalkPrototypeScreen: View {
    @Environment(\.dismiss) private var dismiss
    @State private var unlockAnimationStage: UnlockAnimationStage?
    @State private var unlockPlaybackID = 0
    @State private var unlockProcessingHaptics = UnlockProcessingHaptics()
    @State private var successSoundPlayer = SuccessSoundPlayer()

    private let backgroundColor = Color(red: 15 / 255, green: 15 / 255, blue: 15 / 255)
    private let titleColor = Color(red: 227 / 255, green: 227 / 255, blue: 227 / 255)
    private let subtitleColor = Color(red: 176 / 255, green: 176 / 255, blue: 176 / 255)
    private let secondaryButtonColor = Color(red: 38 / 255, green: 38 / 255, blue: 38 / 255)
    private let secondaryBorderColor = Color(red: 84 / 255, green: 84 / 255, blue: 84 / 255)
    private let primaryButtonColor = Color(red: 110 / 255, green: 66 / 255, blue: 229 / 255)
    private let shadowColor = Color(red: 15 / 255, green: 15 / 255, blue: 15 / 255).opacity(20 / 255)
    private let visitorImageURL = URL(string: "https://www.figma.com/api/mcp/asset/cf5cd7d2-c98d-4654-a405-11f46bb07bb5")

    private let frameWidth: CGFloat = 360
    private let frameHeight: CGFloat = 800
    private let horizontalPadding: CGFloat = 16
    private let imageHeight: CGFloat = 246.5
    private let buttonHeight: CGFloat = 48

    init() {
        OpenSauceOneFont.preload()
    }

    var body: some View {
        GeometryReader { geometry in
            let canvasWidth = min(geometry.size.width, frameWidth)
            let canvasHeight = min(geometry.size.height, frameHeight)
            let imageWidth = canvasWidth - (horizontalPadding * 2)

            ZStack {
                backgroundColor
                    .ignoresSafeArea()

                screenLayout(imageWidth: imageWidth)
                    .frame(width: canvasWidth, height: canvasHeight)
            }
            .frame(maxWidth: .infinity, maxHeight: .infinity)
        }
        .toolbar(.hidden, for: .navigationBar)
        .fullScreenCover(
            isPresented: Binding(
                get: { unlockAnimationStage != nil },
                set: { isPresented in
                    if !isPresented {
                        unlockAnimationStage = nil
                        unlockProcessingHaptics.stop()
                    }
                }
            )
        ) {
            if let unlockAnimationStage {
                unlockAnimationScreen(for: unlockAnimationStage)
            }
        }
        .onDisappear {
            unlockProcessingHaptics.stop()
        }
    }

    private func screenLayout(imageWidth: CGFloat) -> some View {
        ZStack(alignment: .bottom) {
            backgroundColor

            VStack(alignment: .leading, spacing: 0) {
                header

                Spacer()
                    .frame(height: 28)

                titleStack

                DoorbellVisitorImage(url: visitorImageURL, placeholderColor: secondaryButtonColor)
                    .frame(width: imageWidth, height: imageHeight)
                    .clipShape(RoundedRectangle(cornerRadius: 8, style: .continuous))
                    .padding(.horizontal, horizontalPadding)
                    .padding(.top, 32)

                Spacer(minLength: 0)
            }
            .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .topLeading)

            actionBar
        }
    }

    private var header: some View {
        HStack(spacing: 0) {
            Button {
                dismiss()
            } label: {
                Image(systemName: "arrow.left")
                    .font(.system(size: 20, weight: .regular))
                    .foregroundStyle(.white)
                    .frame(width: 36, height: 36)
            }
            .buttonStyle(.plain)

            Spacer(minLength: 0)
        }
        .padding(.leading, 8)
        .padding(.top, 12)
    }

    private var titleStack: some View {
        VStack(alignment: .leading, spacing: 4) {
            Text("Visitor is at your door")
                .font(.openSauceBold(size: 24))
                .foregroundStyle(titleColor)
                .lineSpacing(8)

            Text("Doorbell rung at 06:47 PM")
                .font(.openSauceRegular(size: 14))
                .foregroundStyle(subtitleColor)
                .lineSpacing(10)
        }
        .padding(.horizontal, horizontalPadding)
    }

    private var actionBar: some View {
        VStack(spacing: 8) {
            actionButton(
                title: "See & talk to visitor",
                backgroundColor: secondaryButtonColor,
                borderColor: secondaryBorderColor,
                action: {}
            )

            actionButton(
                title: "Unlock door",
                backgroundColor: primaryButtonColor,
                borderColor: nil,
                isDisabled: unlockAnimationStage != nil,
                action: startUnlockFlow
            )
        }
        .padding(.horizontal, horizontalPadding)
        .padding(.vertical, 8)
        .frame(maxWidth: .infinity)
        .background(backgroundColor)
        .shadow(color: shadowColor, radius: 20, x: 0, y: -4)
    }

    private func unlockAnimationScreen(for stage: UnlockAnimationStage) -> some View {
        LottieAnimationPlayerView(
            animationName: stage.animationName,
            playbackID: unlockPlaybackID,
            contentMode: .scaleAspectFill,
            playDuration: stage.playDuration,
            onCompleted: handleUnlockAnimationCompleted
        )
        .ignoresSafeArea()
        .background(Color.black.ignoresSafeArea())
        .statusBarHidden()
        .interactiveDismissDisabled()
    }

    private func actionButton(
        title: String,
        backgroundColor: Color,
        borderColor: Color?,
        isDisabled: Bool = false,
        action: @escaping () -> Void
    ) -> some View {
        Button {
            action()
        } label: {
            Text(title)
                .font(.openSauceSemibold(size: 14))
                .foregroundStyle(.white)
                .frame(maxWidth: .infinity)
                .frame(height: buttonHeight)
                .background(backgroundColor)
                .opacity(isDisabled ? 0.65 : 1)
                .overlay {
                    RoundedRectangle(cornerRadius: 8, style: .continuous)
                        .stroke(borderColor ?? .clear, lineWidth: borderColor == nil ? 0 : 1)
                }
                .clipShape(RoundedRectangle(cornerRadius: 8, style: .continuous))
        }
        .buttonStyle(.plain)
        .disabled(isDisabled)
    }

    private func startUnlockFlow() {
        guard unlockAnimationStage == nil else {
            return
        }

        unlockAnimationStage = .processing
        unlockPlaybackID += 1
        unlockProcessingHaptics.startPulseRamp(duration: UnlockAnimationStage.processing.playDuration ?? 4)
    }

    private func handleUnlockAnimationCompleted() {
        switch unlockAnimationStage {
        case .processing:
            unlockProcessingHaptics.stop()
            unlockAnimationStage = .unlocked
            unlockPlaybackID += 1
            successSoundPlayer.play()
            unlockProcessingHaptics.playSuccessHaptics()

        case .unlocked:
            unlockAnimationStage = nil

        case nil:
            break
        }
    }
}

private enum UnlockAnimationStage {
    case processing
    case unlocked

    var animationName: String {
        switch self {
        case .processing:
            "Lock unlock processing (2)"
        case .unlocked:
            "Lock unlocked (2)"
        }
    }

    var playDuration: TimeInterval? {
        switch self {
        case .processing:
            4
        case .unlocked:
            nil
        }
    }
}

private struct DoorbellVisitorImage: View {
    let url: URL?
    let placeholderColor: Color

    var body: some View {
        AsyncImage(url: url) { phase in
            switch phase {
            case .success(let image):
                image
                    .resizable()
                    .aspectRatio(contentMode: .fill)

            case .failure, .empty:
                placeholder

            @unknown default:
                placeholder
            }
        }
    }

    private var placeholder: some View {
        RoundedRectangle(cornerRadius: 8, style: .continuous)
            .fill(placeholderColor)
    }
}

#Preview {
    NavigationStack {
        TwoWayTalkPrototypeScreen()
            .frame(width: 360, height: 800)
    }
}
