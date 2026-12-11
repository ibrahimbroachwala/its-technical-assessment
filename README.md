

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
    │   ├── screens/
    │   │   ├── search_controller.dart
    │   │   ├── search_controller.g.dart
    │   │   ├── home/
    │   │   │   ├── home_screen.dart
    │   │   │   └── widgets/
    │   │   │       ├── delivery_card.dart
    │   │   │       ├── search_and_filter_bar.dart
    │   │   │       ├── summary_card.dart
    │   │   │       ├── filter_options_sheet.dart
    │   │   │       ├── sync_card.dart
    │   │   │       └── delivery_details.dart
    │   │   ├── qr_scanner/
    │   │   │   ├── qr_scanner_screen.dart
    │   │   │   └── widgets/
    │   │   │       ├── delivery_scan_sheet.dart
    │   │   │       └── failure_reason_sheet.dart
    │   │   ├── auth/
    │   │   │   ├── login_screen.dart
    │   │   │   └── lock_screen.dart
    │   │   └── map/
    │   │       └── map_screen.dart
    │   ├── styles/
    │   │   ├── app_buttons.dart
    │   │   ├── app_chip.dart
    │   │   ├── app_toast.dart
    │   │   ├── app_theme.dart
    │   │   ├── app_colors.dart
    │   │   └── app_text.dart
    │   └── controllers/
    │       ├── delivery_controller.dart
    │       ├── login_controller.dart
    │       ├── login_controller.g.dart
    │       └── delivery_controller.g.dart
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

## Assumptions

- Single Day Deliveries only by multiple staff members (staff1 and staff2)
- Proof of Delivery includes location co-ordinates and timestamp only.


## Screens and Ui decisions

- Auth (And Biometric)
- Home
    - List delivery cards (ITS, House details, status and scan Qr button) 
    - Search Bar and status filters
    - View sumamry button -> Status dashboard sheet (Assigned / Delivered / Failed)
    - Sync status chip
    - A Mapview FAB
- Delviery Detail Sheet (ITS, House details,call button and status) 
    - Open in maps button to navigate
    - Scan Qr button to amrk delivered or failure
- Scan QR screen 
    - On scan open the same detail sheet with two options Mark Delivered or Failed to Deliver (Show reasons dropdown)
- Map View 
    - Read up about flutter_map and show users current location 
    - Show markers for all delivery latlongs



