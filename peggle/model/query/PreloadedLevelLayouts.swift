import Foundation

enum PreloadedLevelLayouts {
    private typealias Peg = PreloadedLevelsHelper.PegSpec
    private typealias Triangle = PreloadedLevelsHelper.TriangleSpec
    private typealias Blueprint = PreloadedLevelsHelper.LevelBlueprint

    static let blueprints: [PreloadedLevelsHelper.LevelBlueprint] = [
        makeAlpha(),
        makeBeta(),
        makeCharlie(),
        makeDelta(),
        makeEcho(),
        makeFoxtrot(),
        makeGolf(),
        makeHotel()
    ]

    // MARK: - Alpha: Twin Sunburst
    private static func makeAlpha() -> Blueprint {
        let pegs: [Peg] = [
            // Outer sweeping arch
            .blue(0.14, 0.30), .orange(0.25, 0.25), .blue(0.37, 0.22),
            .green(0.50, 0.21), .blue(0.63, 0.22), .orange(0.75, 0.25), .blue(0.86, 0.30),
            // Inner sweeping arch
            .orange(0.26, 0.41), .blue(0.38, 0.37), .orange(0.50, 0.35),
            .blue(0.62, 0.37), .orange(0.74, 0.41),
            // Central diamond + power-up core
            .orange(0.38, 0.54), .green(0.50, 0.54, radius: 38), .orange(0.62, 0.54),
            .blue(0.50, 0.66),
            // Lower flanking wings
            .blue(0.16, 0.71), .orange(0.28, 0.68), .blue(0.39, 0.74),
            .blue(0.61, 0.74), .orange(0.72, 0.68), .blue(0.84, 0.71)
        ]

        let triangles: [Triangle] = [
            .wedge(x: 0.13, y: 0.53, width: 120, height: 95, rotationDegrees: 75),
            .wedge(x: 0.87, y: 0.53, width: 120, height: 95, rotationDegrees: -75)
        ]

        return Blueprint(name: "Alpha", pegs: pegs, triangles: triangles)
    }

    // MARK: - Beta: Hourglass Funnel
    private static func makeBeta() -> Blueprint {
        let pegs: [Peg] = [
            // Upper funnel V-bowl
            .blue(0.14, 0.22), .orange(0.26, 0.24), .blue(0.38, 0.26),
            .blue(0.62, 0.26), .orange(0.74, 0.24), .blue(0.86, 0.22),
            .orange(0.33, 0.36), .green(0.50, 0.34), .orange(0.67, 0.36),
            // Narrow waist
            .orange(0.38, 0.47), .orange(0.62, 0.47), .green(0.50, 0.56),
            // Lower expanding fan
            .blue(0.28, 0.61), .blue(0.72, 0.61),
            .orange(0.14, 0.68), .blue(0.26, 0.73), .orange(0.37, 0.74),
            .orange(0.63, 0.74), .blue(0.74, 0.73), .orange(0.86, 0.68)
        ]

        let triangles: [Triangle] = [
            .wedge(x: 0.15, y: 0.46, width: 150, height: 110, rotationDegrees: 90),
            .wedge(x: 0.85, y: 0.46, width: 150, height: 110, rotationDegrees: -90),
            .equilateral(x: 0.50, y: 0.70, radius: 52, rotationDegrees: 0)
        ]

        return Blueprint(name: "Beta", pegs: pegs, triangles: triangles)
    }

    // MARK: - Charlie: Pinball Cascade
    private static func makeCharlie() -> Blueprint {
        let pegs: [Peg] = [
            // Upper cascade
            .blue(0.15, 0.21), .orange(0.28, 0.21), .blue(0.44, 0.24),
            .orange(0.57, 0.22), .blue(0.70, 0.24), .green(0.83, 0.26),
            .orange(0.47, 0.34), .blue(0.61, 0.35), .orange(0.75, 0.36), .blue(0.88, 0.37),
            // Middle rebound pocket
            .orange(0.12, 0.49), .blue(0.25, 0.49), .orange(0.38, 0.49),
            .green(0.51, 0.49), .blue(0.62, 0.47),
            // Lower pinball chute
            .blue(0.46, 0.61), .orange(0.59, 0.61), .blue(0.72, 0.62), .orange(0.86, 0.63),
            .orange(0.45, 0.73), .blue(0.58, 0.73), .green(0.71, 0.73), .orange(0.85, 0.74)
        ]

        let triangles: [Triangle] = [
            .wedge(x: 0.23, y: 0.34, width: 145, height: 95, rotationDegrees: 120),
            .wedge(x: 0.79, y: 0.49, width: 145, height: 95, rotationDegrees: -120),
            .wedge(x: 0.23, y: 0.66, width: 145, height: 95, rotationDegrees: 115)
        ]

        return Blueprint(name: "Charlie", pegs: pegs, triangles: triangles)
    }

