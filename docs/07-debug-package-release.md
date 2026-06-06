# Debug, Package, Release

## Local Open

```bash
aiui-open <AIUI_AGENT_ROOT> -i <PAGE>
```

Example:

```bash
aiui-open ./my-agent -i pages/index/index --theme yodaos-sprite-greenonly
```

Useful flags:

```text
--inspector
--show-perf
--bluetooth
--message-file
--query
```

## Package

```bash
aiui-aix pack --optimize -o dist/my-agent.aix .
```

Inspect:

```bash
aiui-aix list dist/my-agent.aix
```

## Real Device Flow

```text
Lingzhu
-> Project Development
-> Create AIUI agent
-> Upload .aix
-> Rokid AI App
-> Settings
-> Developer
-> AIUI Debug
-> Update Resources
```

## Debugging Checklist

- Does `app.json` list the page?
- Does `.aix` include only runtime files?
- Does local opener show template warnings?
- Are device APIs guarded with error handling?
- Does the real device behave differently from local opener?
- Is UI readable in the 480x400 core area?
