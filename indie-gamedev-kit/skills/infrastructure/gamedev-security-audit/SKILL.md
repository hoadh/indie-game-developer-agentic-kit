---
name: gamedev-security-audit
description: "Audit game security — anti-cheat, server validation, encryption"
user-invocable: true
metadata: {"openclaw":{"emoji":"🔒","homepage":"https://github.com/indie-gamedev-kit/openclaw-skills","requires":{"env":["GAMEDEV_PHASE"]}}}
---

# Security Audit

## When to Use
- Auditing game security before launch
- Investigating cheating or exploitation reports
- Implementing anti-cheat systems
- Securing multiplayer or competitive features
- Reviewing API and backend security posture

## Capabilities
- Audit client-server trust boundaries
- Review data validation and sanitization
- Assess anti-cheat approaches (server-authoritative, replay detection)
- Evaluate save file encryption and integrity
- Review API authentication and authorization
- Identify memory manipulation vulnerabilities
- Prioritize vulnerabilities by exploit impact and likelihood
- Provide remediation steps ranked by effort
- Include platform-specific considerations (Steam, mobile, console)

## Output Format
```markdown
## Security Assessment

### Critical Vulnerabilities
**[Severity]** {vulnerability name}
- Impact: {what attacker can do}
- Exploit difficulty: {easy/medium/hard}
- Remediation: {fix steps}
- Effort: {hours/days}

### Recommendations (Prioritized)
1. **{fix}** - Impact: {high/med/low} | Effort: {low/med/high}
```

## Instructions
Audit game security by mapping attack surface across trust boundaries (client is always untrusted). Evaluate client-server architecture for server-authoritative validation (critical for multiplayer, leaderboards, economy). Review data validation on all API endpoints (SQL injection, command injection, type coercion attacks). Assess anti-cheat approaches: server-side simulation for authoritative games, replay validation for deterministic games, memory protection for single-player. Review save file security (encryption at rest, HMAC signatures to prevent tampering). Check API authentication (JWT expiration, refresh token rotation, rate limiting). Identify platform-specific risks (Steam VAC compatibility, mobile jailbreak detection, console TRC requirements). Prioritize vulnerabilities using CVSS-like scoring: critical (economy exploits, data breaches), high (competitive advantage cheats), medium (cosmetic exploits), low (single-player cheats). Provide actionable remediation ranked by ROI (effort vs impact).

