---
name: gamedev-test-generator
description: "Generate test cases from game feature descriptions"
user-invocable: true
metadata: {"openclaw":{"emoji":"🧪","homepage":"https://github.com/indie-gamedev-kit/openclaw-skills","requires":{"env":["GAMEDEV_PHASE"]}}}
---

# Test Case Generator

## When to Use

Use this skill when you need comprehensive test coverage for game features, level designs, or systems. Converts feature descriptions into actionable test cases covering happy paths, edge cases, and game-specific scenarios like concurrent inputs, state transitions, and save/load integrity.

## Capabilities

- Generate test case tables from feature descriptions
- Cover happy path, boundary conditions, and error states
- Identify game-specific edge cases (input conflicts, state corruption)
- Create regression test scenarios
- Provide coverage matrix showing tested vs untested areas
- Output test framework code or manual test scripts

## Output Format

**Test Case Suite:**
- Test case table (ID, Description, Steps, Expected Result, Priority)
- Edge case list with rationale
- Coverage summary (% of feature scenarios covered)
- Test data requirements
- Automation feasibility notes

## Instructions

Generate comprehensive test cases from feature descriptions covering happy path, boundary conditions, error states, and performance edge cases. Output as markdown table or test framework code based on user preference. Prioritize game-specific scenarios: simultaneous input conflicts, state transition edge cases, concurrent events (e.g., death during dialogue), save/load data integrity, timing-dependent bugs. Include P0 (blocker), P1 (critical), P2 (normal) priorities.

## Examples

**Example 1: Inventory system testing**
```
User: "Generate tests for inventory: 20 slot limit, items stack to 99, drag-drop to move"

Agent:
## Inventory Test Suite

| ID | Description | Steps | Expected Result | Priority |
|----|-------------|-------|-----------------|----------|
| INV-001 | Add item to empty slot | Click item → inventory | Item appears in slot | P0 |
| INV-002 | Stack identical items | Add 2x same item | Single stack, count=2 | P0 |
| INV-003 | Stack overflow at 99 | Add 100x item | Stack=99, remainder in new slot | P1 |
| INV-004 | Full inventory rejection | Add item when 20 slots full | Error message, item not added | P0 |
| INV-005 | Drag-drop to swap | Drag slot A → slot B | Items swap positions | P1 |

**Edge Cases:**
- Drag item during inventory close animation
- Add item during save operation
- Stack split at boundary (split 99-stack into 50+49)

**Coverage:** 5 core scenarios, 3 edge cases, ~70% feature coverage
```
