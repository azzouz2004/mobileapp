# 🚨 Smart Emergency Reporting App

A cross-platform mobile app built with **Flutter** + **Firebase** for rapid emergency reporting.

---

## 📱 Screens

| Screen | Description |
|--------|-------------|
| **Home** | Pulsing SOS button + quick-dial numbers |
| **Emergency Type** | 4 types: Medical, Police, Fire, Other |
| **Confirmation** | Google Map, timestamp, photo, notes |
| **Success** | Report ID + confirmation |
| **History** | All past reports from Firestore |

---

## 🛠️ Setup Instructions

### 1. Prerequisites
- Flutter SDK 3.x
- Android Studio / Xcode
- Firebase account
- Google Maps API key

### 2. Firebase Setup
1. Create a Firebase project at https://console.firebase.google.com
2. Enable **Firestore Database**
3. Enable **Firebase Storage**
4. Enable **Authentication** (Anonymous)
5. Download `google-services.json` → place in `android/app/`
6. Download `GoogleService-Info.plist` → place in `ios/Runner/`

### 3. Firestore Security Rules
```
rules_version = '2';
service cloud.firestore {
  match /databases/{database}/documents {
    match /Reports/{reportId} {
      allow read, write: if request.auth != null;
    }
  }
}
```

### 4. Google Maps API Key
1. Enable **Maps SDK for Android** and **Maps SDK for iOS** in Google Cloud Console
2. Replace `YOUR_GOOGLE_MAPS_API_KEY` in:
   - `android/app/src/main/AndroidManifest.xml`
   - `ios/Runner/AppDelegate.swift`
   - `lib/config/app_config.dart`

### 5. Install & Run
```bash
flutter pub get
flutter run
```

---

## 🗂️ Project Structure
```
lib/
├── main.dart                    # App entry point
├── config/
│   └── app_config.dart          # Colors, numbers, keys
├── models/
│   └── report_model.dart        # Report data model
├── services/
│   ├── firebase_service.dart    # Firestore CRUD
│   └── location_service.dart    # GPS detection
└── screens/
    ├── home_screen.dart          # SOS + quick dial
    ├── emergency_type_screen.dart # Type selection
    ├── confirmation_screen.dart   # Map + form
    ├── success_screen.dart        # Confirmation
    └── report_history_screen.dart # Past reports
```

---

## 🗄️ Firestore Schema

**Collection:** `Reports`

| Field | Type | Description |
|-------|------|-------------|
| `Report_ID` | String | UUID |
| `User_ID` | String | Auth UID |
| `Emergency_Type` | String | Medical/Police/Fire/Other |
| `Latitude` | Number | GPS latitude |
| `Longitude` | Number | GPS longitude |
| `Timestamp` | Timestamp | Report time |
| `Image_URL` | String? | Firebase Storage URL |
| `Notes` | String? | User notes |
| `Status` | String | Pending/In Progress/Resolved |
| `Address` | String? | Reverse geocoded address |

---

## 📞 Emergency Numbers
| Type | Number |
|------|--------|
| Medical | 123 |
| Police | 122 |
| Fire | 180 |
| Other | 16000 |

---

## 🔧 Required Permissions

**Android** (`AndroidManifest.xml`):
- `ACCESS_FINE_LOCATION`
- `CAMERA`
- `CALL_PHONE`
- `INTERNET`

**iOS** (`Info.plist`):
- `NSLocationWhenInUseUsageDescription`
- `NSCameraUsageDescription`
- `NSPhotoLibraryUsageDescription`
