# OpenClaw Skill Creation System — Research Report

## 1. SKILL.md Frontmatter Format

**Required Fields:**
- `name` — skill identifier (lowercase, hyphens allowed)
- `description` — brief explanation of capability

**Metadata Structure (single-line JSON):**
```yaml
---
name: my-skill
description: Description here
metadata: { "openclaw": { "emoji": "🔧", "requires": { "bins": ["python3"], "env": ["API_KEY"], "config": ["feature.enabled"] } } }
---
```

**Gating Mechanism via `metadata.openclaw.requires`:**
- `bins` — binaries that must exist on PATH (checked at skill load time)
- `env` — environment variables required or configurable
- `config` — OpenClaw config paths that must be truthy
- `os` — platform restrictions (darwin, linux, win32)

Skills load from three locations (precedence: workspace > managed > bundled). Snapshots eligible skills per session; mid-session refresh via watchers. Sandboxed agents require binaries inside containers.

---

## 2. Real Community Skill Examples

**Primary Repositories:**
- [OpenClaw Skills](https://github.com/openclaw/skills) — archived versions from ClawHub (5,705+ community skills as of Feb 2026)
- [BankrBot Skills](https://github.com/BankrBot/openclaw-skills) — crypto trading, DeFi, polymarket, automation
- [ClawSec](https://github.com/prompt-security/clawsec) — security suite with drift detection, audits, integrity verification
- [Awesome OpenClaw Skills](https://github.com/VoltAgent/awesome-openclaw-skills) — curated collection

**Featured Real Skills:**
- `azure-proxy` — Azure OpenAI integration
- `fal-ai` — Image/video/audio generation (FLUX, SDXL, Whisper)
- `figma` — Design analysis and asset export

Skills are directories containing SKILL.md + supporting config/script files. Skills support full semver versioning, changelogs, and tags.

---

## 3. Lobster Workflow Syntax (.lobster Files)

**Format:** YAML/JSON workflow files with structured execution.

**Basic Pipeline Pattern:**
```yaml
name: weekly-review
steps:
  - id: collect
    run: inbox list --json
  - id: categorize
    run: inbox categorize
    stdin: $collect.stdout
  - id: approve
    run: echo "Ready?"
    approval: true
  - id: execute
    run: task sync
    condition: $approve.approved
```

**Key Features:**
- Steps execute sequentially; prior outputs referenced via `$stepId.stdout` or `$stepId.json`
- Piping: small JSON-speaking CLI commands chain via JSON payloads
- Approval gates halt workflows (hard stop, not a prompt hint)
- Resume tokens allow continuation without re-running completed steps
- Deterministic pipelines enable logging, diffing, replay

**Installation:** Install Lobster CLI on Gateway host; enable via config:
```json
{ "tools": { "alsoAllow": ["lobster"] } }
```

**Output Envelope:** Returns `{ status: "ok" | "needs_approval" | "cancelled", resumeToken?, data? }`. Approval workflows accept `approve: true/false` via resume calls.

---

## 4. Hook Format (HOOK.md & handler.ts)

**HOOK.md Structure:**
```yaml
---
name: my-hook
emoji: 🎯
description: Hook description
events:
  - type: command
    action: new
  - type: gateway
    action: startup
requirements:
  - env: HOOK_API_KEY
---

Hook documentation in Markdown.
```

**handler.ts Pattern:**
```typescript
import { HookHandler } from "@openclaw/hooks";

const handler: HookHandler = async (event) => {
  if (event.type !== "command" || event.action !== "new") return;
  // lightweight, non-blocking logic
  event.messages?.push("Hook executed");
};

export default handler;
```

**Event Types Supported:**
- `command:new`, `command:reset`, `command:stop` — agent command lifecycle
- `agent:bootstrap` — agent initialization
- `gateway:startup` — gateway startup
- Proposed: `agent:response`, `message:sent`, `tool:complete`

**CLI Commands:**
- `openclaw hooks list` — discover all hooks
- `openclaw hooks enable <name>` — activate
- `openclaw hooks info <name>` — view details
- `openclaw hooks check` — verify eligibility

**Best Practices:** Keep lightweight, handle errors gracefully without throwing, filter irrelevant events early.

---

## 5. Cron Job Configuration

**JSON Structure (stored at ~/.openclaw/cron/jobs.json):**
```json
{
  "jobs": [
    {
      "id": "morning-brief",
      "name": "Morning Brief",
      "schedule": {
        "kind": "cron",
        "expr": "0 9 * * *",
        "tz": "America/New_York"
      },
      "sessionTarget": "isolated",
      "payload": {
        "kind": "agentTurn",
        "message": "Generate morning briefing",
        "channel": "slack"
      },
      "delivery": {
        "mode": "announce",
        "channel": "slack"
      }
    }
  ]
}
```

**Session Types:**
- **Main Session:** Enqueues system event; runs on next heartbeat
- **Isolated Session:** Dedicated agent turn in `cron:<jobId>`; mints fresh sessionId per run

**Delivery Modes:**
- `announce` — direct delivery via outbound adapters (no main agent spin-up); uses isolated run's payloads with normal chunking
- `none` — silent execution

**Scheduling:**
- CLI: human durations (20m, 1h)
- Tool calls: ISO 8601 for `schedule.at`; milliseconds for `schedule.everyMs`
- Supports standard cron expressions + timezone awareness

**Resilience:** Isolated cron jobs resilient to main session context compaction (no `--post-mode full` required).

---

## Sources

- [OpenClaw Skills Documentation](https://docs.openclaw.ai/tools/skills)
- [Lobster Workflow Runtime](https://docs.openclaw.ai/tools/lobster)
- [Hooks Automation](https://docs.openclaw.ai/automation/hooks)
- [Cron Jobs](https://docs.openclaw.ai/automation/cron-jobs)
- [OpenClaw Skills Repository](https://github.com/openclaw/skills)
- [BankrBot Skills](https://github.com/BankrBot/openclaw-skills)
- [ClawHub Registry](https://github.com/openclaw/clawhub)

---

## Unresolved Questions

1. Exact `.lobster` file schema validation rules (conditional syntax specifics)
2. Full HookHandler interface definition (all event properties/methods)
3. Cron job retry/backoff policies for failed isolated sessions
4. Metadata field character limits or complexity constraints
5. ClawHub moderation hook implementation details
