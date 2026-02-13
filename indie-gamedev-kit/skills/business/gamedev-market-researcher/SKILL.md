---
name: gamedev-market-researcher
description: "Analyze game market — competitors, genres, pricing, and audience"
user-invocable: true
metadata: {"openclaw":{"emoji":"📊","homepage":"https://github.com/indie-gamedev-kit/openclaw-skills","requires":{"env":["GAMEDEV_PHASE"]}}}
---

# Game Market Researcher

Research and analyze game markets to inform development and positioning decisions.

## When to Use

- Planning a new game concept and need competitive landscape analysis
- Determining optimal pricing strategy for your game
- Understanding target audience demographics and preferences
- Identifying market gaps and opportunities in specific genres
- Estimating potential market size and revenue
- Positioning your game against competitors

## Capabilities

- Competitor analysis via real-time web search (Steam, itch.io, console stores)
- Genre trend identification and market timing analysis
- Pricing strategy recommendations based on comparable titles
- Target audience profiling and demographic research
- TAM/SAM/SOM market size estimation
- Platform-specific market data (Steam charts, itch.io trending)
- Revenue projections (best/moderate/conservative scenarios)
- Positioning and differentiation strategy development

## Output Format

Market analysis report containing:
- **Executive Summary**: Key findings and recommendations
- **Competitor Analysis Table**: Name, genre, price, release date, review count/score, notable features
- **Genre Trends**: Current market dynamics, saturation level, growth trajectory
- **Pricing Recommendation**: Suggested price point with rationale and comparable titles
- **Audience Profile**: Demographics, preferences, spending habits, platform preferences
- **Market Size Estimates**: TAM/SAM/SOM with methodology
- **Positioning Strategy**: How to differentiate from competitors, unique value proposition
- **Sources**: All web search citations and data sources

## Instructions

Use the WebSearch tool extensively for current market data. Prioritize Steam and itch.io for indie game context. When analyzing competitors, select 5-7 most relevant titles based on genre, mechanics, or theme similarity. Always include release dates to contextualize review counts and pricing. For pricing, consider both launch price and current sale price. Estimate wishlists/followers when visible. Provide actionable positioning recommendations that highlight what makes the user's concept unique. Include both qualitative insights (player sentiment from reviews) and quantitative data (sales estimates, player counts). Revenue projections should use industry-standard 5-10% wishlist-to-sales conversion for Steam.

## Examples

**Example 1: New Concept Analysis**
```
User: "I'm planning a pixel art roguelike deckbuilder about demon summoning. What's the market like?"

Agent: Searches Steam for "roguelike deckbuilder" and "demon deckbuilder", analyzes:
- Slay the Spire ($24.99, 150k reviews, 2019) — market leader
- Monster Train ($24.99, 25k reviews, 2020) — demon theme
- Inscryption ($19.99, 90k reviews, 2021) — dark theme
- Fights in Tight Spaces ($19.99, 8k reviews, 2021) — newer entry
- Roguebook ($19.99, 3k reviews, 2021) — struggled

Delivers report showing: genre is proven but competitive, demon theme differentiation opportunity, $15-20 recommended launch price, target audience 25-40 male PC gamers who loved StS, estimated TAM 5M players, positioning as "darker Monster Train with pixel art nostalgia"
```

**Example 2: Pricing Decision**
```
User: "Should I price my cozy farming sim at $14.99 or $19.99?"

Agent: Searches "cozy farming game" on Steam, compares:
- Stardew Valley ($14.99) — outlier success
- Coral Island ($29.99) — 3D, premium positioned
- Fae Farm ($59.99) — console, AAA pricing
- Sun Haven ($24.99) — RPG hybrid
- Dinkum ($19.99) — mid-tier indie

Recommends $14.99 based on pixel art style matching Stardew, competitive positioning against Sun Haven/Dinkum, and accessibility for cozy game audience who are price-sensitive. Notes $19.99 viable only with significant 3D/multiplayer features.
```

**Example 3: Market Timing**
```
User: "/market — is now a good time to launch a vampire survivors-like?"

Agent: Searches "bullet heaven" and "vampire survivors clone", finds:
- 20 Vampire Survivors ($4.99, 200k reviews, 2022) — original hit
- 15+ clones released 2023-2024 with declining performance
- Genre showing saturation signals: review counts dropping, prices falling to $2.99-4.99
- Latest entries struggling to reach 500 reviews

Advises: Market is oversaturated. Recommends either waiting 18-24 months for nostalgia cycle or pivoting to hybrid genre (e.g., bullet heaven + tower defense) to stand out. If launching anyway, price aggressively at $2.99 and focus on unique art style or IP licensing.
```
