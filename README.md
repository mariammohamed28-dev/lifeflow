# LifeFlow 🩸

![LifeFlow donor and institution dashboards](screenshots/banner.png)

LifeFlow is a Flutter app for blood donation requests in Egypt.
Donors can search by blood type and open request details from
notifications. Verified hospitals and blood banks can publish
requests and track their own posts.

**Primary platform:** Android

**Stack:** Flutter, Dart, Cubit and Firebase

---

## App Preview

### Splash Screen & Onboarding

<p align="center">
  <img src="screenshots/splash.webp" width="22%" alt="LifeFlow splash screen">
  <img src="screenshots/onboarding.png" width="73%" alt="Onboarding preview">
</p>

### Authentication, Blood Banks & Search

![Sign-in, blood donation centers and search](screenshots/discovery.png)

### Blood Requests & Notifications

<p align="center">
  <img src="screenshots/feeds.png" width="48%" alt="Institution and donor request feeds">
  <img src="screenshots/alerts.png" width="48%" alt="Notification inbox and request details">
</p>

### Creating a Request and Exploring Services

<p align="center">
  <img src="screenshots/request.png" width="47%" alt="Creating a blood request">
  <img src="screenshots/services.png" width="47%" alt="Donation services">
</p>

### Light & Dark Mode

![Theme preferences](screenshots/themes.png)

> The previews use demo data. The three-phone mockups
> contain shortened text.

---

## Features

### Authentication

- Email and password registration
- Email verification
- User login and logout
- Password reset
- Persistent authentication

### Donor Features

- Browse the latest blood requests
- Search for requests by blood type
- View blood request details
- View personal profile information
- Explore blood donation centers
- Browse ambulance service listings
- Access the blood compatibility guide
- View in-app notifications

### Hospital & Blood Bank Features

- Verified institution access
- Role-based home dashboard
- Create and publish blood requests
- Specify the required blood type
- Specify the number of units needed
- Select an urgency level
- Set an optional deadline
- Add additional donation instructions
- View previously published requests

### Notifications

- Firebase Cloud Messaging integration
- Local notification handling
- Foreground and background notification handling
- Firestore notification storage
- Navigation from notifications to request details

### User Interface

- Light and dark themes
- Responsive layouts
- Reusable widgets
- Role-based bottom navigation
- Loading, error and empty states
- Form validation

---

## Technology Stack

| Technology | Purpose |
|---|---|
| Flutter | Mobile application development |
| Dart | Programming language |
| Flutter Bloc / Cubit | State management |
| Firebase Authentication | User authentication |
| Cloud Firestore | Cloud database |
| Firebase Cloud Messaging | Push notifications |
| Cloud Functions | Backend notification processing |
| TypeScript | Cloud Functions development |
| GetIt | Dependency injection |
| GoRouter | Navigation and routing |
| SharedPreferences | Local preferences |
| RxDart | Reactive stream management |
| Flutter ScreenUtil | Responsive UI |
| Flutter SVG | SVG rendering |
| Flutter Local Notifications | Local notification handling |

---

## Architecture

LifeFlow follows a feature-based project structure with
Cubit state management and repository-based data access.

The application separates UI presentation, business logic
and data access responsibilities.

- **Presentation Layer** — Screens and reusable widgets.
- **Logic Layer** — Cubits, states and feature logic.
- **Data Layer** — Models, repositories and data sources.
- **Core Layer** — Shared services, routing, themes and utilities.

### Project Structure

```text
lib/
├── core/
│   ├── database/
│   ├── enums/
│   ├── helpers/
│   ├── logic/
│   ├── models/
│   ├── routing/
│   ├── services/
│   ├── theming/
│   └── widgets/
│
├── features/
│   ├── ambulance/
│   ├── blood_donate_organization/
│   ├── blood_request/
│   ├── blood_request_details/
│   ├── compatibility/
│   ├── create_request/
│   ├── faq/
│   ├── forgot_password/
│   ├── home/
│   ├── login/
│   ├── notifications/
│   ├── on_boarding/
│   ├── profile/
│   ├── search/
│   ├── sign_up/
│   └── splash/
│
├── lifeflow.dart
└── main.dart
```

