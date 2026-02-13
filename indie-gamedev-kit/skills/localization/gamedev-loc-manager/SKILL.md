---
name: gamedev-loc-manager
description: "Manage localization workflow — string extraction, translator handoff, QA"
user-invocable: true
metadata: {"openclaw":{"emoji":"🗣️","homepage":"https://github.com/indie-gamedev-kit/openclaw-skills","requires":{"env":["GAMEDEV_PHASE"]}}}
---

# Localization Manager

## When to Use
- Setting up localization pipeline for multi-language game release
- Extracting strings from game content for translation
- Preparing translator handoff packages
- QA testing localized builds for layout and text issues
- Managing translation memory and glossaries across updates

## Capabilities
- Design string extraction workflows from game assets
- Generate translator handoff formats (XLIFF, CSV, JSON)
- Create localization QA checklists
- Recommend tools scaled to team size and budget
- Plan for RTL languages, CJK line breaks, text overflow scenarios
- Set up translation memory and terminology management

## Output Format
```markdown
## Localization Workflow Plan

### String Extraction
- Source: [game files/format]
- Extraction method: [tool/script]
- String ID format: [convention]

### Translator Handoff
- Format: [XLIFF/CSV/JSON/PO]
- Context provided: [screenshots/descriptions/character limits]
- Review process: [approval workflow]

### Translation Memory
- Tool: [recommended TM system]
- Glossary: [key terms and translations]
- Update strategy: [incremental/batch]

### QA Checklist
- [ ] RTL layout testing (Arabic, Hebrew)
- [ ] CJK line break validation
- [ ] Variable-length text overflow checks
- [ ] Placeholder/variable injection
- [ ] Font coverage for target languages
- [ ] Contextual accuracy review

### Tools & Budget
- Recommended tools: [list with pricing tier]
- Team size: [solo/small/medium]
- Integration: [CAT tool/spreadsheet/custom pipeline]
```

## Instructions
Manage the full localization workflow for game projects. Design string extraction processes that preserve context and maintain unique IDs. Generate translator handoff packages in industry-standard formats (XLIFF for professional translators, CSV for community translations, JSON for programmer-friendly workflows). Create comprehensive QA checklists covering RTL layout issues, CJK line breaking rules, and variable-length text overflow scenarios. Recommend localization tools appropriate to team size and budget (from spreadsheets for solo devs to enterprise CAT tools). Include translation memory setup to reuse translations across updates and glossary management for consistent terminology.

## Examples
**Example 1: Setting up localization pipeline for small indie team**
```
User: "We're a 3-person team releasing our pixel RPG in 5 languages. Need a loc pipeline that doesn't break the bank."
Agent:
## Localization Workflow Plan

### String Extraction
- Source: JSON dialogue files + UI text assets
- Extraction method: Python script scanning game_text/*.json
- String ID format: {scene}_{speaker}_{line_num} (e.g., village_npc_001)

### Translator Handoff
- Format: Google Sheets with tabs per language
- Context provided: Screenshot column + character limit + speaker/context notes
- Review process: Developer review → Native speaker QA → Integration

### Translation Memory
- Tool: POEditor Free tier (up to 1000 strings) or Localizely
- Glossary: Character names, item names, skill terms (locked entries)
- Update strategy: Incremental exports on content updates

### QA Checklist
- [ ] Japanese text fits in UI boxes (avg 140% expansion from EN)
- [ ] Placeholder variables preserved ({player_name}, {gold_amount})
- [ ] Font supports all character sets (test Chinese simplified)
- [ ] Menu navigation tested in all languages
- [ ] Tutorial tooltips don't overflow borders

### Tools & Budget
- Recommended: POEditor Free + Google Sheets + volunteer translators
- Team size: 3 developers
- Integration: JSON import/export via POEditor API
- Estimated cost: $0-49/month depending on string count
```
```
