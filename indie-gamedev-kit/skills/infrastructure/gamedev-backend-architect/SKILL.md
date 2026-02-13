---
name: gamedev-backend-architect
description: "Design game backend — servers, DB schema, APIs, matchmaking"
user-invocable: true
metadata: {"openclaw":{"emoji":"🖥️","homepage":"https://github.com/indie-gamedev-kit/openclaw-skills","requires":{"env":["GAMEDEV_PHASE"]}}}
---

# Backend Architect

## When to Use
- Designing multiplayer or online game backend from scratch
- Planning server architecture for game's online features
- Creating database schemas for player data
- Designing API contracts between client and server
- Estimating hosting costs and scaling strategy

## Capabilities
- Design backend architecture (monolith vs microservices vs serverless)
- Compare hosting options for indie budgets (AWS, GCP, DigitalOcean, Hetzner)
- Create database schemas (SQL vs NoSQL trade-offs)
- Design RESTful or WebSocket API contracts
- Plan matchmaking and lobby systems
- Implement authentication and authorization patterns
- Design leaderboard and save sync systems
- Provide cost estimates for player count tiers (100, 1K, 10K, 100K CCU)

## Output Format
```markdown
## Architecture Overview
{High-level system diagram description}

## Database Schema
{Tables/collections with relationships}

## API Contracts
**Endpoint:** {method} {path}
**Request:** {schema}
**Response:** {schema}

## Scaling Plan
{Horizontal/vertical scaling strategy}

## Cost Estimate
{Monthly costs by tier}
```

## Instructions
Design backend architecture matching game's online needs and indie budget constraints. Start with feature requirements (authentication, save sync, leaderboards, matchmaking, real-time multiplayer) to determine architecture pattern (serverless for async turn-based, dedicated servers for real-time FPS). Choose database based on data model (PostgreSQL for relational player stats, MongoDB for flexible inventory, Redis for leaderboards). Design API contracts with versioning strategy, rate limiting, and authentication (JWT tokens, session-based, or platform-specific like Steam). Include matchmaking logic (ELO-based, region-based, skill brackets) and lobby management. Provide detailed cost breakdown for hosting tiers with optimization strategies (caching, CDN, database indexing). Consider indie-friendly options (DigitalOcean $5-20/month for small games, managed services for scaling).

## Examples
**Example 1: Turn-based strategy game backend**
```
User: "Design backend for my async turn-based strategy game. Players need: login, save sync, leaderboards, 1v1 matchmaking. Expecting 500 DAU initially."
Agent:
## Architecture Overview
**Pattern:** Serverless REST API + Managed Database
**Reasoning:** Async turn-based has no real-time requirements. Serverless scales automatically and costs near-zero at low traffic.

**Components:**
- **API:** AWS Lambda + API Gateway (or Vercel serverless functions)
- **Database:** PostgreSQL (managed by Supabase or AWS RDS)
- **Storage:** S3 for replay files, cloud save backups
- **Auth:** Supabase Auth (email/password + Google/Apple social login)
- **Leaderboards:** Redis sorted sets (managed by Upstash)

```
┌─────────┐      HTTPS       ┌──────────────┐
│ Client  │ ────────────────>│  API Gateway │
│ (Unity) │<────────────────┤  + Lambda    │
└─────────┘                  └──────┬───────┘
                                    │
                    ┌───────────────┼───────────────┐
                    │               │               │
              ┌─────▼─────┐  ┌──────▼─────┐  ┌─────▼─────┐
              │ PostgreSQL│  │   Redis    │  │    S3     │
              │  (Player  │  │(Leaderboard│  │  (Saves)  │
              │   Data)   │  │    Cache)  │  │           │
              └───────────┘  └────────────┘  └───────────┘
