---
name: gamedev-devlog-writer
description: "Draft engaging devlog posts from development progress"
user-invocable: true
metadata: {"openclaw":{"emoji":"✍️","homepage":"https://github.com/indie-gamedev-kit/openclaw-skills","requires":{"env":["GAMEDEV_PHASE"]}}}
---

# Game Devlog Writer

Transform development progress into compelling devlog posts for community engagement.

## When to Use

- Weekly or monthly development updates for Steam/itch.io
- Sharing major milestones or feature completions
- Building anticipation before launch or major updates
- Recovering from development setbacks with transparency
- Converting technical work into accessible narratives
- Cross-posting to Reddit, Discord, Twitter, or dev blogs
- Demonstrating active development to potential players

## Capabilities

- Progress narrative structuring from bullet points or changelogs
- Technical storytelling for non-technical audiences
- Screenshot, GIF, and video placement recommendations
- Community-friendly tone that balances authenticity and professionalism
- Multi-platform formatting (Steam, itch.io, Reddit, Medium, Twitter threads)
- Milestone celebration writing without hype overselling
- Problem/solution storytelling for bug fixes and pivots
- Call-to-action optimization for wishlists, playtesting, feedback

## Output Format

Devlog post (500-1000 words, platform-adjusted) with:
- **Hook Intro** (1-2 sentences): Compelling opening that states the main update
- **What Changed This Week/Month**: Bullet-pointed highlights with explanations
- **Technical Deep-Dive** (optional): One feature explained accessibly with "why it matters"
- **Visuals Needed**: [SCREENSHOT: description] or [GIF: action] placeholders
- **Behind the Scenes**: Optional challenges overcome or lessons learned
- **What's Next**: 2-3 upcoming goals to build anticipation
- **Call-to-Action**: Wishlist, feedback request, playtest signup, or community question

## Instructions

Query project memory or ask user for recent progress if not provided. Use authentic indie dev voice — avoid corporate marketing speak or excessive hype. Show personality and passion without unprofessionalism. Include specific numbers when possible (12 bugs fixed, 450 lines refactored, FPS improved 30%). Mark locations where media would enhance the narrative with bracketed suggestions. Adapt length: Steam/itch allow 1000+ words, Reddit prefers 500-700, Twitter needs thread structure. End every post with clear CTA that moves readers toward wishlist or community engagement. When describing setbacks, frame with what was learned and how it improved the game. Use "we" if team, "I" if solo, stay consistent.

## Examples

**Example 1: Feature Completion**
```
User: "This week I added inventory system and fixed 12 bugs. Inventory has drag-drop, stacking, and weight limits."

Agent outputs:

---
## Inventory System is Live! (Plus 12 Bugs Squashed)

After two weeks of wrestling with UI frameworks, the inventory system is finally in-game and feeling good.

**What's New:**
- Full drag-and-drop inventory with smooth animations
- Item stacking (finally, no more 47 separate wood logs)
- Weight-based carry limits that force tactical decisions
- 12 bug fixes including the infamous "falling through world" issue

[SCREENSHOT: Inventory UI showing drag-drop in action]

**Why Weight Limits Matter:**
Most survival games either ignore carry weight or make it annoying. I wanted something in between — you can haul plenty for normal exploration, but looting an entire dungeon means choices. Do you grab all the ore or save room for rare artifacts? Early playtesters are loving the tension this creates.

[GIF: Player debating which loot to take, dropping iron to pick up enchanted sword]

**The Bug Hunt:**
Shoutout to the 3 players who reported the fall-through-world bug with video proof. Turned out to be a collision mesh issue with sloped terrain. Fixed it along with 11 others ranging from UI glitches to quest flag problems.

**Coming Next Week:**
- Merchant trading system (will use the new inventory backend)
- Crafting recipes for mid-tier gear
- Audio polish pass on UI sounds

If you've wishlisted the game, thank you! We're at 1,247 wishlists and climbing. If you haven't yet, it really helps:
[Steam Wishlist Link]

What inventory features do you love (or hate) in survival games? Let me know in the comments!
---

[Platform: Steam/itch.io, 340 words]
```

**Example 2: Setback Transparency**
```
User: "Had to scrap the procedural generation system I spent 3 weeks on. Going back to handcrafted levels."

Agent outputs:

---
## Why I Killed 3 Weeks of Work (And Why That's Good News)

Tough decision this month: I scrapped the procedural generation system and pivoted back to handcrafted levels.

**What Happened:**
I spent 3 weeks building a proc-gen dungeon system inspired by Spelunky. On paper, infinite replayability sounded perfect for a roguelike deckbuilder. In practice? Every floor felt samey, pacing was unpredictable, and I couldn't design dramatic moments.

**The Pivot:**
After showing builds to 8 playtesters, the feedback was clear — they preferred the handcrafted demo levels. The proc-gen dungeons lacked personality. So I'm doubling down on 30 carefully designed floors with hand-placed secrets, narrative beats, and difficulty curves.

**What I Learned:**
- Proc-gen works when randomness IS the fun (Slay the Spire, Spelunky)
- My game's fun comes from narrative deckbuilding combos and discovery
- 30 great levels > 1000 mediocre randomized ones
- Killing your darlings hurts but makes better games

**What This Means:**
Development timeline pushed back ~2 weeks, but the game will be stronger. I'm repurposing the proc-gen code for daily challenge modes (same seed for all players).

**This Week's Progress:**
- Redesigned 5 floors with the new philosophy
- Added environmental storytelling (corpses with readable notes)
- Improved lighting to make handcrafted details pop

[SCREENSHOT: Before/after comparison of proc-gen vs handcrafted floor]

Still aiming for Q3 Early Access. What games do YOU think nailed handcrafted level design? I'm studying Dead Cells and Hades for inspiration.

[Wishlist Link] if you want to follow along!
---

[Platform: Reddit/Steam, 285 words, authentic setback framing]
```

**Example 3: Twitter Thread**
```
User: "Need a Twitter thread version of this week's update — added boss fight, improved performance, updated UI."

Agent outputs:

🧵 WEEKLY DEV UPDATE THREAD 🧵

1/ This week: First boss fight is IN, performance improvements, and UI overhaul. Let's dive in 👇

2/ BOSS FIGHT: "The Debt Collector" is playable! 3-phase encounter with deckbuilding puzzle mechanics. Took 47 attempts to beat internally.

[GIF placeholder: Boss phase transition]

3/ PERFORMANCE: Optimized render pipeline — went from 45 FPS to stable 60 FPS on Steam Deck. If you're on older hardware, this update is for you.

4/ UI OVERHAUL: Card tooltips now show damage calculations in real-time. No more mental math to figure out if your combo works.

[Screenshot placeholder: New tooltip UI]

5/ WHAT'S NEXT: 2 more boss fights, gamepad rumble support, and Steam achievements.

6/ We're at 1.8k wishlists! Every wishlist helps with Steam's algorithm. If you like deckbuilders + boss battles, check us out:
[link]

What's your favorite deckbuilder boss fight? Reply below! 👇
---

[Platform: Twitter, 7-tweet thread optimized for engagement]
```
