## Initial thoughts &  decisions

- Firebase Auth (manages token automatically) - username password only 
- Delivery list (Stored as a simple JSON in shared prefs) and backed up to Firestore when online.
- flutter_map for MapView (Need to figure out how it works and differs from google maps SDK) and geolocator for getitng users latlng 
- Focus on foreground lcoation only for now (Background if time permits)
- only mobile_scanner needed for now, no camera picker needed
- Genreate and save 20 Qr codes in codebase with (ITS number as data)
- All delivered and faield deliveries are saved to shared prefs - Work manager for bg sync if time permits
- Android release keystore and signing
- iOS testflight upload 


## Assumptions

- Single Day Deliveries only (No date component, only time)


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


## Architecture decisions

- Clean Architecture with data (repositories, firestore), domain (entities, providers) and presentation (Controllers, widgets)
- riverpod for DI and data providers
- Firebase for auth and Firestore (Online sync)
- No Feature first modules (Since scope is small) 
- services to handle offline sync and other Optional features if time permits.
