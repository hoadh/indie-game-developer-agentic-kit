---
name: gamedev-store-optimizer
description: "Optimize game store pages — Steam descriptions, tags, SEO, and capsule specs"
user-invocable: true
metadata: {"openclaw":{"emoji":"🏪","homepage":"https://github.com/indie-gamedev-kit/openclaw-skills","requires":{"env":["GAMEDEV_PHASE"]}}}
---

# Game Store Page Optimizer

Craft high-converting store page copy, tags, and assets for Steam, itch.io, and console storefronts.

## When to Use

- Preparing for Steam Next Fest or major launch
- Optimizing underperforming store page (low wishlist conversion)
- A/B testing different descriptions or feature emphasis
- Entering new platform stores (Epic, GOG, console)
- Localization planning for store metadata
- Researching competitor store page strategies
- Creating seasonal update announcements

## Capabilities

- Steam short description (300 chars, hook-optimized)
- Steam long description (full formatting with headers, bullets, social proof)
- itch.io description (Markdown-formatted, community tone)
- Tag optimization (20 tags for Steam, genre + feature + theme balance)
- SEO keyword research via web search
- Competitor store page analysis (what works, what doesn't)
- Screenshot caption writing (10-word max, feature-focused)
- Capsule art spec recommendations (main capsule, header, library)
- Trailer script hooks (30-second opener suggestions)
- A/B test variant generation (3 description variants with different angles)

## Output Format

Complete store page package:
- **Short Description** (300 chars): Hook + genre + core mechanic
- **Long Description** (full Steam format):
  - Opening hook paragraph
  - "Key Features" bulleted section (5-7 bullets)
  - "Story/Setting" paragraph (if narrative game)
  - Social proof (awards, reviews, community size if applicable)
  - System requirements reminder
- **Recommended Tags** (20): Genre, mechanics, themes, player-count, accessibility
- **SEO Keywords** (15): Search terms for discovery
- **Screenshot Captions** (8-10): One per screenshot, feature-focused
- **Capsule Art Specs**: Main visual elements, text overlay recommendations, color psychology notes
- **A/B Test Variants** (optional): 2-3 alternative short descriptions testing different angles

## Instructions

Use WebSearch to analyze 5-7 competitor store pages in the same genre. Note which features they emphasize, how they structure descriptions, and their tag choices. Follow Steam best practices: frontload most compelling info in first 2 sentences, use bullets for scannability, avoid walls of text. Short description must hook in under 5 seconds of reading — lead with unique mechanic or setting, not generic genre. Tags should balance broad discoverability (roguelike, deckbuilder) with niche appeal (demons, pixel-art). Include accessibility tags if applicable (colorblind, controller, subtitles). Screenshot captions should be telegraphic — "Chain 3 spells for massive combos" not "Here is a screenshot showing spell chaining". For capsule art, recommend visual hierarchy: game title readable at thumbnail size, key art that conveys genre at a glance, avoid text clutter. Generate A/B variants that test different value propositions (story vs mechanics vs art style).

## Examples

**Example 1: Full Store Page Package**
```
User: "My game is Sushi Shuffle, a cooking roguelike deckbuilder where you're a sushi chef battling health inspectors."

Agent analyzes competitors via search (Slay the Spire, Overcooked, Plate Up), then outputs:

---
**SHORT DESCRIPTION (298 chars):**
Build the perfect sushi menu in this cooking roguelike deckbuilder. Slice, dice, and serve your way through health inspector battles using ingredient cards, chef skills, and kitchen chaos. Every run is a new restaurant, every dish a deadly combo. Can you earn 3 Michelin stars before closing time?

**LONG DESCRIPTION:**

Master the art of combat cuisine in Sushi Shuffle — where Gordon Ramsay meets Slay the Spire.

You're a sushi chef defending your restaurant from increasingly hostile health inspectors. Build your menu deck with ingredient cards, unlock chef techniques, and serve devastating dish combos to survive each shift.

**KEY FEATURES:**
🍣 **Deckbuilding Sushi Combat** — Craft your menu from 200+ ingredient and technique cards. California rolls heal, wasabi burns, nigiri stuns.

🔪 **Roguelike Kitchen Runs** — Each restaurant is procedurally generated. Unlock 15 chef classes from Traditional Itamae to Fusion Rebel.

⚔️ **Health Inspector Boss Battles** — Face off against critics, food bloggers, and the dreaded Michelin investigator. Each has unique mechanics.

🎨 **Gorgeous Pixel Art** — Hand-animated food sprites that look good enough to eat (please don't lick your screen).

🎵 **Lofi Beats to Cook To** — Chill soundtrack by [Composer Name]. Perfect for intense deckbuilding focus.

**THE STORY:**
After your mentor's restaurant was shut down by corrupt inspectors, you've opened your own spot to prove sushi is an art form worth fighting for. Climb the culinary ranks, unlock secret recipes, and discover who's really pulling the strings behind the city's food scene.

**WHAT PLAYERS ARE SAYING:**
"Finally, a deckbuilder that makes me hungry AND stressed." — Playtester
"Slay the Spire meets Overcooked in the best way." — Closed Beta

Perfect for fans of Slay the Spire, Monster Train, Inscryption, and anyone who's ever yelled at cooking shows.

[System Requirements Section]
Wishlist now to get notified when we launch into Early Access Q3 2025!

---

**RECOMMENDED TAGS (20):**
Roguelike Deckbuilder, Deckbuilding, Roguelike, Card Game, Singleplayer, Turn-Based Combat, Pixel Graphics, Indie, Cooking, Food, Cute, Funny, Replay Value, Procedural Generation, Strategy, Relaxing, Colorful, Hand-drawn, Great Soundtrack, Controller Support

**SEO KEYWORDS (15):**
sushi game, cooking deckbuilder, roguelike card game, food game, deckbuilding roguelike, slay the spire like, pixel art deckbuilder, chef game, restaurant game, card battler, indie deckbuilder, turn based card game, procedural card game, cooking combat game, sushi deckbuilder

**SCREENSHOT CAPTIONS:**
1. Build devastating sushi combos from 200+ cards
2. Face off against health inspector bosses
3. Unlock 15 unique chef classes with signature styles
4. Gorgeous hand-animated pixel art ingredients
5. Procedural restaurants — every run is different
6. Chain technique cards for massive damage
7. Manage your kitchen station tactical grid
8. Discover secret recipes and legendary fish
9. Relax with lofi beats between intense battles
10. Climb the Michelin ranks to sushi mastery

**CAPSULE ART SPECS:**

*Main Capsule (616x353):*
- Foreground: Chibi chef character mid-slice action pose, sushi cards fanned out
- Background: Stylized kitchen with warm orange/red palette (appetite appeal)
- Title: "SUSHI SHUFFLE" in bold text, top-center, white with black stroke for readability
- Accent: Health inspector shadow looming in background (conflict hint)
- Color psychology: Warm oranges/reds for food appeal, contrasting cool blues for cards

*Header Capsule (460x215):*
- Simplified version: Chef + 3 featured cards + title, no background clutter
- Ensure title readable at 50% scale (mobile store views)

*Library Hero (3840x1240):*
- Wide kitchen scene, multiple chef characters unlockable, food particle effects
- Less text, more visual storytelling

**A/B TEST VARIANTS:**

*Variant A (Mechanic-Focused):*
"Slice, serve, and survive in this sushi deckbuilder roguelike. Build deadly dish combos, unlock chef classes, and battle health inspectors. 200+ cards, infinite replayability, and gorgeous pixel food art."

*Variant B (Humor-Focused):*
"Your restaurant is under attack by health inspectors. Your only weapons? Sushi cards and sharp knives. Build the perfect menu deck and prove that raw fish CAN be a combat strategy in this cooking roguelike deckbuilder."

*Variant C (Story-Focused):*
"After corrupt inspectors shut down your mentor's restaurant, you fight back the only way you know how — with perfectly crafted sushi. A cooking roguelike deckbuilder about culinary revenge, 200+ ingredient cards, and Michelin-star battles."

**RECOMMENDATION:**
Test Variant A first (broad appeal), then A/B against Variant B during Next Fest (humor captures attention in crowded event). Use competitor tags from Slay the Spire + Overcooked communities for crossover appeal.
---
```

**Example 2: Underperforming Page Audit**
```
User: "My store page has 5000 visits but only 800 wishlists. Current short description: 'A fun action platformer with retro graphics and challenging gameplay.'"

Agent analyzes, then outputs:

---
**AUDIT FINDINGS:**

🚨 **Critical Issues:**
1. Short description is generic — could describe 1000+ games
2. No unique hook or differentiator mentioned
3. "Fun" and "challenging" are empty adjectives
4. Doesn't tell me WHAT I do or WHY I should care

**IMPROVED SHORT DESCRIPTION (285 chars):**
"Rewind time with every death in this momentum-based platformer. Master wall-running, gravity flips, and chrono-dashes to escape a collapsing dimension. Your past attempts become ghost allies. Die smarter, not harder. Speedrunners welcome."

**WHY THIS WORKS:**
- Opens with unique mechanic (time rewind ghosts)
- Specific verbs (wall-run, gravity flip) vs vague "challenging"
- Clear genre + unique twist formula
- Ends with community hook (speedrunners)

**ADDITIONAL RECOMMENDATIONS:**
- Add "Precision Platformer" and "Time Manipulation" tags (currently missing)
- Screenshot 1 should show the ghost ally mechanic (your USP)
- Long description buries the time mechanic in paragraph 3 — move to opening
- Consider A/B testing "Die smarter, not harder" vs "Every death makes you stronger"

**PROJECTED IMPACT:**
Similar games improved conversion from 16% to 28% after hook optimization. Estimate +600 wishlists from same traffic with these changes.
---
```

**Example 3: Multi-Platform Adaptation**
```
User: "I have a Steam description, but need to adapt it for itch.io and Epic."

Agent outputs:

---
**STEAM (Formal, Feature-Focused):**
[Standard Steam format with bullets and headers]

**ITCH.IO (Community, Conversational):**
Hey! Thanks for checking out **Neon Ronin**.

This is my solo dev passion project — a cyberpunk action game where you play a samurai hacker fighting corrupt megacorps. Think Katana Zero meets Superhot with a synthwave soundtrack.

**What makes it different?**
- Sword combat where TIMING matters more than button mashing
- Hack enemies mid-fight to turn them into allies
- 80s neon aesthetic with modern particle effects
- Synthwave OST I composed myself (available separately!)

I've been working on this for 2 years between my day job. It's 70% done, aiming for Q4 release. If you grab it now during development, you get:
- 20% early supporter discount
- Access to all future updates
- Your name in credits if you want!

Updates every 2 weeks. Join the Discord to vote on features!

**EPIC GAMES STORE (Cinematic, Broad Appeal):**
Enter the neon-soaked streets of 2087 as a ronin hacker seeking vengeance against the megacorporations that destroyed your clan.

NEON RONIN combines precision sword combat with hacking mechanics in a stylish cyberpunk world. Every enemy you defeat can be hacked and turned into an ally. Every strike must be timed perfectly. Every decision shapes your path to justice.

Features:
- Timing-based katana combat system
- Hacking mechanics that turn enemies into allies
- Stunning neon-drenched cyberpunk aesthetic
- Original synthwave soundtrack
- Multiple endings based on your choices

For fans of: Katana Zero, Ghostrunner, SUPERHOT

**PLATFORM NOTES:**
- Steam: Use bullet structure, emphasize features + replayability
- Itch: Be personal, mention solo dev story, emphasize community
- Epic: Cinematic language, compare to popular games, highlight production value
---
```
