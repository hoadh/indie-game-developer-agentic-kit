# Phase 3: Launch Preparation

## Context

- **Parent plan:** [plan.md](./plan.md)
- **Dependencies:** Phase 2 (production skills established, Lobster workflow pattern proven)
- **Research:** [AI GameDev Patterns](./research/researcher-02-gamedev-ai-patterns.md) — marketing automation, 12k+ games/year on Steam

## Overview

- **Date:** 2026-02-14
- **Description:** 15 skills for marketing, business, art direction, and launch readiness + 2 Lobster workflows
- **Priority:** P1
- **Effort:** 8h
- **Implementation status:** pending
- **Review status:** pending

## Key Insights

- 12,000+ games/year on Steam; discoverability is critical — store page optimization and marketing automation are high-value skills
- AI handles: social content, press releases, store descriptions, promotional visuals (research)
- Strategy: short gameplay clips, lightweight devlogs, AI-generated content calendar
- Legal compliance (GDPR, COPPA) increasingly enforced; templates save significant time

## Requirements

### 15 Skills to Implement

**Marketing group (5):**
1. `gamedev-trailer-script` — Trailer storyboard, shot list, text overlays, music cues
2. `gamedev-social-manager` — Content calendar, post drafts (X/TikTok/IG), hashtag strategy
3. `gamedev-press-kit` — Factsheet, descriptions, team bios, presskit() format
4. `gamedev-ad-writer` — Ad creative copy for Facebook/Google/TikTok/Unity Ads, A/B variants
5. `gamedev-community-mod` — Discord welcome, FAQ, events, moderation guidelines

**Business group (4):**
6. `gamedev-monetization` — Pricing models, IAP design, DLC planning, F2P economy
7. `gamedev-business-plan` — Financial projections, cost estimates, revenue forecasts, break-even
8. `gamedev-legal-templates` — EULA, ToS, privacy policy, GDPR/COPPA checklists
9. `gamedev-pitch-writer` — Publisher pitch deck content, elevator pitch, funding apps

**Art & Visual (3):**
10. `gamedev-art-director` — Style guide, mood board descriptions, color palettes, visual rules
11. `gamedev-asset-pipeline` — Naming conventions, folder structure, format specs, LOD, atlases
12. `gamedev-vfx-designer` — Particle system specs, post-processing recipes, screen effects

**QA (2):**
13. `gamedev-perf-checker` — Performance audit: draw calls, memory, CPU/GPU bottlenecks
14. `gamedev-playtest-guide` — Playtest session design, survey Qs, observation templates

**Narrative (1):**
15. `gamedev-loc-prep` — String extraction planning, translator context notes, cultural flags

### 2 Lobster Workflows
1. `launch-checklist.lobster` — Store readiness -> QA sign-off -> legal check -> marketing prep -> approval -> execute
2. `devlog-publish.lobster` — Collect changes -> draft -> review gate -> format -> distribute

## Architecture

### New Files (this phase)

```
indie-gamedev-kit/
├── skills/
│   ├── marketing/
│   │   ├── gamedev-trailer-script/SKILL.md
│   │   ├── gamedev-social-manager/SKILL.md
│   │   ├── gamedev-press-kit/SKILL.md
│   │   ├── gamedev-ad-writer/SKILL.md
│   │   └── gamedev-community-mod/SKILL.md
│   ├── business/
│   │   ├── gamedev-monetization/SKILL.md
│   │   ├── gamedev-business-plan/SKILL.md
│   │   ├── gamedev-legal-templates/SKILL.md
│   │   └── gamedev-pitch-writer/SKILL.md
│   ├── art-visual/
│   │   ├── gamedev-art-director/SKILL.md
│   │   ├── gamedev-asset-pipeline/SKILL.md
│   │   └── gamedev-vfx-designer/SKILL.md
│   ├── qa-testing/
│   │   ├── gamedev-perf-checker/SKILL.md
│   │   └── gamedev-playtest-guide/SKILL.md
│   └── narrative/
│       └── gamedev-loc-prep/SKILL.md
├── workflows/
│   ├── launch-checklist.lobster
│   └── devlog-publish.lobster
```

## Related Code Files

- `indie-gamedev-kit/README.md` — Update skill table (38 total after this phase)
- `indie-gamedev-kit/openclaw.plugin.json` — No changes needed (dirs already referenced)

## Implementation Steps

### Step 1: Implement Marketing skills (5 skills)

**1a. `gamedev-trailer-script`** (`/trailer`)
- File: `indie-gamedev-kit/skills/marketing/gamedev-trailer-script/SKILL.md`
- Output: Beat-by-beat storyboard with shot list, text overlay copy, music cue timing, CTA
- Key instruction: "Script trailers for maximum impact. Structure: hook (3s), problem/world (10s), gameplay showcase (30s), features (15s), CTA (5s). Include music mood per beat."