## Examples
**Example 1: Multiplayer shooter security audit**
```
User: "Audit security for my online FPS. Players report wallhacks and aimbots. We use client-side hit detection with server validation."
Agent:
## Security Assessment

### Architecture Review
**Current Setup:**
- Client sends hit events to server: `{shooter_id, target_id, hit_location, damage}`
- Server validates: target in range, damage matches weapon, applies health reduction
- **Trust boundary violation:** Client calculates hit detection ❌

**Problem:** Client-side hit detection is fundamentally insecure for competitive games. Attacker controls all input to "validation" logic.

---

### Critical Vulnerabilities

**[CRITICAL] Client-Authoritative Hit Detection**
- **Impact:** Wallhacks (ESP to see through walls), aimbots (perfect accuracy), instant-hit exploits
- **Exploit difficulty:** Easy (publicly available cheat engines, no obfuscation)
- **Current state:** Server only validates damage values, not shot legitimacy
- **Remediation:**
  1. Move hit detection to server (ray-cast from shooter position to target)
  2. Server maintains authoritative world state (player positions, walls, obstacles)
  3. Client sends input (mouse aim direction, shoot button press), server resolves outcome
  4. Add lag compensation: rewind player positions to shooter's ping time for fairness
- **Effort:** 2-3 weeks (major refactor) | **Impact:** Eliminates 90% of cheats
- **Priority:** MUST FIX before competitive mode launch

**[CRITICAL] No Movement Validation**
- **Impact:** Speed hacks (move 10x normal speed), teleportation, noclip through walls
- **Exploit difficulty:** Easy (memory editing tools)
- **Remediation:**
  1. Server validates movement packets against max speed (e.g., 5m/s)
  2. Server checks collision against terrain (reject positions inside walls)
  3. Kick players exceeding threshold (3 violations in 10 seconds)
- **Effort:** 3 days | **Impact:** Prevents blatant movement cheats
- **Priority:** HIGH (implement immediately)

**[HIGH] Replay File Tampering**
- **Impact:** Fake highlight clips, falsified tournament evidence
- **Exploit difficulty:** Medium (requires understanding replay format)
- **Current state:** Replay files stored as plain JSON, no signature
- **Remediation:**
  1. Add HMAC-SHA256 signature to replay files using server secret key
  2. Verify signature before playback or upload to leaderboard
  3. Include metadata: player_id, timestamp, server_version in signed payload
- **Effort:** 1 day | **Impact:** Prevents replay forgery
- **Priority:** MEDIUM (important for esports, not gameplay-breaking)

**[MEDIUM] Memory Manipulation (ESP/Wallhacks)**
- **Impact:** See enemy positions through walls, see health bars
- **Exploit difficulty:** Easy (Cheat Engine, x64dbg)
- **Current state:** No memory protection, easy to scan for player position arrays
- **Remediation (Partial - cat-and-mouse game):**
  1. Obfuscate player data structures (randomize offsets, encrypt positions in memory)
  2. Detect debugger attachment (IsDebuggerPresent, NtQueryInformationProcess)
  3. Integrate Steam VAC or Easy Anti-Cheat (detects known cheat signatures)
  4. **Accept limitation:** Determined attackers will bypass. Focus on server-side authority.
- **Effort:** 1-2 weeks | **Impact:** Raises bar for casual cheaters, won't stop pros
- **Priority:** LOW (nice-to-have, but server authority is real fix)

**[LOW] Save File Editing (Single-Player Campaign)**
- **Impact:** Unlock all skins, infinite currency (offline only, doesn't affect multiplayer)
- **Exploit difficulty:** Easy (plain JSON save files)
- **Remediation:**
  1. Encrypt save files using AES-256 with device-specific key (DPAPI on Windows)
  2. Add HMAC signature to detect tampering
  3. **Accept limitation:** Single-player cheats don't harm other players. Low priority.
- **Effort:** 4 hours | **Impact:** Minimal (doesn't affect multiplayer economy)
- **Priority:** VERY LOW (not worth effort for indie studio)

---

### Anti-Cheat Strategy (Comprehensive)

**Server-Authoritative Architecture (Primary Defense)**
```
[CLIENT]                          [SERVER]
1. Player presses "Shoot"    -->
2. Send input event               3. Receive input
   {aim_direction, timestamp}     4. Validate: Is player alive? Has ammo?
                                     Cooldown expired?
                                  5. Perform raycast from player position
                                     in aim direction
                                  6. Check collision with enemies
                                  7. Calculate damage
                             <--  8. Broadcast result to all clients