    // MARK: - Delta: Twin Peaks
    private static func makeDelta() -> Blueprint {
        let pegs: [Peg] = [
            // High ridge crests
            .blue(0.14, 0.24), .orange(0.26, 0.22), .blue(0.37, 0.25),
            .blue(0.63, 0.25), .orange(0.74, 0.22), .blue(0.86, 0.24),
            .blue(0.15, 0.37), .green(0.27, 0.35), .blue(0.39, 0.38),
            .blue(0.61, 0.38), .green(0.73, 0.35), .blue(0.85, 0.37),
            // Central canyon
            .orange(0.50, 0.42, radius: 32), .green(0.50, 0.53, radius: 32),
            .orange(0.44, 0.64, radius: 32), .orange(0.56, 0.64, radius: 32),
            .orange(0.50, 0.74, radius: 32),
            // Outer cliffside chutes
            .orange(0.10, 0.50, radius: 32), .blue(0.10, 0.62, radius: 32), .orange(0.10, 0.73, radius: 32),
            .orange(0.90, 0.50, radius: 32), .blue(0.90, 0.62, radius: 32), .orange(0.90, 0.73, radius: 32),
            .blue(0.25, 0.74, radius: 32), .blue(0.75, 0.74, radius: 32)
        ]

        let triangles: [Triangle] = [
            .equilateral(x: 0.50, y: 0.24, radius: 46, rotationDegrees: 180),
            .wedge(x: 0.27, y: 0.57, width: 165, height: 145, rotationDegrees: 0),
            .wedge(x: 0.73, y: 0.57, width: 165, height: 145, rotationDegrees: 0)
        ]

        return Blueprint(name: "Delta", pegs: pegs, triangles: triangles)
    }

    // MARK: - Echo: Orbital Rings
    private static func makeEcho() -> Blueprint {
        var pegs: [Peg] = []
        let centerX = 0.50
        let centerY = 0.48

        for index in 0..<12 {
            let angle = (Double(index) / 12.0) * 2.0 * .pi
            let x = centerX + 0.34 * cos(angle)
            let y = centerY + 0.26 * sin(angle)
            let kind: PreloadedLevelsHelper.PegKind
            if index == 0 || index == 6 {
                kind = .powerUp
            } else if index == 3 || index == 9 {
                kind = .point
            } else {
                kind = .normal
            }
            pegs.append(Peg(kind, x: x, y: y, radius: 32))
        }

        for index in 0..<6 {
            let angle = (Double(index) / 6.0) * 2.0 * .pi + (.pi / 6.0)
            let x = centerX + 0.16 * cos(angle)
            let y = centerY + 0.13 * sin(angle)
            pegs.append(.orange(x, y, radius: 32))
        }

        pegs.append(.green(centerX, centerY, radius: 40))

        let triangles: [Triangle] = [
            .equilateral(x: 0.11, y: 0.23, radius: 48, rotationDegrees: 135),
            .equilateral(x: 0.89, y: 0.23, radius: 48, rotationDegrees: -135),
            .equilateral(x: 0.11, y: 0.73, radius: 48, rotationDegrees: 45),
            .equilateral(x: 0.89, y: 0.73, radius: 48, rotationDegrees: -45)
        ]

        return Blueprint(name: "Echo", pegs: pegs, triangles: triangles)
    }

    // MARK: - Foxtrot: Fortress Vault
    private static func makeFoxtrot() -> Blueprint {
        let pegs: [Peg] = [
            // Upper rampart
            .blue(0.14, 0.21), .orange(0.26, 0.21), .blue(0.38, 0.20),
            .blue(0.62, 0.20), .orange(0.74, 0.21), .blue(0.86, 0.21),
            // Flanking approach pockets
            .blue(0.11, 0.35, radius: 32), .green(0.23, 0.35, radius: 32),
            .green(0.77, 0.35, radius: 32), .blue(0.89, 0.35, radius: 32),
            .orange(0.11, 0.47, radius: 32), .orange(0.89, 0.47, radius: 32),
            .blue(0.12, 0.73, radius: 32), .blue(0.88, 0.73, radius: 32),
            // Vault treasure interior
            .orange(0.38, 0.48, radius: 32), .orange(0.50, 0.48, radius: 32), .orange(0.62, 0.48, radius: 32),
            .blue(0.36, 0.60, radius: 32), .green(0.50, 0.60, radius: 32), .blue(0.64, 0.60, radius: 32),
            .orange(0.32, 0.72, radius: 32), .orange(0.44, 0.72, radius: 32),
            .orange(0.56, 0.72, radius: 32), .orange(0.68, 0.72, radius: 32)
        ]

        let triangles: [Triangle] = [
            .wedge(x: 0.50, y: 0.34, width: 220, height: 110, rotationDegrees: 0),
            .wedge(x: 0.18, y: 0.60, width: 120, height: 95, rotationDegrees: 60),
            .wedge(x: 0.82, y: 0.60, width: 120, height: 95, rotationDegrees: -60)
        ]

        return Blueprint(name: "Foxtrot", pegs: pegs, triangles: triangles)
    }

