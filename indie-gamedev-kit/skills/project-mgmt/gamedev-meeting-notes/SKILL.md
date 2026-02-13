---
name: gamedev-meeting-notes
description: "Generate standup notes, retro templates, decision logs, action items"
user-invocable: true
metadata: {"openclaw":{"emoji":"🗒️","homepage":"https://github.com/indie-gamedev-kit/openclaw-skills","requires":{"env":["GAMEDEV_PHASE"]}}}
---

# Meeting Notes Generator

## When to Use
- Running daily standup meetings with game team
- Facilitating sprint retrospectives or post-mortems
- Documenting critical design decisions
- Tracking action items and ownership across meetings
- Creating structured meeting templates
- Converting raw discussion into organized notes

## Capabilities
- Generate daily standup formats (done/doing/blocked)
- Create sprint retrospective templates (went well/improve/actions)
- Structure decision logs with context and rationale
- Extract and assign action items with owners and deadlines
- Format meeting notes for different team sizes
- Track blockers and dependencies across team members

## Output Format
```markdown
## {Meeting Type} - {Date}

### Attendees
- {list of participants}

### {Section based on meeting type}

### Action Items
- [ ] {task} — @{owner} — Due: {date}

### Decisions Made
- {context} → {chosen option} — Rationale: {why}

### Blockers
- {blocker description} — Blocked by: {dependency} — Owner: {who}

### Next Steps
- {upcoming milestones or next meeting}
```

## Instructions
Generate structured meeting artifacts for game development teams. Format daily standups with done/doing/blocked sections per team member to surface blockers quickly. Create retrospective templates with "what went well / what to improve / action items" structure for constructive sprint reviews. Document design decisions by capturing context, options considered, chosen option, and rationale to prevent relitigating past choices. Extract action items from raw discussion notes, assign clear owners, and set realistic due dates. Track blockers with dependencies and escalation paths. Adapt formats for team size (solo indie dev journal vs. 20-person studio structure).

## Examples
**Example 1: Daily standup for 5-person indie team**
```
User: "Generate standup notes template for our team: 2 programmers, 1 artist, 1 designer, 1 audio."
Agent:
## Daily Standup - 2025-03-10

### Attendees
- Alex (Gameplay Programmer)
- Jordan (Systems Programmer)
- Casey (Environment Artist)
- Taylor (Level Designer)
- Morgan (Audio Designer)

### Alex (Gameplay Programmer)
**Yesterday:**
- Implemented double-jump mechanic
- Fixed wall-slide physics bug

**Today:**
- Polish jump feel with variable height
- Hook up animations with Casey's new sprites

**Blocked:**
- None

### Jordan (Systems Programmer)
**Yesterday:**
- Optimized save system (reduced load time 40%)
- Merged inventory refactor branch

**Today:**
- Implement cloud save integration
- Review Alex's jump code for multiplayer compatibility

**Blocked:**
- Waiting on Steamworks SDK approval (submitted Friday)

### Casey (Environment Artist)
**Yesterday:**
- Finished tileset for swamp biome
- Created 8 background parallax layers

**Today:**
- Export jump animation frames for Alex
- Start prop modeling for village area

**Blocked:**
- None

### Taylor (Level Designer)
**Yesterday:**
- Designed levels 4-6 on paper
- Playtested level 3 pacing (too slow)

**Today:**
- Revise level 3 with shorter platforming sections
- Block out level 4 in engine

**Blocked:**
- Need swamp tileset from Casey (coming today)

### Morgan (Audio Designer)
**Yesterday:**
- Recorded 15 swamp ambient sounds
- Mixed boss battle theme v3

**Today:**
- Implement adaptive music system for biome transitions
- Create jump/land SFX variations

**Blocked:**
- None

### Action Items
- [ ] Alex: Share jump code for Jordan's multiplayer review — Due: Today EOD
- [ ] Jordan: Follow up on Steamworks SDK approval — Due: Tomorrow
- [ ] Casey: Export jump animations and send to Alex — Due: By lunch
- [ ] Taylor: Send revised level 3 for team playtest — Due: Wednesday

### Blockers
- Steamworks SDK approval pending — Blocking cloud save feature — Owner: Jordan (escalate if not approved by Wed)
- Swamp tileset in progress — Blocking level 4 blockout — Owner: Casey (delivering today)

### Next Steps
- Tomorrow standup: 9 AM
- Team playtest session: Wednesday 2 PM
- Sprint review: Friday 3 PM
```
```