9. Render hit effect              9. Apply damage, show health update
```

**Benefits:**
- Client cannot fake hits (server simulates)
- Client cannot bypass cooldowns (server enforces)
- Wallhacks useless (server checks line-of-sight)

**Implementation:**
```csharp
// Server-side hit detection (Unity)
public void ProcessShootInput(int playerId, Vector3 aimDirection) {
    Player shooter = GetPlayer(playerId);

    // Validate shooter state
    if (!shooter.IsAlive || shooter.CurrentAmmo <= 0) return;
    if (Time.time - shooter.LastShotTime < shooter.WeaponCooldown) return;

    // Perform server-authoritative raycast
    RaycastHit hit;
    Vector3 shooterPos = shooter.transform.position;

    // Lag compensation: Rewind world state to shooter's ping time
    float pingSeconds = shooter.Connection.Ping / 1000f;
    RewindWorldState(pingSeconds);

    if (Physics.Raycast(shooterPos, aimDirection, out hit, 100f)) {
        Player target = hit.collider.GetComponent<Player>();
        if (target != null && target.IsAlive) {
            // Server calculates damage
            int damage = shooter.WeaponDamage;
            target.Health -= damage;

            // Broadcast to all clients
            BroadcastHitEvent(playerId, target.PlayerId, damage, hit.point);
        }
    }

    // Update shooter state
    shooter.CurrentAmmo--;
    shooter.LastShotTime = Time.time;
}
```

**Behavioral Detection (Secondary Defense)**
- Track player stats: headshot %, accuracy %, reaction time
- Flag outliers: >80% headshot rate (human avg: 20-30%), <50ms reaction time (human avg: 200-300ms)
- Shadowban suspected cheaters (match only with other flagged accounts)

**Client-Side Hardening (Tertiary Defense)**
- Obfuscate critical memory (player positions, health)
- Detect debugger/memory scanner attachment
- Integrate platform anti-cheat (Steam VAC, Easy Anti-Cheat)

---

### API Security Review

**[HIGH] No Rate Limiting**
- **Impact:** API abuse (spam matchmaking requests, DDoS server)
- **Remediation:**
  - Implement rate limiting: 10 requests/second per IP, 100 requests/minute per user
  - Use token bucket algorithm (allows bursts)
  - Return HTTP 429 with Retry-After header
- **Effort:** 1 day

**[MEDIUM] JWT Tokens Never Expire**
- **Impact:** Stolen tokens valid forever, account takeover
- **Current state:** JWT exp claim set to 999 years
- **Remediation:**
  - Set short expiration: 1 hour for access token
  - Implement refresh token rotation (7-day expiry)
  - Revoke refresh tokens on logout/password change
- **Effort:** 2 days

**[MEDIUM] Missing Input Validation**
- **Impact:** SQL injection, command injection
- **Example:** Username field accepts `'; DROP TABLE users;--`
- **Remediation:**
  - Use parameterized queries (already protects SQL injection)
  - Sanitize all user input (whitelist alphanumeric for usernames)
  - Validate lengths (username max 20 chars), types (player_id must be int)
- **Effort:** 3 days (audit all endpoints)

---

### Prioritized Remediation Plan

**Week 1 (Critical fixes):**
1. ✅ Movement validation (3 days) → Stops speed hacks
2. ✅ Rate limiting (1 day) → Prevents API abuse

**Week 2-3 (Refactor to server authority):**
3. ✅ Server-side hit detection (2 weeks) → Eliminates wallhacks/aimbots

**Week 4 (Hardening):**
4. ✅ JWT expiration + refresh tokens (2 days)
5. ✅ Input validation audit (3 days)
6. ✅ Replay file signatures (1 day)

**Future (Nice-to-have):**
7. 🔄 Memory obfuscation (1-2 weeks) → Raises bar for casual cheaters
8. ❌ Save file encryption (4 hours) → Low ROI, skip for now

---

### Platform-Specific Considerations

**Steam:**
- Integrate Steamworks SDK's VAC (Valve Anti-Cheat)
  - Detects known cheat signatures automatically
  - Bans at Steam account level (stronger deterrent)
  - **Effort:** 2 days integration

**Mobile (iOS/Android):**
- Jailbreak/root detection (cheaters often use rooted devices)
  - Check for Cydia (iOS), su binary (Android)
  - Warn user or restrict competitive features
- SSL pinning for API calls (prevent man-in-the-middle)

**Console (PlayStation/Xbox):**
- Leverage platform security (closed ecosystems, harder to hack)
- Still validate server-side (console exploits exist)
- Comply with TRC requirements (no user-facing "cheat detected" messages)

---

### Success Metrics (Post-Implementation)

**Baseline (Current):**
- 15% of players reported for cheating
- Average match has 1-2 suspected cheaters

**Target (After fixes):**
- <2% cheat report rate
- 95% of blatant cheats (speed hacks, aimbots) prevented
- Average match has <0.1 suspected cheaters

**Monitoring:**
- Track ban rate, appeal rate
- A/B test with shadowban (match cheaters together) vs instant ban
- Survey player satisfaction with anti-cheat ("Do you feel matches are fair?")
```
