---
name: gamedev-platform-guide
description: "Platform integration — Steamworks, console SDKs, certification checklists"
user-invocable: true
metadata: {"openclaw":{"emoji":"🔧","homepage":"https://github.com/indie-gamedev-kit/openclaw-skills","requires":{"env":["GAMEDEV_PHASE"]}}}
---

# Platform Integration Guide

## When to Use
- Integrating Steamworks SDK for PC release
- Setting up console SDK (Xbox, PlayStation, Nintendo)
- Preparing for platform certification submission
- Implementing platform-specific features (achievements, cloud saves)
- Troubleshooting platform API integration issues
- Understanding mobile store requirements

## Capabilities
- Guide Steamworks SDK setup and feature integration
- Explain console SDK patterns and certification requirements
- Provide platform-specific code architecture recommendations
- Generate certification checklists per platform
- List common submission rejection reasons with solutions
- Compare platform capabilities and API differences

## Output Format
```markdown
## Platform Integration: {Platform Name}

### SDK Setup
- SDK version: {recommended version}
- Installation: {steps}
- Project configuration: {settings}

### Core Features
#### {Feature Name}
- API: {relevant SDK calls}
- Implementation pattern: {code architecture}
- Gotchas: {common mistakes}

### Certification Checklist
- [ ] {requirement 1}
- [ ] {requirement 2}
- [ ] {requirement 3}

### Common Rejections
- Issue: {rejection reason}
  - Cause: {why it happens}
  - Fix: {how to prevent}

### Testing
- Test environments: {dev kits, sandboxes}
- Submission process: {steps}
- Timeline: {typical approval duration}
```

## Instructions
Guide platform integration for game releases across PC, console, and mobile. Cover Steamworks SDK setup including achievements (define, unlock, track progress), cloud saves (conflict resolution, sync timing), Workshop integration (UGC upload/download), and DLC management. Explain console SDK patterns for Xbox GDK (title storage, Xbox Live integration), PlayStation Partners SDK (trophy system, PS Plus saves), and Nintendo DevPortal requirements. Provide mobile store guidance for App Store review guidelines (IAP, privacy, content ratings) and Google Play policies. Generate platform-specific certification checklists covering performance targets, controller requirements, platform feature implementation, and content compliance. List common rejection reasons: performance failures, missing required features, inappropriate content flags, accessibility violations.

## Examples
**Example 1: Setting up Steamworks achievements for indie game**
```
User: "First time integrating Steam achievements. We have 20 achievements planned for our roguelike."
Agent:
## Platform Integration: Steam (Steamworks SDK)

### SDK Setup
- SDK version: Steamworks SDK v1.58 (latest stable)
- Installation: Download from Steamworks partner site → Extract to project/libs/steamworks
- Project configuration:
  - Add steam_api.dll (Windows) / libsteam_api.so (Linux) / libsteam_api.dylib (Mac) to build output
  - Initialize Steam API on game startup: `SteamAPI_Init()`
  - Shutdown on exit: `SteamAPI_Shutdown()`
  - Run callbacks each frame: `SteamAPI_RunCallbacks()`

### Core Features
#### Achievements
- API: `ISteamUserStats` interface
- Implementation pattern:
  1. Define achievements in Steamworks partner dashboard (name, description, icon)
  2. Load stats on game start: `RequestCurrentStats()`
  3. Unlock achievement: `SetAchievement("ACHIEVEMENT_ID")`
  4. Store stats: `StoreStats()` — triggers upload to Steam
- Gotchas:
  - Must call `RequestCurrentStats()` and wait for callback before unlocking
  - `StoreStats()` required to persist unlocks (call after each unlock or on save)
  - Achievement IDs case-sensitive (use SCREAMING_SNAKE_CASE convention)
  - Test with different Steam accounts to verify unlock state isolation

#### Cloud Saves
- API: `ISteamRemoteStorage::FileWrite()` / `FileRead()`
- Implementation pattern:
  - Enable cloud saves in Steamworks dashboard (set quota, e.g., 100MB)
  - Write save file to Steam Cloud after game save: `FileWrite("savegame.dat", data, size)`
  - Read on load: `FileRead("savegame.dat", buffer, bufferSize)`
  - Handle conflicts: Check `GetFileTimestamp()` and prompt user if local vs. cloud mismatch
- Gotchas:
  - Don't write every frame (Steam rate limits, potential bans)
  - Compress large saves before upload
  - Test offline mode — cloud saves should degrade gracefully

### Certification Checklist
- [x] Steam API initialized before any Steamworks calls
- [x] All achievements defined in partner dashboard match code IDs
- [x] Achievement icons uploaded (64x64 PNG)
- [x] Cloud save conflict resolution implemented
- [ ] Tested with Steam overlay enabled/disabled
- [ ] Verified DRM-free build works without Steam running (if applicable)
- [ ] Controller support indicated accurately in store settings
- [ ] Content descriptors submitted for age rating

### Common Rejections
- Issue: Achievements not unlocking for reviewers
  - Cause: Forgot to publish achievement configuration in Steamworks dashboard
  - Fix: Set achievements to "Live" state, not "Development Only"

- Issue: Cloud saves corrupting on sync
  - Cause: Writing partial data then crashing before `StoreStats()`
  - Fix: Write to temp file, verify integrity, then atomic rename + `StoreStats()`

- Issue: Game fails to launch without Steam
  - Cause: Hard dependency on `SteamAPI_Init()` returning true
  - Fix: Gracefully disable Steam features if init fails (for DRM-free builds)

### Testing
- Test environments:
  - Development: Use your personal Steam account (separate AppID for testing)
  - Staging: Steamworks beta branch for QA team
  - Production: Live AppID after approval
- Submission process:
  1. Upload build via SteamPipe (steamcmd or GUI)
  2. Set build live on default branch or create beta branch
  3. Submit for review if first-time release
- Timeline: Initial approval 1-3 business days, updates go live immediately after upload

### Example Achievement Implementation (C++)
```cpp
// Unlock "First Blood" achievement when player gets first kill
void OnEnemyKilled() {
    if (SteamUserStats()) {
        SteamUserStats()->SetAchievement("ACH_FIRST_KILL");
        SteamUserStats()->StoreStats(); // Persist to Steam
    }
}

// Track progress for "Kill 100 enemies" achievement
void OnEnemyKilled() {
    if (SteamUserStats()) {
        int32 kills = 0;
        SteamUserStats()->GetStat("STAT_TOTAL_KILLS", &kills);
        kills++;
        SteamUserStats()->SetStat("STAT_TOTAL_KILLS", kills);

        if (kills >= 100) {
            SteamUserStats()->SetAchievement("ACH_KILL_100");
        }
        SteamUserStats()->StoreStats();
    }
}
```
```
```
