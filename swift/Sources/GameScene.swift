import SpriteKit

/// Mala Stack scene — the sort core, touch first.
///
/// - Tap a pot to send the current ingredient there.
/// - Drag an ingredient to place it precisely.
/// - A pot of 3 identical dishes clears with a steam burst.
/// - Near-overflow: when only one empty pot is left, show the warning.
///
/// This is a starter scene: the board logic lives in PuzzleBoard, the
/// visuals here are placeholders (rounded mala pot shapes + dish labels)
/// until the cute dish art is dropped into the asset catalog.
final class GameScene: SKScene {
    private var board: PuzzleBoard
    private let level: Level
    private var currentDish: Dish?
    private var basketNodes: [SKShapeNode] = []
    private var currentDishNode: SKLabelNode?

    init(size: CGSize, level: Level) {
        self.level = level
        self.board = PuzzleBoard(basketCount: level.basketCount)
        super.init(size: size)
        backgroundColor = .systemBackground
        scaleMode = .aspectFill
    }

    required init?(coder: NSCoder) { fatalError("init(coder:) has not been implemented") }

    override func didMove(to view: SKView) {
        drawBaskets()
        dealNextDish()
    }

    private func drawBaskets() {
        basketNodes = []
        let spacing = size.width / CGFloat(level.basketCount + 1)
        for i in 0..<level.basketCount {
            let node = SKShapeNode(rectOf: CGSize(width: 90, height: 70), cornerRadius: 16)
            node.position = CGPoint(x: spacing * CGFloat(i + 1), y: size.height * 0.35)
            node.fillColor = .systemRed
            node.strokeColor = .brown
            node.name = "basket-\(i)"
            addChild(node)
            basketNodes.append(node)
        }
    }

    private func dealNextDish() {
        let dishes = Array(Dish.starterDishes.prefix(level.dishTypes))
        currentDish = dishes.randomElement()
        currentDishNode?.removeFromParent()
        guard let dish = currentDish else { return }
        let label = SKLabelNode(text: "\(dish.chineseName) \(dish.englishName)")
        label.fontSize = 20
        label.position = CGPoint(x: size.width / 2, y: size.height * 0.75)
        label.name = "current-dish"
        addChild(label)
        currentDishNode = label
    }

    override func touchesEnded(_ touches: Set<UITouch>, with event: UIEvent?) {
        guard let touch = touches.first, let dish = currentDish else { return }
        let location = touch.location(in: self)
        for (index, node) in basketNodes.enumerated() where node.contains(location) {
            // A wrong pot (different dish, or already full) is a miss:
            // the dish stays in hand, no points, no new dish dealt.
            let before = board.baskets[index].count
            let cleared = board.place(dish, in: index)
            guard board.baskets[index].count > before || cleared else { return }
            if cleared {
                // TODO: steam-burst animation + sound, then redraw that pot.
                print("Cleared a pot of \(dish.englishName)! Score: \(board.score)")
            }
            if board.hasOverflowed {
                // TODO: overflow state — one-tap retry, no hard fail.
                print("Pot overflowed — retry is one tap away.")
            }
            dealNextDish()
            return
        }
        // Tapped outside a pot: nothing happens. No points for a miss.
    }
}
