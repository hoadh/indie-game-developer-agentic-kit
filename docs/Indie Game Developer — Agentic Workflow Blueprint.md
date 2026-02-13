# Indie Game Developer — Agentic Workflow Blueprint

## Tổng quan

Tài liệu này phân tích toàn bộ các nhóm kỹ năng (Skill Groups) mà một indie game developer cần, được cấu trúc theo mô hình **Agent → Skill → Daily Task → Tool** nhằm xây dựng hệ thống agentic workflow tự động hóa quy trình phát triển và phát hành game.

---

## Mô hình phân tầng

```
Agent (Nhóm công việc lớn)
  └── Skill (Kỹ năng cụ thể)
        └── Daily Task (Công việc hằng ngày)
              └── Tool (Công cụ thực thi)
                    └── Output (Đầu ra cụ thể)
```

---

## 1. 🎮 GAME DESIGN AGENT

**Vai trò:** Thiết kế core gameplay, hệ thống, cân bằng và trải nghiệm người chơi.

### Skills

#### 1.1 Core Mechanics Design
- **Daily Tasks:**
  - Thiết kế và iterate game loop chính
  - Viết Game Design Document (GDD)
  - Tạo flowchart hệ thống gameplay
  - Prototyping cơ chế mới
- **Tools:** Miro, FigJam, Notion, Google Docs, Machinations (system design)
- **Output:** GDD, flowcharts, prototype specs

#### 1.2 Level Design
- **Daily Tasks:**
  - Thiết kế layout level/map
  - Cân bằng độ khó từng level
  - Tạo pacing chart (nhịp độ chơi)
  - Playtest và ghi nhận feedback
- **Tools:** Tiled, Unity ProBuilder, Unreal Level Editor, LDtk
- **Output:** Level layouts, difficulty curves, pacing documents

#### 1.3 Systems & Economy Design
- **Daily Tasks:**
  - Thiết kế hệ thống progression (leveling, unlocks)
  - Cân bằng economy in-game (currency, rewards)
  - Tạo spreadsheet balancing
  - Mô phỏng economy scenarios
- **Tools:** Google Sheets, Excel, Machinations, custom simulation scripts
- **Output:** Balance spreadsheets, economy models, progression charts

#### 1.4 UX/UI Design
- **Daily Tasks:**
  - Thiết kế wireframe UI
  - Tạo user flow cho menu, HUD, inventory
  - Review UX từ playtest feedback
  - Thiết kế accessibility features
- **Tools:** Figma, Adobe XD, Sketch, Balsamiq
- **Output:** UI mockups, user flow diagrams, style guides

#### 1.5 Narrative Design Integration
- **Daily Tasks:**
  - Kết nối câu chuyện với gameplay mechanics
  - Thiết kế quest/mission structure
  - Tạo branching dialogue systems
- **Tools:** Twine, Ink (Inkle), Yarn Spinner, Articy:Draft
- **Output:** Quest trees, dialogue scripts, narrative flowcharts

---

## 2. 💻 PROGRAMMING & ENGINEERING AGENT

**Vai trò:** Phát triển code, kiến trúc hệ thống, tối ưu hiệu năng.

### Skills

#### 2.1 Core Game Programming
- **Daily Tasks:**
  - Code gameplay mechanics
  - Implement character controllers, physics
  - Build state machines cho game objects
  - Debug và fix gameplay bugs