    // MARK: - Golf: Double Helix
    private static func makeGolf() -> Blueprint {
        var pegs: [Peg] = []

        let steps = 8
        for index in 0..<steps {
            let t = Double(index) / Double(steps - 1)
            let x = 0.12 + t * 0.76
            let phase = t * 2.0 * .pi

            let yStrandA = 0.48 + 0.24 * sin(phase)
            let yStrandB = 0.48 - 0.24 * sin(phase)

            if abs(yStrandA - yStrandB) < 0.10 {
                pegs.append(.green(x, 0.48, radius: 34))
            } else {
                let kindA: PreloadedLevelsHelper.PegKind = index.isMultiple(of: 2) ? .point : .normal
                let kindB: PreloadedLevelsHelper.PegKind = index.isMultiple(of: 2) ? .normal : .point
                pegs.append(Peg(kindA, x: x, y: yStrandA, radius: 32))
                pegs.append(Peg(kindB, x: x, y: yStrandB, radius: 32))
            }
        }

        pegs.append(contentsOf: [
            .blue(0.15, 0.24, radius: 32), .orange(0.50, 0.25, radius: 32), .blue(0.85, 0.24, radius: 32),
            .green(0.50, 0.48, radius: 32),
            .blue(0.15, 0.72, radius: 32), .orange(0.50, 0.71, radius: 32), .blue(0.85, 0.72, radius: 32)
        ])

        let triangles: [Triangle] = [
            .equilateral(x: 0.31, y: 0.48, radius: 52, rotationDegrees: 90),
            .equilateral(x: 0.69, y: 0.48, radius: 52, rotationDegrees: -90)
        ]

        return Blueprint(name: "Golf", pegs: pegs, triangles: triangles)
    }

    // MARK: - Hotel: Grand Cathedral
    private static func makeHotel() -> Blueprint {
        let pegs: [Peg] = [
            // High vaulted nave arch
            .blue(0.13, 0.26, radius: 32), .orange(0.24, 0.22, radius: 32), .blue(0.37, 0.20, radius: 32),
            .green(0.50, 0.19, radius: 32),
            .blue(0.63, 0.20, radius: 32), .orange(0.76, 0.22, radius: 32), .blue(0.87, 0.26, radius: 32),
            // Twin cathedral side pillars
            .orange(0.12, 0.40, radius: 32), .blue(0.12, 0.52, radius: 32),
            .orange(0.12, 0.64, radius: 32), .blue(0.12, 0.75, radius: 32),
            .orange(0.88, 0.40, radius: 32), .blue(0.88, 0.52, radius: 32),
            .orange(0.88, 0.64, radius: 32), .blue(0.88, 0.75, radius: 32),
            // Central stained-glass X-cross + altar
            .orange(0.50, 0.32, radius: 32),
            .orange(0.39, 0.43, radius: 32), .orange(0.61, 0.43, radius: 32),
            .green(0.50, 0.51, radius: 32),
            .orange(0.39, 0.59, radius: 32), .orange(0.61, 0.59, radius: 32),
            .blue(0.39, 0.72, radius: 32), .green(0.50, 0.74, radius: 32), .blue(0.61, 0.72, radius: 32),
            // Buttress pockets
            .blue(0.24, 0.52, radius: 32), .blue(0.76, 0.52, radius: 32)
        ]

        let triangles: [Triangle] = [
            .equilateral(x: 0.27, y: 0.37, radius: 48, rotationDegrees: 45),
            .equilateral(x: 0.73, y: 0.37, radius: 48, rotationDegrees: -45),
            .equilateral(x: 0.26, y: 0.67, radius: 48, rotationDegrees: -30),
            .equilateral(x: 0.74, y: 0.67, radius: 48, rotationDegrees: 30)
        ]

        return Blueprint(name: "Hotel", pegs: pegs, triangles: triangles)
    }
}