The structure above highlights the main application modules.

---

## State Management

LifeFlow uses Cubit from the `flutter_bloc` package
to manage application state and business logic.

The application handles asynchronous operations through
loading, success, failure and empty states.

Examples include:

- `SignUpCubit`
- `LoginCubit`
- `HomeCubit`
- `SearchCubit`
- `ProfileCubit`
- `CreateBloodRequestCubit`
- `NotificationsCubit`
- `ThemeCubit`

---

## Role-Based Access Control

LifeFlow provides different permissions based on
the authenticated account type.

| Feature | Donor | Hospital | Blood Bank |
|---|:---:|:---:|:---:|
| Login | ✅ | ✅ | ✅ |
| View blood requests | ✅ | ✅ | ✅ |
| Search by blood type | ✅ | ✅ | ✅ |
| Create blood requests | ❌ | ✅* | ✅* |
| View own institution requests | ❌ | ✅* | ✅* |
| Donor profile | ✅ | ❌ | ❌ |
| Blood compatibility guide | ✅ | ✅ | ✅ |
| Light and dark themes | ✅ | ✅ | ✅ |

\* Requires a verified institution account.

Institution permissions are managed through the
`account_access` collection in Cloud Firestore.

An administrator grants institution access.

Application users cannot grant themselves institution
permissions through the client application.

---

## Firebase Database Structure

```text
users/{uid}

users/{uid}/private/profile

users/{uid}/notification_reads/{notificationId}

account_access/{uid}

requests/{requestId}

notifications/{notificationId}
```

### Main Collections

| Collection | Responsibility |
|---|---|
| users | User account information |
| account_access | Institution roles and permissions |
| requests | Blood request documents |
| notifications | In-app notification documents |

Cloud Firestore Security Rules control access to these
collections.

---

## Blood Request Model

A blood request contains the following fields.

| Field | Type |
|---|---|
| id | String |
| hospitalName | String |
| bloodType | String |
| numberOfUnits | Integer |
| location | String |
| date | String |
| notes | String |
| status | String |
| urgency | String |
| institutionType | String |
| contactPhone | String |
| createdBy | String |
| neededBy | Timestamp or null |
| timestamp | Timestamp or null |
| updatedAt | Timestamp or null |

### Supported Urgency Levels

| Level | Description |
|---|---|
| 🟢 Normal | Standard blood request |
| 🟠 Urgent | High-priority blood request |
| 🔴 Critical | Critical-priority blood request |

### Supported Blood Types

| Positive | Negative |
|---|---|
| A+ | A- |
| B+ | B- |
| AB+ | AB- |
| O+ | O- |

---

## Notifications Workflow

1. A verified institution submits a blood request.
2. The application writes the request and its notification
   using a Firestore batch.
3. A Cloud Function checks whether the notification
   document already exists.
4. A notification creation trigger processes the FCM message.
5. A push message is sent to the `all_users` topic
   outside the emulator environment.
6. Subscribed devices can receive the notification.
7. Tapping a notification opens the corresponding
   blood request details.

Actual push notification delivery requires a configured
Firebase project, deployed Cloud Functions and a
compatible device.

---

## Getting Started

### Prerequisites

- Flutter SDK compatible with pubspec.lock
- Dart SDK
- Android SDK
- Android Studio or Visual Studio Code
- Firebase CLI
- FlutterFire CLI
- Node.js 24
- Git

### 1. Clone the Repository

```bash
git clone https://github.com/mariammohamed28-dev/lifeflow.git
cd lifeflow
```

### 2. Install Dependencies

```bash
flutter pub get
```

### 3. Configure Firebase

Create a separate Firebase development project.

Configure the following services as required.

- Firebase Authentication
- Email and password authentication
- Cloud Firestore
- Firebase Cloud Messaging
- Cloud Functions for online notification processing

Install the FlutterFire CLI.

```bash
dart pub global activate flutterfire_cli
```

Log in to Firebase.

```bash
firebase login
```

Configure the Flutter application.

```bash
flutterfire configure --platforms=android
```

Android application ID:

```text
com.example.lifeflow
```

Ensure that the generated Firebase configuration
files exist locally.

