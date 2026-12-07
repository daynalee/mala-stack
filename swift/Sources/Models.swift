import Foundation

// MARK: - Dishes
// Real Sichuan dishes with real names. Simplified Chinese throughout.
// Art assets should be named to match `id` (e.g. "mapotofu", "dandan").

struct Dish: Identifiable, Hashable {
    let id: String
    let englishName: String
    let chineseName: String
    let pinyin: String
    let funFact: String
    let coinCost: Int

    static let starterDishes: [Dish] = [
        Dish(id: "mapotofu", englishName: "Mapo Tofu", chineseName: "麻婆豆腐", pinyin: "má pó dòu fǔ",
             funFact: "Mala means numbing and spicy — the peppercorn tingles, the chili burns.", coinCost: 6),
        Dish(id: "dandan", englishName: "Dan Dan Noodles", chineseName: "担担面", pinyin: "dàn dàn miàn",
             funFact: "Named for the carrying pole street vendors used to sell it from.", coinCost: 5),
        Dish(id: "kungpao", englishName: "Kung Pao Chicken", chineseName: "宫保鸡丁", pinyin: "gōng bǎo jī dīng",
             funFact: "Peanuts, dried chilies, and Sichuan peppercorns — sweet, sour, and numbing at once.", coinCost: 8),
        Dish(id: "twicecooked", englishName: "Twice-Cooked Pork", chineseName: "回锅肉", pinyin: "huí guō ròu",
             funFact: "Boiled first, then fried again with chili bean paste — hence the name.", coinCost: 7),
        Dish(id: "malahotpot", englishName: "Mala Hot Pot", chineseName: "麻辣火锅", pinyin: "má là huǒ guō",
             funFact: "The broth is the star: chili oil on top, peppercorns below, everything cooked in it.", coinCost: 9),
    ]
}

// MARK: - Economy: stars + coins only
// Stars = skill, unlock stalls / dishes / levels. Coins = money, earned
// by clearing, spent on ingredients and tools. A 90%+ level gets a gold
// star, not a separate gold count.

struct Economy {
    static let startingCoins = 120

    /// Coins earned for a finished level, by star count.
    static func coinsEarned(stars: Int, isGoldStar: Bool, isFirstClear: Bool) -> Int {
        let base: Int
        switch stars {
        case 1: base = 15
        case 2: base = 25
        case 3: base = 40
        default: base = 0
        }
        var total = base
        if isGoldStar { total += 10 }
        if isFirstClear { total += 20 }
        return total
    }
}

struct PlayerProgress: Codable {
    var stars: Int = 0
    var coins: Int = Economy.startingCoins
    var unlockedDishIds: Set<String> = ["mapotofu", "dandan", "kungpao"]
    var clearedDishIds: Set<String> = []

    // Note: a gold star is a property of a star (90%+), not a separate
    // currency — so there is deliberately no gold counter here.
}

// MARK: - Level

struct Level: Identifiable {
    let id: Int
    let name: String
    let basketCount: Int
    let dishTypes: Int
    let slideInterval: TimeInterval
    let scoreMultiplier: Double

    static let levels: [Level] = [
        Level(id: 1, name: "Little Helper", basketCount: 3, dishTypes: 3, slideInterval: 2.2, scoreMultiplier: 1.0),
        Level(id: 2, name: "Home Cook", basketCount: 4, dishTypes: 4, slideInterval: 1.6, scoreMultiplier: 1.5),
        Level(id: 3, name: "Mala Master", basketCount: 5, dishTypes: 5, slideInterval: 1.1, scoreMultiplier: 2.0),
    ]
}
