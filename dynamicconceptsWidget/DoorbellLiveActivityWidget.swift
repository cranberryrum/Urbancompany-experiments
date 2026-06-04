import ActivityKit
import SwiftUI
import UIKit
import WidgetKit

struct DoorbellLiveActivityWidget: Widget {
    var body: some WidgetConfiguration {
        ActivityConfiguration(for: DoorbellActivityAttributes.self) { context in
            DoorbellLockScreenView(context: context)
            .activityBackgroundTint(.black)
            .activitySystemActionForegroundColor(.white)
        } dynamicIsland: { context in
            DynamicIsland {
                DynamicIslandExpandedRegion(.leading) {
                    DoorbellVisitorImage(
                        imageName: context.state.imageName,
                        size: DoorbellLayout.expandedImageSize,
                        cornerRadius: DoorbellLayout.expandedImageCornerRadius
                    )
                    .padding(.top, DoorbellLayout.expandedTopInset)
                    .padding(.leading, DoorbellLayout.expandedHorizontalInset)
                }

                DynamicIslandExpandedRegion(.center) {
                    VStack(alignment: .leading, spacing: 6) {
                        Text(context.state.title)
                            .font(.system(size: 26, weight: .bold))
                            .foregroundStyle(.white)
                            .lineLimit(1)
                            .minimumScaleFactor(0.82)

                        Text(context.state.subtitle)
                            .font(.system(size: 17, weight: .regular))
                            .foregroundStyle(.white.opacity(0.72))
                            .lineLimit(1)
                            .minimumScaleFactor(0.9)
                    }
                    .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .leading)
                    .padding(.top, DoorbellLayout.expandedTopInset)
                    .padding(.leading, 4)
                }

                DynamicIslandExpandedRegion(.bottom) {
                    HStack(spacing: 10) {
                        DoorbellActionPill(
                            title: "Unlock door",
                            foreground: .black,
                            background: .white,
                            borderOpacity: 0,
                            minWidth: 168,
                            height: 52
                        )

                        DoorbellActionPill(
                            title: "Talk",
                            foreground: .white,
                            background: Color.white.opacity(0.14),
                            borderOpacity: 0.12,
                            minWidth: 96,
                            height: 52
                        )

                        Spacer(minLength: 0)
                    }
                    .padding(.horizontal, DoorbellLayout.expandedHorizontalInset)
                    .padding(.bottom, DoorbellLayout.expandedBottomInset)
                }
            } compactLeading: {
                DoorbellVisitorImage(
                    imageName: context.state.imageName,
                    size: 36,
                    cornerRadius: 14
                )
            } compactTrailing: {
                Text("Talk")
                    .font(.system(size: 12, weight: .semibold))
                    .foregroundStyle(.white)
            } minimal: {
                DoorbellVisitorImage(
                    imageName: context.state.imageName,
                    size: 34,
                    cornerRadius: 13
                )
            }
            .keylineTint(.white)
        }
    }
}

private struct DoorbellLockScreenView: View {
    let context: ActivityViewContext<DoorbellActivityAttributes>

    var body: some View {
        HStack(alignment: .center, spacing: DoorbellLayout.lockScreenContentGap) {
            DoorbellVisitorImage(
                imageName: context.state.imageName,
                size: DoorbellLayout.lockScreenImageSize,
                cornerRadius: DoorbellLayout.lockScreenImageCornerRadius
            )

            VStack(alignment: .leading, spacing: 14) {
                VStack(alignment: .leading, spacing: 2) {
                    Text(context.state.title)
                        .font(.system(size: 25, weight: .bold))
                        .foregroundStyle(.white)
                        .lineLimit(1)
                        .minimumScaleFactor(0.8)

                    Text(context.state.subtitle)
                        .font(.system(size: 15, weight: .regular))
                        .foregroundStyle(.white.opacity(0.72))
                        .lineLimit(1)
                        .minimumScaleFactor(0.9)
                }

                HStack(spacing: 10) {
                    DoorbellActionPill(
                        title: "Unlock door",
                        foreground: .black,
                        background: .white,
                        borderOpacity: 0,
                        minWidth: 160,
                        height: 52
                    )

                    DoorbellActionPill(
                        title: "Talk",
                        foreground: .white,
                        background: Color.white.opacity(0.14),
                        borderOpacity: 0.12,
                        minWidth: 92,
                        height: 52
                    )
                }
            }
            .frame(maxHeight: .infinity, alignment: .center)

            Spacer(minLength: 0)
        }
        .padding(.horizontal, DoorbellLayout.lockScreenHorizontalInset)
        .padding(.vertical, DoorbellLayout.lockScreenVerticalInset)
    }
}

private struct DoorbellActionPill: View {
    let title: String
    let foreground: Color
    let background: Color
    let borderOpacity: Double
    let minWidth: CGFloat
    let height: CGFloat

    var body: some View {
        Text(title)
            .font(.system(size: 15, weight: .semibold))
            .foregroundStyle(foreground)
            .frame(minWidth: minWidth, minHeight: height)
            .background(background, in: Capsule())
            .overlay {
                Capsule()
                    .strokeBorder(.white.opacity(borderOpacity), lineWidth: 1)
            }
    }
}

private struct DoorbellVisitorImage: View {
    let imageName: String
    let size: CGFloat
    let cornerRadius: CGFloat

    var body: some View {
        Group {
            if let image = UIImage(named: imageName) {
                Image(uiImage: image)
                    .resizable()
                    .scaledToFill()
            } else {
                LinearGradient(
                    colors: [Color.gray.opacity(0.55), Color.gray.opacity(0.28)],
                    startPoint: .topLeading,
                    endPoint: .bottomTrailing
                )
                .overlay {
                    Image(systemName: "person.fill")
                        .font(.system(size: size * 0.38, weight: .semibold))
                        .foregroundStyle(.white.opacity(0.9))
                }
            }
        }
        .frame(width: size, height: size)
        .clipShape(RoundedRectangle(cornerRadius: cornerRadius, style: .continuous))
        .overlay {
            RoundedRectangle(cornerRadius: cornerRadius, style: .continuous)
                .strokeBorder(.white.opacity(0.1), lineWidth: 0.8)
        }
    }
}

private enum DoorbellLayout {
    static let expandedHorizontalInset: CGFloat = 27
    static let expandedTopInset: CGFloat = 16
    static let expandedBottomInset: CGFloat = 22
    static let expandedImageSize: CGFloat = 112
    static let expandedImageCornerRadius: CGFloat = 28

    static let lockScreenHorizontalInset: CGFloat = 27
    static let lockScreenVerticalInset: CGFloat = 16
    static let lockScreenContentGap: CGFloat = 16
    static let lockScreenImageSize: CGFloat = 118
    static let lockScreenImageCornerRadius: CGFloat = 30
}
