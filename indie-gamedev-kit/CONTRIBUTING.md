# Contributing to Indie Game Developer Kit

## Skill Format

Every skill lives in `skills/{group}/gamedev-{name}/SKILL.md`.

### Frontmatter (required)

```yaml
---
name: gamedev-{skill-name}
description: "{Concise description — what this skill does}"
user-invocable: true
metadata: {"openclaw":{"emoji":"{emoji}","homepage":"https://github.com/indie-gamedev-kit/openclaw-skills","requires":{"env":["GAMEDEV_PHASE"]}}}
---
```

- `name`: Must start with `gamedev-` prefix
- `description`: One sentence, under 80 chars
- `user-invocable`: Always `true` for slash-command skills
- `metadata`: Single-line JSON. Keep `requires.env` as `["GAMEDEV_PHASE"]`
- Emoji: One emoji representing the skill domain

### Body Sections (in order)

```markdown
# {Skill Title}

## When to Use
{2-4 trigger conditions — when should a user invoke this?}

## Capabilities
- {3-6 bullet points of what the skill can do}

## Output Format
{Structured spec of what the skill produces — sections, tables, formats}

## Instructions
{300-800 chars. Core agent behavior. Engine-agnostic. Reference memory_search for context.}

## Examples
**Example 1: {scenario}**
{Abbreviated input/output showing expected behavior. 10-20 lines max.}
```

### Guidelines

- **Engine-agnostic**: No hardcoded Unity/Godot/Unreal references. Use pseudocode or let users specify their engine.
- **Concise instructions**: 300-800 character instruction body. Token budget matters.
- **Realistic examples**: Use plausible indie game scenarios, not generic placeholders.
- **Memory integration**: Reference `memory_search` for persistent project context where relevant.
- **Unique slash commands**: Check existing skills to avoid command collisions.

## Lobster Workflow Format

Workflows live in `workflows/{name}.lobster` as YAML.

```yaml
name: workflow-name
description: "What this workflow does"
steps:
  - id: step_name
    run: "Agent instruction for this step"
    tools: [tool_name]        # optional — tools this step needs
    stdin: "$prev_step.stdout" # optional — pipe previous output
    approval: true             # optional — pause for user approval
    condition: "expression"    # optional — conditional execution
```

- Steps execute sequentially
- Reference previous output via `$stepId.stdout`
- Approval gates pause and wait for user before continuing
- Keep workflows to 5-7 steps max

## Submitting

1. Fork the repo
2. Create your skill in the correct group directory
3. Validate frontmatter parses as valid YAML
4. Ensure slash command doesn't conflict with existing skills
5. Submit PR with description of what the skill does and example usage
