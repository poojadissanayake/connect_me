# ConnectMe 📡

A cross-platform mobile app built with Flutter that monitors network 
connectivity and runs speed tests. Runs on iOS, Android, and web.

## Screenshots

<p float="left">
  <img src="screenshots/screenshot1.png" width="280"/>
  <img src="screenshots/screenshot2.png" width="280"/>
</p>

## Features

- Real-time network connectivity monitoring (WiFi / Mobile Data / Offline)
- Simulated speed test with animated progress (download, upload, ping)
- Test history screen with timestamped results
- Clean, responsive UI built with Material Design 3
- Platform-aware code (iOS, Android, Web)

## Tech Stack

| Area | Technology |
|------|-----------|
| Framework | Flutter 3.x / Dart |
| State management | StatefulWidget + setState |
| Async | Future / async / await |
| Navigation | Navigator + named routes |
| Real-time data | Stream + StreamBuilder |
| Packages | connectivity_plus |
| Platforms | iOS · Android · Web |

## Flutter Concepts Covered

- `StatefulWidget` vs `StatelessWidget`
- `setState` and reactive UI updates
- `Future`, `async`/`await` for async operations
- `Stream` and `StreamBuilder` for real-time data
- `Navigator` and named routes for multi-screen navigation
- `ListView.builder` for dynamic lists
- `AnimatedContainer` for smooth UI transitions
- `ThemeData` and `MaterialApp` for app-wide theming
- Platform detection with `kIsWeb`
- Dart data classes and type safety

## Getting Started
```bash
# Clone the repo
git clone https://github.com/poojadissanayake/connect_me.git
cd connect_me

# Install dependencies
flutter pub get

# Run on Chrome
flutter run -d chrome

# Run on iOS simulator (requires Xcode)
flutter run -d ios
```