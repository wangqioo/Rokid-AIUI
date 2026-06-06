# Sensor Lab Template

Use for testing IMU and movement data.

Core APIs:

```javascript
const accelerometer = new Accelerometer({ frequency: 60 });
const gyroscope = new Gyroscope({ frequency: 60 });
const orientation = new AbsoluteOrientationSensor({ frequency: 60 });
```

Recommended display:

```text
motion label
accelerometer x/y/z
gyroscope x/y/z
orientation quaternion
```
