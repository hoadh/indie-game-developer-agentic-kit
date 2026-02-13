name: concept-to-gdd
description: "Transform game concept into validated Game Design Document"
steps:
  - id: brainstorm
    run: "Analyze the game concept: {{input}}. Ask 3 clarifying questions about target audience, core loop, and scope. Summarize the refined concept."

  - id: market_scan
    run: "Search for 5-7 similar games in the genre. Identify competitors, their strengths, market gaps, and positioning opportunities. Output a brief competitor table."
    tools: [web_search]

  - id: draft_gdd
    run: "Generate a structured GDD using the gdd-writer format. Include: Overview, Core Loop, Mechanics, Progression, Art/Audio Direction, Target Audience, Scope. Use the brainstorm and market data below as context."
    stdin: "$brainstorm.stdout\n$market_scan.stdout"

  - id: balance_pass
    run: "Review the GDD economy and progression sections. Flag unrealistic numbers, suggest balance ranges, identify potential progression walls or infinite loops. Output a balance review with specific recommendations."
    stdin: "$draft_gdd.stdout"

  - id: approval
    approval: true
    run: "Review the GDD draft above. Approve to finalize, or provide revision notes for specific sections."

  - id: finalize
    run: "Incorporate any revision notes from the approval step. Write the final GDD as clean markdown. Store project context (game name, genre, core mechanics, target audience) in memory for future reference."
    stdin: "$draft_gdd.stdout\n$approval.stdout"
