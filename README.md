# Savorly

Savorly is a Flutter recipe explorer built for a mobile app design final project. It lets users discover recipes, search TheMealDB, view detailed ingredients and instructions, and save recipes for later.

## Features

- Browse recipe categories and recommended meals
- Search recipes by name
- View ingredients, measurements, instructions, category, and area
- Save and remove bookmarked recipes
- Keep recently viewed and "Made It" recipe history on the device
- Navigate with Home, Search, Bookmarks, and Profile tabs
- Handle loading, retry, and empty-result states
- Open a random recipe and pull to refresh recipe lists

## Technology

- Flutter and Dart
- GetX for navigation and state management
- TheMealDB API for recipe data
- `shared_preferences` for local bookmarks and history
- Material 3 UI

## Requirements

- Flutter 3.47.9 or a compatible newer stable release
- Dart 3.13.7 or a compatible newer release
- Android Studio with Android SDK Platform 35 or newer
- Android SDK Build-Tools 35
- Android NDK 28.2.13676358
- JDK 21
- An Android emulator or physical Android device

The app uses the internet to fetch recipe data. Bookmarks and history are stored locally on the device.

## Getting Started

### 1. Install Flutter

Install Flutter and add it to your system `PATH`. Confirm the setup with:

```powershell
flutter doctor -v
```

### 2. Install Android tools

In Android Studio, install:

- Android SDK Platform 35
- Android SDK Build-Tools 35
- Android NDK 28.2.13676358
- Android Emulator

Accept the Android licenses:

```powershell
flutter doctor --android-licenses
```

### 3. Configure Java 21

The Android build is configured to use JDK 21. If your system has a different default Java version, configure Flutter with your JDK 21 path:

```powershell
flutter config --jdk-dir="C:\path\to\jdk-21"
```

### 4. Download dependencies

From the project folder:

```powershell
flutter pub get
```

### 5. Run the app

Start an Android emulator, then run:

```powershell
flutter devices
flutter run -d emulator-5554
```

Replace `emulator-5554` with the device ID shown by `flutter devices`.

For a normal debug build:

```powershell
flutter run
```

## Android Build Configuration

The project currently uses:

- Gradle 8.14.1
- Android Gradle Plugin 8.11.1
- Kotlin Gradle Plugin 2.2.20
- Java compatibility 11
- Android NDK 28.2.13676358

These values are stored in:

- `android/gradle/wrapper/gradle-wrapper.properties`
- `android/settings.gradle.kts`
- `android/app/build.gradle.kts`
- `android/gradle.properties`

If Android Studio uses a different JDK, set `org.gradle.java.home` in `android/gradle.properties` to your JDK 21 installation.

## Project Structure

```text
lib/
|-- bindings/       GetX dependency bindings
|-- controllers/    App state and recipe controllers
|-- models/         Recipe and category models
|-- screens/        Application screens
|-- services/       TheMealDB API and local storage services
|-- widgets/        Reusable UI widgets
|-- app_config.dart Application and profile configuration
`-- main.dart       Application entry point
```

## Customize the Profile

Student and profile values are stored in `lib/app_config.dart`:

```dart
static const studentName = 'UDDIN TAFIM';
static const studentId = '2025891189';
static const studentPhoto = 'assets/images/profile.jpeg';
```

To use another photo, replace `assets/images/profile.jpeg` and keep the same path, or update `studentPhoto`.

## Tests

Run the automated tests with:

```powershell
flutter test
```

Run static analysis with:

```powershell
flutter analyze
```

## Troubleshooting

### Java/Gradle incompatibility

Make sure Flutter is configured for JDK 21:

```powershell
flutter config --jdk-dir="C:\path\to\jdk-21"
flutter doctor -v
```

### Missing Android SDK or NDK

Install the required SDK Platform, Build-Tools, and NDK from Android Studio's SDK Manager, then run:

```powershell
flutter doctor -v
```

### Stale build files

Clear generated build data and restore packages:

```powershell
flutter clean
flutter pub get
flutter run
```

### Windows plugin symlink warning

If Flutter says that plugin builds require symlink support, enable Windows Developer Mode in:

```text
Settings > System > For developers > Developer Mode
```

## Repository

GitHub repository:

```text
https://github.com/tafimuddin50-design/savorly.git
```
