# AI-Assisted Development

AIUI is a good fit for AI-assisted coding because the framework has strong conventions.

Install the official skill:

```bash
npx skills add https://github.com/jsar-project/AIUI/tree/main/skills/aiui-dev
```

This gives the coding agent context for:

- project structure
- `.ink` file format
- WXML syntax
- supported components
- supported APIs
- glasses UI rules
- debugging and packaging

## Recommended Agent Workflow

```text
1. Read AGENTS.md and README.md
2. Read aiui-dev skill docs
3. Keep business logic in lib/
4. Write tests for lib/
5. Keep .ink templates simple
6. Preview with aiui-open
7. Fix template warnings
8. Package with aiui-aix
```

## Template Safety Rules

Prefer:

```text
Precompute data in JavaScript
Bind simple fields in WXML
Use fixed class names when possible
Use ink:if for clear branches
```

Avoid:

```text
complex inline class expressions
nested ink:for
unverified browser APIs
large unstructured AI text
```
