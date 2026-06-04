import CoreHaptics
import UIKit

final class UnlockProcessingHaptics {
    private let fallbackGenerator = UIImpactFeedbackGenerator(style: .rigid)
    private let successGenerator = UIImpactFeedbackGenerator(style: .medium)
    private let cycleDuration: TimeInterval = 0.554
    private let pulseOffsets: [TimeInterval] = [0.00, 0.10, 0.20, 0.30, 0.40, 0.48]
    private let pulseIntensities: [Float] = [0.34, 0.50, 0.68, 0.90, 0.76, 0.58]

    private var engine: CHHapticEngine?
    private var player: CHHapticPatternPlayer?
    private var fallbackTimer: Timer?
    private var engineStarted = false

    init() {
        prepareEngineIfAvailable()
    }

    func startPulseRamp(duration: TimeInterval) {
        stop()

        guard CHHapticEngine.capabilitiesForHardware().supportsHaptics else {
            startFallbackPulseRamp(duration: duration)
            return
        }

        guard let engine else {
            startFallbackPulseRamp(duration: duration)
            return
        }

        do {
            try startEngineIfNeeded()
            let pattern = try CHHapticPattern(events: makePulseRampEvents(for: duration), parameters: [])
            let player = try engine.makePlayer(with: pattern)
            self.player = player
            try player.start(atTime: CHHapticTimeImmediate)
        } catch {
            startFallbackPulseRamp(duration: duration)
        }
    }

    func stop() {
        fallbackTimer?.invalidate()
        fallbackTimer = nil

        do {
            try player?.stop(atTime: CHHapticTimeImmediate)
        } catch {
        }

        player = nil
    }

    func playSuccessHaptics() {
        stop()

        guard CHHapticEngine.capabilitiesForHardware().supportsHaptics, let engine else {
            playFallbackSuccessHaptics()
            return
        }

        do {
            try startEngineIfNeeded()
            let pattern = try CHHapticPattern(
                events: [
                    CHHapticEvent(
                        eventType: .hapticTransient,
                        parameters: [
                            CHHapticEventParameter(parameterID: .hapticIntensity, value: 0.62),
                            CHHapticEventParameter(parameterID: .hapticSharpness, value: 0.34)
                        ],
                        relativeTime: 0
                    ),
                    CHHapticEvent(
                        eventType: .hapticTransient,
                        parameters: [
                            CHHapticEventParameter(parameterID: .hapticIntensity, value: 0.66),
                            CHHapticEventParameter(parameterID: .hapticSharpness, value: 0.36)
                        ],
                        relativeTime: 0.12
                    )
                ],
                parameters: []
            )
            let player = try engine.makePlayer(with: pattern)
            try player.start(atTime: CHHapticTimeImmediate)
        } catch {
            playFallbackSuccessHaptics()
        }
    }

    private func prepareEngineIfAvailable() {
        guard CHHapticEngine.capabilitiesForHardware().supportsHaptics else {
            return
        }

        do {
            let engine = try CHHapticEngine()
            engine.isAutoShutdownEnabled = false
            engine.resetHandler = { [weak self] in
                self?.engineStarted = false
                try? self?.startEngineIfNeeded()
            }
            self.engine = engine
            try startEngineIfNeeded()
        } catch {
            engine = nil
        }
    }

    private func startEngineIfNeeded() throws {
        guard let engine else {
            return
        }

        if !engineStarted {
            try engine.start()
            engineStarted = true
        }
    }

    private func makePulseRampEvents(for duration: TimeInterval) -> [CHHapticEvent] {
        var events: [CHHapticEvent] = [
            CHHapticEvent(
                eventType: .hapticContinuous,
                parameters: [
                    CHHapticEventParameter(parameterID: .hapticIntensity, value: 0.16),
                    CHHapticEventParameter(parameterID: .hapticSharpness, value: 0.26)
                ],
                relativeTime: 0,
                duration: duration
            )
        ]

        var cycleStart: TimeInterval = 0

        while cycleStart < duration {
            for (offset, intensity) in zip(pulseOffsets, pulseIntensities) {
                let eventTime = cycleStart + offset

                guard eventTime < duration else {
                    continue
                }

                events.append(
                    CHHapticEvent(
                        eventType: .hapticTransient,
                        parameters: [
                            CHHapticEventParameter(parameterID: .hapticIntensity, value: intensity),
                            CHHapticEventParameter(parameterID: .hapticSharpness, value: 0.38)
                        ],
                        relativeTime: eventTime
                    )
                )
            }

            cycleStart += cycleDuration
        }

        return events
    }

    private func startFallbackPulseRamp(duration: TimeInterval) {
        fallbackGenerator.prepare()
        guard !pulseIntensities.isEmpty else {
            return
        }

        let startTime = CACurrentMediaTime()
        var pulseIndex = 0

        fallbackTimer = Timer.scheduledTimer(withTimeInterval: 0.08, repeats: true) { [weak self] timer in
            guard let self else {
                timer.invalidate()
                return
            }

            let elapsed = CACurrentMediaTime() - startTime
            guard elapsed < duration else {
                timer.invalidate()
                self.fallbackTimer = nil
                return
            }

            let intensity = CGFloat(self.pulseIntensities[pulseIndex % self.pulseIntensities.count])
            self.fallbackGenerator.impactOccurred(intensity: intensity)
            self.fallbackGenerator.prepare()
            pulseIndex += 1
        }
    }

    private func playFallbackSuccessHaptics() {
        successGenerator.prepare()
        successGenerator.impactOccurred(intensity: 0.8)
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.12) { [weak self] in
            self?.successGenerator.prepare()
            self?.successGenerator.impactOccurred(intensity: 0.85)
        }
    }
}
