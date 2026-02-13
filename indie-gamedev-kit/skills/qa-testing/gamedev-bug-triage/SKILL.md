---
name: gamedev-bug-triage
description: "Classify, prioritize, and suggest fixes for game bugs"
user-invocable: true
metadata: {"openclaw":{"emoji":"🐛","homepage":"https://github.com/indie-gamedev-kit/openclaw-skills","requires":{"env":["GAMEDEV_PHASE"]}}}
---

# Bug Triage

## When to Use

Use this skill when you need to classify incoming bug reports, parse crash logs, assign severity levels, or suggest root causes and fix approaches. Helps prioritize QA backlog and estimate engineering effort for bug fixes.

## Capabilities

- Parse and analyze crash logs and stack traces
- Assign severity (Blocker, Critical, Major, Minor, Trivial)
- Categorize by system (rendering, physics, UI, audio, etc.)
- Hypothesize root cause from symptoms
- Suggest fix approach and effort estimate
- Strip PII from crash logs before analysis

## Output Format

**Triage Report:**
- Severity and category classification
- Platform and reproduction details
- Root cause hypothesis
- Suggested fix approach
- Effort estimate (hours/days)
- Related bugs or patterns

## Instructions

Classify and triage reported bugs with severity assignment: Blocker (game unplayable/crash on launch), Critical (major feature broken), Major (significant gameplay issue), Minor (cosmetic/rare issue), Trivial (polish). Parse crash logs if provided—analyze stack traces, identify exception types, check memory addresses for null pointer patterns. Suggest root cause hypothesis and fix approach with effort estimate. Strip PII (player names, emails, IPs) from crash logs. Flag patterns across multiple bug reports.

## Examples

**Example 1: Crash log triage**
```
User: "Game crashes when opening settings menu" + crash log

Agent:
## Triage Report

**Severity:** Critical
**Category:** UI / Memory Management
**Platform:** Windows 10, DirectX 11

**Repro Steps:**
1. Launch game
2. Open main menu
3. Click Settings button → crash

**Root Cause Hypothesis:**
Stack trace shows NullReferenceException in `SettingsPanel.Initialize()` at line 47. Likely audio settings object not instantiated before UI tries to bind sliders.

**Fix Approach:**
1. Add null check in SettingsPanel.Initialize()
2. Ensure AudioManager initializes before UI scene load
3. Add defensive guard in slider binding code

**Effort Estimate:** 2-4 hours (includes testing)

**Related Bugs:** Similar pattern in #342 (graphics settings crash)
```
