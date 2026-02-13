name: release-pipeline
description: "Version bump, changelog, build verification, test gate, approval, deploy, and announce"
steps:
  - id: version_bump
    run: "Determine next version number using semantic versioning. Analyze changes since last release: breaking changes = major bump, new features = minor bump, bug fixes = patch bump. If user specifies version, use that. Output: current version, next version, bump type, change summary."

  - id: changelog
    run: "Generate changelog from changes since last release. Group by: Added (new features), Changed (modifications), Fixed (bug fixes), Removed (deprecated items). Include ticket/issue references if available. Format as CHANGELOG.md entry with version header and date."
    stdin: "$version_bump.stdout"

  - id: build_verify
    run: "Verify build readiness. Checklist: all target platforms build successfully, no compiler warnings in release config, asset bundles valid, file sizes within platform limits, debug symbols generated for crash reporting. Report PASS/FAIL per item."
    stdin: "$changelog.stdout"
    tools: [exec]

  - id: test_gate
    run: "Verify test readiness for release. Check: all unit tests passing, integration tests passing, smoke test on each platform, performance benchmarks within targets, no P0/P1 bugs open. Output: test results summary with PASS/FAIL gate decision."
    stdin: "$build_verify.stdout"

  - id: approval
    approval: true
    run: "Review release package. Version: from version_bump. Changelog: from changelog. Build status: from build_verify. Test status: from test_gate. Approve to proceed with deployment, or flag blocking issues."

  - id: deploy
    run: "Generate deployment execution plan. Per platform: upload build artifacts, set release branch/tag, update store metadata (version number, what's new text), schedule release timing. Include rollback procedure if critical issues found post-deploy."
    stdin: "$approval.stdout"

  - id: announce
    run: "Draft release announcements for all channels. Steam: update announcement with changelog highlights. Social media: celebratory post with key features. Discord: @everyone ping with download link and patch notes. Press: email template for press contacts. Community: devlog-style post about what's new. Include cross-links between platforms."
    stdin: "$deploy.stdout"
    tools: [message]
