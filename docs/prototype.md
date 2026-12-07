# Prototype — playable web draft

## What it is

**Mala Hot Pot Puzzle** — a playable web draft of Mala Stack, built to test the loop before the native build. It is a prototype, not the final product. The final product is the native Swift build in `swift/`.

## How to play

- Tap a pot to drop the current ingredient into it.
- A pot holds only one dish type.
- Fill a pot with **3 identical dishes** and it clears.
- Don't let the pots overflow.

## What's in the draft

- **Mala Heat meter (×1 to ×3)** — heat rises as you clear.
- **Combo chains** — clear pots in a row for bonus points.
- **Peppercorn Numb** — a power-up that freezes a pot.
- **Chili Bomb** — a power-up for clearing trouble spots.
- **3 spice levels** — Mild / Mala / Extra Mala.
- **Score + coins**, and dish unlocks for Mapo Tofu, Dan Dan Noodles, Kung Pao Chicken, and Mala Hot Pot.
- All Sichuan. No dim sum.

## What was fixed during playtesting

- **Play Again button didn't work.** It used an inline click attribute that the sandboxed page blocks, so it did nothing. It is now wired with a real event listener that closes the end-of-level popup and starts a fresh level (score, pots, heat, and power-ups all reset). Restart does the same.
- **Layout wasn't cute enough.** Redesigned soft and kawaii: polka-dot cream background, a bobbing hot pot mascot with a face and blush cheeks, pastel stat bubbles, pill-shaped puffy buttons, rounded mini-pots with heart labels, a bouncy pop-in result popup. Gameplay unchanged.

## What the draft does NOT prove

- Touch feel on a real iPhone (tilt, haptics, 60fps slicing) — that is what the Swift native build is for.
- Retention, monetisation, or App Store conversion — those come from the launch plan in [docs/market-research.md](market-research.md).

## Where it lives

The draft was built as a web artifact in the dev log (Mala Hot Pot Puzzle). It is not checked into this repo as code — this repo holds the idea, the research, and the Swift native starter, which is the final-product path.
