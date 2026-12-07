# Mala Stack — design

## One-line pitch
A relaxing Sichuan mala hot pot sort puzzle in a night-market stall. Sort identical dishes into bubbling mala pots, clear a pot of 3, don't overflow.

## Why this one (from the 2026-12-06 market research)
- Puzzle is the only top App Store genre growing downloads in 2026: 2.59bn downloads in Q3 2026, +8% YoY, while most genres fell.
- Sort & Jam: revenue +128.8% YoY, 40.4% of puzzle downloads.
- The Sichuan mala sort niche in the US has no owner — HotPot Master, the strongest hot-pot rival, has only 3.6K US ratings, and most dim-sum / hot-pot puzzles have under 300. Proven search demand, no winner.
- Food Merge-2 is saturated at the top (Gossip Harbor, Tasty Travels). Merge Dumplings is the best *revenue* idea and the second-best *download* idea — keep it for v2, not the launch.
- Match-3 is the hardest to break into: only 1 of 120 new match-3 games reached $100k/month in H1 2026.
- Viral property to protect: one rule legible in 3 seconds muted, a satisfying clear, a visible near-miss.

## Core loop
1. Ingredients slide in from the top / conveyor, one at a time.
2. Player taps / drags an ingredient into a mala pot.
3. A pot with 3 identical dishes clears with a steam burst and scores.
4. If all pots fill with no clear, the pot overflows — level ends, no hard fail, retry is one tap.
5. Customer orders sit above the pots: clear the dish they asked for to serve them and earn coins.

## Mala systems (what makes it addicting and unique)
- **Mala Heat meter** — every clear raises the heat. The broth bubbles faster and deepens from amber to chili red. Higher heat = more points, but the pot fills faster.
- **Peppercorn freeze** — a Sichuan peppercorn power-up numbs a pot, freezing it for a few seconds.
- **Combo chains** — clear 3 pots in a row for a big bonus.
- **Mala Save!** — save the pot right before it overflows for a bonus and a shareable clip.
- **Spice progression** — Mild → Mala → Extra Mala, each unlocking new Sichuan ingredients.
- **Daily Lunch Rush** — one timed board a day, opt-in only. Streaks pause, never punish.
- **Spice Score** — share your score, challenge a friend to beat your mala level.

## Levels
- Level 1, Little Helper: 3 pots, slow slide, 3 dish types, forgiving.
- Level 2, Home Cook: 4 pots, faster, 4 dish types, more orders.
- Level 3, Mala Master: 5 pots, fast, 5 dish types, tight near-misses, score multiplier.

## Controls (iPhone / iPad, touch first)
- Tap a pot to send the current ingredient there; drag to place it precisely.
- Long-press to hold an ingredient and look at the board.
- Swipe / flick to toss a wrong pick back (costs a move, not a life).
- Tilt / gyroscope pour is a later cooking-mode step, not in the sort core.

## Currencies — stars + coins only
- Stars: skill, unlock new stalls, dishes and levels.
- Coins: money, earned by clearing, spent on ingredients and tools.
- A 90%+ level gets a gold star, not a separate gold count. Ingredient friends live only in the journal, not on the home stats.

## Meta
- Night-market stall: unlock a new stall / broth / city each week.
- Food codex: real Sichuan dishes with Chinese names + pinyin and one real fact each. Simplified Chinese throughout.
- Daily puzzle: one board a day, shareable result card.
- Seasonal events: Lunar New Year (red-envelope daily puzzle), Mid-Autumn Festival, Dragon Boat Festival (zongzi).

## Monetisation (ads-first, no energy wall)
- Interstitial after a level, rewarded revive, $9.99 no-ads.
- No hard energy wall — that is the differentiator against the merge leaders.

## App Store listing (suggested, verify keyword volume before launch)
- Title: `Mala Stack: Sichuan Hot Pot Sort Puzzle`
- Subtitle: `Mala Food Sorting Jam`
- Keywords (100 chars, iOS): sort puzzle, food sort, mala, hot pot, sichuan, sorting games, cooking puzzle, match 3, relaxing, offline
- Localise EN + Simplified + Traditional Chinese.
- Featuring pitch: Lunar New Year launch / event, with a "why I built my grandmother's mala hot pot" Today-story angle.

## What to measure in 30 days
- Search rank for "mala puzzle / hotpot sort / sichuan game"
- Listing conversion (games band is 3–5%)
- Share rate per level, D1 retention (45%+ is good for casual, as a benchmark not a promise)
