import UIKit

class GameBoardViewController: UIViewController, IGameManager {
    var displayLink: CADisplayLink?
    var isLoopRunning: Bool = false
    let gameEngine = GameEngine()

    private let playfield = BoardViewport()
    private let levelQuery: LevelQuery? = CoreDataLevelQuery()
    private var lastUpdateTime: CFTimeInterval = 0
    private var gameStateObservers: [GameStateObserver] = []
    private let pegHitAudio = PegHitAudio()
    private var soundedPegIDs: Set<UUID> = []
    private var boardContentSize: CGSize = .zero
    private var pendingBuiltInLevelID: UUID?
    private weak var cannonView: CannonView?
    private weak var bucketView: BucketView?

    override func viewDidLoad() {
        super.viewDidLoad()

        view.addSubview(playfield)
        loadCannon()
        reloadBoard()
    }

    override func viewDidLayoutSubviews() {
        super.viewDidLayoutSubviews()
        layoutPlayfield()
    }

    override func viewDidAppear(_ animated: Bool) {
        super.viewDidAppear(animated)

        if let id = pendingBuiltInLevelID {
            pendingBuiltInLevelID = nil
            let size = playfield.boardSize(for: view.bounds.size)
            let levels = PreloadedLevelsHelper.getPreloadedLevels(
                boundaryWidth: size.width, boundaryHeight: size.height
            )
            if let level = levels.first(where: { $0.id == id }) {
                setLevel(level)
            }
        }
    }

    override func viewWillDisappear(_ animated: Bool) {
        super.viewWillDisappear(animated)
        displayLink?.invalidate()
    }

    @objc func gameLoop(displayLink: CADisplayLink) {
        guard lastUpdateTime > 0 else {
            lastUpdateTime = displayLink.timestamp
            return
        }

        let deltaTime = displayLink.timestamp - lastUpdateTime
        lastUpdateTime = displayLink.timestamp

        refreshGame(deltaTime: deltaTime)
    }

    func reloadBoard() {
        soundedPegIDs.removeAll()
        clearBoard()
        layoutPlayfield()
        setGameBoundary(bounds: playfield.bounds)
        loadBoard()
    }

    func notifyGameStateObservers(_ gameState: GameState) {
        for (id, peg) in gameState.collidedPegs where soundedPegIDs.insert(id).inserted {
            pegHitAudio.play(for: peg)
        }

        gameStateObservers.removeAll(where: { observer in
            !observer.observe(gameState)
        })
    }

    func showGameEndAlert(title: String, message: String) {
        let alert = UIAlertController(title: title, message: message, preferredStyle: .alert)
        alert.addAction(UIAlertAction(title: "OK", style: .default) { _ in
        })
        present(alert, animated: true, completion: nil)
    }

    func setLevel(_ levelId: UUID) {
        let emptyLevel = LevelModel(id: levelId, name: "")

        let size = BoardViewport.standardSize
        let level = levelQuery?
            .fetchByIdOrElseWithPreloadedLevels(
                levelId,
                emptyLevel,
                boundaryWidth: size.width,
                boundaryHeight: size.height
            ) ?? emptyLevel

        setLevel(level)
        if PreloadedLevelsHelper.isLevelPreloaded(level) {
            pendingBuiltInLevelID = level.id
        }
    }

    func setLevel(_ level: LevelModel) {
        pendingBuiltInLevelID = nil
        boardContentSize = level.board.contentSize
        gameEngine.reset(board: level.board)
        reloadBoard()
    }

    private func layoutPlayfield() {
        playfield.fit(in: view.bounds, containing: boardContentSize)
        let size = playfield.bounds.size
        let state = gameEngine.snapshot()
        if state.boundary.width != size.width || state.boundary.height != size.height {
            setGameBoundary(bounds: playfield.bounds)
            bucketView?.center = gameEngine.snapshot().bucket.center.toCGPoint()
        }
        if let cannonView {
            cannonView.center = CGPoint(x: playfield.bounds.midX, y: cannonView.bounds.height / 2)
        }
    }

    private func loadBoard() {
        let gameState = gameEngine.snapshot()
        loadPegs(gameState)
        loadBucket(gameState)
        loadTriangularBlocks(gameState)
    }

    private func clearBoard() {
        clearPegs()
        clearBucket()
        clearTriangularBlocks()
        clearBall()
        gameStateObservers.removeAll()
    }

    private func loadPegs(_ gameState: GameState) {
        for peg in gameState.pegs.values {
            peg.render(renderer: self)
        }
    }

    private func loadBucket(_ gameState: GameState) {
        let bucketView = BucketView(bucket: gameState.bucket)
        self.bucketView = bucketView
        playfield.addSubview(bucketView)
        gameStateObservers.append(bucketView)
    }

    private func loadTriangularBlocks(_ gameState: GameState) {
        for block in gameState.triangularBlocks {
            block.render(renderer: self)
        }
    }

    private func loadCannon() {
        let cannonView = CannonView(gameLaunchBallDelegate: self)
        self.cannonView = cannonView
        playfield.addSubview(cannonView)
    }

    private func clearPegs() {
        playfield.subviews
            .compactMap { subview in subview as? PegView }
            .forEach { pegView in pegView.removeFromSuperview() }
    }

    private func clearTriangularBlocks() {
        playfield.subviews
            .compactMap { subview in subview as? TriangularBlockView }
            .forEach { triangleBlockView in triangleBlockView.removeFromSuperview() }
    }

    private func clearBucket() {
        playfield.subviews
            .compactMap { subview in subview as? BucketView }
            .forEach { bucketView in bucketView.removeFromSuperview() }
    }

    private func clearBall() {
        playfield.subviews
            .compactMap { subview in subview as? BallView }
            .forEach { ballView in ballView.removeFromSuperview() }
    }
}

extension GameBoardViewController: PegRenderer {

    func render(peg: NormalPegModel) {
        let pegView = BluePegView(peg: peg, deletePegDelegate: nil, updatePegDelegate: nil, hasGestures: false)
        playfield.addSubview(pegView)
        gameStateObservers.append(pegView)
    }

    func render(peg: PointPegModel) {
        let pegView = OrangePegView(peg: peg, deletePegDelegate: nil, updatePegDelegate: nil, hasGestures: false)
        playfield.addSubview(pegView)
        gameStateObservers.append(pegView)
    }

    func render(peg: PowerUpPegModel) {
        let pegView = GreenPegView(peg: peg, deletePegDelegate: nil, updatePegDelegate: nil, hasGestures: false)
        playfield.addSubview(pegView)
        gameStateObservers.append(pegView)
    }
}

extension GameBoardViewController: BlockRenderer {
    func render(block: TriangularBlockModel) {
        let blockView = TriangularBlockView(
            triangularBlock: block,
            deleteTriangularBlockDelegate: nil,
            updateTriangularBlockDelegate: nil,
            hasGestures: false
        )
        playfield.addSubview(blockView)
    }
}

extension GameBoardViewController: GameLaunchBallDelegate {

    func launchBall(from source: CGPoint, to target: CGPoint) {
        guard isLoopRunning else {
            return
        }

        let previousGameState = gameEngine.snapshot()

        let gameState = gameEngine.launchBall(
            from: Position(xCartesian: source.x, yCartesian: source.y),
            to: Position(xCartesian: target.x, yCartesian: target.y)
        )

        guard let ball = gameState.activeBall, ball != previousGameState.activeBall else {
            return
        }

        let ballView = BallView(ball: ball)
        playfield.addSubview(ballView)
        gameStateObservers.append(ballView)

        notifyGameStateObservers(gameState)
    }

}
