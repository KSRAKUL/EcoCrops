# EcoCrops

EcoCrops is a Flutter app that helps farmers and students in Tamil Nadu see which crops suit their district in each season, check the weather, and learn sustainable farming practices.

It is published on the Amazon Appstore for Android devices.

![EcoCrops screens: districts, crops, weather, guides and quiz](docs/images/overview.png)

## Features

- **District crop guide.** 38 districts and 47 crops, grouped by Kharif, Rabi and Zaid season. Each crop lists soil type, growing time, estimated cost and a short description.
- **Search by district or crop.** Type "Madurai" to open a district, or "Turmeric" to see every district that lists it.
- **Current season.** The home screen shows the cropping season for today's date.
- **Weather.** Temperature, humidity, wind and conditions for any district or Indian city, also available directly from a district page.
- **Offline support.** Crop data, guides and the quiz are bundled with the app. Weather falls back to the last saved reading, then to typical district values, and says which one is shown.
- **Farming academy.** Five step-by-step guides (compost, drip irrigation, pest control, soil preparation, crop rotation) and a ten-question quiz that remembers your best score.

## Workflow

![Application workflow](docs/images/workflow.png)

## Screens

| Splash | Districts | Search by crop | District crops |
| --- | --- | --- | --- |
| ![Splash screen](docs/screenshots/01-splash.png) | ![District list](docs/screenshots/02-districts.png) | ![Districts that grow turmeric](docs/screenshots/03-search.png) | ![Crops by season](docs/screenshots/04-crops.png) |

| Weather | Guides | Quiz |
| --- | --- | --- |
| ![Live weather](docs/screenshots/05-weather.png) | ![Farming guides](docs/screenshots/06-guides.png) | ![Farming quiz](docs/screenshots/07-quiz.png) |

Screenshots are from the web build at phone size.

## Getting started

You need the [Flutter SDK](https://docs.flutter.dev/get-started/install) (developed with 3.27.1) and an Android device, emulator or Chrome.

```bash
git clone https://github.com/KSRAKUL/EcoCrops.git
cd EcoCrops/crop_compass
flutter pub get
```

Live weather needs a free [OpenWeatherMap](https://openweathermap.org/api) key. Copy `env.example.json` to `env.json`, put your key in it, then run:

```bash
flutter run --dart-define-from-file=env.json
```

`env.json` is ignored by Git. Without a key, `flutter run` still works and weather shows typical district values.

### Build and test

```bash
flutter analyze
flutter test
flutter build apk --release --dart-define-from-file=env.json
```

## Project structure

```
EcoCrops/
├── docs/                     Screenshots and workflow diagram
└── crop_compass/             Flutter application
    ├── assets/data/          District and crop dataset (JSON)
    ├── lib/
    │   ├── main.dart         Entry point
    │   ├── app.dart          Root widget and dependencies
    │   ├── core/theme/       Colours and component styles
    │   ├── data/
    │   │   ├── content/      Guides, quiz questions, district climate values
    │   │   ├── models/       District, crop, season, weather, academy
    │   │   ├── repositories/ Crop dataset and quiz score storage
    │   │   └── services/     Weather lookup, caching and fallback
    │   └── features/         Splash, home, districts, weather, academy
    └── test/                 Unit and widget tests
```

## Technology

| Area | Used |
| --- | --- |
| Framework | Flutter, Dart, Material 3 |
| Weather | OpenWeatherMap current weather API through `http` |
| Local storage | `shared_preferences` |
| Search suggestions | `string_similarity` |

## Data note

Crop costs, durations and typical weather values are approximate. Confirm them with a local agriculture office before making planting decisions.

## Author

KSRAKUL: [GitHub](https://github.com/KSRAKUL), [LinkedIn](https://www.linkedin.com/in/ksrakul)
