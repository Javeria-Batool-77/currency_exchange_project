# Currency Exchange Project

A cross-platform Flutter app that converts amounts between currencies using
live exchange rates from the [Open Exchange Rates](https://openexchangerates.org/) API.

## Features

- **USD to Any** — enter a USD amount and convert it to any supported currency.
- **Any to Any** — convert between any two supported currencies.
- **Live data** — exchange rates and the full currency list are fetched from the API at runtime.
- **Drawer navigation** — switch between Home and the two converters from a side menu.
- **Multi-platform** — Android, iOS, web, Windows, macOS and Linux targets included.

## Tech stack

| Area | Details |
|---|---|
| Framework | Flutter (Dart SDK `>=3.2.6 <4.0.0`) |
| Networking | [`http`](https://pub.dev/packages/http) 1.2.0 |
| Data source | Open Exchange Rates (`latest.json`, `currencies.json`) |
| UI | Material Design |

## How it works

- Rates are fetched with USD as the base currency (`latest.json?base=USD`).
- **USD to Any:** `amount × rate[target]`
- **Any to Any:** `amount ÷ rate[from] × rate[to]` (converts through USD)
- Results are rounded to 2 decimal places.

## Getting started

1. Install [Flutter](https://docs.flutter.dev/get-started/install).
2. Get a free app ID from [openexchangerates.org](https://openexchangerates.org/signup/free).
3. Copy `lib/utils/key.example.dart` to `lib/utils/key.dart` and paste your app ID in:
   ```dart
   const String key = 'YOUR_OPENEXCHANGERATES_APP_ID';
   ```
   `key.dart` is gitignored, so your key is never committed.
4. Install dependencies and run:
   ```bash
   flutter pub get
   flutter run
   ```

## Project structure

```
lib/
├── main.dart                  # App entry point and routes
├── screens/                   # Home, USD to Any, Any to Any screens
├── components/                # Reusable converter form widgets
├── functions/fetchrates.dart  # API calls and conversion math
├── models/                    # JSON models for rates and currency list
├── common/drawer.dart         # Navigation drawer
└── utils/key.example.dart     # API key template
```
