---
name: gamedev-cloud-guide
description: "Compare cloud gaming services — Firebase, PlayFab, Supabase, Nakama"
user-invocable: true
metadata: {"openclaw":{"emoji":"☁️","homepage":"https://github.com/indie-gamedev-kit/openclaw-skills","requires":{"env":["GAMEDEV_PHASE"]}}}
---

# Cloud Services Guide

## When to Use
- Choosing cloud gaming backend for new project
- Comparing managed services vs custom backend
- Migrating from one cloud provider to another
- Setting up authentication, data storage, or matchmaking
- Estimating cloud service costs for expected player counts

## Capabilities
- Compare Firebase, PlayFab, Supabase, Nakama, AWS GameLift, Custom solutions
- Provide setup steps for chosen platform
- Estimate costs for player count tiers (100 DAU, 1K, 10K, 100K)
- Cover: authentication, data storage, real-time sync, matchmaking, analytics
- Highlight free tier limits and upgrade paths
- Recommend platform based on game genre and team size

## Output Format
```markdown
## Platform Comparison
| Feature | Platform A | Platform B | Platform C |
|---------|-----------|-----------|-----------|
| Auth | {details} | {details} | {details} |
| Cost | {estimate} | {estimate} | {estimate} |

## Recommendation
**Best for your game:** {platform} because {reasons}

## Setup Guide
{Step-by-step implementation}

## Cost Breakdown
{Monthly estimates by player tier}
```

## Instructions
Compare cloud gaming services based on game's requirements (real-time multiplayer, turn-based, single-player with cloud saves). Evaluate platforms across dimensions: ease of integration, feature completeness, pricing model, vendor lock-in risk, Unity/Godot/Unreal SDK quality. Include Firebase (Google, best for mobile/casual), PlayFab (Microsoft, best for LiveOps), Supabase (open-source Postgres, best for flexibility), Nakama (open-source, best for self-hosting control), AWS GameLift (best for AAA-scale real-time). Provide step-by-step setup for recommended platform including SDK installation, authentication flow, database schema design, API usage examples. Calculate detailed cost estimates with breakdown by service (database storage, bandwidth, function invocations, CCU). Highlight free tier limits to help bootstrap (Firebase: 50K DAU free, Supabase: 500MB database free).

## Examples
**Example 1: Mobile puzzle game cloud backend**
```
User: "Choose cloud backend for my mobile match-3 game. Need: user accounts, save sync, leaderboards. Expecting 5K DAU at launch, hoping for 50K within 6 months."
Agent:
## Platform Comparison

| Feature | Firebase | PlayFab | Supabase | Custom (AWS) |
|---------|----------|---------|----------|--------------|
| **Auth** | Email, Google, Apple, Phone | Email, Steam, Xbox, PSN | Email, Google, Apple, Magic Link | Custom JWT (DIY) |
| **Database** | Firestore (NoSQL, real-time) | Entity Objects (key-value) | PostgreSQL (SQL, relational) | RDS PostgreSQL |
| **Leaderboards** | Manual (Firestore queries) | Built-in (ranking, seasonal) | Custom (Redis sorted sets) | Custom (Redis/SQL) |
| **Analytics** | Google Analytics for Firebase | Built-in (retention, funnels) | None (integrate 3rd party) | Custom (CloudWatch) |
| **SDKs** | Unity ✅ Godot ⚠️ Unreal ❌ | Unity ✅ Godot ❌ Unreal ✅ | Unity (REST) Godot (REST) | REST APIs |
| **Vendor Lock-in** | High (Google proprietary) | Medium (Microsoft) | Low (open-source) | None |
| **Free Tier** | 50K DAU, 1GB storage, 10GB/month bandwidth | Unlimited (limited features) | 500MB DB, 1GB bandwidth, 50K auth users | None (pay from start) |
| **Pricing (5K DAU)** | ~$0 (within free tier) | ~$0 (free plan) | ~$0 (within free tier) | ~$50/month |
| **Pricing (50K DAU)** | ~$50-100/month | ~$99/month (Pro plan) | ~$25/month (Pro plan) | ~$200/month |

## Recommendation
**Best for your game: Firebase**

**Reasons:**
1. **Mobile-first:** Optimized for iOS/Android with excellent Unity SDK
2. **Zero cost at launch:** 5K DAU fits entirely in free tier, no upfront investment
3. **Real-time sync:** Firestore provides automatic save sync across devices
4. **Turnkey auth:** Social login (Google/Apple) critical for mobile, built-in
5. **Analytics included:** GA4 integration tracks retention, monetization automatically

**Trade-offs:**
- Leaderboards require manual implementation (Firestore queries slower than PlayFab's built-in)
- Vendor lock-in to Google ecosystem
- NoSQL Firestore less flexible than SQL for complex queries

**When to reconsider:**
- If hitting 100K+ DAU → costs escalate, consider Supabase migration
- If adding real-time multiplayer → Firebase Realtime Database works but consider Nakama
- If targeting Xbox/PlayStation → PlayFab has better console support

## Setup Guide (Firebase + Unity)

**Step 1: Create Firebase Project**
1. Go to [Firebase Console](https://console.firebase.google.com)
2. Create new project → "MatchMaster"
3. Enable Google Analytics (recommended for retention tracking)
4. Add iOS/Android apps with bundle IDs

**Step 2: Install Unity SDK**
```bash
# Download Firebase Unity SDK
# https://firebase.google.com/download/unity

