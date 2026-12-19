import AVFAudio

final class PegHitAudio {
    enum Sound: String, CaseIterable {
        case blue = "peg-hit-blue"
        case orange = "peg-hit-orange"
        case green = "peg-hit-green"

        init?(peg: PegModelable) {
            switch peg {
            case is NormalPegModel: self = .blue
            case is PointPegModel: self = .orange
            case is PowerUpPegModel: self = .green
            default: return nil
            }
        }
    }

    private var players: [Sound: [AVAudioPlayer]] = [:]

    init(bundle: Bundle = .main) {
        let session = AVAudioSession.sharedInstance()
        try? session.setCategory(.ambient)

        for sound in Sound.allCases {
            guard let url = bundle.url(forResource: sound.rawValue, withExtension: "wav") else {
                continue
            }
            players[sound] = (0..<3).compactMap { _ in
                guard let player = try? AVAudioPlayer(contentsOf: url) else {
                    return nil
                }
                player.prepareToPlay()
                return player
            }
        }
    }

    func play(for peg: PegModelable) {
        guard let sound = Sound(peg: peg),
              let player = players[sound]?.first(where: { !$0.isPlaying }) else {
            return
        }
        player.currentTime = 0
        player.play()
    }
}
