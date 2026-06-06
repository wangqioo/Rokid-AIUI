# AI Coach Template

Use for first-person task guidance.

Core flow:

```text
camera or ASR input
-> AI scene analysis
-> structured guide data
-> HUD step card
-> TTS feedback
```

Recommended schema:

```json
{
  "title": "string",
  "summary": "string",
  "steps": [
    { "label": "string", "text": "string", "hint": "string" }
  ]
}
```