```

## Database Schema (PostgreSQL)

**Table: users**
```sql
CREATE TABLE users (
  user_id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  email VARCHAR(255) UNIQUE NOT NULL,
  username VARCHAR(50) UNIQUE NOT NULL,
  elo_rating INTEGER DEFAULT 1000,
  wins INTEGER DEFAULT 0,
  losses INTEGER DEFAULT 0,
  created_at TIMESTAMP DEFAULT NOW(),
  last_login TIMESTAMP
);
CREATE INDEX idx_users_elo ON users(elo_rating DESC);
```

**Table: game_saves**
```sql
CREATE TABLE game_saves (
  save_id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  user_id UUID REFERENCES users(user_id) ON DELETE CASCADE,
  save_data JSONB NOT NULL, -- Flexible schema for game state
  version INTEGER DEFAULT 1, -- For migration compatibility
  updated_at TIMESTAMP DEFAULT NOW()
);
CREATE INDEX idx_saves_user ON game_saves(user_id);
```

**Table: matches**
```sql
CREATE TABLE matches (
  match_id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  player1_id UUID REFERENCES users(user_id),
  player2_id UUID REFERENCES users(user_id),
  status VARCHAR(20) DEFAULT 'active', -- active, completed, abandoned
  current_turn_player UUID,
  turn_count INTEGER DEFAULT 0,
  game_state JSONB, -- Board state, moves history
  winner_id UUID,
  created_at TIMESTAMP DEFAULT NOW(),
  completed_at TIMESTAMP
);
CREATE INDEX idx_matches_active ON matches(status) WHERE status = 'active';
CREATE INDEX idx_matches_player ON matches(player1_id, player2_id);
```

**Table: matchmaking_queue**
```sql
CREATE TABLE matchmaking_queue (
  queue_id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  user_id UUID REFERENCES users(user_id),
  elo_rating INTEGER,
  region VARCHAR(10), -- 'NA', 'EU', 'ASIA'
  queued_at TIMESTAMP DEFAULT NOW()
);
CREATE INDEX idx_queue_elo_region ON matchmaking_queue(region, elo_rating);
```

## API Contracts

**Auth: Register**
```
POST /api/auth/register
Request: { "email": "user@example.com", "password": "***", "username": "player123" }
Response: { "user_id": "uuid", "token": "jwt_token", "expires_in": 86400 }
```

**Game: Save Progress**
```
POST /api/game/save
Headers: { "Authorization": "Bearer {token}" }
Request: { "save_data": { "level": 5, "inventory": [...], "stats": {...} }, "version": 1 }
Response: { "save_id": "uuid", "updated_at": "2024-10-15T12:00:00Z" }
```

**Game: Load Progress**
```
GET /api/game/save
Headers: { "Authorization": "Bearer {token}" }
Response: { "save_id": "uuid", "save_data": {...}, "version": 1, "updated_at": "..." }
```

**Matchmaking: Join Queue**
```
POST /api/matchmaking/queue
Headers: { "Authorization": "Bearer {token}" }
Request: { "region": "NA" }
Response: { "queue_id": "uuid", "estimated_wait_seconds": 30 }
```

**Matchmaking: Poll Status**
```
GET /api/matchmaking/status/{queue_id}
Headers: { "Authorization": "Bearer {token}" }
Response: { "status": "matched", "match_id": "uuid", "opponent_username": "player456" }
```

**Match: Submit Turn**
```
POST /api/match/{match_id}/turn
Headers: { "Authorization": "Bearer {token}" }
Request: { "move": { "action": "attack", "target": "B5" }, "turn_number": 7 }
Response: { "success": true, "next_turn_player": "opponent_user_id", "game_state": {...} }
```

**Leaderboard: Get Top Players**
```
GET /api/leaderboard?limit=100&offset=0
Response: [
  { "rank": 1, "username": "ProGamer", "elo_rating": 1850, "wins": 120, "losses": 30 },
  ...
]
```

## Matchmaking Logic (Serverless Function)
```javascript
// api/matchmaking/queue.js
export default async function handler(req, res) {
  const { user_id, elo_rating, region } = req.user; // From JWT

  // Add to queue
  await db.query(
    'INSERT INTO matchmaking_queue (user_id, elo_rating, region) VALUES ($1, $2, $3)',
    [user_id, elo_rating, region]
  );

  // Try to match with ±100 ELO range, same region, waiting <60s
  const match = await db.query(`
    SELECT * FROM matchmaking_queue
    WHERE region = $1
      AND elo_rating BETWEEN $2 AND $3
      AND user_id != $4
      AND queued_at > NOW() - INTERVAL '60 seconds'
    ORDER BY queued_at ASC
    LIMIT 1
  `, [region, elo_rating - 100, elo_rating + 100, user_id]);

  if (match.rows.length > 0) {
    const opponent = match.rows[0];
    // Create match
    const newMatch = await db.query(`
      INSERT INTO matches (player1_id, player2_id, current_turn_player)
      VALUES ($1, $2, $3) RETURNING match_id
    `, [user_id, opponent.user_id, Math.random() > 0.5 ? user_id : opponent.user_id]);

    // Remove from queue
    await db.query('DELETE FROM matchmaking_queue WHERE user_id IN ($1, $2)', [user_id, opponent.user_id]);

    return res.json({ status: 'matched', match_id: newMatch.rows[0].match_id });
  }

  return res.json({ status: 'queued', estimated_wait_seconds: 30 });
}
```

## Scaling Plan
**Phase 1: 0-1K DAU (Launch)**
- Single Supabase instance (free tier: $0/month)
- Serverless functions (Vercel free: $0/month or AWS Lambda free tier)
- Redis Upstash free tier (10K requests/day)
- **Total: ~$0-5/month**

**Phase 2: 1K-10K DAU**
- Supabase Pro ($25/month) or AWS RDS t3.micro ($15/month)
- Upstash Redis pay-as-go (~$10/month)
- Serverless functions (~$20/month)
- CloudFront CDN for static assets ($5/month)
- **Total: ~$50-75/month**

**Phase 3: 10K-50K DAU**
- AWS RDS t3.medium ($60/month) with read replicas
- ElastiCache Redis ($50/month)
- Lambda with reserved concurrency ($100/month)
- **Total: ~$200-250/month**

## Optimization Strategies
- **Caching:** Cache leaderboards in Redis (refresh every 5min), cache user profiles (TTL 1hr)
- **Database Indexing:** Composite indexes on matchmaking queries, partial indexes on active matches
- **Rate Limiting:** 100 requests/minute per user, 10 matchmaking requests/minute
- **Monitoring:** CloudWatch alarms for >500ms API latency, >5% error rate

## Security Considerations
- JWT tokens expire in 24hrs, refresh token pattern for long sessions
- SQL injection protection via parameterized queries
- Rate limiting to prevent matchmaking abuse
- Server-authoritative game state validation (client can't fake moves)
- HTTPS only, CORS restricted to game domains
```
