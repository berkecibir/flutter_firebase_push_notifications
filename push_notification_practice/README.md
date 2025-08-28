# Flutter Push Notification Practice

A Flutter application demonstrating push notifications with Firebase Cloud Messaging (FCM) using Clean Architecture and SOLID principles.

## Architecture

This project follows Clean Architecture principles with the following layers:

### 1. Presentation Layer
- **Pages**: Contains the main screens (HomePage, ErrorPage)
- **Widgets**: Reusable UI components
- **Providers**: State management using Provider package

### 2. Domain Layer
- **Entities**: Core business objects (MessageEntity, TokenEntity)
- **Repositories**: Abstract contracts for data sources
- **Use Cases**: Business logic implementations

### 3. Data Layer
- **Repositories**: Concrete implementations of domain repositories
- **Data Sources**: Direct data access implementations

### 4. Core Layer
- **Use Cases**: Base use case interface
- **Constants**: Application-wide constants
- **Errors**: Custom error definitions

## Features

- Firebase Cloud Messaging integration
- Foreground and background message handling
- Token management
- Permission handling
- Clean Architecture implementation
- SOLID principles adherence

## Dependencies

- `firebase_core`: Firebase Core SDK
- `firebase_messaging`: Firebase Cloud Messaging
- `provider`: State management

## Firebase Setup

⚠️ **Important Security Notice**: This repository excludes sensitive Firebase configuration files. You need to set up your own Firebase project.

### Prerequisites
1. Create a Firebase project at [Firebase Console](https://console.firebase.google.com/)
2. Register your Android and iOS apps in the Firebase project

### Setup Instructions
1. Install FlutterFire CLI:
   ```bash
   dart pub global activate flutterfire_cli
   ```

2. Configure your project:
   ```bash
   flutterfire configure
   ```

3. This will generate:
   - `lib/firebase_options.dart` (contains your project-specific keys)
   - `android/app/google-services.json` (Android configuration)
   - `ios/Runner/GoogleService-Info.plist` (iOS configuration)

### Files Excluded from Repository
The following sensitive files are excluded via `.gitignore`:
- `firebase.json`
- `lib/firebase_options.dart`
- `android/app/google-services.json`
- `ios/Runner/GoogleService-Info.plist`

## Usage

The app demonstrates:
- Requesting notification permissions
- Displaying the FCM token
- Receiving foreground messages
- Handling background messages
- Refreshing the FCM token

## License

MIT License