# Import FirebaseAuth.unitypackage
# Import FirebaseFirestore.unitypackage
# Import FirebaseAnalytics.unitypackage
```

**Step 3: Configure Authentication**
```csharp
// FirebaseManager.cs
using Firebase;
using Firebase.Auth;

public class FirebaseManager : MonoBehaviour {
    private FirebaseAuth auth;

    void Start() {
        FirebaseApp.CheckAndFixDependenciesAsync().ContinueWith(task => {
            auth = FirebaseAuth.DefaultInstance;
        });
    }

    // Email/password signup
    public async Task<FirebaseUser> SignUp(string email, string password) {
        var result = await auth.CreateUserWithEmailAndPasswordAsync(email, password);
        return result.User;
    }

    // Google Sign-In (requires Google Play Games SDK on Android)
    public async Task<FirebaseUser> SignInWithGoogle(string idToken) {
        Credential credential = GoogleAuthProvider.GetCredential(idToken, null);
        var result = await auth.SignInWithCredentialAsync(credential);
        return result.User;
    }
}
```

**Step 4: Save Player Data (Firestore)**
```csharp
using Firebase.Firestore;

[FirestoreData]
public class PlayerSaveData {
    [FirestoreProperty] public int CurrentLevel { get; set; }
    [FirestoreProperty] public int TotalStars { get; set; }
    [FirestoreProperty] public List<string> UnlockedBoosters { get; set; }
    [FirestoreProperty] public long LastPlayedTimestamp { get; set; }
}

public class SaveManager {
    private FirebaseFirestore db;

    void Start() {
        db = FirebaseFirestore.DefaultInstance;
    }

    // Save player progress
    public async Task SaveProgress(string userId, PlayerSaveData data) {
        DocumentReference docRef = db.Collection("player_saves").Document(userId);
        await docRef.SetAsync(data);
    }

    // Load player progress
    public async Task<PlayerSaveData> LoadProgress(string userId) {
        DocumentReference docRef = db.Collection("player_saves").Document(userId);
        DocumentSnapshot snapshot = await docRef.GetSnapshotAsync();

        if (snapshot.Exists) {
            return snapshot.ConvertTo<PlayerSaveData>();
        }
        return new PlayerSaveData(); // New player
    }
}
```

**Step 5: Implement Leaderboards**
```csharp
[FirestoreData]
public class LeaderboardEntry {
    [FirestoreProperty] public string UserId { get; set; }
    [FirestoreProperty] public string Username { get; set; }
    [FirestoreProperty] public int TotalStars { get; set; }
    [FirestoreProperty] public long Timestamp { get; set; }
}

