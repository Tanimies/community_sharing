# Quick Setup Guide

## Prerequisites

Install:

* Flutter SDK
* Dart SDK
* VS Code
* Flutter Extension
* Dart Extension

---

## Step 1: Clone / Copy Project

Open project folder in VS Code.

---

## Step 2: Install Packages

Run:

```bash
flutter pub get
```

---

## Step 3: Verify Flutter Installation

Run:

```bash
flutter doctor
```

Resolve any issues shown.

---

## Step 4: Run Application

For Chrome:

```bash
flutter run -d chrome
```

For Android:

```bash
flutter run
```

---

## Demo Login

Username and Password must be identical.

Examples:

Username: user1
Password: user1

Username: user2
Password: user2

---

## Test Scenario

### User 1

1. Login as user1
2. Donate item "Winter Jacket"
3. Logout

### User 2

1. Login as user2
2. Request Winter Jacket
3. Logout

### User 1

1. Login as user1
2. Open Activity
3. Approve request

### User 2

1. Login as user2
2. View approval status

---

## Build APK

Run:

```bash
flutter build apk
```

APK Location:

```text
build/app/outputs/flutter-apk/app-release.apk
```

---

## Troubleshooting

### Package Issues

```bash
flutter clean
flutter pub get
```

### Build Issues

```bash
flutter doctor
```

### Chrome Issues

```bash
flutter run -d chrome
```

---

## Project Structure

```text
lib/
│
├── main.dart
├── models.dart
│
├── screens/
│   ├── login_screen.dart
│   ├── explore_screen.dart
│   ├── donate_screen.dart
│   ├── activity_screen.dart
│   └── profile_screen.dart
│
└── storage/
```
