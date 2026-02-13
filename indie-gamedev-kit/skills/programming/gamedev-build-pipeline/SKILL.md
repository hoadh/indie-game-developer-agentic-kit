---
name: gamedev-build-pipeline
description: "Set up CI/CD for game builds — GitHub Actions, multi-platform"
user-invocable: true
metadata: {"openclaw":{"emoji":"⚙️","homepage":"https://github.com/indie-gamedev-kit/openclaw-skills","requires":{"env":["GAMEDEV_PHASE"]}}}
---

# Build Pipeline Setup

## When to Use

Use when establishing automated build systems for game projects or migrating from manual build processes. Invoke during project setup phase for greenfield projects, or mid-production when build complexity demands automation. Essential before team expansion or multi-platform releases.

## Capabilities

- Generate GitHub Actions workflow configurations for game builds
- Support multi-platform builds (Windows/macOS/Linux/WebGL/mobile)
- Include automated test runners and code quality checks
- Configure build artifact upload with version tagging
- Provide platform-specific build notes (code signing, store APIs)
- Design caching strategies for large game assets

## Output Format

CI/CD configuration package containing:
- **GitHub Actions YAML**: Complete workflow file(s)
- **Build Scripts**: Platform-specific build command templates
- **Artifact Naming**: Versioning and naming conventions
- **Platform Notes**: OS-specific requirements and gotchas
- **Caching Strategy**: Asset/dependency cache configuration
- **Deployment Hooks**: Steam/Itch.io/App Store upload integrations

## Instructions

Generate CI/CD pipeline configurations for game projects. Default to GitHub Actions. Support multi-platform builds (Windows/macOS/Linux/WebGL). Include automated test runners, build artifact upload, version tagging, and changelog generation steps. Provide platform-specific notes (code signing, store upload APIs). Engine-agnostic pipeline structure adaptable to any build system. Include caching strategies for large game assets. Reference project structure from memory_search for context-aware configs.

## Examples

**Example 1: Unity multi-platform pipeline**
```
User: "/buildpipe Set up GitHub Actions for Unity project building Windows/Mac/WebGL"

Agent:
# CI/CD Pipeline: Unity Multi-Platform

## GitHub Actions Workflow
**File**: `.github/workflows/build.yml`

```yaml
name: Build Game

on:
  push:
    branches: [main, develop]
  pull_request:
    branches: [main]

jobs:
  build:
    name: Build for ${{ matrix.targetPlatform }}
    runs-on: ubuntu-latest
    strategy:
      fail-fast: false
      matrix:
        targetPlatform:
          - StandaloneWindows64
          - StandaloneOSX
          - WebGL
    steps:
      - uses: actions/checkout@v3
        with:
          lfs: true

      - uses: actions/cache@v3
        with:
          path: Library
          key: Library-${{ matrix.targetPlatform }}-${{ hashFiles('Assets/**') }}

      - uses: game-ci/unity-builder@v3
        env:
          UNITY_LICENSE: ${{ secrets.UNITY_LICENSE }}
          UNITY_EMAIL: ${{ secrets.UNITY_EMAIL }}
          UNITY_PASSWORD: ${{ secrets.UNITY_PASSWORD }}
        with:
          targetPlatform: ${{ matrix.targetPlatform }}
          buildName: MyGame
          versioning: Semantic

      - uses: actions/upload-artifact@v3
        with:
          name: MyGame-${{ matrix.targetPlatform }}-${{ github.sha }}
          path: build/${{ matrix.targetPlatform }}
```

## Artifact Naming Convention
`{GameName}-{Platform}-{Version}-{CommitSHA}`
Example: `MyGame-Windows-v1.2.3-a1b2c3d`

## Platform Notes
- **Windows**: Code signing requires EV cert ($$$)
- **macOS**: Notarization mandatory for distribution (Apple Developer account)
- **WebGL**: Compression settings (Gzip/Brotli) affect load time

## Caching Strategy
- Cache `Library/` folder (Unity metadata, ~500MB-2GB)
- Cache `Packages/` (package manager dependencies)
- Invalidate on `Assets/**` changes (project content hash)
```
