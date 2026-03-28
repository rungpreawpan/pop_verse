# PopVerse

T-POP Subscription App built with Flutter, Firebase, and GetX.

## Features

- **Authentication** - Register, login, logout with Firebase Auth
- **Subscription Packages** - Browse and purchase subscription packages (Basic, Standard, Premium)
- **Purchase History** - View active and expired subscriptions
- **Account Management** - View profile info and sign out
- **Persistent Login** - Stay logged in across app restarts
- **Multi-language** - English and Thai localization
- **Firestore Integration** - Real-time data storage for users, packages, and subscriptions

## Tech Stack

| Category | Technology |
|---|---|
| Framework | Flutter 3.5+ |
| State Management | GetX |
| Authentication | Firebase Auth |
| Database | Cloud Firestore |
| Fonts | Google Fonts (Kanit) |
| Loading Effects | Shimmer |

## Project Structure

```
lib/
├── constant/             # App colors, theme, routes, environment config
├── localization/         # EN/TH translations
├── utils/                # Date formatter utility
├── views/
│   ├── auth/             # Login, Register, Account pages
│   │   ├── components/   # Auth form, header, text field, menu button
│   │   └── controller/   # AuthController
│   └── subscription/     # Package, History pages
│       ├── components/   # Package card, history card, dialogs, etc.
│       ├── controller/   # PackageController, HistoryController
│       └── model/        # PackageModel, HistoryModel
├── widgets/              # Reusable widgets (button, text, card, etc.)
├── firebase_options.dart # FlutterFire CLI generated config
└── main.dart             # App entry point
```

## Getting Started

### Prerequisites

- Flutter SDK 3.5+
- Firebase project with Auth and Firestore enabled
- Android Studio / VS Code

### Setup

1. **Clone the repository**

```bash
git clone <repository-url>
cd tpop_platform
```

2. **Install dependencies**

```bash
flutter pub get
```

3. **Firebase Configuration**

The app uses FlutterFire CLI with **flavor-specific** config files:

| Flavor | Android | iOS | Dart |
|---|---|---|---|
| staging | `android/app/src/staging/google-services.json` | `ios/Runner/GoogleService-Info.plist` | `lib/firebase_options_staging.dart` |
| prod | `android/app/src/prod/google-services.json` | `ios/Runner/GoogleService-Info.plist` | `lib/firebase_options_prod.dart` |

To reconfigure for your own Firebase project:

```bash
flutterfire configure
```

4. **Firebase Console Setup**

- Enable **Email/Password** sign-in method in Authentication
- Create **Firestore Database** (packages are auto-seeded on first launch)
- Add your app's **SHA-1** fingerprint in Project Settings (required for Android Auth)

Get your SHA-1:

```bash
cd android && ./gradlew signingReport
```

5. **Run the app**

```bash
flutter run
```

## Environment Configuration

The app supports two environments using **Android productFlavors** and **dart-define**:

| Flavor | App ID Suffix | Firebase Project | API Base URL |
|---|---|---|---|
| `staging` (default) | `.staging` | `tpop-application` | `https://staging-api.popverse.app` |
| `prod` | _(none)_ | `popverse-prod` | `https://api.popverse.app` |

```bash
# Run staging
flutter run --flavor staging --dart-define=FLAVOR=staging

# Run production
flutter run --flavor prod --dart-define=FLAVOR=prod

# Build APK
flutter build apk --flavor staging --dart-define=FLAVOR=staging
flutter build apk --flavor prod --dart-define=FLAVOR=prod
```

## Firestore Structure

```
packages/                     # Subscription packages (auto-seeded)
  {packageId}/
    nameKey, descriptionKey, price, benefits[], accentHex,
    durationMonths, isBestValue, isPopular

users/                        # User profiles
  {uid}/
    uid, name, email, currentPackageId, subscriptionStatus,
    createdAt, updatedAt

    subscriptions/            # Purchase history
      {subscriptionId}/
        packageId, packageName, price, purchaseDate,
        expiryDate, status, paymentMethod
```

## Routes

| Route | Page | Description |
|---|---|---|
| `/login` | LoginPage | Email/password sign in |
| `/register` | RegisterPage | New account registration |
| `/purchase-package` | PurchasePackagePage | Browse subscription packages |
| `/purchase-history` | PurchaseHistoryPage | Active and expired subscriptions |
| `/account` | AccountPage | User profile and sign out |

## Testing

The project includes unit tests and widget tests using `flutter_test`, `fake_cloud_firestore`, and `firebase_auth_mocks`.

```bash
# Run all tests
flutter test

# Run with coverage
flutter test --coverage
```

### Test Coverage

| Category | File | Tests |
|---|---|---|
| **Utils** | `date_formatter_test.dart` | 11 |
| **Models** | `package_model_test.dart` | 12 |
| **Models** | `history_model_test.dart` | 12 |
| **Controllers** | `auth_controller_test.dart` | 5 |
| **Controllers** | `package_controller_test.dart` | 4 |
| **Controllers** | `history_controller_test.dart` | 9 |
| **Widgets** | `custom_text_test.dart` | 10 |
| **Widgets** | `custom_button_test.dart` | 5 |
| **Widgets** | `custom_back_button_test.dart` | 3 |
| | **Total** | **75** |

## App Icon

Generated using `flutter_launcher_icons` from `assets/logo/app_logo.png`:

```bash
flutter pub run flutter_launcher_icons
```

## License

This project is proprietary. All rights reserved.
