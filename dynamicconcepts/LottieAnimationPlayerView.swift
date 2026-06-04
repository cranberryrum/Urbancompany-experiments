import SwiftUI
import UIKit
import Lottie

struct LottieAnimationPlayerView: UIViewRepresentable {
    let animationName: String
    let playbackID: Int
    var loopMode: LottieLoopMode = .playOnce
    var contentMode: UIView.ContentMode = .scaleAspectFit
    var playDuration: TimeInterval? = nil
    var onProgress: ((CGFloat) -> Void)? = nil
    var onCompleted: (() -> Void)? = nil

    func makeCoordinator() -> Coordinator {
        Coordinator()
    }

    func makeUIView(context: Context) -> ContainerView {
        let containerView = ContainerView()
        let animationView = containerView.animationView

        animationView.backgroundBehavior = .pauseAndRestore
        animationView.contentMode = contentMode
        animationView.translatesAutoresizingMaskIntoConstraints = false

        containerView.addSubview(animationView)
        NSLayoutConstraint.activate([
            animationView.leadingAnchor.constraint(equalTo: containerView.leadingAnchor),
            animationView.trailingAnchor.constraint(equalTo: containerView.trailingAnchor),
            animationView.topAnchor.constraint(equalTo: containerView.topAnchor),
            animationView.bottomAnchor.constraint(equalTo: containerView.bottomAnchor)
        ])

        context.coordinator.attach(
            to: animationView,
            onProgress: onProgress,
            onCompleted: onCompleted
        )
        context.coordinator.playAnimationIfNeeded(
            named: animationName,
            playbackID: playbackID,
            loopMode: loopMode,
            playDuration: playDuration
        )

        return containerView
    }

    func updateUIView(_ uiView: ContainerView, context: Context) {
        uiView.animationView.contentMode = contentMode

        context.coordinator.attach(
            to: uiView.animationView,
            onProgress: onProgress,
            onCompleted: onCompleted
        )
        context.coordinator.playAnimationIfNeeded(
            named: animationName,
            playbackID: playbackID,
            loopMode: loopMode,
            playDuration: playDuration
        )
    }

    final class Coordinator {
        private weak var animationView: LottieAnimationView?
        private var displayLink: CADisplayLink?
        private var lastAnimationName = ""
        private var lastPlaybackID = -1
        private var lastPlayDuration: TimeInterval?
        private var onProgress: ((CGFloat) -> Void)?
        private var onCompleted: (() -> Void)?

        func attach(
            to animationView: LottieAnimationView,
            onProgress: ((CGFloat) -> Void)?,
            onCompleted: (() -> Void)?
        ) {
            self.animationView = animationView
            self.onProgress = onProgress
            self.onCompleted = onCompleted
        }

        func playAnimationIfNeeded(
            named animationName: String,
            playbackID: Int,
            loopMode: LottieLoopMode,
            playDuration: TimeInterval?
        ) {
            guard let animationView else {
                return
            }

            guard
                lastAnimationName != animationName ||
                lastPlaybackID != playbackID ||
                lastPlayDuration != playDuration
            else {
                return
            }

            lastAnimationName = animationName
            lastPlaybackID = playbackID
            lastPlayDuration = playDuration

            stopProgressObservation()
            animationView.stop()
            animationView.loopMode = loopMode
            animationView.currentProgress = 0
            animationView.animation = LottieAnimation.named(animationName, bundle: .main)

            guard animationView.animation != nil else {
                return
            }

            startProgressObservation()
            playAnimation(
                on: animationView,
                loopMode: loopMode,
                playDuration: playDuration
            ) { [weak self] finished in
                self?.stopProgressObservation()

                guard finished else {
                    return
                }

                self?.onProgress?(1)
                self?.onCompleted?()
            }
        }

        private func playAnimation(
            on animationView: LottieAnimationView,
            loopMode: LottieLoopMode,
            playDuration: TimeInterval?,
            completion: @escaping (Bool) -> Void
        ) {
            guard
                let playDuration,
                let animation = animationView.animation,
                animation.duration > 0
            else {
                animationView.play(completion: completion)
                return
            }

            let endProgress = min(1, CGFloat(playDuration / animation.duration))
            animationView.play(
                fromProgress: 0,
                toProgress: endProgress,
                loopMode: loopMode,
                completion: completion
            )
        }

        private func startProgressObservation() {
            stopProgressObservation()

            let displayLink = CADisplayLink(target: self, selector: #selector(handleDisplayLinkTick))
            displayLink.add(to: .main, forMode: .common)
            self.displayLink = displayLink
        }

        private func stopProgressObservation() {
            displayLink?.invalidate()
            displayLink = nil
        }

        @objc
        private func handleDisplayLinkTick() {
            guard let animationView else {
                return
            }

            onProgress?(CGFloat(animationView.currentProgress))
        }

        deinit {
            stopProgressObservation()
        }
    }

    final class ContainerView: UIView {
        let animationView = LottieAnimationView()
    }
}
