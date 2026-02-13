name: bug-triage
description: "Classify, analyze, and prioritize reported bugs"
steps:
  - id: input
    run: "Parse the bug report or crash log: {{input}}. Extract: description, reproduction steps, platform, frequency, and any error messages or stack traces. Strip any PII found in logs."

  - id: classify
    run: "Classify the bug. Assign: Severity (Blocker/Critical/Major/Minor/Trivial), Category (Gameplay/Rendering/Audio/UI/Networking/Save-Load/Physics/Performance), Affected Systems, Platform specificity."
    stdin: "$input.stdout"

  - id: analyze
    run: "Hypothesize root cause based on the classification and symptoms. Check for known patterns: null reference on destroyed objects, race conditions in async loading, physics timestep issues, memory leaks in pooling, shader compatibility across GPUs. Reference similar past bugs from memory if available."
    stdin: "$input.stdout\n$classify.stdout"

  - id: prioritize
    run: "Score using Impact vs Effort matrix. Impact: player-facing severity * frequency * affected platforms. Effort: estimated fix complexity (1-5 scale). Output priority ranking and recommended sprint placement."
    stdin: "$classify.stdout\n$analyze.stdout"

  - id: action
    run: "Generate actionable triage report: Summary, Severity, Category, Root Cause Hypothesis, Recommended Fix Approach, Effort Estimate (hours), Priority Score, Sprint Recommendation. Format as structured markdown."
    stdin: "$input.stdout\n$classify.stdout\n$analyze.stdout\n$prioritize.stdout"