public class LeaderboardManager {
    private FirebaseFirestore db;

    // Submit score
    public async Task SubmitScore(string userId, string username, int totalStars) {
        DocumentReference docRef = db.Collection("leaderboard").Document(userId);
        await docRef.SetAsync(new LeaderboardEntry {
            UserId = userId,
            Username = username,
            TotalStars = totalStars,
            Timestamp = DateTimeOffset.UtcNow.ToUnixTimeSeconds()
        });
    }

    // Get top 100 players
    public async Task<List<LeaderboardEntry>> GetTopPlayers(int limit = 100) {
        Query query = db.Collection("leaderboard")
            .OrderByDescending("TotalStars")
            .Limit(limit);

        QuerySnapshot snapshot = await query.GetSnapshotAsync();
        return snapshot.Documents.Select(doc => doc.ConvertTo<LeaderboardEntry>()).ToList();
    }
}
```

**Step 6: Track Analytics Events**
```csharp
using Firebase.Analytics;

public class AnalyticsTracker {
    // Track level completion
    public void TrackLevelComplete(int level, int stars, int timeSeconds) {
        FirebaseAnalytics.LogEvent("level_complete", new Parameter[] {
            new Parameter("level_number", level),
            new Parameter("stars_earned", stars),
            new Parameter("completion_time", timeSeconds)
        });
    }

    // Track IAP
    public void TrackPurchase(string itemId, double priceUsd) {
        FirebaseAnalytics.LogEvent(FirebaseAnalytics.EventPurchase, new Parameter[] {
            new Parameter(FirebaseAnalytics.ParameterItemId, itemId),
            new Parameter(FirebaseAnalytics.ParameterValue, priceUsd),
            new Parameter(FirebaseAnalytics.ParameterCurrency, "USD")
        });
    }
}
```

## Cost Breakdown (Firebase)

**Free Tier (Spark Plan) - $0/month**
- 50K DAU (your 5K DAU fits easily)
- 1GB Firestore storage
- 10GB/month bandwidth
- 50K/day Firestore reads, 20K/day writes
- **Sufficient for:** Launch through ~10K DAU

**Pay-as-you-go (Blaze Plan) - Usage-based**

**At 5K DAU (within free tier):**
- Estimated usage: 500K reads/day, 50K writes/day, 100MB storage
- Cost: **$0/month** (free tier covers it)

**At 50K DAU:**
- Estimated usage: 5M reads/day (150M/month), 500K writes/day (15M/month), 2GB storage
- Firestore reads: 150M - 50K×30 = 148.5M × $0.06/100K = **~$89/month**
- Firestore writes: 15M - 20K×30 = 14.4M × $0.18/100K = **~$26/month**
- Storage: 2GB × $0.18/GB = **~$0.36/month**
- Bandwidth: 30GB × $0.12/GB = **~$3.60/month**
- **Total: ~$119/month**

**Optimization Tips:**
- Cache leaderboards client-side (refresh every 5min) → reduce 80% of reads
- Batch writes (save every 5min instead of every action) → reduce 90% of writes
- **Optimized 50K DAU cost: ~$20-30/month**

## Alternative: Supabase (If SQL preferred)

**Why Supabase instead:**
- PostgreSQL more familiar than NoSQL
- Open-source (no vendor lock-in)
- Built-in real-time subscriptions
- Row-level security for data privacy

**Cost comparison:**
- Free tier: 500MB DB, 1GB bandwidth, 50K auth users
- Pro plan ($25/month): 8GB DB, 50GB bandwidth, unlimited auth
- **At 50K DAU: ~$25/month** (vs Firebase ~$119 unoptimized)

**Trade-off:** Requires more manual setup (no built-in analytics, need Redis for leaderboards)
```
