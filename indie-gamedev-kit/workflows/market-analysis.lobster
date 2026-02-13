name: market-analysis
description: "Deep competitor research, pricing analysis, audience profiling, and market report"
steps:
  - id: genre_scan
    run: "Scan the target genre landscape. Identify top 20 games in the genre on Steam, itch.io, and mobile stores. Collect: title, release date, price, review score, estimated revenue (SteamSpy/VGInsights ranges), key features. Identify genre trends: rising mechanics, saturated niches, underserved audiences."
    tools: [web_search, web_fetch]

  - id: competitor_deepdive
    run: "Deep-dive on top 5 closest competitors identified in genre scan. For each: store page analysis (description quality, screenshot strategy, tag usage), review sentiment analysis (common praise/complaints), update frequency, community size, monetization model. Identify competitive gaps our game can exploit."
    stdin: "$genre_scan.stdout"
    tools: [web_search, web_fetch]

  - id: pricing_analysis
    run: "Analyze pricing strategy. Compare competitor price points by feature set. Factor in: genre norms, content length, production quality, platform (PC vs mobile vs console premium). Model revenue scenarios at 3 price points (low/mid/high). Include regional pricing recommendations and launch discount strategy."
    stdin: "$competitor_deepdive.stdout"

  - id: audience_profile
    run: "Build target audience profile. Demographics: age range, platform preference, spending habits. Psychographics: motivations (achievement, social, exploration), content consumption (YouTube, Twitch, Reddit). Identify key influencers and communities in the genre. Map audience overlap with competitor games."
    stdin: "$pricing_analysis.stdout"

  - id: report
    run: "Compile comprehensive market analysis report. Sections: Executive Summary (3 bullets), Genre Landscape (trends, gaps), Competitive Analysis (top 5 table), Pricing Strategy (recommendation with rationale), Target Audience (profile, channels, influencers), Go-to-Market Recommendations (5 actionable steps), Risks (market risks and mitigations). Format as shareable document."
    stdin: "$audience_profile.stdout"
