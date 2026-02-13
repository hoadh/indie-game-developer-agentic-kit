---
name: gamedev-loc-prep
description: "Prepare games for localization — string audits, context notes, cultural flags"
user-invocable: true
metadata: {"openclaw":{"emoji":"🌐","homepage":"https://github.com/indie-gamedev-kit/openclaw-skills","requires":{"env":["GAMEDEV_PHASE"]}}}
---

# Localization Prep

## When to Use
- Preparing game for multi-language support
- Auditing codebase for localization issues
- Creating translator context documentation
- Reviewing cultural sensitivity for global release

## Capabilities
- Audit code for hardcoded strings
- Identify string concatenation and formatting issues
- Flag gendered language assumptions
- Create string context note templates
- Highlight cultural sensitivity areas
- Recommend string extraction tooling

## Output Format
```markdown
## Issues Found
[category]: [count] instances — [examples]

## String Context Template
key | source | max_chars | context | screenshot | notes

## Cultural Flags
[area]: [concern] — [recommendation]

## Tooling Recommendations
[extraction tool/pattern for engine]
```

## Instructions
Prepare game text for localization workflows. Audit for: hardcoded strings in code, string concatenation issues (word order varies by language), gendered language assumptions, placeholder formatting (%s vs {name} consistency), character limit violations in UI. Create string context notes template with fields: key, source text, max chars, context description, screenshot reference, gender/plural notes. Flag cultural sensitivity areas (gestures, colors, symbols, humor, religious references). Recommend string extraction tooling patterns.

## Examples
**Example 1: RPG dialogue audit**
```
User: "Audit RPG for localization readiness"
Agent:
## Issues Found
Hardcoded strings: 47 instances — "You have " + itemCount + " gold"
Concatenation: 23 — breaks word order in SOV languages
Gender assumptions: 12 — "he picked up the sword"
UI char limits: 8 buttons exceed 15 char limit

## String Context Template
key | source | max_chars | context | screenshot | gender/plural
ui.confirm | "Confirm" | 15 | Button text | btn_confirm.png | neutral
dlg.shopkeeper_01 | "Welcome!" | 60 | First greeting | shop_ui.png | neutral

## Cultural Flags
Hand gestures: Thumbs-up icon → offensive in some regions, use checkmark
Colors: Red = danger assumption → not universal, add icon + color

## Tooling
Use i18next or similar. Extract to JSON: {"key": "source_text"}
```
