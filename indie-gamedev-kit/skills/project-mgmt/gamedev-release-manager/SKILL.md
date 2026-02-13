---
name: gamedev-release-manager
description: "Manage releases — versioning, changelogs, release notes, submission checklists"
user-invocable: true
metadata: {"openclaw":{"emoji":"🚀","homepage":"https://github.com/indie-gamedev-kit/openclaw-skills","requires":{"env":["GAMEDEV_PHASE"]}}}
---

# Release Manager

## When to Use
- Preparing game version for public release
- Generating version numbers and changelogs
- Writing player-facing release notes
- Creating platform submission checklists
- Tracking certification requirements across platforms
- Documenting known issues and workarounds

## Capabilities
- Generate semantic version numbers following conventions
- Compile changelogs from commit history and task tracking
- Write player-friendly release notes highlighting new content
- Create platform-specific submission checklists
- Track certification requirements for Steam, consoles, mobile
- Document common rejection reasons and prevention strategies

## Output Format
```markdown
## Release Package: v{version}

### Version Information
- Version: {semantic version}
- Build number: {platform build ID}
- Release date: {YYYY-MM-DD}
- Release type: [major/minor/patch/hotfix]

### Changelog (Technical)
#### Added
- {feature commits}
#### Fixed
- {bugfix commits}
#### Changed
- {modification commits}
#### Removed
- {deprecated features}

### Release Notes (Player-Facing)
**What's New**
- {exciting features in plain language}

**Fixes & Improvements**
- {player-impacting fixes}

**Known Issues**
- {workarounds or fix timeline}

### Platform Submission Checklist
#### Steam
- [ ] Build uploaded via SteamPipe
- [ ] Store page updated with new screenshots
- [ ] Achievement metadata validated
- [ ] Depots configured correctly

#### {Console/Mobile}
- [ ] {Platform-specific requirements}

### Certification Notes
- Risk areas: {potential rejection reasons}
- Previous rejections: {lessons learned}
```

## Instructions
Manage the game release process across platforms. Generate semantic version numbers following major.minor.patch convention (major for breaking changes, minor for new features, patch for fixes). Compile technical changelogs from commit history categorized as Added/Fixed/Changed/Removed. Transform technical changes into player-facing release notes emphasizing exciting content, quality-of-life improvements, and critical fixes in accessible language. Create platform-specific submission checklists covering Steam (SteamPipe upload, store metadata, achievements), console certification (Xbox GDK, PlayStation Partners, Nintendo requirements), and mobile stores (App Store review guidelines, Google Play policies). Track common rejection reasons like performance issues, inappropriate content flags, or certification test failures.

## Examples
**Example 1: Preparing Steam Early Access update release**
```
User: "We're shipping our first big Early Access update with new biome and multiplayer fixes. Version 0.4.0."
Agent:
## Release Package: v0.4.0

### Version Information
- Version: 0.4.0
- Build number: 8472651 (Steam)
- Release date: 2025-03-15
- Release type: Minor (new content + fixes)

### Changelog (Technical)
#### Added
- Desert biome with 12 new enemy types
- Weather system (sandstorms, heat waves)
- 3 new boss encounters in desert region
- Multiplayer party size increased to 6 players

#### Fixed
- Multiplayer desync when crossing biome boundaries
- Client-side prediction errors causing rubber-banding
- Host migration crash on player disconnect
- Item duplication exploit via trading window

#### Changed
- Rebalanced desert enemy damage values (-15% across board)
- Improved server tick rate from 20Hz to 30Hz
- Updated EasyAntiCheat SDK to v1.8.2

#### Removed
- Legacy network code (replaced with new prediction system)

### Release Notes (Player-Facing)
**What's New**
- **Explore the Desert Biome!** Brave scorching heat and sandstorms in a vast new region featuring unique enemies, environmental hazards, and three challenging bosses.
- **Bigger Parties:** Team up with 5 friends! Party size increased from 4 to 6 players.
- **Dynamic Weather:** Experience sandstorms that reduce visibility and heat waves that drain stamina.

**Fixes & Improvements**
- Dramatically improved multiplayer stability — no more rubber-banding or desyncs when exploring together
- Fixed rare crash when host player disconnected
- Closed item duplication exploit
- Smoother online experience with upgraded server performance

**Known Issues**
- Desert biome performance dips on low-end GPUs (optimization coming in v0.4.1)
- Occasional audio stutter during sandstorm transitions
- Workaround: Lower weather effects quality in graphics settings

### Platform Submission Checklist
#### Steam
- [x] Build uploaded via SteamPipe (depot 8472651)
- [x] Store page updated with desert biome screenshots
- [x] "Desert Conqueror" achievements added to metadata
- [x] Depots: Windows/Linux/Mac all configured
- [x] Early Access roadmap updated with completed items
- [ ] Community announcement post drafted

### Certification Notes
- Risk areas: New EAC version may trigger false positives — monitor Steam forums
- Previous rejections: N/A (Early Access, no console builds)
- Multiplayer testing: 100+ hours internal playtesting, public beta 500+ players
```
```
