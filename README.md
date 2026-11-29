<div align="center">
  <img src="assets/images/app_launcher_icon.png" alt="PocketTrack app icon" width="140" />
  <h1>PocketTrack</h1>
  <p><strong>A simple personal finance tracker for students.</strong></p>
  <p>Record income and expenses, track balances across accounts, and keep category budgets in view.</p>
</div>

---

## About

PocketTrack is a Flutter mobile app for keeping everyday money organized. It brings transactions, account balances, category budgets, and daily summaries into one place, with a short financial advice section for users who want to build better money habits.

## Features

- **Dashboard:** Review your account balances and recent financial activity.
- **Income and expenses:** Record transactions with an amount, account, category, label, notes, and date.
- **Multiple accounts:** Track activity for Cash, Visa, and Mastercard.
- **Category budgets:** Set and review spending limits for categories such as food, transport, health, clothing, gifts, donations, beauty, and home.
- **Daily summaries:** Group earning and expense totals by date and account.
- **Money advice:** Browse bite-sized lessons about budgeting, saving, and financial planning.
- **Account access:** Sign in with Firebase Authentication and keep user data in Cloud Firestore.

## Built with

| Area | Technology |
| --- | --- |
| App | Flutter, Dart |
| Backend | Firebase Authentication, Cloud Firestore |
| UI and charts | FlutterFlow-generated components, `fl_chart` |

## How it works

```mermaid
flowchart LR
    User[User] --> App[PocketTrack Flutter app]
    App --> Auth[Firebase Authentication]
    App --> Data[(Cloud Firestore)]
    Data --> Transactions[Transactions]
    Data --> Summaries[Daily summaries]
    Data --> Budgets[User budgets and account balances]
```

## Run locally

### Requirements

- Flutter stable and Dart 3
- A Firebase project with Authentication and Cloud Firestore enabled
- Android Studio or another configured Flutter device; Chrome can be used for web

### Setup

1. Clone the repository and install dependencies:

   ```bash
   git clone https://github.com/rlcdrc/PocketTrack.git
   cd PocketTrack
   flutter pub get
   ```

2. Connect the app to **your own** Firebase project. The web configuration is in `lib/backend/firebase/firebase_config.dart`; Android and iOS use their platform Firebase configuration files. Replace those configurations with your own Firebase app registrations.
3. Enable the authentication providers you plan to use and create a Cloud Firestore database. Set Firestore security rules so each signed-in user can only read and write their own records.
4. Start the app on a connected device or Chrome:

   ```bash
   flutter run
   ```

   To target Chrome explicitly:

   ```bash
   flutter run -d chrome
   ```

> The checked-in Firebase configuration is for the original project. Configure your own Firebase project before using a fork. Never rely on client-side app configuration as a substitute for restrictive Firestore security rules.

## Repository layout

- `lib/home_page/` — dashboard, budgets, transaction entry, advice, and navigation
- `lib/sign_inand_up/` — sign-in and account creation screens
- `lib/backend/` — Firebase initialization, Firestore access, and record models
- `lib/settings/` and `lib/morepage/` — profile, settings, and help screens
- `assets/` — app imagery, fonts, and other bundled assets

## Project status

PocketTrack is a student project built with FlutterFlow and custom Flutter code. Some screens and generated files may still be under development.