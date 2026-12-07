# Journey — how Mala Stack got here

Jiachen's dev log, in order. Started 6 December 2026.

## 1. A cute Chinese home-cooking game (Dec 6, 2026)

It started as a cute, mobile-first Chinese home-cooking web game: 10 launch recipes (Tomato Egg Stir-Fry 番茄炒蛋, Egg Fried Rice, Smashed Cucumber, Scallion Oil Noodles, Steamed Egg Custard, Garlic Bok Choy, Scallion Pancakes, Wonton Soup, Mapo Tofu, Dan Dan Noodles), a market to shop in, Cooking Mama-style mini-games (chop, stir, flip, pour), and a real, cookable recipe for every dish.

Rules set early and kept:

- **Cute faces stay.** Soft, warm, rounded storybook art. The food has faces.
- **Simplified Chinese for everything.**
- **Adults first** (25–45 home cooks, takeout lovers, Chinese diaspora reconnecting), not a kids' game and not a language app. Chinese names + pinyin are flavour, not lessons.
- **No ingredient card swaps, ever.** This became a standing rule after Jiachen had to catch it more than once: chop must show the food splitting into its real cut form (tomato wedges with seeds, scallion thin rings), pour must show the liquid level rising, eggs must crack on the wok edge and the yolk must drop in. The actual chopped pieces go in the wok, never a card. Verify live in the game, never trust a build report alone.
- **Cozy v1, no customers.** Customers and a tool shop were parked for v2.

Other things built along the way: a chef picker (Panda, Red Panda, Dragon, Phoenix, Nine-Tailed Fox, Ox, with a self-chosen or auto-generated Chinese name), unlock tiers (start with 3 recipes, earn stars to unlock the rest), a market with a real 杆秤 steelyard scale for weighing produce, an egg picker (tap individual eggs), advanced cuts (julienne, diagonal, mince, cubes), and a Fruit Ninja-style slice mode with Chinese fruits and a cleaver.

## 2. Make it cost something, and make cooking matter

- **Ingredients cost coins.** Every ingredient has a price at its stall. You start with 100–120 coins and earn more by cooking (15 / 25 / 40 coins for 1 / 2 / 3 stars, +10 for gold, +20 for a first clear). Too cheap and there is no tension; too expensive and you get stuck. The balance chosen: a 1-star cook barely breaks even, a 2-star cook makes a small profit, a 3-star cook makes a good profit — so improving is what pays.
- **Score = how well you cooked.** Too little oil and food sticks and burns; too much and it is greasy. Uneven chops cook unevenly. Slow stirring burns the bottom. The result screen says why in plain words ("Too little oil — the eggs stuck a little"), not just a number.
- **Consequences, like Cooking Mama.** Crack an egg too hard and shell bits fall in and the yolk breaks. Stir too fast and food splashes out. A sloppy step must visibly hurt the dish — burnt spots, shell bits, greasy shine — and a perfect step must make it beautiful. No hard fail, you can still finish the dish.

## 3. The honest problem: copying Cooking Mama is hard

Jiachen asked the right question: is the cooking game actually fun, and is it easier to make the game where buyers come and pay you for your food?

The honest answer: the Cooking Mama game needs 5–6 different mini-games all feeling perfect, and we kept adding features in parallel builds, so each one only partly landed. The customer / stall game is easier to make fun — take order, cook, serve before patience runs out, get tips — because the stakes are clear and the loop is simple.

And a second, bigger question: puzzle games are the only genre growing in 2026. Is there a way to make this a puzzle game instead?

## 4. Market research (US, Dec 6–7, 2026)

Full findings in [docs/market-research.md](docs/market-research.md). The short version:

- Puzzle is the only top genre growing downloads and revenue in 2026. In Q3 2026 it did 2.59bn downloads (+8% YoY) and $4.14bn IAP (+13% YoY), while most genres fell.
- Sort & Jam is the fastest riser inside puzzle: +128.8% YoY, 40.4% of puzzle downloads.
- The winning pattern in 2026 breakouts is the same every time: one rule legible in 3 seconds muted, a satisfying clear, a visible near-miss.
- Merge dumplings is the best *revenue* idea, but Gossip Harbor owns the top and it is the heaviest build for one person. Match-3 is the hardest to break into (only 1 of 120 new match-3 games reached $100k/month in H1 2026).
- Ranked #1 for organic downloads: **Steamer Stack, a Sort & Jam puzzle** — sort identical dishes, clear 3, don't overflow — with a night-market meta.

