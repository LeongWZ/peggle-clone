import UIKit

final class BoardViewport: UIView {
    static let standardSize = CGSize(width: 1_024, height: 1_120)

    init() {
        super.init(frame: CGRect(origin: .zero, size: Self.standardSize))
        clipsToBounds = true
        accessibilityIdentifier = "playfield"

        let background = UIImageView(image: UIImage(named: "background"))
        background.frame = bounds
        background.autoresizingMask = [.flexibleWidth, .flexibleHeight]
        background.contentMode = .scaleAspectFill
        background.isUserInteractionEnabled = false
        addSubview(background)
    }

    required init?(coder: NSCoder) {
        fatalError("BoardViewport is created in code")
    }

    func boardSize(for availableSize: CGSize, containing contentSize: CGSize = .zero) -> CGSize {
        let minimumSize = CGSize(
            width: max(Self.standardSize.width, contentSize.width),
            height: max(Self.standardSize.height, contentSize.height)
        )
        guard traitCollection.userInterfaceIdiom == .phone,
              availableSize.width > 0, availableSize.height > 0 else {
            return minimumSize
        }

        let scale = min(availableSize.width / minimumSize.width, availableSize.height / minimumSize.height)
        return CGSize(width: availableSize.width / scale, height: availableSize.height / scale)
    }

    func fit(in availableBounds: CGRect, containing contentSize: CGSize) {
        guard availableBounds.width > 0, availableBounds.height > 0 else {
            return
        }
        let size = boardSize(for: availableBounds.size, containing: contentSize)
        let scale = min(availableBounds.width / size.width, availableBounds.height / size.height)
        bounds.size = size
        center = CGPoint(x: availableBounds.midX, y: availableBounds.midY)
        transform = CGAffineTransform(scaleX: scale, y: scale)
    }
}
