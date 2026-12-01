# pages_demo

A clean Material 3 Flutter app with **Home**, **About**, and **Contact** pages, adaptive navigation (`NavigationRail` on wide screens and `NavigationBar` on compact screens) synced with in-page buttons, live Light/Dark and accent color theming, an interactive image gallery with zoom preview, an expandable FAQ, and a validated contact form with session message history.

## Run

```bash
cd pages_demo-main
flutter pub get
flutter run
```

To also generate native mobile/desktop platform runners (such as `android` or `ios`), run:

```bash
flutter create .
flutter pub get
flutter run
```

## Test

```bash
flutter analyze
flutter test
```
