name: launch-checklist
description: "Pre-launch validation across store, marketing, QA, and legal readiness"
steps:
  - id: store_readiness
    run: "Audit store page readiness for {{platform}}. Check: short description (hook quality, char limit), long description (formatting, feature list, CTA), screenshots (count, captions, key feature coverage), tags (20 for Steam, genre balance), capsule art specs, system requirements, release date set. Output checklist with PASS/FAIL per item."

  - id: qa_signoff
    run: "Generate QA sign-off checklist. Verify: critical bug count is zero, known issues documented, platform certification requirements met, performance targets hit (FPS, load times, memory), save/load tested across scenarios, accessibility features verified. Output checklist with status per item."
    stdin: "$store_readiness.stdout"

  - id: legal_check
    run: "Verify legal compliance. Check: EULA present, privacy policy covers analytics/data collection, age rating submitted (ESRB/PEGI/IARC), GDPR consent flow if EU release, COPPA compliance if applicable, open source license attributions complete, third-party asset licenses documented. Output compliance checklist."
    stdin: "$qa_signoff.stdout"

  - id: marketing_prep
    run: "Verify marketing materials ready. Check: press kit complete, trailer uploaded, social media posts scheduled, press/influencer outreach list prepared, launch day announcement drafted, community channels notified of date, wishlist reminder posted. Output readiness checklist."
    stdin: "$legal_check.stdout"

  - id: approval
    approval: true
    run: "Review all checklists above. All items should be PASS. Approve to proceed with launch execution, or flag items that need resolution first."

  - id: execute
    run: "Generate launch day execution plan. Timeline: T-24h final build upload, T-12h press embargo lift, T-6h social media queue check, T-1h store page final review, T-0 flip live + post announcements, T+1h monitor reviews/crashes/community, T+24h post-launch devlog draft. Include rollback plan if critical issues discovered."
    stdin: "$approval.stdout"
