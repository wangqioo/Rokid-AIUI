# AIUI Runtime APIs

AIUI development should use verified APIs only.

Do not assume full browser compatibility unless the AIUI documentation explicitly lists it.

## Major API Groups

```text
wx module:
  storage
  routing
  request
  socket
  eventsource
  media

device:
  camera
  bluetooth
  accelerometer
  gyroscope
  absolute orientation

AI and speech:
  LanguageModel
  speechSynthesis
  SpeechSynthesisUtterance
  SpeechRecognition

visual:
  view
  text
  image
  canvas
  chart
  lottie-view
  BarcodeDetector
```

## Camera

```javascript
import wx from 'wx';

const camera = wx.media.createCameraContext();
const photo = await camera.takePhoto({ quality: 'high' });
```

## Sensors

```javascript
const accelerometer = new Accelerometer({ frequency: 60 });
const gyroscope = new Gyroscope({ frequency: 60 });
const orientation = new AbsoluteOrientationSensor({ frequency: 60 });
```

## Speech

```javascript
const utterance = new SpeechSynthesisUtterance('Hello');
speechSynthesis.speak(utterance);
```

## Storage

```javascript
wx.setStorageSync('key', data);
const data = wx.getStorageSync('key');
```

## Bluetooth

```javascript
const available = await navigator.bluetooth.getAvailability();
```

## Local Runtime Note

Local debug behavior may differ from real glasses. For device APIs, final verification should happen on the Rokid device.