```text
lib/firebase_options.dart
android/app/google-services.json
```

Firebase client configuration files are excluded
from version control.

FlutterFire may add project identifiers to `firebase.json`. Review the diff before committing. Keep the Functions, emulator and Firestore sections.

---

## Cloud Functions Setup

Install the required dependencies.

```bash
npm --prefix functions ci
```

Build the TypeScript source.

```bash
npm --prefix functions run build
```

Cloud Functions source files are located in:

```text
functions/src/
```

---

## Firebase Emulator Setup

Start the Firebase Emulator Suite.

Replace `YOUR_DEV_PROJECT_ID` with your Firebase
development project ID.

```bash
firebase emulators:start --project YOUR_DEV_PROJECT_ID --only "auth,firestore,functions"
```

Connect an Android device with USB debugging enabled.

Open a second terminal and run:

```bash
adb reverse tcp:9099 tcp:9099
adb reverse tcp:8080 tcp:8080
```

Run the application in emulator mode.

```bash
flutter run --debug --dart-define=USE_FIREBASE_EMULATORS=true
```

### Emulator Ports

| Service | Port |
|---|---|
| Authentication | 9099 |
| Firestore | 8080 |
| Functions | 5001 |
| Emulator UI | 4000 |

Open the [Firebase Emulator UI](http://127.0.0.1:4000).

The Functions emulator skips actual push delivery.

Real FCM delivery should be verified separately
using a configured development project and device.

---

## Test Accounts

### Donor Account

Create a donor account using the registration screen.

Use the verification link provided by the Authentication
emulator to verify the test email address.

### Institution Account

Create a second verified test account.

Create an `account_access` document using the
account's UID through the Firestore Emulator UI.

Document path:

```text
account_access/{uid}
```

### Hospital Example

```json
{
  "role": "hospital",
  "isVerified": true,
  "organizationName": "Demo Hospital",
  "location": "Demo City",
  "contactPhone": "00000000000"
}
```

### Blood Bank Example

```json
{
  "role": "bloodBank",
  "isVerified": true,
  "organizationName": "Demo Blood Bank",
  "location": "Demo City",
  "contactPhone": "00000000000"
}
```

Use fictional accounts and organization details
for testing.

---

## Running the Application

To use the configured online Firebase services:

```bash
flutter run
```

To use Firebase emulators:

```bash
flutter run --debug --dart-define=USE_FIREBASE_EMULATORS=true
```

---

## Testing

Run static analysis.

```bash
flutter analyze
```

Run the unit tests.

```bash
flutter test
```

The included unit tests cover:

- Default account permissions
- Hospital verification
- Blood bank verification
- Default urgency handling
- Blood request serialization
- Invalid unit count handling

Additional integration testing is required for
Firestore Security Rules and push notification delivery.

---

## Build APK

Generate a release APK.

```bash
flutter build apk --release
```

The generated APK is available at:

```text
build/app/outputs/flutter-apk/app-release.apk
```

The current Android release configuration uses
debug signing for development testing.

Production distribution requires a separate
release signing configuration.

---

## Privacy and Security

- Institution permissions are controlled through Firestore.
- Personal profile details are stored separately.
- Application clients cannot grant institution permissions.
- Request creation requires verified institution access.
- Request updates are restricted to the creating institution.
- Firebase configuration and signing credentials are
  excluded from version control.

This application is a portfolio demonstration.

Use fictional accounts and organization details.

Do not include patient information or other sensitive
personal information in blood request notes.

Signed-in accounts can read published request documents,
including organization contact information.

Directory entries are provided as sample data and
should not be relied upon for emergency assistance.

Test Firestore Security Rules before deployment.

---

## Current Limitations

- Search is limited to blood requests by blood type.
- Donor directory lookup is not implemented.
- Profile photo uploads are disabled.
- Complete request status management is not implemented.
- Older request documents may require migration.
- Android is the primary development target.

---

## Future Improvements

- Consent-based donor search
- Request status management
- Profile photo uploads
- Additional integration tests
- Request pagination
- Continuous integration

---


## Author

**Mariam Mohamed**

Flutter Developer

[GitHub @mariammohamed28-dev](https://github.com/mariammohamed28-dev)
