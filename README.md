# StreamBox

**Entertainment Without Limits.** StreamBox is an original SwiftUI OTT portfolio application with a fully runnable no-credential Demo mode.

## Screenshot

<img src="docs/screenshots/home.png" alt="StreamBox home screen in demo mode" width="300">

## What works today

- Profile-scoped demo experience with kids filtering, a cinematic catalog, search, watchlist, simulated downloads, and persistent playback progress.
- Native `AVPlayer` / `VideoPlayer` HLS playback, seeking, resume position, and a public Apple demonstration stream.
- Local, clearly-labelled Premium entitlement demo and a developer panel for offline/playback failure scenarios.
- Original fictional catalog and SF Symbol artwork. No copied service branding or artwork.

## Run

Open `StreamBox.xcodeproj`, select an iOS 17+ simulator, and run the **StreamBox** scheme. Or execute `make build`.

## Architecture

```mermaid
flowchart LR
  UI[SwiftUI feature views] --> Store[DemoStore / DI seam]
  Store --> Domain[Content & profile domain models]
  UI --> Player[AVPlayer HLS]
  Store --> Persistence[UserDefaults demo persistence]
  Future[Firebase repositories] -. protocol boundary .-> Store
```

## Honest limitations

Firebase, StoreKit products, AVAssetDownloadURLSession background downloads, PiP/AirPlay, widgets, and backend deployment require credentials/configuration and are not claimed as implemented. `scripts/transcode-video.sh` requires a local FFmpeg installation (not installed on this machine). See `BUILD_STATUS.md`.
# Streambox-App
