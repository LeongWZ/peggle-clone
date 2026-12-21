import Foundation

struct PreloadedLevelsHelper {
    enum PegKind {
        case normal
        case point
        case powerUp
    }

    struct PegSpec {
        let id: UUID
        let kind: PegKind
        let x: Double
        let y: Double
        let radius: Double

        init(_ kind: PegKind, x: Double, y: Double, radius: Double = 34) {
            self.id = UUID()
            self.kind = kind
            self.x = x
            self.y = y
            self.radius = radius
        }

        static func blue(_ x: Double, _ y: Double, radius: Double = 34) -> PegSpec {
            PegSpec(.normal, x: x, y: y, radius: radius)
        }

        static func orange(_ x: Double, _ y: Double, radius: Double = 34) -> PegSpec {
            PegSpec(.point, x: x, y: y, radius: radius)
        }

        static func green(_ x: Double, _ y: Double, radius: Double = 34) -> PegSpec {
            PegSpec(.powerUp, x: x, y: y, radius: radius)
        }
    }

    struct TriangleSpec {
        let id: UUID
        let x: Double
        let y: Double
        let firstOffset: Position
        let secondOffset: Position
        let thirdOffset: Position

        static func equilateral(
            x: Double,
            y: Double,
            radius: Double = 68,
            rotationDegrees: Double = 0
        ) -> TriangleSpec {
            let p1 = rotate(dx: 0, dy: -radius, degrees: rotationDegrees)
            let p2 = rotate(dx: -(sqrt(3) / 2) * radius, dy: 0.5 * radius, degrees: rotationDegrees)
            let p3 = rotate(dx: (sqrt(3) / 2) * radius, dy: 0.5 * radius, degrees: rotationDegrees)
            return TriangleSpec(id: UUID(), x: x, y: y, firstOffset: p1, secondOffset: p2, thirdOffset: p3)
        }

        static func wedge(
            x: Double,
            y: Double,
            width: Double,
            height: Double,
            rotationDegrees: Double = 0
        ) -> TriangleSpec {
            let p1 = rotate(dx: 0, dy: -(2.0 / 3.0) * height, degrees: rotationDegrees)
            let p2 = rotate(dx: -width / 2.0, dy: (1.0 / 3.0) * height, degrees: rotationDegrees)
            let p3 = rotate(dx: width / 2.0, dy: (1.0 / 3.0) * height, degrees: rotationDegrees)
            return TriangleSpec(id: UUID(), x: x, y: y, firstOffset: p1, secondOffset: p2, thirdOffset: p3)
        }

        private static func rotate(dx: Double, dy: Double, degrees: Double) -> Position {
            let radians = degrees * .pi / 180.0
            let cosAngle = cos(radians)
            let sinAngle = sin(radians)
            return Position(
                xCartesian: dx * cosAngle - dy * sinAngle,
                yCartesian: dx * sinAngle + dy * cosAngle
            )
        }

        func build(boardId: UUID, width: Double, height: Double) -> TriangularBlockModel {
            let cx = x * width
            let cy = y * height
            let first = Position(xCartesian: cx + firstOffset.xCartesian, yCartesian: cy + firstOffset.yCartesian)
            let second = Position(xCartesian: cx + secondOffset.xCartesian, yCartesian: cy + secondOffset.yCartesian)
            let third = Position(xCartesian: cx + thirdOffset.xCartesian, yCartesian: cy + thirdOffset.yCartesian)
            return TriangularBlockModel(
                id: id,
                boardId: boardId,
                firstPoint: first,
                secondPoint: second,
                thirdPoint: third
            )
        }
    }

    struct LevelBlueprint {
        let id: UUID
        let boardId: UUID
        let name: String
        let pegs: [PegSpec]
        let triangles: [TriangleSpec]

        init(name: String, pegs: [PegSpec], triangles: [TriangleSpec]) {
            self.id = UUID()
            self.boardId = UUID()
            self.name = name
            self.pegs = pegs
            self.triangles = triangles
        }

        func build(width: Double, height: Double) -> LevelModel {
            var normalPegs: [NormalPegModel] = []
            var pointPegs: [PointPegModel] = []
            var powerUpPegs: [PowerUpPegModel] = []

            for spec in pegs {
                let center = Position(xCartesian: spec.x * width, yCartesian: spec.y * height)
                switch spec.kind {
                case .normal:
                    normalPegs.append(
                        NormalPegModel(id: spec.id, boardId: boardId, center: center, radius: spec.radius, heading: 0)
                    )
                case .point:
                    pointPegs.append(
                        PointPegModel(id: spec.id, boardId: boardId, center: center, radius: spec.radius, heading: 0)
                    )
                case .powerUp:
                    powerUpPegs.append(
                        PowerUpPegModel(id: spec.id, boardId: boardId, center: center, radius: spec.radius, heading: 0)
                    )
                }
            }

            let blocks = triangles.map { $0.build(boardId: boardId, width: width, height: height) }
            let board = BoardModel(
                id: boardId,
                levelId: id,
                normalPegs: normalPegs,
                pointPegs: pointPegs,
                powerUpPegs: powerUpPegs,
                triangularBlocks: blocks
            )
            return LevelModel(id: id, name: name, board: board)
        }
    }

    static func isLevelPreloaded(_ level: LevelModel) -> Bool {
        PreloadedLevelLayouts.blueprints.contains { $0.id == level.id }
    }

    static func getPreloadedLevels(boundaryWidth: Double, boundaryHeight: Double) -> [LevelModel] {
        PreloadedLevelLayouts.blueprints.map { $0.build(width: boundaryWidth, height: boundaryHeight) }
    }
}
