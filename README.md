# ITS Technical Assessment - Delivery Tracker

<img src="assets/icons/icon.png" alt="App icon" width="120">

<br>

# Overview

## Architecture & State Management
- Clean Architecture with data, domain and presentation layers (no use case layer, to reduce complexity)
- Riverpod for reactive components and dependency injection
- Hive for offline local storage
- Firebase for remote backup storage

## Folder Structure
```
└── lib/
    ├── firebase_options.dart
    ├── main.dart
    ├── providers/
    │   ├── delivery_providers.dart
    │   ├── auth_providers.dart
    │   ├── auth_providers.g.dart
    │   ├── delivery_providers.g.dart
    │   ├── shared_pref_provider.dart
    │   ├── theme_provider.dart
    │   ├── theme_provider.g.dart
    │   └── shared_pref_provider.g.dart
    ├── utils/
    │   ├── extensions.dart
    │   └── constants.dart
    ├── router/
    │   ├── app_router.g.dart
    │   ├── app_router.dart
    │   └── route_names.dart
    ├── data/
    │   ├── datasource/
    │   │   ├── dummy_deliveries.dart
    │   │   └── firestore_api.dart
    │   └── repositories/
    │       ├── local_repository.dart
    │       ├── auth_repository.dart
    │       └── remote_repository.dart
    ├── domain/
    │   ├── repositories/
    │   │   ├── delivery_repository.dart
    │   │   └── auth_repository.dart
    │   └── entities/
    │       ├── sync_status.dart
    │       ├── delivery_attempt.dart
    │       ├── delivery.dart
    │       └── collections.dart
    ├── presentation/
    │   ├── styles/
    │   │   ├── app_buttons.dart
    │   │   ├── app_chip.dart
    │   │   ├── app_toast.dart
    │   │   ├── app_theme.dart
    │   │   ├── app_colors.dart
    │   │   └── app_text.dart
    │   ├── controllers/
    │   │   ├── search_controller.dart
    │   │   ├── delivery_controller.dart
    │   │   ├── login_controller.dart
    │   │   ├── login_controller.g.dart
    │   │   ├── delivery_controller.g.dart
    │   │   └── search_controller.g.dart
    │   └── screens/
    │       ├── home/
    │       │   ├── home_screen.dart
    │       │   └── widgets/
    │       │       ├── delivery_card.dart
    │       │       ├── search_and_filter_bar.dart
    │       │       ├── summary_card.dart
    │       │       ├── filter_options_sheet.dart
    │       │       ├── sync_card.dart
    │       │       └── delivery_details.dart
    │       ├── qr_scanner/
    │       │   ├── qr_scanner_screen.dart
    │       │   └── widgets/
    │       │       ├── delivery_scan_sheet.dart
    │       │       └── failure_reason_sheet.dart
    │       ├── auth/
    │       │   ├── admin_screen.dart
    │       │   ├── login_screen.dart
    │       │   └── lock_screen.dart
    │       └── map/
    │           └── map_screen.dart
    └── services/
        ├── connectivity/
        │   ├── connectivity_service.g.dart
        │   └── connectivity_service.dart
        ├── notification/
        │   ├── notification_service.g.dart
        │   └── notification_service.dart
        ├── location/
        │   ├── location_service.dart
        │   └── location_service.g.dart
        ├── biometric/
        │   ├── biometric_service.dart
        │   └── biometric_service.g.dart
        ├── sync/
        │   ├── sync_service.g.dart
        │   └── sync_service.dart
        └── logging_service/
            └── logger.dart
```
Folder structure generated using https://utilitycove.com/tools/folder-structure-generator

## Packages used

