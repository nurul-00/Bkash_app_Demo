# bKash App UI Clone — Profile & Menu

Flutter assignment project. Implements the **Menu** and **Profile** screens
from the reference design, using **Provider** for state management, plus a
minimal Home/Splash flow so the app is runnable end-to-end.

## What's implemented

- `SplashScreen` → `HomeScreen` (top bar, quick-action grid)
- `MenuScreen` — bKash Menu (Home, Statements, Limit, Customer Service,
  bKash Map, Information Update, Discover bKash, Refer bKash App, Log out),
  opened from the Home screen's top-right icon
- `ProfileScreen` — full profile page (name/number edit, One-Tap Transaction,
  bKash NFC, Saved cards, Linked Apps, Touch/Face ID, Select Theme,
  Notification Management, Update bKash Number, Others), opened by tapping
  the avatar on the Home screen

## State management (Provider)

- `UserProvider` — name, phone, and every feature toggle on the Profile screen
- `ThemeProvider` — light/dark/system theme, driven by "Select Theme"
- `MenuProvider` — selected menu item + language toggle on the Menu screen

All three are registered once in `main.dart` via `MultiProvider` and consumed
in the screens with `context.watch<T>()` / `context.read<T>()`.

## How to open and run in Android Studio

1. **Unzip** this project anywhere on your computer.
2. Open a terminal **inside the unzipped `bkash_app` folder** and run:
   ```
   flutter create .
   ```
   This is important — it regenerates the `android/` (and `ios/`) platform
   files to exactly match the Flutter SDK version installed on your machine
   (Gradle wrapper jar, `local.properties`, etc.), without touching any of
   the Dart code in `lib/`.
3. Then run:
   ```
   flutter pub get
   ```
4. Open **Android Studio** → `Open` → select the `bkash_app` folder.
5. Let Gradle sync finish, pick a device/emulator, and press **Run ▶**.

If you don't have the Flutter SDK / `flutter` command set up yet, install it
first from https://docs.flutter.dev/get-started/install, then follow the
steps above.

## Project structure

```
lib/
  constants/app_colors.dart
  providers/
    user_provider.dart
    theme_provider.dart
    menu_provider.dart
  screens/
    splash_screen.dart
    home_screen.dart
    menu_screen.dart
    profile_screen.dart
  widgets/settings_tile.dart
  main.dart
```
