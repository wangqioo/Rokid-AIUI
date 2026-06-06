# Contest App Patterns

Good Rokid AIUI contest projects should show why glasses matter.

## Pattern 1: First-Person AI Coach

```text
camera or voice input
-> AI understands task
-> HUD shows 3 steps
-> TTS speaks current step
```

Best for:

- repair
- cooking
- training
- setup guidance

## Pattern 2: Camera Recognition Card

```text
take photo
-> AI recognition
-> short label and action
```

Best for:

- translation
- OCR
- object explanation
- barcode or QR workflows

## Pattern 3: Sensor Dashboard

```text
IMU readings
-> movement classification
-> compact HUD
```

Best for:

- motion tests
- sports
- posture
- gesture experiments

## Pattern 4: Bluetooth External Device HUD

```text
connect wearable or device
-> read live data
-> show it on glasses
```

Best for:

- heart rate
- jump rope
- cycling
- tools and meters

## Pattern 5: Static Scene or Display Demo

```text
prebuilt visual scene
-> display and packaging test
```

Best for:

- visual validation
- design experiments
- fast demo scaffolding

## Evaluation Heuristic

Ask:

```text
Does this need glasses?
Does the HUD reduce friction?
Is the AI output structured?
Can the demo be understood in 30 seconds?
Can it run reliably on the device?
```