```
dependencies:
  cloud_firestore: ^7.2.0 // Firestore DB - remote storage of delivery objects
  collection: ^1.19.1
  connectivity_plus: ^7.3.2 // Network connection check
  cupertino_icons: ^1.0.8
  data_connection_checker_nulls: ^0.0.2 // Actual data connection check, fixes the 'Connected, no internet' issue
  firebase_auth: ^7.1.0 // Staff and admin login using email and password
  firebase_core: ^5.2.0
  firebase_messaging: ^17.1.0 // FCM notification listener
  flutter:
    sdk: flutter
  flutter_map: ^8.4.0 // Open-source map view
  flutter_riverpod: ^3.5.0 // State management and dependency injection
  geolocator: ^14.0.1 // User's current location and distance calculation
  go_router: ^18.2.0 // Routing
  google_fonts: ^9.0.0
  hive_ce: ^2.25.0 // Local DB - 'deliveries' box with ITS numbers as keys
  hive_ce_flutter: ^2.6.2
  intl: ^0.20.3
  latlong2: ^0.10.1
  local_auth: ^3.0.3 // Biometrics
  mobile_scanner: ^7.5.0 // QR scanner
  riverpod_annotation: ^4.0.8
  shared_preferences: ^2.5.6 // For theme preference
  toastification: ^3.2.2 // Custom toasts
  url_launcher: ^6.3.3 // Opening coordinates in Google Maps

dev_dependencies:
  build_runner: ^2.17.1
  flutter_launcher_icons: ^0.14.4 // Genrating app icons
  flutter_lints: ^6.0.0 // Analyser lints
  flutter_native_splash: ^2.4.8 // Genrating native splash
  riverpod_generator: ^4.0.10 // Riverpod generator
```



# Good-to-haves & Add-ons

### ✅ Geofencing: allow a delivery to be marked only within a set distance (e.g. 100 metres) of the household
- Checked on the client side whether the user's current location is within 100 metres of the household location. An error is shown when marking the delivery otherwise.
- Currently `GEOFENCING_ENABLED = false` is set in `AppConstants` for attempting all deliveries.

### ✅ Sorting stops by nearest distance, calculated on the device (paid routing APIs must not be used)
- Used geolocator to sort the delivery list by the distance between each household and the user's current location.

### ✅ Handling of conflicts when the same delivery is updated from two devices
- Handled in a Firebase transaction: any outgoing push of a delivery status is first compared with the timestamp of the existing document. If the `lastAttempted` timestamp in remote is more recent, the push is not allowed.

### ✅ Clean architecture (presentation, domain and data layers) with dependency injection
- Used Riverpod to achieve this separation of concerns and the desired clean architecture.
- The code is maintainable and scalable by design.

