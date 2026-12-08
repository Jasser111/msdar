# Amzdar — Mobile App

Mobile version of the Tawiniya Tounisiya ERP platform.

## Requirements

| Tool        | Version  |
|-------------|----------|
| Flutter     | 3.13.9   |
| Dart SDK    | 3.1.2    |
| Android SDK | 34       |

## Setup

### 1. Install FVM (recommended — keeps the team on the same Flutter version)

```bash
dart pub global activate fvm
fvm install 3.13.9
fvm use 3.13.9
```

### 2. Get dependencies

```bash
flutter pub get
# or with fvm:
fvm flutter pub get
```

### 3. Run

```bash
flutter run
# or with fvm:
fvm flutter run
```

## Android

Make sure `compileSdkVersion` is set to **34** in `android/app/build.gradle` — it already is in this project.

## Backend

The app talks to the Spring Boot backend at `http://localhost:8090/api`.  
Login and signup are wired up. Dashboards use mock data for now.

Change the base URL in `lib/core/constants/api_constants.dart` to point to your actual backend host when deploying.
