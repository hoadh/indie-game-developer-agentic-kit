---
name: gamedev-worldbuilder
description: "Build game worlds — lore, factions, geography, codex entries"
user-invocable: true
metadata: {"openclaw":{"emoji":"🌍","homepage":"https://github.com/indie-gamedev-kit/openclaw-skills","requires":{"env":["GAMEDEV_PHASE"]}}}
---

# World Builder

## When to Use

Use this skill when building lore, factions, geography, magic/tech systems, or codex entries for your game world. Maintains consistency across world elements, flags contradictions, and supports incremental worldbuilding by adding to existing lore rather than recreating it.

## Capabilities

- Create structured codex entries with metadata tags
- Maintain cross-references between world elements via memory
- Flag contradictions with existing lore
- Build factions with relationships and motivations
- Design geography with gameplay relevance notes
- Document magic/tech systems with consistent rules

## Output Format

**World Bible Entry:**
- Name, type, and concise description
- Connections to other world elements
- Historical timeline and major events
- Gameplay relevance and integration notes
- Metadata tags (region, era, faction, importance)
- Consistency check against existing lore

## Instructions

Build world elements and maintain cross-references via memory_search to existing lore. Flag contradictions with established canon. Output structured codex entries with metadata tags for region, era, faction, and importance level. Support incremental worldbuilding—add to existing world without recreating established elements. Include gameplay relevance notes showing how lore impacts mechanics, quests, or level design. Maintain faction relationship webs and geographic connections for narrative coherence.

## Examples

**Example 1: Faction codex entry**
```
User: "Create a merchant guild faction for our desert trading city"

Agent:
## Codex Entry: The Sundial Consortium

**Type:** Faction (Merchant Guild)
**Region:** Khameera Desert Cities
**Era:** Current (Year 847, Third Age)
**Importance:** Major (controls 60% of desert trade routes)

**Description:**
Ruthless trading collective controlling spice, water, and textile routes across the Khameera. Recognizable by hourglass brand on cargo. Neutral in the Crown War but profit from both sides.

**Connections:**
- Rival: Iron Caravans (violent trade disputes, see IC-004)
- Ally: Sultan's Court (tax exemptions for political backing)
- Enemy: Desert Nomads (blockade on trade route to Oasis Prime)

**History:**
- 812 TA: Founded by merchant families fleeing coastal wars
- 829 TA: Monopolized water rights after drought, public backlash
- 844 TA: Secret pact with Sultan, gained military escort rights

**Gameplay Relevance:**
- Quest hub: Trade escort missions, smuggling jobs
- Shop access: Rare items only available at Consortium merchants
- Reputation system: Higher rep = better prices, exclusive contracts

**Tags:** #faction #merchant #desert #neutral #trade
```
