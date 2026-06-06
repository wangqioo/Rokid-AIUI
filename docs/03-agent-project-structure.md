# Agent Project Structure

A standard AIUI project should be small and explicit.

```text
AGENTS.md
app.json
app.js
pages/
assets/
lib/
test/
README.md
.aixignore
```

## AGENTS.md

Defines the agent:

```markdown
# Agent Manifest

## Identity
- **Name**: My AIUI Agent
- **Version**: 1.0.0
- **Description**: Short product description.
- **Author**: Developer Name

## Capabilities
- **Permissions**:
  - camera
  - microphone
  - network
  - audio
- **Skills**:
  - task-guidance
```

## app.json

Registers pages:

```json
{
  "pages": ["pages/index/index"],
  "window": {
    "navigationBarTitleText": "My Agent",
    "viewport": {
      "width": "device-width"
    }
  }
}
```

## app.js

Use it for lifecycle and global setup only:

```javascript
export default {
  onLaunch() {
    console.log('App launch');
  }
};
```

## pages/

Prefer `.ink` single-file pages.

## lib/

Put testable logic here:

- state machines
- formatting
- adapter boundaries
- AI response normalization
- sensor calculations

## .aixignore

Keep packages clean:

```text
.git
.DS_Store
README.md
dist
docs
test
package.json
skills
```
