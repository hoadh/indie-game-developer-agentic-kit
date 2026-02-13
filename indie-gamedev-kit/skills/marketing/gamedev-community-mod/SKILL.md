---
name: gamedev-community-mod
description: "Manage game communities — Discord setup, events, moderation"
user-invocable: true
metadata: {"openclaw":{"emoji":"👥","homepage":"https://github.com/indie-gamedev-kit/openclaw-skills","requires":{"env":["GAMEDEV_PHASE"]}}}
---

# Community Management for Game Devs

## When to Use
- Setting up Discord server for new game
- Planning community events or beta testing
- Creating moderation guidelines and workflows
- Designing feedback collection systems

## Capabilities
- Generate Discord server structures with roles and channels
- Create welcome messages, rules, and FAQ documents
- Plan recurring community events (Screenshot Saturday, Q&A)
- Write auto-response templates for common questions
- Design moderation escalation guidelines
- Build feedback collection and bug reporting systems

## Output Format
```
COMMUNITY SETUP: [Game Title] Discord

WELCOME MESSAGE: [...]
ROLE STRUCTURE: [roles + permissions]
CHANNEL LAYOUT: [categories + channels]
FAQ: [common questions + answers]
EVENTS CALENDAR: [recurring weekly events]
MODERATION GUIDE: [rules + escalation]
FEEDBACK SYSTEM: [forms/channels/tags]
```

## Instructions
Design community management materials focused on Discord. Generate: welcome message with rules, role structure (player/tester/contributor/moderator), channel layout recommendations, FAQ document, weekly event formats (Screenshot Saturday, Dev Q&A, Feedback Friday), auto-response templates for common questions, moderation escalation guidelines, feedback collection system. Reference game context from memory for personalization.

## Examples
**Example 1: Early access Discord setup**
```
User: "/community setup for 'Starfall Colony' early access Discord"
Agent:
COMMUNITY SETUP: Starfall Colony Discord

WELCOME MESSAGE:
"Welcome to Starfall Colony, Commander! 🚀
Before you deploy, read #rules and grab your role in #role-select.
Report bugs in #bug-reports (use the form!).
Share your colonies in #player-showcase.
Early Access = your feedback shapes the game. Let's build this together."

ROLE STRUCTURE:
- @Commander (all players)
- @Alpha Tester (pre-EA backers, access to #alpha-archive)
- @Bug Hunter (10+ verified reports, priority in #bug-reports)
- @Contributor (community guides/mods)
- @Moderator (community team)
- @Developer (studio)

CHANNEL LAYOUT:
📢 INFO: #announcements, #patch-notes, #roadmap
💬 COMMUNITY: #general, #player-showcase, #strategies, #memes
🛠 DEVELOPMENT: #bug-reports, #suggestions, #feedback-friday
🎮 GAME HELP: #tech-support, #faq, #guides
🎉 EVENTS: #screenshot-saturday, #dev-qa, #community-challenges

FAQ (auto-posted in #faq):
Q: "When's full release?" → A: "Late 2026, check #roadmap for milestones"
Q: "Multiplayer?" → A: "Async trading in Q3 update, see #roadmap"

WEEKLY EVENTS:
- Screenshot Saturday (#player-showcase): Best colony screenshot wins Steam key
- Dev Q&A (Wednesdays 2pm PST): 1hr live voice chat
- Feedback Friday (#suggestions): Vote on top community request

MODERATION ESCALATION:
1. Warn (DM + public note)
2. Mute 24hr
3. Kick (repeat offenses)
4. Ban (harassment, doxxing, spam bots)
Log all actions in #mod-log
```
```
