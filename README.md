# Rokid-AIUI

Rokid-AIUI is a development paradigm and reference kit for building AIUI agents on Rokid AI glasses.

The core idea is **contract-driven AIUI development**:

```text
Predefined UI contracts
+ device capability APIs
+ AI-generated structured data
+ Rokid glasses HUD design rules
+ local debug and .aix packaging
```

AIUI should not be treated as ordinary web frontend development. It is closer to a constrained agent runtime where AI understands the scene, selects or fills a UI contract, and the glasses display a compact, reliable HUD.

## Core Thesis

AIUI is powerful because it constrains AI.

Instead of letting AI freely generate arbitrary UI, the developer defines:

- agent identity and permissions
- page descriptions
- page data schemas
- supported device APIs
- visual rules for glasses
- packaging and release boundaries

Then AI works inside those constraints:

```text
Scene input -> AI interpretation -> UI contract -> structured data -> glasses feedback
```

This turns AI from a chat responder into a product-grade interaction engine.

## Repository Structure

```text
.
├── README.md
├── docs/
│   ├── 01-aiui-core-model.md
│   ├── 02-contract-driven-ui.md
│   ├── 03-agent-project-structure.md
│   ├── 04-aiui-runtime-apis.md
│   ├── 05-rokid-glasses-design-rules.md
│   ├── 06-ai-assisted-development.md
│   ├── 07-debug-package-release.md
│   └── 08-contest-app-patterns.md
├── templates/
│   ├── ai-coach/
│   ├── camera-lab/
│   ├── sensor-lab/
│   └── static-scene/
└── tools/
    └── setup-aiui-tools.sh
```

## Development Model

Traditional app:

```text
User clicks -> app logic -> UI update
```

AIUI agent:

```text
User sees/speaks/moves
-> AI interprets intent and context
-> AI selects a page contract
-> AI fills structured data
-> AIUI renders a compact HUD
-> device APIs provide feedback or next input
```

## Standard AIUI Project Shape

```text
AGENTS.md
app.json
app.js
pages/
assets/
lib/
```

Recommended page shape:

```html
<script def>
{
  "navigationBarTitleText": "Page",
  "description": "What this UI contract does",
  "schema": {
    "data": {
      "type": "object",
      "properties": {}
    }
  }
}
</script>

<script setup>
export default {
  data: {},
  onLoad() {}
};
</script>

<page>
  <view></view>
</page>

<style>
</style>
```

## Recommended Workflow

```text
1. Define the scene
2. Define the UI contract
3. Define required device capabilities
4. Build the smallest HUD
5. Keep state logic in lib/
6. Test pure logic with node --test
7. Preview with aiui-open
8. Package with aiui-aix
9. Test on real glasses
10. Replace mock AI with real AI service
```

## Official AIUI Skill

Install the official AIUI development skill into an AIUI project:

```bash
npx skills add https://github.com/jsar-project/AIUI/tree/main/skills/aiui-dev
```

This helps coding agents understand:

- AIUI project structure
- `.ink` file rules
- supported components
- verified runtime APIs
- glasses-specific UI constraints
- packaging and debugging expectations

## Tooling

Local opener:

```bash
aiui-open <AIUI_AGENT_ROOT> -i <PAGE>
```

Package:

```bash
aiui-aix pack --optimize -o <PACKAGE.aix> <AIUI_AGENT_ROOT>
```

## Design Principle

For Rokid AI glasses, the UI should be:

- short
- glanceable
- stable
- high contrast
- black background
- green line HUD
- one primary result at a time
- no large paragraphs
- no complex mobile-style screens

## App Patterns

Good AIUI applications usually fit one of these patterns:

- first-person AI coach
- camera recognition card
- sensor dashboard
- Bluetooth external-device HUD
- voice command panel
- task step guide
- static display scene
- barcode or QR scanner

## Status

This repository is a living development paradigm. It is meant to evolve as AIUI APIs, Rokid runtime behavior, and contest requirements become clearer.