**1b. `gamedev-social-manager`** (`/social`)
- File: `indie-gamedev-kit/skills/marketing/gamedev-social-manager/SKILL.md`
- Output: Weekly content calendar table, platform-specific post drafts, hashtag recommendations
- Key instruction: "Generate social media strategy. Tailor per platform (X: short + GIF, TikTok: hook in 1s, IG: visual-first). Include engagement prompts. Schedule around peak indie game hours."

**1c. `gamedev-press-kit`** (`/presskit`)
- File: `indie-gamedev-kit/skills/marketing/gamedev-press-kit/SKILL.md`
- Output: Structured press kit: factsheet, descriptions (short/long), team bios, feature list, contact
- Key instruction: "Generate press kit in presskit() compatible format. Include multiple description lengths. List all platforms. Provide suggested email pitch template."

**1d. `gamedev-ad-writer`** (`/adcopy`)
- File: `indie-gamedev-kit/skills/marketing/gamedev-ad-writer/SKILL.md`
- Output: Ad creative variants per platform (headline, description, CTA) with A/B alternatives
- Key instruction: "Write ad copy optimized per platform character limits. Facebook: emotional hook. Google: keyword-rich. TikTok: casual, urgent. Always provide 3 variants for A/B testing."

**1e. `gamedev-community-mod`** (`/community`)
- File: `indie-gamedev-kit/skills/marketing/gamedev-community-mod/SKILL.md`
- Output: Welcome message, FAQ doc, event ideas list, moderation guidelines, feedback templates
- Key instruction: "Design community management materials. Focus on Discord. Include auto-response templates, escalation rules, event formats (screenshot Saturday, dev Q&A)."

### Step 2: Implement Business skills (4 skills)

**2a. `gamedev-monetization`** (`/monetize`)
- File: `indie-gamedev-kit/skills/business/gamedev-monetization/SKILL.md`
- Output: Monetization strategy doc with model comparison, IAP/DLC plan, ethical guidelines
- Key instruction: "Design monetization respecting player trust. Compare models for user's genre. Flag predatory patterns. Include competitor pricing data via web_search."

**2b. `gamedev-business-plan`** (`/bizplan`)
- File: `indie-gamedev-kit/skills/business/gamedev-business-plan/SKILL.md`
- Output: Business plan with financial projections table, cost breakdown, revenue model, risk matrix
- Key instruction: "Generate realistic financial plan for indie scale. Use genre-specific median revenue data. Include best/expected/worst scenarios. Flag assumptions clearly."

**2c. `gamedev-legal-templates`** (`/legal`)
- File: `indie-gamedev-kit/skills/business/gamedev-legal-templates/SKILL.md`
- Output: Legal document drafts: EULA, ToS, privacy policy, contractor agreement, compliance checklist
- Key instruction: "Generate legal document templates. Include GDPR, COPPA, CCPA considerations. Add placeholders for game-specific details. ALWAYS recommend professional legal review."
- **Important:** Skill MUST include disclaimer that output is template only, not legal advice

**2d. `gamedev-pitch-writer`** (`/pitch`)
- File: `indie-gamedev-kit/skills/business/gamedev-pitch-writer/SKILL.md`
- Output: Pitch deck content (slide-by-slide), elevator pitch (30s/60s/2min), funding app narrative
- Key instruction: "Structure pitch for maximum publisher/investor impact. Lead with hook, show traction/market, demonstrate team capability. Tailor for: publisher vs investor vs grant."

### Step 3: Implement Art & Visual skills (3 skills)

**3a. `gamedev-art-director`** (`/artdir`)
- File: `indie-gamedev-kit/skills/art-visual/gamedev-art-director/SKILL.md`
- Output: Art bible sections: style guide, color palette (hex values), mood descriptions, reference analysis
- Key instruction: "Create art direction documents. Define visual pillars, color harmony, typography guidelines. Include reference game/film comparisons. Ensure consistency rules are specific enough for any artist to follow."

**3b. `gamedev-asset-pipeline`** (`/assetpipe`)
- File: `indie-gamedev-kit/skills/art-visual/gamedev-asset-pipeline/SKILL.md`
- Output: Asset management spec: folder structure, naming conventions, format table, LOD/atlas strategy
- Key instruction: "Design asset pipeline for user's engine and team size. Cover naming (snake_case/PascalCase per engine), folder hierarchy, format specs (resolution, compression), texture budgets."

