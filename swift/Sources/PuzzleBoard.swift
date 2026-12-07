import Foundation

/// The Sort & Jam core: identical dishes slide into mala pots.
/// A pot with 3 identical dishes clears. If every pot is full
/// with no clear possible, the pot overflows.
///
/// This is pure logic — no SpriteKit here — so it can be unit-tested
/// on its own before the scene is wired up.
struct PuzzleBoard {
    static let clearSize = 3

    /// One pot holds up to `clearSize` dishes of a single type.
    struct Basket {
        var dish: Dish?
        var count: Int = 0
        var isEmpty: Bool { dish == nil }
        var isFull: Bool { count >= PuzzleBoard.clearSize }
    }

    private(set) var baskets: [Basket]
    private(set) var score: Int = 0
    private(set) var clears: Int = 0

    init(basketCount: Int) {
        baskets = Array(repeating: Basket(), count: basketCount)
    }

    /// Place `dish` in pot `index`. Returns true if it cleared.
    /// Returns false (and does nothing) if the pot holds a different dish.
    @discardableResult
    mutating func place(_ dish: Dish, in index: Int) -> Bool {
        guard baskets.indices.contains(index) else { return false }
        guard !baskets[index].isFull else { return false }
        if let current = baskets[index].dish, current != dish { return false }

        baskets[index].dish = dish
        baskets[index].count += 1

        if baskets[index].isFull {
            clearBasket(index)
            return true
        }
        return false
    }

    private mutating func clearBasket(_ index: Int) {
        baskets[index] = Basket()
        clears += 1
        score += 100
    }

    /// True when every pot is full — the stack has overflowed.
    var hasOverflowed: Bool {
        baskets.allSatisfy { $0.isFull }
    }

    /// True when at least one pot is empty — there is always a move.
    var hasEmptyBasket: Bool {
        baskets.contains { $0.isEmpty }
    }

    mutating func reset(basketCount: Int) {
        baskets = Array(repeating: Basket(), count: basketCount)
        score = 0
        clears = 0
    }
}
