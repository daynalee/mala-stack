# Mala Stack

**Mala Stack — a Sichuan mala hot pot Sort & Jam puzzle game for iOS.**

Sort ingredients into a bubbling mala hot pot, clear a basket of 3 identical dishes, and don't let the pot overflow. Relaxing by default. No energy wall. No timer in the main mode.

## How it plays

1. Ingredients slide in, one at a time.
2. Tap a pot to send the ingredient there. A pot holds only one dish type.
3. Fill a pot with **3 identical dishes** and it clears with a steam burst.
4. If every pot fills with no clear, the pot overflows — retry is one tap, no hard fail.
5. Customer orders sit above the pots: clear the dish they asked for to serve them and earn coins.

## What makes it Mala Stack, not a generic sort game

- **Mala Heat meter** — every clear raises the heat. The broth bubbles faster and deepens from amber to chili red as heat rises. Higher heat = more points, but the pot fills faster.
- **Peppercorn freeze** — a Sichuan peppercorn power-up numbs a pot, freezing it for a few seconds so you can catch up.
- **Combo chains** — clear 3 pots in a row for a big bonus. That is the "one more try" moment.
- **Mala Save!** — save the pot right before it overflows and you get a bonus and a shareable clip.
- **Spice levels** — Mild → Mala → Extra Mala. Each level unlocks new Sichuan ingredients and tighter boards.
- **Daily Lunch Rush** — one timed board a day, opt-in only. Streaks pause, they never punish.
- **Food codex** — real Sichuan dishes with real names, pinyin, and one real fact each. Simplified Chinese throughout.

Dishes include Mapo Tofu 麻婆豆腐, Dan Dan Noodles 担担面, Mala Hot Pot 麻辣火锅, Kung Pao Chicken 宫保鸡丁, Twice-Cooked Pork 回锅肉, and Chongqing Noodles 重庆小面.

## Currencies — stars + coins only

- **Stars** = skill. They unlock new stalls, dishes, and levels. A 90%+ level gets a gold star, not a separate gold count.
- **Coins** = money. Earned by cooking and clearing, spent on ingredients and tools.
- Start with 120 coins. A dish costs about 25–45 coins in ingredients. Earn 15 coins for 1 star, 25 for 2 stars, 40 for 3 stars, +10 for a gold star, +20 for a first clear. A 1-star run barely breaks even, a 3-star run makes a good profit — improving is what pays.

## Why this game

Puzzle is the only top App Store genre growing downloads in 2026, and Sort & Jam is its fastest-growing subgenre (+128.8% YoY). The Sichuan mala puzzle niche in the US has no owner — see [docs/market-research.md](docs/market-research.md).

Target: US App Store first, adults 25–45, home cooks, Chinese diaspora, takeout lovers. Monetisation is ads-first, with a $9.99 no-ads bundle. Launch hook: Lunar New Year featuring.

## In this repo

- [JOURNEY.md](JOURNEY.md) / [docs/thought-process.md](docs/thought-process.md) — how this game got here, from a Chinese home-cooking game to Mala Stack.
- [docs/market-research.md](docs/market-research.md) — the simplified US market research.
- [docs/prototype.md](docs/prototype.md) — the playable web draft.
- [swift/](swift/) — the Swift / SpriteKit native starter. Real code for the sort loop and economy. Not compiled yet — it needs a Mac with Xcode (see [swift/README.md](swift/README.md)).

## Status

- ✅ Idea + US market research (Dec 2026)
- ✅ Playable web draft (Mala Hot Pot Puzzle)
- 🚧 Swift native build (starter scaffold in `swift/`, first compile on a Mac is next)
- ⏳ App Store launch (Lunar New Year featuring nomination, TikTok clips)
