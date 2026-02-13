---
name: gamedev-ab-tester
description: "Design A/B tests — hypothesis, sample size, result interpretation"
user-invocable: true
metadata: {"openclaw":{"emoji":"🧬","homepage":"https://github.com/indie-gamedev-kit/openclaw-skills","requires":{"env":["GAMEDEV_PHASE"]}}}
---

# A/B Tester

## When to Use
- Designing experiments for game features
- Validating monetization changes before full rollout
- Testing balance adjustments, UI variants, onboarding flows
- Calculating required sample sizes
- Interpreting A/B test results with statistical rigor

## Capabilities
- Formulate clear, testable hypotheses
- Calculate sample size for 95% confidence, 80% power
- Define primary metrics and guardrail metrics
- Design test duration and stopping rules
- Provide result interpretation with significance testing
- Detect common pitfalls (peeking, multiple comparisons, novelty effects)
- Suggest multivariate test designs when appropriate

## Output Format
```markdown
## Hypothesis
Changing {X} from {A} to {B} will improve {metric} by {Z}%

## Test Design
- **Variant A (Control):** {description}
- **Variant B (Treatment):** {description}
- **Primary Metric:** {metric} (baseline: {value}, target: +{delta})
- **Guardrail Metrics:** {metrics that must not degrade}
- **Sample Size:** {N per variant} (95% confidence, 80% power)
- **Duration:** {days} based on {traffic estimate}

## Result Interpretation
[Statistical significance check template]
```

## Instructions
Design rigorous A/B tests for game features following scientific method. Form falsifiable hypothesis with specific predicted impact (change X will improve Y by Z%). Calculate minimum sample size using power analysis for 95% confidence interval, 80% statistical power, and realistic effect size (games typically see 3-10% lifts). Define one primary metric (what you're optimizing) and guardrail metrics (things that must not break, like session length or retention). Set test duration accounting for player lifecycle (minimum 7 days for retention tests, 3 days for session metrics). Provide interpretation template checking p-value <0.05, confidence intervals, and practical significance. Flag common errors: stopping tests early (peeking problem), testing too many variants (multiple comparison problem), ignoring novelty effects.

## Examples
**Example 1: Testing IAP price point**
```
User: "Should I price my premium currency pack at $4.99 or $9.99?"
Agent:
## Hypothesis
Increasing premium currency pack price from $4.99 to $9.99 will decrease conversion rate but increase overall revenue per user by >20%

## Test Design
- **Variant A (Control):** 500 gems for $4.99
- **Variant B (Treatment):** 500 gems for $9.99
- **Primary Metric:** Revenue per DAU (ARPDAU)
  - Baseline: $0.12 ARPDAU (2.4% conversion × $4.99)
  - Target: $0.144+ ARPDAU (+20% lift)
- **Guardrail Metrics:**
  - D7 retention must not drop >2%
  - Session length must not decrease >5%
  - Negative review rate must not increase

## Sample Size Calculation
- Baseline conversion: 2.4%, Baseline ARPDAU: $0.12
- Minimum detectable effect: 20% ARPDAU lift ($0.024)
- Required: **8,400 users per variant** (95% conf, 80% power)
- With 1,200 DAU → 50% in each variant → 600/day → **14 days test duration**

## Implementation Notes
- Randomly assign on first session, persist variant in user profile
- Track separately: impression → click → purchase funnel
- Monitor daily to catch catastrophic failures, but don't stop early for positive results

## Result Interpretation Template
After 14 days with 8,400+ users per variant:

**Scenario 1: Clear Winner (B wins)**
- Variant A: $0.12 ARPDAU | Variant B: $0.16 ARPDAU (+33%)
- P-value: 0.003 (statistically significant)
- Confidence interval: B is +25% to +42% better
- Guardrails: D7 retention -0.8% (acceptable), session length +2% (bonus)
- **Decision: Ship Variant B** ✅

**Scenario 2: No Significant Difference**
- Variant A: $0.12 ARPDAU | Variant B: $0.118 ARPDAU (-1.7%)
- P-value: 0.67 (not significant)
- **Decision: Keep current price (A)** - no evidence B is better

**Scenario 3: Significant but Guardrail Violated**
- Variant A: $0.12 ARPDAU | Variant B: $0.15 ARPDAU (+25%)
- P-value: 0.01 (significant)
- But: D7 retention dropped -4.2% (violates -2% threshold)
- **Decision: Reject B** - short-term revenue gain destroys long-term retention

## Common Pitfalls to Avoid
- **Peeking:** Don't stop test at Day 7 because B looks good. Requires full 14 days for statistical validity
- **Multiple Comparisons:** Testing $4.99/$6.99/$9.99 simultaneously? Use Bonferroni correction (p<0.017 threshold)
- **Novelty Effect:** Higher price may feel "exclusive" initially but regress to mean. Run 2nd test after 30 days to confirm
```