**3c. `gamedev-vfx-designer`** (`/vfx`)
- File: `indie-gamedev-kit/skills/art-visual/gamedev-vfx-designer/SKILL.md`
- Output: VFX spec doc with particle descriptions, post-processing settings, performance budget
- Key instruction: "Design VFX as detailed text specs. Include particle count, lifetime, emission shape, color over life. Specify post-processing chain. Note performance impact per effect."

### Step 4: Implement QA + Narrative skills (3 skills)

**4a. `gamedev-perf-checker`** (`/perfcheck`)
- File: `indie-gamedev-kit/skills/qa-testing/gamedev-perf-checker/SKILL.md`
- Output: Performance audit checklist, bottleneck identification, optimization recommendations
- Key instruction: "Audit performance by analyzing user-provided profiler data or code. Check: draw calls, overdraw, memory allocation patterns, GC spikes, shader complexity. Provide actionable optimization steps."

**4b. `gamedev-playtest-guide`** (`/playtest`)
- File: `indie-gamedev-kit/skills/qa-testing/gamedev-playtest-guide/SKILL.md`
- Output: Playtest session plan: survey questions, metrics to track, observation sheet, analysis framework
- Key instruction: "Design playtest sessions. Include pre/post surveys, think-aloud prompts, key metrics (time-to-complete, death count, confusion points). Provide analysis template for findings."

**4c. `gamedev-loc-prep`** (`/locprep`)
- File: `indie-gamedev-kit/skills/narrative/gamedev-loc-prep/SKILL.md`
- Output: Localization prep doc: string extraction guide, context notes template, character limits, cultural flags
- Key instruction: "Prepare game text for localization. Audit for hardcoded strings, concatenation issues, gendered language. Create context notes template. Flag cultural sensitivity areas."

### Step 5: Create `launch-checklist.lobster` workflow
- File: `indie-gamedev-kit/workflows/launch-checklist.lobster`
- 6 steps: store_readiness -> qa_signoff -> legal_check -> marketing_prep -> approval -> execute
- Approval gate before final execution
- Each step produces checklist with pass/fail items

### Step 6: Create `devlog-publish.lobster` workflow
- File: `indie-gamedev-kit/workflows/devlog-publish.lobster`
- 5 steps: collect_changes -> draft_post -> review_gate -> format -> distribute
- Review gate = approval step
- Format step converts to platform-specific outputs
- Distribute step uses message tool for channel delivery

### Step 7: Update README.md
- Add all 15 new skills to table (38 total)
- Add launch-checklist and devlog-publish workflow descriptions
- Update "coming soon" markers for Phase 4 items

## Todo

- [ ] Write gamedev-trailer-script SKILL.md
- [ ] Write gamedev-social-manager SKILL.md
- [ ] Write gamedev-press-kit SKILL.md
- [ ] Write gamedev-ad-writer SKILL.md
- [ ] Write gamedev-community-mod SKILL.md
- [ ] Write gamedev-monetization SKILL.md
- [ ] Write gamedev-business-plan SKILL.md
- [ ] Write gamedev-legal-templates SKILL.md
- [ ] Write gamedev-pitch-writer SKILL.md
- [ ] Write gamedev-art-director SKILL.md
- [ ] Write gamedev-asset-pipeline SKILL.md
- [ ] Write gamedev-vfx-designer SKILL.md
- [ ] Write gamedev-perf-checker SKILL.md
- [ ] Write gamedev-playtest-guide SKILL.md
- [ ] Write gamedev-loc-prep SKILL.md
- [ ] Write launch-checklist.lobster workflow
- [ ] Write devlog-publish.lobster workflow
- [ ] Update README.md with Phase 3 skills
- [ ] Validate all 15 SKILL.md files
- [ ] Test both workflows end-to-end

## Success Criteria

- All 15 skills load without error
- Both workflows execute; launch-checklist approval gate works
- legal-templates includes professional review disclaimer
- Ad-writer produces platform-appropriate character lengths
- Total skill count: 38 (7+16+15)

## Risk Assessment

| Risk | Severity | Mitigation |
|------|----------|-----------|
| Legal templates misused as actual legal advice | High | Prominent disclaimer in skill instructions + output |
| Social media posts feel generic | Medium | Require game-specific context from memory; suggest personalization |
| Pitch writer overpromising | Medium | Instruction to flag assumptions, use conservative projections |
| Launch checklist incomplete for user's platform | Medium | Modular checklist; user configures target platforms |

## Security Considerations

- legal-templates: Never collect or store personal data; templates only
- social-manager: If integrated with message tool, respect rate limits
- ad-writer: No payment processing; copy generation only
- pitch-writer: Financial projections clearly marked as estimates

## Next Steps

After Phase 3:
- Phase 4 adds remaining 13 skills, final 2 workflows, all hooks + cron jobs
- ClawHub publishing prep with all 51 skills
- Full end-to-end testing of cross-phase skill interactions
