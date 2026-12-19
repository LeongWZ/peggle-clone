import AVFAudio
import XCTest

@testable import peggle

final class PegHitAudioTests: XCTestCase {
    func testEachPegTypeHasADistinctPlayableSound() throws {
        let center = Position(xCartesian: 0, yCartesian: 0)
        let boardID = UUID()
        let pegs: [PegModelable] = [
            NormalPegModel.ofDefault(id: UUID(), boardId: boardID, center: center),
            PointPegModel.ofDefault(id: UUID(), boardId: boardID, center: center),
            PowerUpPegModel.ofDefault(id: UUID(), boardId: boardID, center: center)
        ]
        let bundle = Bundle(for: GameBoardViewController.self)
        let soundNames = try pegs.map { peg in
            try XCTUnwrap(PegHitAudio.Sound(peg: peg)).rawValue
        }

        XCTAssertEqual(soundNames, ["peg-hit-blue", "peg-hit-orange", "peg-hit-green"])

        for sound in soundNames {
            let url = try XCTUnwrap(bundle.url(forResource: sound, withExtension: "wav"))
            let player = try AVAudioPlayer(contentsOf: url)
            XCTAssertGreaterThan(player.duration, 0)
        }
    }
}