### ✅ Biometric (fingerprint / face) app lock
- Used the `local_auth` package and followed a guide posted [here](https://medium.com/@henryifebunandu/flutter-biometric-authentication-practical-guide-paste-ready-biometricutil-5de5ed2e1fe0).
- Tweaked the code to work well with Riverpod and our clean architecture.
- Firebase Auth is used once, at first login.
- Biometric authentication every time the user reopens the app.

### ✅ UI/UX and Dark Mode
- Tried my best to implement good and meaningful UX while keeping functionality in check.
- Created the app icon in `Canva`.
- `theme_provider.dart` handles the switch and preferences for light / dark mode.
- Both themes live in the `app_theme.dart` file.

### ✅ iOS build
- Delivery Tracker has been tested on iOS, and the build can be tested on TestFlight or via Firebase App Distribution.
- Links are mentioned below.

### ✅ Error Logging
- Connected PostHog for basic analytics and exception tracking.

### ☑️ Admin View (Limited, On Mobile)
- Admin can regenerate all 20 delivery objects with random location coordinates based on their current location.
- Admin can view the summary card to check how many deliveries are pending, failed or delivered.
- No option to create or assign a new delivery yet.

### ☑️ Push Notifications (Partially Done)
- The mobile app is set up to listen for notifications.
- The APNs key, receivers and token saving in the database are set up properly.
- No backend Cloud Function is implemented to send push notifications.
- Cloud Functions require the paid Blaze plan, which goes against the rule of using free tech only.
- The implementation with a Cloud Function would be a simple `onDocumentWrite` listener that sends a notification to the member when a new delivery is assigned.

### ❌ Not Completed (With proposed solutions)
#### Live location tracking 
- A timer with applifecycle listeners which upload user location at a fixed interval.
- A better paid solution - https://pub.dev/packages/flutter_background_geolocation

#### Build flavors
- Procedural work, requires setup in native ios and android sides.
- Design app icons / badges to convey DEV vs PROD builds
- required separate staging Db in firebase.

#### Multi-language support / RTL layout
- intl, app_en.arb and app_ar.arb files
- Making sure all UI elements support Directionality. For eg. EdgeInsets.directional()

#### Unit, widget and integration tests
- Best delegated to AI. 
- Writing testable code is the first step before going for writing tests. 

#### Digital signature capture as an additional proof of delivery
- Add a step after Mark Delivery, convert sign to image and upload to Firebase Storage (Paid) / Custom API
- [signature](https://pub.dev/packages/signature) can be used.
- Check for failure and add automatic retries in network / firebase API layer itself.

#### Image compression
- Standard procedure with many solutions avaialble on pub.
- Optimizing size and compression level based on storage and end-user viewport size is important.


# Screenshots

<img src="screenshots/IMG_6099.PNG" alt="App icon" width="200"><img src="screenshots/IMG_6100.PNG" alt="App icon" width="200"><img src="screenshots/IMG_6101.PNG" alt="App icon" width="200"><img src="screenshots/IMG_6102.PNG" alt="App icon" width="200"><img src="screenshots/IMG_6103.PNG" alt="App icon" width="200"><img src="screenshots/IMG_6104.PNG" alt="App icon" width="200"><img src="screenshots/IMG_6105.PNG" alt="App icon" width="200"><img src="screenshots/IMG_6106.PNG" alt="App icon" width="200">


# Video Demo Link
- [Watch walkthorugh demo](https://drive.google.com/file/d/1JDFQs0sLG5jnpDInKcZlSgJxTh8nbXTG/view?usp=sharing)

<br>

# Setup

## Credentials

### Staff
- email: `staff@dt.com`
- password: `staff53`

### Admin
- email: `admin@dt.com`
- password: `admin53`

## Testing Guide
1. Install the APK / IPA from `release_builds/` folder / tester invite links.
2. Log in with email: `admin@dt.com` and password: `admin53`.
3. Click the `Generate Deliveries` button to generate and push 20 delivery objects.
4. Log in again as staff with email: `staff@dt.com` and password: `staff53`.
5. Grant all the necessary permissions, and you should see 20 deliveries sorted by distance, closest to you first.
6. Click on Scan QR and scan one of the QR codes provided in the repo inside `qr_codes/` folder, encoded with ITS numbers `00000001` to `00000020`.
7. Tap Mark Delivered for a successful delivery, or Mark Failed and choose a reason for the failed delivery.
8. See the summary update.

Offline scenario

9. Turn off Wi-Fi / data and scan another QR code. The UX should feel the same.
10. Check the Sync Card at the top of the Home screen for the current online sync status.
11. Turn data back on and verify that everything is synced.
12. If an admin is signed in on another device, click Refresh at the top to see the new status of that delivery as well as the updated summary card.

## Mobile App Links

### Android (latest v1.1.2)
- Firebase App Distribution tester invite: https://appdistribution.firebase.dev/i/c311f5dd52fb0b6f
- The release APK drive link: https://drive.google.com/file/d/11SE-tzn5tNge7WfceZVhccIBttAijfhy/view?usp=sharing

### iOS (latest v1.1.2)
- Firebase App Distribution tester invite: https://appdistribution.firebase.dev/i/a93ccaf5ce11d2e1
- The release IPA drive link: https://drive.google.com/file/d/1Rw5YQ34TMzRaCymKOBqXZwV9v_dDtRaw/view?usp=sharing

# Conclusion

The last 3 days have been very exciting. It's been a while since I built a Flutter app from scratch without AI.

My father, who heads the FMB committee in my Mauze, found this idea very interesting and is already planning to integrate it.

### Assumptions, Findings and Outcomes

- Assumed Single-day deliveries only, by a single staff member (staff@dt.com)

- Migrating to Hive: I initially stored delivery objects in SharedPreferences, assuming 20 delivery objects was a small size. However, I quickly realised that as the object grew with delivery attempt data, every update required reading the entire JSON, updating one entry and writing the entire JSON back. It felt slow.
- Hive uses key-value storage, where it's faster to fetch a particular delivery object by ID (ITS number) and update it independently.

- `flutter_map` is an interesting open-source solution; Google Maps was always the only option I picked before.

- Clean architecture with Riverpod has been my go-to architecture choice since 2023. It makes reading data seamless without worrying about disposing objects or managing events as we do in BLoC.
- Combining providers to get a merged result is one of my favourite features of Riverpod. You can see it in action in the `filteredDeliveries` provider.

- I skipped some of the add-ons to save time, especially flavors, translations and unit / integration testing. I believe these are best delegated to AI, since it's procedural work and no critical logic is required.
- An important part of preparing for unit / integration tests is making your functions and code testable and following SOLID principles. I have made sure the code remains testable.
- I made a few trade-offs, choosing to improve design / UX and make sure the analyzer reports `No issues found!` rather than implementing more add-on features.

I prioritised a reliable offline-first solution and added as many add-on features as I could, within the given time.

Thanks a lot for this opportunity. I am eagerly waiting for you to test and share your feedback.

Looking forward.

Wassalam,
Ibrahim Broachwala
(ITS 30414677)