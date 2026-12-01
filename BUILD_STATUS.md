# Build status — 2026-12-01

## Completed
- New iOS 17+ SwiftUI project with Demo mode.
- Home, Search, My List, Downloads, Profile selection/settings and content details.
- Profile-aware kid filtering, recommendations, local watchlist/progress persistence.
- Native AVPlayer HLS playback against Apple’s public BipBop sample, player controls and resume progress.
- Local simulated downloads and local Premium entitlement demo, visibly labelled as demonstrations.
- Xcode 26.1 / Swift 6.2 simulator build verification.

## Deliberately not claimed complete
- Firebase setup/functions deployment, StoreKit purchase verification, actual AVAssetDownloadURLSession downloads, account auth, widgets, PiP/AirPlay, and production CDN authorization.
- FFmpeg is not installed; no local HLS asset was generated.

## Next concrete implementation step
Configure Firebase project IDs and add Firebase packages, then replace `DemoStore` with repository protocols backed by Firestore/Functions while retaining Demo mode.
