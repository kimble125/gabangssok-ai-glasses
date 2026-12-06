# Gabangssok (In Your Bag) — Mama, an agent like my mom

Team 05 Mama · Physical AI Hackathon Korea 2026 (Agora x Rokid) · 2026-12-06, Seoul
Maker: Hoyeon Kim (AI Agent builder)

**One sentence:** The night before a school field trip, Mama on the parent's Rokid glasses reads the school notice and turns bag-packing into a hands-free game, so the child packs by themselves and the parent stays eyes-up with the child.

## Status (work in progress, built on site)
- Base project: the official AIUI sample `samples/capabilities` from https://github.com/jsar-project/AIUI (copied to start a valid AIUI project; all sample code belongs to its authors).
- Being added on site with AIUI Coding: the Gabangssok flow below.
- Prior work (planning only, not this code): the Gabangssok web PoC from the Elice AI Challenge 2026 (https://kimble125.github.io/gabangssok-ai-bag-check/).

## Flow
1. Parent looks at the paper school notice and taps: Mama reads it into a mission (pack / stays home / conditions; parent-only notes like medicine).
2. Child lays items on the floor; parent looks and taps: Mama praises what it sees, flags a forbidden item with the notice line, and gives one quest at a time.
3. Lens card (3 lines): Found 4/6 · Find: wet wipes · Leave: glass bottle. Nod = check again, shake = finish.
4. All found: "All packed! You packed it all by yourself."

## Safety
The child never wears the glasses. The camera looks at papers and things, not people. No photos are stored. Medicine/allergy/money notes only appear on the parent's lens.
