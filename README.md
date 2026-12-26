# Local Music Player

A local-only music player built with Flutter, designed to play audio files directly from your device storage.

## Features

- **Folder Selection**: Prompts user to select a folder on their device to load music files.
- **Audio Playback**: Local playback using `just_audio`.
- **Hive Persistence**: Local caching of scanned music library and application settings.
- **Customizable Themes**: Supports Light, Dark, and System modes, along with 8 preset color themes and a custom accent color picker.
- **No Online Features**: Completely offline with zero network requests or streaming capabilities.

## GitHub Actions CI/CD

An automated workflow is configured under `.github/workflows/build_apk.yml` to automatically build an Android APK on every push or pull request to the `main` branch.

## Getting Started

### Prerequisites

- Flutter SDK (>=3.10.0)
- Java Development Kit (JDK 17 recommended)
- Android SDK

### Local Build Instructions

1. Clone the repository.
2. Fetch dependencies:
   ```bash
   flutter pub get
   ```
3. Run static analysis:
   ```bash
   flutter analyze
   ```
4. Build the release APK:
   ```bash
   flutter build apk --release
   ```
   The generated APK will be located at `build/app/outputs/flutter-apk/app-release.apk`.
