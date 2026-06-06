# Contract-Driven UI

Contract-driven UI is the central AIUI pattern.

The developer defines the contract:

```text
description
schema
data shape
visual layout
allowed actions
device permissions
```

AI fills the contract with structured data.

## Page Contract

An `.ink` page should explain what it does:

```json
{
  "navigationBarTitleText": "Step Guide",
  "description": "Displays a compact three-step task guide.",
  "schema": {
    "data": {
      "type": "object",
      "properties": {
        "title": { "type": "string" },
        "summary": { "type": "string" },
        "steps": {
          "type": "array",
          "items": {
            "type": "object",
            "properties": {
              "label": { "type": "string" },
              "text": { "type": "string" },
              "hint": { "type": "string" }
            }
          }
        }
      }
    }
  }
}
```

## AI Output Should Be Structured

Prefer:

```json
{
  "title": "Cable Check",
  "summary": "A loose cable is visible near the port.",
  "steps": [
    { "label": "Locate", "text": "Find the connector.", "hint": "Keep it in view." },
    { "label": "Verify", "text": "Check alignment.", "hint": "Do not force it." },
    { "label": "Reconnect", "text": "Push until flat.", "hint": "Confirm status light." }
  ]
}
```

Avoid:

```text
Here is a long paragraph explaining many things...
```

## Practical Rule

For glasses:

```text
One UI contract should show one task state.
One screen should have one primary message.
One AI response should become structured data.
```
