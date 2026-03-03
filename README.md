<div align="center">

<img src="https://img.shields.io/badge/Flutter-3.x-02569B?style=for-the-badge&logo=flutter&logoColor=white"/>
<img src="https://img.shields.io/badge/Dart-3.x-0175C2?style=for-the-badge&logo=dart&logoColor=white"/>
<img src="https://img.shields.io/badge/Amazon%20Appstore-Published-FF9900?style=for-the-badge&logo=amazon&logoColor=white"/>
<img src="https://img.shields.io/badge/Platform-Android%20%7C%20iOS-lightgrey?style=for-the-badge&logo=android&logoColor=white"/>
<img src="https://img.shields.io/badge/Category-AgriTech-4CAF50?style=for-the-badge"/>

<br/><br/>


# 🌿 EcoCrops
### Smart Crop Compass — AI-Powered Agri-Tech Mobile App

> **A cross-platform Flutter application empowering farmers and agronomists with intelligent crop guidance, real-time agricultural insights, and eco-conscious farming tools — now live on the Amazon Appstore.**

<br/>

[![Amazon Appstore](https://img.shields.io/badge/📲%20Download%20on-Amazon%20Appstore-FF9900?style=for-the-badge&logo=amazon)](https://www.amazon.com/appstore)
[![GitHub stars](https://img.shields.io/github/stars/KSRAKUL/EcoCrops?style=social)](https://github.com/KSRAKUL/EcoCrops)
[![LinkedIn](https://img.shields.io/badge/LinkedIn-KSRAKUL-0077B5?style=social&logo=linkedin)](https://www.linkedin.com/in/ksrakul)

</div>


## 🔍 Overview

**EcoCrops** is a cross-platform mobile application built with **Flutter & Dart** that serves as an intelligent crop compass for modern farmers, agricultural students, and agronomists. The app bridges the gap between traditional farming knowledge and modern technology — delivering smart crop recommendations, real-time weather integration, eco-farming guidance, and field management tools all in one lightweight, offline-capable mobile application.

With a focus on **sustainable agriculture**, EcoCrops helps users make data-driven decisions about crop selection, soil health, seasonal planning, and eco-friendly farming practices — right from their Android or iOS device.

---

## 🚀 Published on Amazon Appstore

<div align="center">

> 🎉 **EcoCrops is officially published on the Amazon Appstore!**
> Available for Android devices and Kindle Fire tablets.

[![Download on Amazon Appstore](https://img.shields.io/badge/📲%20Get%20it%20on-Amazon%20Appstore-FF9900?style=for-the-badge&logo=amazon&logoColor=white)](https://www.amazon.com/appstore)

</div>

| Platform | Store | Status |
|----------|-------|--------|
| 📱 Android | Amazon Appstore | ✅ Live |
| 🔥 Kindle Fire | Amazon Appstore | ✅ Live |

---

## ✨ Key Features

| Feature | Description |
|---------|-------------|
| 🧭 **Crop Compass** | Smart crop recommendation engine based on soil, season & region |
| 🌦️ **Weather Integration** | Real-time weather data with crop-specific impact analysis |
| 🌱 **Eco Farming Guide** | Sustainable and eco-conscious farming best practices |
| 📊 **Crop Health Tracker** | Monitor growth stages and field conditions |
| 🗓️ **Seasonal Planner** | Crop calendar with planting, watering, and harvest schedules |
| 🔔 **Smart Alerts** | Push notifications for weather changes and crop milestones |
| 📴 **Offline Support** | Core functionality available without internet connectivity |
| 🌍 **Multi-Region Support** | Crop data tailored for multiple agro-climatic zones |
| 🎨 **Clean Material UI** | Intuitive, accessible interface designed for field use |

---

## 🏗️ App Architecture

EcoCrops follows the **MVVM (Model-View-ViewModel)** architectural pattern with clean separation of concerns across the data, domain, and UI layers:

```
┌──────────────────────────────────────────────────────────────┐
│                    ECOCROPS ARCHITECTURE                     │
│                                                              │
│  ┌──────────────────────────────────────────────────────┐   │
│  │                      UI LAYER                        │   │
│  │   Screens · Widgets · Themes · Navigation            │   │
│  └────────────────────┬─────────────────────────────────┘   │
│                       │                                      │
│  ┌────────────────────▼─────────────────────────────────┐   │
│  │                  VIEW MODEL LAYER                     │   │
│  │   State Management · Business Logic · Controllers    │   │
│  └────────────────────┬─────────────────────────────────┘   │
│                       │                                      │
│  ┌────────────────────▼─────────────────────────────────┐   │
│  │                   DATA LAYER                         │   │
│  │   Repositories · APIs · Local Storage · Models       │   │
│  └──────────────────────────────────────────────────────┘   │
│                                                              │
│  ┌──────────┐  ┌──────────┐  ┌──────────┐  ┌────────────┐  │
│  │ Weather  │  │  Crop    │  │  Local   │  │   Push     │  │
│  │   API    │  │  DB      │  │  Cache   │  │   Notif.   │  │
│  └──────────┘  └──────────┘  └──────────┘  └────────────┘  │
└──────────────────────────────────────────────────────────────┘
```

---

## 📁 Project Structure

```
EcoCrops/
│
├── 📁 .vscode/                        # VSCode workspace settings
│
├── 📁 crop_compass/                   # Main Flutter application package
│   │
│   ├── 📁 android/                    # Android platform-specific code
│   │   ├── app/                       # Android app module
│   │   └── build.gradle               # Android build configuration
│   │
│   ├── 📁 ios/                        # iOS platform-specific code
│   │   └── Runner/                    # iOS runner project
│   │
│   ├── 📁 lib/                        # Core Dart/Flutter source code
│   │   ├── 📁 models/                 # Data models (Crop, Weather, Farm, etc.)
│   │   ├── 📁 screens/                # UI screens & pages
│   │   │   ├── home_screen.dart
│   │   │   ├── crop_compass_screen.dart
│   │   │   ├── weather_screen.dart
│   │   │   ├── planner_screen.dart
│   │   │   └── eco_guide_screen.dart
│   │   ├── 📁 widgets/                # Reusable UI components
│   │   ├── 📁 services/               # API & data services
│   │   │   ├── weather_service.dart
│   │   │   └── crop_service.dart
│   │   ├── 📁 providers/              # State management (ChangeNotifier/Riverpod)
│   │   ├── 📁 utils/                  # Helper functions & constants
│   │   └── main.dart                  # App entry point
│   │
│   ├── 📁 assets/                     # Images, icons, and data files
│   │   ├── 📁 images/
│   │   ├── 📁 icons/
│   │   └── 📁 data/                   # Crop & farming JSON datasets
│   │
│   ├── 📁 test/                       # Unit & widget tests
│   │
│   └── pubspec.yaml                   # Flutter dependencies & metadata
│
└── 📄 README.md                       # Project documentation
```

---

## 📲 Installation & Setup

### Prerequisites

- [Flutter SDK](https://flutter.dev/docs/get-started/install) (3.x or above)
- [Dart SDK](https://dart.dev/get-dart) (3.x or above)
- Android Studio / VS Code with Flutter extension
- Android Emulator or physical device

### Step 1: Clone the Repository

```bash
git clone https://github.com/KSRAKUL/EcoCrops.git
cd EcoCrops/crop_compass
```

### Step 2: Install Dependencies

```bash
flutter pub get
```

### Step 3: Run the App

```bash
# Run on connected Android device or emulator
flutter run

# Run on iOS simulator
flutter run -d ios

# Build release APK
flutter build apk --release

# Build App Bundle (for store submission)
flutter build appbundle --release
```

### Step 4: Run Tests

```bash
flutter test
```

---

## 🚀 Usage

Once launched, EcoCrops walks the user through a clean onboarding flow:

```
App Launch
    │
    ▼
Onboarding / Location Setup
    │
    ▼
Home Dashboard
    ├── 🧭 Crop Compass   → Enter soil type, region, season
    │                       → Get smart crop recommendations
    │
    ├── 🌦️ Weather Hub    → Real-time local weather
    │                       → Crop-specific weather alerts
    │
    ├── 🗓️ Planner        → Set planting & harvest schedules
    │                       → Get timely reminders
    │
    └── 🌱 Eco Guide      → Browse sustainable farming practices
                            → Save & bookmark guides offline
```

---

## 🛠️ Tech Stack

| Category | Technology |
|----------|-----------|
| **Framework** | Flutter 3.x |
| **Language** | Dart 3.x |
| **State Management** | Provider / ChangeNotifier |
| **Local Storage** | SharedPreferences / Hive |
| **Weather Data** | OpenWeatherMap API |
| **UI Components** | Material Design 3 |
| **Notifications** | Flutter Local Notifications |
| **Maps & Location** | Geolocator |
| **Build & Deploy** | Flutter Build · Amazon Appstore |
| **IDE** | VS Code / Android Studio |

---

## 🔭 Future Roadmap

- [ ] 🤖 Integrate **AI-based crop disease detection** from camera images
- [ ] 📡 Add **IoT sensor integration** for soil moisture & temperature
- [ ] 🌐 Expand to **Google Play Store** and **Apple App Store**
- [ ] 🌍 Add **multi-language support** (Tamil, Hindi, Telugu & more)
- [ ] 📈 **Farm analytics dashboard** with yield tracking charts
- [ ] 🛒 **Marketplace feature** for connecting farmers to buyers
- [ ] ☁️ **Cloud sync** for multi-device farm data access
- [ ] 🗺️ **GPS field mapping** for land boundary and crop zone management

---

## 🤝 Contributing

Contributions are welcome! Please follow these steps:

1. **Fork** the repository
2. **Create** a feature branch: `git checkout -b feature/your-feature`
3. **Commit** your changes: `git commit -m 'Add feature'`
4. **Push** to the branch: `git push origin feature/your-feature`
5. **Open** a Pull Request

---

## 👨‍💻 Author

<div align="center">

**KSRAKUL**

[![LinkedIn](https://img.shields.io/badge/LinkedIn-Connect-0077B5?style=for-the-badge&logo=linkedin&logoColor=white)](https://www.linkedin.com/in/ksrakul)
[![GitHub](https://img.shields.io/badge/GitHub-KSRAKUL-181717?style=for-the-badge&logo=github)](https://github.com/KSRAKUL)
[![Amazon Appstore](https://img.shields.io/badge/Amazon%20Appstore-Published-FF9900?style=for-the-badge&logo=amazon&logoColor=white)](https://www.amazon.com/appstore)

*If this project helped you, please ⭐ star the repository on GitHub!*

---

**Made with ❤️ for sustainable farming and AgriTech innovation**

`Flutter` · `Dart` · `AgriTech` · `Sustainable Farming` · `Amazon Appstore` · `Mobile Development`

</div>
