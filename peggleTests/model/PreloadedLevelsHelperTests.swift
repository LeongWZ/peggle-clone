import XCTest
@testable import peggle

final class PreloadedLevelsHelperTests: XCTestCase {

    func testPreloadedLevelsIncludeOriginalAndNewLayouts() {
        let levels = PreloadedLevelsHelper.getPreloadedLevels(
            boundaryWidth: BoardViewport.standardSize.width,
            boundaryHeight: BoardViewport.standardSize.height
        )

        let names = levels.map(\.name)
        XCTAssertEqual(names, ["Alpha", "Beta", "Charlie", "Delta", "Echo", "Foxtrot", "Golf", "Hotel"])
        XCTAssertEqual(Set(levels.map(\.id)).count, levels.count)

        for level in levels {
            XCTAssertTrue(PreloadedLevelsHelper.isLevelPreloaded(level))
            XCTAssertGreaterThanOrEqual(level.board.pointPegs.count, 8, "\(level.name) should have rich orange targets")
            XCTAssertGreaterThanOrEqual(level.board.normalPegs.count, 8, "\(level.name) should have blue pegs")
            XCTAssertGreaterThanOrEqual(level.board.powerUpPegs.count, 2, "\(level.name) should have power-up pegs")
            XCTAssertGreaterThanOrEqual(level.board.triangularBlocks.count, 2, "\(level.name) should have bumpers")
        }
    }

    func testPreloadedLevelsHaveNoOverlapsAndStayWithinBounds() {
        let testSizes: [(String, Double, Double)] = [
            ("iPad standard", BoardViewport.standardSize.width, BoardViewport.standardSize.height),
            ("iPhone portrait", 1_024, 1_650)
        ]

        for (label, width, height) in testSizes {
            let levels = PreloadedLevelsHelper.getPreloadedLevels(boundaryWidth: width, boundaryHeight: height)
            let bucketTop = height - Bucket.Height

            for level in levels {
                let pegs = level.board.allPegs
                let blocks = level.board.triangularBlocks

                for (index, peg) in pegs.enumerated() {
                    XCTAssertGreaterThanOrEqual(
                        peg.center.xCartesian - peg.radius, 0,
                        "\(level.name) (\(label)) peg \(index) clips left edge"
                    )
                    XCTAssertLessThanOrEqual(
                        peg.center.xCartesian + peg.radius, width,
                        "\(level.name) (\(label)) peg \(index) clips right edge"
                    )
                    XCTAssertGreaterThanOrEqual(
                        peg.center.yCartesian - peg.radius, 110,
                        "\(level.name) (\(label)) peg \(index) clips cannon zone"
                    )
                    XCTAssertLessThanOrEqual(
                        peg.center.yCartesian + peg.radius, bucketTop,
                        "\(level.name) (\(label)) peg \(index) clips bucket zone"
                    )

                    for otherIndex in (index + 1)..<pegs.count {
                        XCTAssertFalse(
                            peg.willCollide(with: pegs[otherIndex]),
                            "\(level.name) (\(label)) pegs \(index) and \(otherIndex) overlap"
                        )
                    }
                }

                for (blockIndex, block) in blocks.enumerated() {
                    for vertex in [block.firstPoint, block.secondPoint, block.thirdPoint] {
                        XCTAssertGreaterThanOrEqual(
                            vertex.xCartesian, 0,
                            "\(level.name) (\(label)) block \(blockIndex) clips left edge"
                        )
                        XCTAssertLessThanOrEqual(
                            vertex.xCartesian, width,
                            "\(level.name) (\(label)) block \(blockIndex) clips right edge"
                        )
                        XCTAssertGreaterThanOrEqual(
                            vertex.yCartesian, 110,
                            "\(level.name) (\(label)) block \(blockIndex) clips cannon zone"
                        )
                        XCTAssertLessThanOrEqual(
                            vertex.yCartesian, bucketTop,
                            "\(level.name) (\(label)) block \(blockIndex) clips bucket zone"
                        )
                    }

                    for otherBlockIndex in (blockIndex + 1)..<blocks.count {
                        XCTAssertFalse(
                            block.willCollide(with: blocks[otherBlockIndex]),
                            "\(level.name) (\(label)) blocks \(blockIndex) and \(otherBlockIndex) overlap"
                        )
                    }

                    for (pegIndex, peg) in pegs.enumerated() {
                        XCTAssertFalse(
                            block.willCollide(with: peg),
                            "\(level.name) (\(label)) block \(blockIndex) overlaps peg \(pegIndex)"
                        )
                    }
                }
            }
        }
    }
}
