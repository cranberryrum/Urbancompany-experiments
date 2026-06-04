import SwiftUI

struct SmartLockDoorbellPrototypeScreen: View {
    @StateObject private var liveActivityManager = DoorbellLiveActivityManager()

    var body: some View {
        ZStack {
            Color(.systemBackground)
                .ignoresSafeArea()

            VStack(spacing: 16) {
                Spacer()

                Button {
                    Task {
                        await liveActivityManager.start()
                    }
                } label: {
                    Text("Test Doorbell")
                        .font(.headline)
                        .foregroundStyle(.white)
                        .frame(maxWidth: .infinity)
                        .padding(.vertical, 18)
                        .background(.black, in: RoundedRectangle(cornerRadius: 22, style: .continuous))
                }
                .buttonStyle(.plain)

                if liveActivityManager.hasActiveActivity {
                    Button("Reset") {
                        Task {
                            await liveActivityManager.reset()
                        }
                    }
                    .font(.subheadline.weight(.medium))
                    .foregroundStyle(.secondary)
                }

                if let statusMessage = liveActivityManager.statusMessage {
                    Text(statusMessage)
                        .font(.footnote)
                        .foregroundStyle(.secondary)
                        .multilineTextAlignment(.center)
                }
            }
            .padding(.horizontal, 24)
            .padding(.bottom, 44)
        }
        .navigationBarTitleDisplayMode(.inline)
    }
}

#Preview {
    NavigationStack {
        SmartLockDoorbellPrototypeScreen()
    }
}
