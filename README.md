# MechieBro - Bike Mechanic Discovery App

## Overview
MechieBro is a minimal MVP Flutter application to find nearby mechanics. It uses clean architecture, Riverpod for state management, and Google Maps.

## Prerequisites
- Flutter SDK (>=3.2.0)
- Android Studio / Xcode
- Google Maps API Key

## Setup Instructions

1.  **Dependencies**:
    ```bash
    flutter pub get
    ```

2.  **Environment Configuration**:
    - Update the `.env` file in the root directory with your Google Maps API Key.
    ```env
    GOOGLE_MAPS_API_KEY=YOUR_ACTUAL_API_KEY
    ```

3.  **Platform Configuration (Crucial for Map & Location)**:

    ### Android (`android/app/src/main/AndroidManifest.xml`)
    Add the following inside the `<manifest>` tag:
    ```xml
    <uses-permission android:name="android.permission.ACCESS_FINE_LOCATION" />
    <uses-permission android:name="android.permission.ACCESS_COARSE_LOCATION" />
    <uses-permission android:name="android.permission.INTERNET" />
    ```
    Add the API Key in the `<application>` tag:
    ```xml
    <meta-data
        android:name="com.google.android.geo.API_KEY"
        android:value="YOUR_GOOGLE_MAPS_API_KEY_HERE" />
    ```

    ### iOS (`ios/Runner/Info.plist`)
    Add the following keys:
    ```xml
    <key>NSLocationWhenInUseUsageDescription</key>
    <string>We need your location to find nearby mechanics.</string>
    <key>io.flutter.embedded_views_preview</key>
    <true/>
    ```
    Ensure `AppDelegate.swift` imports GoogleMaps and initializes it with your API Key if required by the specific version of the package, though `google_maps_flutter` often handles basics.

4.  **Run**:
    ```bash
    flutter run
    ```

## Architecture
This app follows **Clean Architecture**:
- **Domain**: Entities, Use Cases, Repository Interfaces (Pure Dart).
- **Data**: Models, Data Sources (API/Mock), Repository Implementation.
- **Presentation**: UI, Providers (Riverpod).

## Features
- Check Location Permissions
- Mock API simulates nearby mechanics
- Toggle between List and Map view
- Call or Navigate to mechanic
