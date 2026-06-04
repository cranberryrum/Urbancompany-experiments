import AVFoundation

final class SuccessSoundPlayer {
    private var audioPlayer: AVAudioPlayer?

    init() {
        prepareAudioPlayer()
    }

    func play() {
        if audioPlayer == nil {
            prepareAudioPlayer()
        }

        audioPlayer?.currentTime = 0
        audioPlayer?.play()
    }

    private func prepareAudioPlayer() {
        guard let url = Bundle.main.url(forResource: "trimmedsuccess", withExtension: "wav") else {
            audioPlayer = nil
            return
        }

        do {
            let audioPlayer = try AVAudioPlayer(contentsOf: url)
            audioPlayer.prepareToPlay()
            self.audioPlayer = audioPlayer
        } catch {
            audioPlayer = nil
        }
    }
}
