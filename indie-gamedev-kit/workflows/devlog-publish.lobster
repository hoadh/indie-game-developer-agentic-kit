name: devlog-publish
description: "Draft, review, format, and distribute development updates across platforms"
steps:
  - id: collect_changes
    run: "Gather recent development progress. Query memory for completed tasks, features, bug fixes, and milestones since last devlog. If no memory available, ask user to list this period's highlights. Summarize into bullet points with specific numbers (bugs fixed, features added, performance improvements)."

  - id: draft_post
    run: "Draft devlog post using devlog-writer format. Include: hook intro, what changed (bulleted highlights), optional technical deep-dive on one feature, [SCREENSHOT] and [GIF] media placeholders, behind-the-scenes section, what's next (2-3 goals), call-to-action (wishlist/feedback/playtest). Target 500-800 words."
    stdin: "$collect_changes.stdout"

  - id: review_gate
    approval: true
    run: "Review the devlog draft. Approve to proceed with formatting and distribution, or provide revision notes."

  - id: format
    run: "Convert approved devlog into platform-specific formats. Steam: full HTML/BBCode formatting with headers. Reddit: markdown, 500-700 words, authentic tone. Twitter/X: 6-8 tweet thread with numbered tweets. Discord: embed-friendly markdown with image URLs. itch.io: markdown with community tone. Output each format separately."
    stdin: "$draft_post.stdout\n$review_gate.stdout"

  - id: distribute
    run: "Provide distribution checklist with copy-paste ready content per platform. Include: optimal posting times (Tuesday-Thursday for Steam, varies for social), cross-linking between platforms, community engagement prompts, hashtag recommendations (#indiedev #gamedev #screenshotsaturday). Note: use message tool for automated posting if configured."
    stdin: "$format.stdout"
    tools: [message]