- **Tools:** Unity (C#), Unreal (C++/Blueprint), Godot (GDScript), Defold (Lua)
- **Output:** Game builds, feature branches, technical documentation

#### 2.2 Engine & Architecture
- **Daily Tasks:**
  - Thiết kế và maintain game architecture
  - Tối ưu rendering pipeline
  - Quản lý asset loading/memory
  - Implement design patterns (ECS, Observer, etc.)
- **Tools:** Game engines, Visual Studio, Rider, profiling tools
- **Output:** Architecture diagrams, optimized systems, tech specs

#### 2.3 AI & Procedural Generation
- **Daily Tasks:**
  - Code NPC behavior trees / FSM
  - Implement pathfinding (A*, NavMesh)
  - Tạo procedural content generation (PCG) algorithms
  - Tune AI difficulty parameters
- **Tools:** Unity ML-Agents, custom AI frameworks, WaveFunctionCollapse
- **Output:** AI systems, PCG algorithms, behavior configurations

#### 2.4 Networking & Multiplayer
- **Daily Tasks:**
  - Implement client-server architecture
  - Handle state synchronization
  - Optimize netcode, lag compensation
  - Build matchmaking systems
- **Tools:** Photon, Mirror (Unity), Steam Networking, Nakama, PlayFab
- **Output:** Multiplayer infrastructure, network architecture docs

#### 2.5 Tools & Pipeline Development
- **Daily Tasks:**
  - Tạo custom editor tools cho designers
  - Build asset pipeline automation
  - Viết scripts CI/CD cho builds
  - Develop debug/cheat tools
- **Tools:** Unity Editor Scripting, Python, GitHub Actions, Jenkins
- **Output:** Custom tools, automated pipelines, build scripts

#### 2.6 Platform Integration & Porting
- **Daily Tasks:**
  - Integrate platform SDKs (Steam, console, mobile)
  - Handle input abstraction cho multi-platform
  - Optimize cho target hardware
  - Submit builds cho platform certification
- **Tools:** Steamworks SDK, Nintendo SDK, PlayStation SDK, Xbox GDK
- **Output:** Platform-certified builds, integration layers

---

## 3. 🎨 ART & VISUAL DESIGN AGENT

**Vai trò:** Tạo toàn bộ visual assets cho game.

### Skills

#### 3.1 Concept Art & Art Direction
- **Daily Tasks:**
  - Phác thảo concept cho characters, environments
  - Xây dựng art bible / style guide
  - Tạo mood boards, color palettes
  - Review art consistency
- **Tools:** Photoshop, Procreate, Clip Studio Paint, PureRef
- **Output:** Concept sheets, art bibles, mood boards

#### 3.2 2D Art & Sprite Work
- **Daily Tasks:**
  - Vẽ sprites cho characters, items, UI elements
  - Tạo tilesets cho environments
  - Animate sprite sheets
  - Export và optimize assets
- **Tools:** Aseprite, Photoshop, Krita, TexturePacker, Spine 2D
- **Output:** Sprite sheets, tilesets, animated assets

#### 3.3 3D Modeling & Texturing
- **Daily Tasks:**
  - Model characters, props, environments
  - UV unwrapping và texturing
  - Rigging và skinning
  - Optimize polygon counts / LODs
- **Tools:** Blender, Maya, ZBrush, Substance Painter, Substance Designer
- **Output:** 3D models, textures, materials, rigged assets

#### 3.4 Animation
- **Daily Tasks:**
  - Animate character movements, attacks, idles
  - Tạo cutscene animations
  - Blend trees và animation state machines
  - Motion capture cleanup (nếu có)
- **Tools:** Blender, Maya, Spine 2D, DragonBones, Unity Animator
- **Output:** Animation clips, blend trees, animation controllers

#### 3.5 VFX & Shader
- **Daily Tasks:**
  - Tạo particle effects (explosions, magic, weather)
  - Viết custom shaders
  - Post-processing effects
  - Optimize VFX performance
- **Tools:** Unity VFX Graph/Shader Graph, Unreal Niagara, Effekseer, Shadertoy
- **Output:** VFX prefabs, shader code, post-processing profiles

#### 3.6 Environment & Lighting
- **Daily Tasks:**
  - Xây dựng game environments từ assets
  - Setup lighting và bake lightmaps
  - Tạo atmosphere, fog, skybox
  - Scene composition và polish
- **Tools:** Game engine scene editors, SpeedTree, Gaia (Unity terrain)
- **Output:** Completed scenes, lighting setups, environment prefabs

---

## 4. 🔊 AUDIO & SOUND AGENT

**Vai trò:** Thiết kế và implement toàn bộ âm thanh trong game.

### Skills

#### 4.1 Sound Effects Design (SFX)
- **Daily Tasks:**
  - Tạo/thu âm sound effects
  - Edit và process audio files
  - Layering và mixing SFX
  - Implement adaptive SFX systems
- **Tools:** Audacity, Adobe Audition, FMOD, Wwise, FL Studio
- **Output:** SFX libraries, audio files, sound banks

#### 4.2 Music Composition & Production
- **Daily Tasks:**
  - Sáng tác nhạc nền (BGM) cho levels/scenes
  - Tạo adaptive music systems
  - Mixing và mastering tracks
  - Loop và transition design
- **Tools:** FL Studio, Ableton, Logic Pro, Reaper, MuseScore
- **Output:** Music tracks, adaptive music layers, stems

#### 4.3 Voice & Dialogue
- **Daily Tasks:**
  - Directing voice recording sessions
  - Edit và process voice files
  - Implement dialogue audio systems
  - Lip-sync integration (nếu có)
- **Tools:** Audacity, Adobe Audition, voice AI tools (ElevenLabs)
- **Output:** Voice clips, dialogue banks, lip-sync data

#### 4.4 Audio Integration & Middleware
- **Daily Tasks:**
  - Setup audio middleware trong game engine
  - Implement spatial audio / 3D sound
  - Tối ưu audio memory và streaming
  - Trigger sounds dựa trên game events
- **Tools:** FMOD Studio, Wwise, Unity Audio, Unreal MetaSounds
- **Output:** Audio event systems, sound configurations, spatial audio setups

---

## 5. ✍️ NARRATIVE & WRITING AGENT

**Vai trò:** Xây dựng câu chuyện, thế giới và nội dung text trong game.

### Skills

#### 5.1 Story Writing
- **Daily Tasks:**
  - Viết main storyline và side stories
  - Phát triển character arcs
  - Tạo plot outlines và beat sheets
  - Review narrative consistency
- **Tools:** Scrivener, Google Docs, Notion, World Anvil
- **Output:** Story documents, character sheets, plot outlines

#### 5.2 Dialogue Writing
- **Daily Tasks:**
  - Viết in-game dialogues
  - Tạo branching conversation trees
  - Viết NPC barks và ambient dialogue
  - Ensure voice consistency cho characters
- **Tools:** Twine, Ink, Yarn Spinner, ChatMapper, Articy:Draft
- **Output:** Dialogue scripts, conversation trees, voice scripts

#### 5.3 Worldbuilding & Lore
- **Daily Tasks:**
  - Xây dựng lore, history, factions
  - Viết in-game texts (books, notes, logs)
  - Tạo glossary, codex entries
  - Maintain world consistency bible
- **Tools:** World Anvil, Notion, Obsidian, Wiki.js
- **Output:** Lore documents, codex entries, world bible

#### 5.4 Localization Writing
- **Daily Tasks:**
  - Chuẩn bị text cho localization
  - Tạo string tables với context notes
  - Review translated content
  - Handle cultural adaptation
- **Tools:** Crowdin, POEditor, Lokalise, Google Sheets
- **Output:** Localization-ready strings, context guides, translated builds

---

## 6. 🧪 QA & TESTING AGENT

**Vai trò:** Đảm bảo chất lượng, tìm và quản lý bugs.

### Skills

#### 6.1 Functional Testing
- **Daily Tasks:**
  - Playtest features mới
  - Viết và thực hiện test cases
  - Tìm và report bugs
  - Verify bug fixes
- **Tools:** Jira, Trello, GitHub Issues, TestRail, Mantis
- **Output:** Bug reports, test results, regression test suites

#### 6.2 Performance Testing
- **Daily Tasks:**
  - Profile frame rate, memory, CPU/GPU usage
  - Identify performance bottlenecks
  - Test trên multiple devices/specs
  - Benchmark before/after optimization
- **Tools:** Unity Profiler, Unreal Insights, RenderDoc, PIX, Intel GPA
- **Output:** Performance reports, benchmark data, optimization recommendations

#### 6.3 Automated Testing
- **Daily Tasks:**
  - Viết unit tests cho game systems
  - Setup integration tests
  - Build automated playthrough bots
  - Maintain test infrastructure
- **Tools:** Unity Test Framework, NUnit, Google Test, custom bots
- **Output:** Test suites, automation scripts, CI test results

#### 6.4 Compatibility & Platform Testing
- **Daily Tasks:**
  - Test trên different OS, devices, resolutions
  - Verify controller/input compatibility
  - Check platform-specific requirements
  - Test accessibility features
- **Tools:** BrowserStack (web), real devices, platform-specific tools
- **Output:** Compatibility matrices, platform certification reports

#### 6.5 Playtesting & User Research
- **Daily Tasks:**
  - Organize và facilitate playtest sessions
  - Collect và analyze player feedback
  - Track player behavior metrics
  - Generate insights reports
- **Tools:** PlaytestCloud, UserTesting, Google Forms, Hotjar, custom analytics
- **Output:** Playtest reports, heatmaps, feedback summaries

---

## 7. 📢 MARKETING & COMMUNITY AGENT

**Vai trò:** Xây dựng audience, marketing game, quản lý community.

### Skills

#### 7.1 Brand & Visual Marketing
- **Daily Tasks:**
  - Tạo key art, banners, thumbnails
  - Thiết kế store page assets
  - Tạo promotional materials
  - Maintain visual brand consistency
- **Tools:** Photoshop, Canva, Figma, DaVinci Resolve
- **Output:** Marketing assets, store page graphics, brand guidelines

#### 7.2 Trailer & Video Production
- **Daily Tasks:**
  - Quay/capture gameplay footage
  - Edit trailers (reveal, gameplay, launch)
  - Tạo devlog videos
  - Tạo GIFs và short clips cho social media
- **Tools:** OBS, DaVinci Resolve, Premiere Pro, ScreenToGif, Gifski
- **Output:** Trailers, devlog videos, social media clips

#### 7.3 Social Media & Content Marketing
- **Daily Tasks:**
  - Đăng updates trên Twitter/X, TikTok, Instagram
  - Viết devlog posts
  - Engage với community comments
  - Schedule và plan content calendar
- **Tools:** Buffer, Hootsuite, Later, Notion (content calendar), Canva
- **Output:** Social posts, devlogs, content calendars

#### 7.4 Community Management
- **Daily Tasks:**
  - Moderate Discord server
  - Respond to player feedback
  - Organize community events
  - Collect và prioritize feature requests
  - Manage wishlist campaigns
- **Tools:** Discord (+ bots), Reddit, Steam Community, Gleam
- **Output:** Community reports, event summaries, feedback databases

#### 7.5 Press & Influencer Relations
- **Daily Tasks:**
  - Viết và gửi press releases
  - Tạo press kits
  - Outreach tới journalists, YouTubers, streamers
  - Track media coverage
- **Tools:** Mailchimp, presskit(), Google Sheets (tracking), Notion CRM
- **Output:** Press releases, press kits, media coverage reports

#### 7.6 Store Page & ASO/SEO Optimization
- **Daily Tasks:**
  - Optimize store page copy (Steam, App Store, Google Play)
  - A/B test screenshots, descriptions
  - Keyword research cho discoverability
  - Monitor conversion metrics
- **Tools:** SteamDB, AppFollow, Sensor Tower, Google Search Console
- **Output:** Optimized store pages, keyword lists, conversion reports

#### 7.7 Paid Advertising & User Acquisition
- **Daily Tasks:**
  - Setup và manage ad campaigns
  - Tạo ad creatives
  - Monitor ROAS, CPI, CPA metrics
  - A/B test ad variations
- **Tools:** Facebook Ads, Google Ads, Unity Ads, TikTok Ads, AppLovin
- **Output:** Ad campaigns, creative assets, performance reports

---

## 8. 💼 BUSINESS & PUBLISHING AGENT

**Vai trò:** Quản lý kinh doanh, pháp lý, tài chính, và phát hành.

### Skills

#### 8.1 Business Strategy & Planning
- **Daily Tasks:**
  - Phân tích thị trường và competitive landscape
  - Lập business plan và financial projections
  - Đánh giá viability của game concepts
  - Nghiên cứu market trends
- **Tools:** Google Sheets, Notion, SteamDB, App Annie, Statista
- **Output:** Business plans, market analysis, financial models

#### 8.2 Monetization Strategy
- **Daily Tasks:**
  - Thiết kế monetization model (premium, F2P, DLC)
  - Setup IAP, subscriptions, season passes
  - Analyze revenue metrics
  - Optimize pricing strategy
- **Tools:** RevenueCat, Stripe, Steam pricing tools, AppFigures
- **Output:** Monetization documents, pricing strategies, revenue reports

#### 8.3 Legal & Compliance
- **Daily Tasks:**
  - Quản lý IP protection (trademarks, copyrights)
  - Review contracts (publishers, freelancers)
  - Ensure privacy compliance (GDPR, COPPA)
  - Handle EULA, Terms of Service
- **Tools:** LegalZoom, DocuSign, Termly, custom legal templates
- **Output:** Legal documents, contracts, privacy policies

#### 8.4 Financial Management
- **Daily Tasks:**
  - Track revenue và expenses
  - Manage invoices, payments
  - Tax planning và reporting
  - Budget allocation
- **Tools:** QuickBooks, Wave, Xero, Google Sheets
- **Output:** Financial reports, budgets, tax documents

#### 8.5 Publishing & Distribution
- **Daily Tasks:**
  - Manage store submissions (Steam, consoles, mobile)
  - Coordinate launch timeline
  - Handle platform relationships
  - Manage regional pricing
- **Tools:** Steamworks, App Store Connect, Google Play Console, itch.io
- **Output:** Published builds, store listings, launch plans

#### 8.6 Funding & Partnerships
- **Daily Tasks:**
  - Viết grant applications
  - Pitch tới publishers / investors
  - Manage crowdfunding campaigns
  - Negotiate partnerships
- **Tools:** Kickstarter, Indiegogo, Fig, pitch deck tools
- **Output:** Pitch decks, grant applications, partnership agreements

---

## 9. 📋 PROJECT MANAGEMENT AGENT

**Vai trò:** Quản lý tiến độ, resources, và team workflow.

### Skills

#### 9.1 Sprint & Task Management
- **Daily Tasks:**
  - Plan sprints và set milestones
  - Break down features thành tasks
  - Track progress và blockers
  - Daily standup reviews
- **Tools:** Jira, Trello, Linear, Notion, ClickUp, Asana
- **Output:** Sprint boards, burndown charts, task lists

#### 9.2 Version Control & Collaboration
- **Daily Tasks:**
  - Manage Git branches và merges
  - Code review workflow
  - Handle merge conflicts
  - Maintain branching strategy
- **Tools:** GitHub, GitLab, Bitbucket, Perforce (large files), Git LFS
- **Output:** Clean repositories, PR histories, version tags

#### 9.3 Documentation & Knowledge Management
- **Daily Tasks:**
  - Maintain technical documentation
  - Update wikis và runbooks
  - Document decisions và rationale
  - Onboarding materials cho new members
- **Tools:** Notion, Confluence, GitBook, Obsidian, Wiki.js
- **Output:** Technical docs, wikis, onboarding guides

#### 9.4 Build & Release Management (CI/CD)
- **Daily Tasks:**
  - Setup automated build pipelines
  - Manage version numbers và changelogs
  - Coordinate release schedules
  - Handle hotfix workflows
- **Tools:** GitHub Actions, Jenkins, Unity Cloud Build, Fastlane
- **Output:** Build pipelines, release notes, deployment configs

#### 9.5 Resource & Budget Planning
- **Daily Tasks:**
  - Estimate task durations
  - Allocate resources (time, people, money)
  - Track actual vs. estimated progress
  - Manage outsourcing contracts
- **Tools:** Google Sheets, Float, Harvest, Toggl
- **Output:** Resource plans, time tracking reports, budget trackers

---

## 10. 📊 ANALYTICS & LIVE OPS AGENT

**Vai trò:** Phân tích data người chơi, vận hành game sau launch.

### Skills

#### 10.1 Analytics & Telemetry
- **Daily Tasks:**
  - Setup và maintain analytics events
  - Analyze player behavior data
  - Create dashboards và reports
  - Identify trends và anomalies
- **Tools:** Unity Analytics, GameAnalytics, Mixpanel, Amplitude, custom dashboards
- **Output:** Analytics dashboards, behavior reports, KPI tracking

#### 10.2 Live Operations
- **Daily Tasks:**
  - Manage live events, seasonal content
  - Deploy server-side updates
  - Monitor server health
  - Handle player support tickets
- **Tools:** PlayFab, Firebase, custom admin panels, Zendesk
- **Output:** Live event schedules, server configs, support resolution logs

#### 10.3 A/B Testing & Experimentation
- **Daily Tasks:**
  - Design và run A/B tests
  - Analyze experiment results
  - Implement feature flags
  - Optimize based on data
- **Tools:** Firebase Remote Config, LaunchDarkly, Optimizely, custom systems
- **Output:** Experiment results, optimization recommendations

#### 10.4 Player Retention & Engagement
- **Daily Tasks:**
  - Monitor retention metrics (D1, D7, D30)
  - Analyze churn patterns
  - Design re-engagement campaigns
  - Optimize onboarding flow
- **Tools:** GameAnalytics, Mixpanel, OneSignal (push), Braze
- **Output:** Retention reports, engagement strategies, push notification campaigns

#### 10.5 Crash & Error Monitoring
- **Daily Tasks:**
  - Monitor crash reports
  - Triage và prioritize fixes
  - Track error rates per version
  - Coordinate hotfix releases
- **Tools:** Sentry, Crashlytics, Backtrace, BugSplat
- **Output:** Crash reports, stability dashboards, hotfix plans

---

## 11. 🏗️ INFRASTRUCTURE & DEVOPS AGENT

**Vai trò:** Quản lý server, cloud, backend infrastructure.

### Skills

#### 11.1 Backend & Server Management
- **Daily Tasks:**
  - Manage game servers (dedicated/cloud)
  - Setup databases cho player data
  - Implement APIs cho client-server communication
  - Monitor server performance
- **Tools:** AWS, GCP, Azure, DigitalOcean, Kubernetes, Docker
- **Output:** Server infrastructure, API endpoints, database schemas

#### 11.2 Cloud Services & BaaS
- **Daily Tasks:**
  - Manage cloud saves, leaderboards
  - Setup authentication systems
  - Configure push notifications
  - Manage CDN cho asset delivery
- **Tools:** Firebase, PlayFab, AWS GameLift, Nakama, Supabase
- **Output:** Cloud service configurations, API integrations

#### 11.3 Security & Anti-Cheat
- **Daily Tasks:**
  - Implement anti-cheat measures
  - Secure client-server communication
  - Handle data encryption
  - Monitor for exploits
- **Tools:** Easy Anti-Cheat, BattlEye, custom validation, SSL/TLS
- **Output:** Security protocols, anti-cheat systems, encryption configs

---

## 12. 🌐 LOCALIZATION & ACCESSIBILITY AGENT

**Vai trò:** Đưa game tới global audience với đa ngôn ngữ và accessibility.

### Skills

#### 12.1 Localization Management
- **Daily Tasks:**
  - Export strings cho translation
  - Coordinate với translators
  - Handle text overflow / layout issues
  - Cultural adaptation review
- **Tools:** Crowdin, POEditor, Lokalise, I2 Localization (Unity)
- **Output:** Localized builds, translation memory databases

#### 12.2 Accessibility Implementation
- **Daily Tasks:**
  - Implement colorblind modes
  - Add subtitle/caption systems
  - Input remapping
  - Screen reader support
  - Difficulty assist options
- **Tools:** Game engine accessibility plugins, WCAG guidelines
- **Output:** Accessibility features, compliance reports

---

## Tổng hợp: Agent Skill Matrix

| # | Agent | Số Skills | Độ ưu tiên (Solo Indie) | Automation Potential |
|---|-------|-----------|------------------------|---------------------|
| 1 | Game Design | 5 | ⭐⭐⭐⭐⭐ | Trung bình |
| 2 | Programming | 6 | ⭐⭐⭐⭐⭐ | Cao (AI coding) |
| 3 | Art & Visual | 6 | ⭐⭐⭐⭐⭐ | Cao (AI art) |
| 4 | Audio & Sound | 4 | ⭐⭐⭐⭐ | Trung bình-Cao |
| 5 | Narrative | 4 | ⭐⭐⭐⭐ | Cao (AI writing) |
| 6 | QA & Testing | 5 | ⭐⭐⭐⭐⭐ | Rất cao |
| 7 | Marketing | 7 | ⭐⭐⭐⭐⭐ | Cao |
| 8 | Business | 6 | ⭐⭐⭐⭐ | Trung bình |
| 9 | Project Mgmt | 5 | ⭐⭐⭐⭐⭐ | Cao |
| 10 | Analytics & LiveOps | 5 | ⭐⭐⭐⭐ | Rất cao |
| 11 | Infrastructure | 3 | ⭐⭐⭐ | Cao |
| 12 | Localization | 2 | ⭐⭐⭐ | Cao |

**Tổng: 12 Agents, 58 Skills**

---

## Đề xuất Agentic Workflow Architecture

### Phase-based Activation

```
PRE-PRODUCTION (3-6 tháng)
├── Game Design Agent (Lead)
├── Narrative Agent
├── Art Agent (Concept only)
├── Business Agent (Market research)
└── Project Mgmt Agent

PRODUCTION (6-18 tháng)
├── Programming Agent (Lead)
├── Art Agent (Full pipeline)
├── Audio Agent
├── QA Agent
├── Project Mgmt Agent
└── Infrastructure Agent

PRE-LAUNCH (2-3 tháng)
├── Marketing Agent (Lead)
├── QA Agent (Intensive)
├── Localization Agent
├── Business Agent (Store setup)
└── Community building

POST-LAUNCH (Ongoing)
├── Analytics Agent (Lead)
├── Marketing Agent
├── QA Agent (Maintenance)
├── Live Ops
└── Community management
```

### Cross-Agent Triggers (Ví dụ)

| Trigger Event | Source Agent | Target Agent(s) | Auto-Action |
|---------------|-------------|------------------|-------------|
| New build ready | Programming | QA, Marketing | Auto-test, capture screenshots |
| Bug found | QA | Programming | Create issue, assign priority |
| Feature complete | Programming | Game Design | Request design review |
| Art asset done | Art | Programming | Import, integrate, notify |
| Milestone hit | Project Mgmt | Marketing | Draft devlog, social post |
| Launch date set | Business | All Agents | Countdown tasks triggered |
| Crash spike | Analytics | Programming, QA | Alert, auto-triage |
| Review published | Analytics | Marketing | Track sentiment, draft response |
| Revenue anomaly | Analytics | Business | Alert, investigate |
| Translation ready | Localization | QA | Trigger localization testing |

---

## Ghi chú cho Implementation

### Ưu tiên tự động hóa

**Dễ tự động (Bắt đầu từ đây):**
- Content scheduling (Marketing)
- Build pipelines (CI/CD)
- Bug triage (QA)
- Analytics dashboards
- Social media posting
- Performance monitoring

**Trung bình (Phase 2):**
- Asset generation (AI art/audio)
- Code generation (AI coding)
- Dialogue writing
- Localization workflow
- A/B testing

**Khó tự động (Cần human-in-the-loop):**
- Core game design decisions
- Art direction
- Music composition
- Business negotiations
- Community crisis management

### Tech Stack gợi ý cho Agentic System

- **Orchestration:** n8n, Temporal, hoặc custom workflow engine
- **AI Backbone:** Claude API, GPT-4, Gemini (cho different tasks)
- **Task Management:** Linear API hoặc Notion API
- **Communication:** Discord webhooks, Slack API
- **Storage:** Supabase, Firebase
- **Monitoring:** Grafana, custom dashboards