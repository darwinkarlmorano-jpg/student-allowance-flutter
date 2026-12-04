# Student Allowance (Flutter)

A user-friendly Material 3 student allowance app with warm ivory/forest-green colors, layered cards, soft depth shadows, and raised controls. The Dart files are separated by responsibility.

## Run in your existing Flutter app

This download is the app source (`lib/`, `pubspec.yaml`, and this guide). To keep your existing Android/iOS runner folders:

1. Back up your current project.
2. Copy the downloaded `lib/` folder into your existing Flutter project, replacing its old `lib/` folder.
3. Add the dependencies listed in this package's `pubspec.yaml` to your app's `pubspec.yaml` (or replace the dependency section while preserving your app's existing platform settings).
4. From the existing project root, run:

   ```bash
   flutter pub get
   flutter run
   ```

If you want to run this source folder as a standalone Flutter project and it does not contain platform folders such as `android/`, run `flutter create .` inside that folder first, then `flutter pub get` and `flutter run`.

## Create an account and test

1. On the login page, tap **Create an account**.
2. Enter your name, student ID, email, and a password with at least six characters; confirm the password.
3. The new local account opens the app. Log out to return to login, then sign in with that email or student ID and password.
4. Test Expenses, Bills, Subscriptions, Savings, and Profile. Items can be edited by tapping them; a row's `⋮` menu has paid/unpaid and delete actions where applicable.

This demo keeps one account and app data on this device using local preferences. A salted password hash is stored, but this is not production-grade authentication; do not use a sensitive or reused password. No online database, account recovery, or push notifications are configured.

## Main features

- Home dashboard with current allowance balance and recent activity.
- Expenses: add, edit, category-filter, and delete.
- Bills/subscriptions: add, edit, filter, mark paid/unpaid, and delete.
- Savings goals: create goals, deposit savings, view progress, and delete.
- Profile: edit name, student ID, and monthly allowance.
- Local notification preference toggle, about screen, and log out.

## Project structure

```text
lib/
  main.dart                  App entry point
  app_theme.dart             Shared colors and visual theme
  models/
    allowance_record.dart    Expense, bill, subscription model
    savings_goal.dart        Savings goal model
  services/
    app_data.dart            Local data and persistence
    auth_service.dart         Local registration and sign-in
  screens/
    login_screen.dart        Sign-in form
    register_screen.dart     Create-account form
    main_shell.dart          Bottom navigation
    feature_pages.dart       Dashboard, lists, savings, profile, settings
  widgets/
    app_widgets.dart         Reusable cards, rows, and dialogs
```
