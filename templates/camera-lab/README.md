# Camera Lab Template

Use for testing camera preview and photo capture.

Core flow:

```text
show camera preview
-> takePhoto
-> display mimeType and data size
-> save metadata
```

Key API:

```javascript
const camera = wx.media.createCameraContext();
const photo = await camera.takePhoto({ quality: 'high' });
```
