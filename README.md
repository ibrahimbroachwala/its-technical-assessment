

# Overview

## Architecture & State Management
- Clean Architecture with data, domain and preseentation layers (No usecade layer to reduce complexity)
- Riverpod for reactive componeents and dependency injection.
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
Folde structure gneerated using https://utilitycove.com/tools/folder-structure-generator

## Packages used

```
  cloud_firestore: ^7.2.0 //Firestore Db - remote Storage of Delivery objects
  collection: ^1.19.1 
  connectivity_plus: ^7.3.2 //Network connection check
  cupertino_icons: ^1.0.8
  data_connection_checker_nulls: ^0.0.2 //Actual data connection check, fixes 'Connected, No internet' issue
  firebase_auth: ^7.1.0 //Staff and Admin Login using email and password
  firebase_core: ^5.2.0 
  firebase_messaging: ^17.1.0 //FCM notifcation listener 
  flutter:
    sdk: flutter
  flutter_map: ^8.4.0 //Open Source MapView
  flutter_riverpod: ^3.5.0 //State Management and Dependency injection
  geolocator: ^14.0.1 //User's current location and distance calculation
  go_router: ^18.2.0 //Routing
  google_fonts: ^9.0.0 
  hive_ce: ^2.25.0 //Local Db - 'deliveries' box with ITS number as keys.
  hive_ce_flutter: ^2.6.2
  intl: ^0.20.3 
  latlong2: ^0.10.1 
  local_auth: ^3.0.3 //Biometrics
  mobile_scanner: ^7.5.0 //QR scanner
  riverpod_annotation: ^4.0.8 
  shared_preferences: ^2.5.6 //For theme preference
  toastification: ^3.2.2 //Custom Toasts
  url_launcher: ^6.3.3 //Launching co-ordinates in Google maps
  ```

## Design Assumptions

- Single Day Deliveries only by single staff member (staff@dt.com)
- Proof of Delivery includes location co-ordinates and timestamp only.

# Good to haves & AddOns

### ✅ Geofencing: allow a delivery to be marked only within a set distance (e.g. 100 metres) of the household
- Checked on client side if user's current location is within 100 metres of household location. Throws an error when marking the delivery.

### ✅ Sorting stops by nearest distance, calculated on the device (paid routing APIs must not be used)
- Used geolocator to sort delivery list by distance between household and user's current location

### ✅ Handling of conflicts when the same delivery is updated from two devices
- Handled in a firebase transaction, where any outgoing push of a delivery status is first compared with the timestamp of the existing document. If the `lastAttempted` timestamp is latest in remote, push is not allowed. 

### ✅ Clean architecture (presentation, domain and data layers) with dependency injection
- Used Riverpod to achive this separation of concern and desired clean architecture. 
- Code is maintainable and scalable by design

### ✅ Biometric (fingerprint / face) app lock
- used `local_aith` package and followed a guide posted [here](https://medium.com/@henryifebunandu/flutter-biometric-authentication-practical-guide-paste-ready-biometricutil-5de5ed2e1fe0).
- Tweaked the code to work well with Riverpod and our clean architecture
- Firebase Auth once when launching the app.
- Biometric authentication for everytime user re-opens the app, 

### ✅ UI/UX and Dark Mode
- Tried my best to implement good and meaningful UX keeping proper functionality in check.
- Created app icon in `Canva`.
- `theme_provider.dart` handles the switch and prefs for Light / Dark Mode. 
- Boht themes live in `app_theme.dart` file

### ✅ iOS build
- Delivery tracker has been tested on iOS and build can be tested on testflight or via firebase app distribution
- Links mentioned below

### ✅ Error Logging
- Connected Posthog for analytics and error tracking. 

### ☑️ Admin View (Limited, On Mobile)
- Admin can regenrate all the 20 delivery objects with random location co-ordinates based on their current location.
- Admin can view the summary card to check how many deliveries are pending, failed or delivered.
- No option to create or assign a new delivery yet. 

### ☑️ Push Notification (Partially Done)
- The mobile app is equipped with listening to notifciations
- APNs key, receivers and the token saving in database is setup properly.
- No Backend Cloud function is implemented to send push notifications.
- Cloud Function requires paid Blaze plan which goes against the rule of using free tech only. 
- The implementation with Cloud Function is a simple `onDocumentWrite` listener which send notification to member when a new delivery is assigned.

### ❌ Not Completed
- Live location tracking
- Build flavors.
- Multi-language support / RTL layout
- Unit, widget and integration tests
- Digital signature capture as an additional proof of delivery
- Image Compression - There was no requirement of image uploading.

# Screenshots & video

# Setup

## Testing Guide
1. Install the APK / IPA
2. Login with Email: `admin@dt.com` and Password: `admin53`
3. Click on `Generate Deliveries` button to generate and push 20 delivery objects.
4. Re-login as Staff Email: `staff@dt.com` and Password: `staff53`
5. Provide all necessary permission and you should be able to see 20 deliveries sorted by distance closest to you.
6. Click on Scan QR and scan one of the QR codes provided in the repo encoded with ITS numbers `00000001` to `00000020`
7. Mark Delivery for succesfull delivery / Mark Failed and choose reason for failed delivery.
8. See the summary update.

Offline Scenario:
10. Turn off wifi / data and scan another QR. UX should feel the same.
11. Check the Sync Card at the top of the Home screen for current status of the Online Sync.
12. Turn on data and verify if eveything is synced up.
13. If admin is signed in on another device, click on refresh at the top and see the new status of that delivery as well as the updated summary card.


## Mobile app Links

### Android
- Firebase App Distribution tester invite: https://appdistribution.firebase.dev/i/c311f5dd52fb0b6f
- release apk file has also been added to the repo here.

### iOS
- Firebase App Distribution tester invite: https://appdistribution.firebase.dev/i/a93ccaf5ce11d2e1
- release ipa file has also been added to the repo here.

# Conclusion

Last 3 days have been very exciting. It's been a while since I built a flutter app from sratch without AI. searching up older codebases and outdated stackoverflow answers was fun. 

My Father heading the FMB committee in my Mauze found this idea very interesting and he is already planning to integrate it.

### Findings and Outcomes

- Migrating to Hive: Initially I started storing delivery objects in SharedPreferences assuming 20 delivery objects is a small size. However I quickly realised that after the object grows in fields with delivery attempts data, every update required to read the entire JSON, update one and write back the entire JSON. It felt slow. 
- Hive uses key value storage where it's faster to fetch a particualr delivery object by id (ITS number) and update it independently.

- `flutter_map` is an interesting open-source solution, Google Map was always the only option I picked.

- Clean architecture with Riverpod has been my go-to architecture choice since 2023. It makes reading data seemless without worrying about disposing objects or managing events like we do in BloC.
- Merging providers to get a combined result is one of my favourite features of Riverpod. You can see it in action in `filteredDeliveries` Provider.

- I skipped some of the Add-ons to save time. Specially Flavors, Translations and Unit / Integration testing. I believe these are best delegated to AI since it's procedural work and no critical logic is required. 
- One of the important parts of considering writing unit / integration tests is to make your functions and code testable and follow SOLID principles, I have made sure the code remains testable.
- Made few tradeOffs when choosing to improve design / UX and making sure analyzer reports `No issues found!` rather than implementing the add-on features.


I tried my best with the time provided to implement as many features as possible. 

Thanks a lot for this opportunity and I am eagerly looking forward for you to test and share your feedback.

Wassalam,
Ibrahim Broachwala