## 5. Picking the theme: not dim sum, not Central China — Sichuan

The research first recommended dim sum. Jiachen rejected it: dim sum is Hong Kong / South China, not his game.

Central China was considered (Hunan chili, Wuhan hot dry noodles, Henan beef noodles) — unique, and less used in games. Then Sichuan: more recognisable in the US, more search demand, very TikTok-friendly (red chili oil, bubbling mala broth, the numbing-spicy hook), and still no big Sichuan puzzle game owning US search. Sichuan won for the US launch.

So the game became **Mala Stack: a Sichuan mala hot pot Sort & Jam puzzle**. Dishes: Mapo Tofu 麻婆豆腐, Dan Dan Noodles 担担面, Mala Hot Pot 麻辣火锅, Kung Pao Chicken 宫保鸡丁, Twice-Cooked Pork 回锅肉, Chongqing Noodles 重庆小面.

## 6. Making it more addicting, more unique

The first sort idea was too plain — just sort and clear. The improvements added:

- **Mala Heat meter** — heat rises with every clear, broth bubbles faster, colour deepens amber → chili red. Higher heat, more points, more risk.
- **Peppercorn freeze** — a Sichuan peppercorn numbs a pot, freezing it for a few seconds.
- **Combo chains** — clear 3 pots in a row for a big bonus.
- **Mala Save!** — a near-miss overflow save gives a bonus and a shareable clip.
- **Spice progression** — Mild → Mala → Extra Mala, unlocking new ingredients.
- **Daily Lunch Rush** — one timed board a day, opt-in, streaks that pause instead of punishing.
- **Spice Score** — share your score, challenge a friend to beat your mala level.
- Still relaxing by default: no timer, no energy wall in the main mode. The mala itself is the differentiator — chili oil swirls, peppercorn pops, broth that changes colour — not a generic hot pot skin.

## 7. Playable web draft

A playable web draft was built (Mala Hot Pot Puzzle): tap pots to sort, clear 3, Mala Heat ×1–×3, Peppercorn Numb and Chili Bomb power-ups, 3 spice levels, score + coins, dish unlocks. See [docs/prototype.md](docs/prototype.md).

Two things Jiachen caught and got fixed: the Play Again button did nothing (it used an inline click the page blocked — now wired properly and resets the level), and the first layout was not cute enough (redesigned soft and kawaii: polka-dot cream, a bobbing hot pot mascot with a face, pastel stat bubbles, puffy pill buttons).

## What was learned

- **Mechanic first, theme second.** The theme is the amplifier; the sort loop is the download engine.
- **One polished loop beats ten half-built systems.** The cooking game stalled because too many features landed in parallel. Mala Stack is one core loop, done well.
- **Consequences make cooking (and sorting) fun.** A bad move has to be visible in the dish / pot, not just a lower number.
- **No energy wall is itself a differentiator** against the merge leaders, whose players complain about it most.
- **Speed matters more than polish** in a wave like Sort & Jam — the mechanic's window is measured in quarters, not years.

## What's next

1. **Swift native build** — the starter is in `swift/`. First compile on a Mac with Xcode, then tune fall speed and basket count so Level 1 is easy and Level 3 is tight.
2. **Add the mala systems to the Swift build** — Mala Heat, peppercorn freeze, combos, near-miss saves, spice progression, daily Lunch Rush.
3. **US App Store launch** — title `Mala Stack: Sichuan Hot Pot Sort Puzzle`, subtitle `Mala Food Sorting Jam`, Puzzle + Casual categories, EN + Simplified + Traditional Chinese localisation.
4. **Featuring nomination** — App Launch + Lunar New Year In-App Event, filed 6–12 weeks ahead.
5. **TikTok clip engine** — 20+ muted 9:16 clips before launch (clear, near-miss, daily puzzle, codex unlock), then 2–3 a day at launch. Film the food, not the UI.
6. **Merge Dumplings as v2** — reusing the same art, codex, and audio, once Mala Stack is live.
