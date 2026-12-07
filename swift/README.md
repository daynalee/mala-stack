# Mala Stack — Swift native puzzle starter

**What this is:** the native iOS starting point for the puzzle version Jiachen approved on 2026-12-06 — a relaxing Sichuan mala hot pot **Sort & Jam** puzzle, based on the market research that ranked it #1 for organic downloads (Puzzle is the only top genre growing downloads in 2026; Sort & Jam revenue +128.8% YoY; the Sichuan mala puzzle niche in the US has no owner yet).

**What it is not yet:** a finished, compiled game. This is a starter scaffold — real Swift / SpriteKit code for the core loop, plus the design. It has **not** been compiled here (this machine has no Xcode / Swift toolchain), so the first compile on a Mac is the next step.

## How to open it (needs a Mac)

1. On a Mac, open Xcode and create a new project: **App → iOS → SpriteKit Game**, name it `MalaStack`, language Swift.
2. Copy the files in `Sources/` into that project (replace the template `GameScene.swift`).
3. Build and run on an iPhone / iPad simulator, then on a real device to feel the touch and tilt.
4. Art: drop your existing cute dish / ingredient art in as asset catalog images, named to match the `Dish` ids (`mapotofu`, `dandan`, `kungpao`, `twicecooked`, `malahotpot`, etc.).

## The core loop (30 seconds to understand)

- Identical Sichuan dishes / hot-pot ingredients slide into mala pots.
- Fill a pot of **3 identical** dishes to clear it, with a steam burst.
- Don't let the pot overflow. Near-overflow is the "one more!" moment.
- Earn **stars** (skill, unlocks new stalls / dishes) and **coins** (spent on ingredients and tools) — stars + coins only, no other currency.
- No energy wall, no timer by default. A timed "lunch rush" mode is optional, not the default.
- Night-market meta: serve customer orders, unlock a new stall / broth / city, collect real dishes in a food codex (Mapo Tofu 麻婆豆腐, Dan Dan Noodles 担担面, Mala Hot Pot 麻辣火锅, Kung Pao Chicken 宫保鸡丁, Twice-Cooked Pork 回锅肉).

## Files

- `DESIGN.md` — the full game design from the research: loop, levels, economy, ASO title, launch checklist.
- `Sources/Models.swift` — dishes, pots, game state, stars + coins economy.
- `Sources/PuzzleBoard.swift` — the sort logic: add an ingredient, clear a full pot, detect overflow.
- `Sources/GameScene.swift` — the SpriteKit scene: pots, drag/tap to sort, steam clear animation hooks, tilt-free (touch first; gyroscope pour is a later step).
- `Sources/MalaStackApp.swift` — SwiftUI app entry that hosts the SpriteKit view.

## Economy (from the cooking-game balance review)

- Start with 120 coins. Dishes cost 25–45 coins in ingredients.
- Earn: 1 star = 15 coins, 2 stars = 25, 3 stars = 40, gold star +10, first time clearing a dish +20.
- A 1-star run barely breaks even, a 2-star run makes a small profit, a 3-star run makes a good profit — so improving is what pays.

## Next steps after first compile

1. Tune the fall speed and pot count so Level 1 is easy and Level 3 (Mala Master) is tight.
2. Add the steam-burst clear animation and the near-overflow warning.
3. Add the Mala Heat meter, peppercorn freeze, combo chains, and Mala Save! bonuses.
4. Add the daily puzzle and the food codex.
5. Merge Dumplings as a v2 mode, reusing the same art, codex and audio.
