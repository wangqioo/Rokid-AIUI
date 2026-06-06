# AIUI Core Model

AIUI is best understood as a constrained agent runtime for glasses.

It combines:

- app manifest
- page contracts
- WXML-like UI
- verified runtime APIs
- device capability access
- `.aix` packaging

The important distinction is that AIUI is not an unrestricted browser environment. Developers should only use APIs that are verified by the AIUI documentation.

## Mental Model

```text
AIUI = Agent identity + UI contracts + device APIs + glasses HUD rendering
```

The developer creates the interaction surface. AI fills and drives it.

## Why Constraints Matter

AI without UI constraints can produce unstable interaction:

- too much text
- inconsistent layout
- invented controls
- unsupported APIs
- poor small-screen readability

AIUI reduces that risk by requiring predefined pages, schemas, permissions, and runtime APIs.

## Runtime Roles

```text
AGENTS.md      agent identity and permissions
app.json       page registry and window config
app.js         app lifecycle
pages/*.ink    UI contracts
lib/           pure state and adapter logic
assets/        images, audio, icons
```

## Product Role

AIUI is most valuable when the user is in a first-person, hands-free scenario:

- looking at an object
- asking a short question
- following a procedure
- receiving a compact HUD
- using voice or hardware keys
- optionally connecting sensors or Bluetooth devices
