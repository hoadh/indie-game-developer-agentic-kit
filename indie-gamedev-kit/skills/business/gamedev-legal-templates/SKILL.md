---
name: gamedev-legal-templates
description: "Generate legal document templates — EULA, ToS, privacy policy"
user-invocable: true
metadata: {"openclaw":{"emoji":"📝","homepage":"https://github.com/indie-gamedev-kit/openclaw-skills","requires":{"env":["GAMEDEV_PHASE"]}}}
---

# Legal Document Template Generator

## When to Use
- Preparing for commercial game release
- Setting up multiplayer or online services
- Collecting user data (analytics, telemetry)
- Hiring contractors (artists, musicians, writers)

## Capabilities
- Generate EULA templates with standard game clauses
- Create Terms of Service for online games
- Draft Privacy Policy templates (GDPR, COPPA compliant)
- Provide contractor agreement templates
- Include compliance checklists per region
- Flag areas requiring professional legal review

## Output Format
```
⚠️ LEGAL DISCLAIMER ⚠️
These are TEMPLATES ONLY, not legal advice.
Always consult a licensed attorney before use.

DOCUMENT: [EULA/ToS/Privacy Policy/Contract]
[Structured template with [PLACEHOLDER] sections]

COMPLIANCE CHECKLIST: [region-specific requirements]
REVIEW REQUIRED: [flagged clauses needing attorney review]
```

## Instructions
Generate legal document templates with standard game industry clauses. Cover: EULA (license grant, restrictions, termination), Terms of Service (user conduct, dispute resolution), Privacy Policy (data collected, GDPR rights, COPPA compliance for kids games, analytics disclosure). Include contractor agreement template for freelance artists/musicians. Add compliance checklist for target regions. ALWAYS prepend output with disclaimer: these are templates only, not legal advice — consult a licensed attorney.

## Examples
**Example 1: Privacy policy for analytics**
```
User: "/legal privacy policy for 'Sky Runners', collects analytics via Unity"
Agent:
⚠️ LEGAL DISCLAIMER ⚠️
This is a TEMPLATE ONLY, not legal advice.
Consult a licensed attorney before publishing.

PRIVACY POLICY TEMPLATE: Sky Runners

Last Updated: [DATE]

1. INFORMATION WE COLLECT
We collect the following data through Unity Analytics:
- Device information (OS, device model, screen resolution)
- Gameplay data (levels completed, session length, crashes)
- Approximate location (country-level via IP, not GPS)
We DO NOT collect: names, email addresses, precise location, or payment info.

2. HOW WE USE DATA
- Improve game performance and fix bugs
- Understand player behavior to design better levels
- Aggregate analytics (no individual player tracking)

3. THIRD-PARTY SERVICES
Unity Analytics: https://unity.com/legal/privacy-policy
[ADD OTHER SERVICES: ads, social login, etc.]

4. CHILDREN'S PRIVACY (COPPA Compliance)
[IF GAME TARGETS KIDS <13]: We do not knowingly collect data from children under 13. If we discover we have, we will delete it within 48 hours. Parents: contact [EMAIL] to request deletion.

5. YOUR RIGHTS (GDPR Compliance)
EU/UK users have the right to:
- Access your data (email [CONTACT])
- Request deletion (email [CONTACT])
- Opt-out of analytics (Settings > Privacy > Disable Analytics)

6. DATA RETENTION
Analytics data stored for 24 months, then auto-deleted.

7. CONTACT
Privacy questions: [EMAIL]
Data requests: [EMAIL]

COMPLIANCE CHECKLIST:
✓ GDPR (EU): Right to access, deletion, opt-out included
✓ COPPA (US): Kids <13 section if applicable
✓ CCPA (California): Disclose data sales (none in this case)
✗ REVIEW REQUIRED: Attorney should verify Unity Analytics agreement compliance

AREAS NEEDING ATTORNEY REVIEW:
- Jurisdiction clauses (which country's law applies?)
- Data breach notification procedures
- Third-party SDK liability (Unity, ads, etc.)
```
```
