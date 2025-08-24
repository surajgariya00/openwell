# Health & Wellness Access (Flutter)

A big, web+mobile Flutter app focused on wellness access with **no backend** — uses **Hive** for local storage (journal, reminders, moods) and **dummy data** for doctors, telemedicine, and resources. Optimized for web and mobile with a calm wellness theme.

## Features

- Telemedicine (dummy video call flow) and Doctor directory
- Appointments (dummy)
- Reminders (Hive)
- Journal (Hive)
- Mood tracker (Hive)
- Wellness resources (dummy articles)
- Profile & Settings
- Responsive layout: NavigationRail on wide screens, NavigationBar on mobile
- Material 3 wellness theme (mint/teal)

## Run

1. Ensure Flutter SDK is installed.
2. Extract the ZIP.
3. (If platform folders are missing) run:
   ```bash
   flutter create .
   ```
   This generates platform-specific folders (android/ios/web/linux/macos/windows). The repo already includes `web/`.
4. Get packages:
   ```bash
   flutter pub get
   ```
5. Run:
   ```bash
   flutter run -d chrome  # for web
   flutter run -d android # for Android
   flutter run -d ios     # for iOS (on macOS)
   ```

> **Note**: We included hand-written Hive adapters so you **do not** need `build_runner`.

## Project Structure

- `lib/models/*` — Hive models (Journal, Reminder, Mood) + Doctor
- `lib/services/hive_service.dart` — Hive init and boxes
- `lib/state/app_state.dart` — App state and CRUD helpers
- `lib/widgets/*` — Reusable components and responsive scaffold
- `lib/screens/*` — Feature screens
- `lib/theme.dart` — Material 3 color system (seeded by wellness teal)

## Assets

Dummy images live in `assets/images/` and are referenced from UI. You can later replace them with real assets or network images.

## License

Use freely for your projects. Attribution appreciated.
