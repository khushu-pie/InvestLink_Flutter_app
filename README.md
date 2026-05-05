<<<<<<< HEAD
# 📈 InvestLink

> A smart, offline-first Flutter app that gives **personalized investment recommendations** based on your age, risk appetite, and investment timeline — with a built-in ROI calculator and financial education hub.

---

## 📱 Overview

**InvestLink** is a personal finance advisory mobile application built with Flutter. It guides users through a simple questionnaire and generates tailored investment strategies using rule-based logic — no internet connection, no account required.

Whether you're a first-time investor or someone revisiting your financial plan, InvestLink helps you understand **where to put your money** based on **who you are** and **what you want**.

---

## ✨ Features

| Feature | Description |
|---|---|
| 🎯 Personalized Recommendations | Investment advice based on age, risk level, and timeline |
| 💰 ROI Calculator | Estimates 1-year returns based on your risk profile |
| 📚 Market Info Hub | Learn about Mutual Funds, Stocks, FDs, and Crypto |
| 🎨 Theme Switcher | Switch between Light, Dark, and Teal themes dynamically |
| ✅ Form Validation | Smart validation with user-friendly error messages |
| 📴 Fully Offline | No API calls, no backend, no data stored |

---

## 🖥️ App Flow

```
App Launch
    │
    ▼
┌─────────────────────────────────────────┐
│         InvestLink Dashboard            │
│  ┌─────────────────────────────────┐    │
│  │  1. Enter your age              │    │
│  │  2. Select risk capacity        │    │
│  │     ☐ Low  ☐ Moderate  ☐ High  │    │
│  │  3. Choose investment timeline  │    │
│  │     ◉ Upto 6 months            │    │
│  │     ○ 6 months - 2 years       │    │
│  │     ○ 2 - 5 years              │    │
│  │     ○ Above 5 years            │    │
│  └─────────────────────────────────┘    │
│         [Get Recommendations]           │
└─────────────────────────────────────────┘
    │
    ▼
┌─────────────────────────────────────────┐
│         Your Recommendations            │
│  • Profile summary (age/risk/timeline)  │
│  • 3 tailored investment strategies     │
│  • ROI Calculator → Enter amount        │
│    → See estimated 1-year return        │
└─────────────────────────────────────────┘
```

---

## 🧠 Recommendation Logic

The app uses **rule-based logic** to map user inputs to investment strategies:

### By Age
| Age Group | Strategy |
|---|---|
| Under 30 | High-growth options — Stocks, ETFs (long recovery horizon) |
| 30 – 50 | Balanced — Equities for growth + Debt for stability |
| Above 50 | Capital preservation — Bonds, FDs, Senior Citizen schemes |

### By Risk Preference
| Risk Level | Suggested Instruments |
|---|---|
| 🔴 High | Direct Equity, Small-Cap Funds, Sectoral Funds, Crypto |
| 🟡 Moderate | Index Funds, Large/Mid-Cap Mutual Funds, Corporate Bonds |
| 🟢 Low | Govt Bonds, Bank FDs, Post Office Schemes, Gold |

### By Investment Timeline
| Timeline | Advice |
|---|---|
| Short-term | Liquid Funds, Short-term Debt Funds, High-yield Savings |
| Long-term | PPF, Real Estate, Long-term Equity Funds |

### ROI Rate Applied
| Risk Level | Annual Return (Assumed) |
|---|---|
| High | 12% |
| Moderate | 9% |
| Low | 6% |

---

## 🏗️ Architecture

```
main.dart
├── InvestLinkApp          → Root StatefulWidget (owns global theme state)
│   └── MaterialApp
│       └── MainNavigation → Bottom nav controller (IndexedStack)
│           ├── HomePage           → Input form (Tab 0)
│           ├── MarketInfoPage     → Static educational cards (Tab 1)
│           └── SettingsPage       → Theme switcher (Tab 2)
│
└── RecommendationPage     → Pushed via Navigator.push from HomePage
    ├── Profile Summary
    ├── Strategy Recommendations (rule-based)
    └── ROI Calculator
```

**State Management:** Vanilla Flutter `setState()` with callback prop drilling for theme.  
**Navigation:** `Navigator.push()` for screen transitions, `IndexedStack` for tab persistence.

---

## 🗂️ Project Structure

```
khushi/
├── lib/
│   └── main.dart              # Complete app — all screens and logic
├── android/                   # Android platform files
├── ios/                       # iOS platform files
├── web/                       # Web platform files
├── test/
│   └── widget_test.dart       # Default Flutter widget test
├── pubspec.yaml               # Dependencies & app metadata
└── README.md                  # This file
```

---

## 🧰 Tech Stack

| Technology | Role |
|---|---|
| **Flutter 3.x** | Cross-platform UI framework |
| **Dart 3.5+** | Programming language |
| **Material Design 3** | UI component library |
| `cupertino_icons` | iOS-style icon support |
| `flutter_lints` | Code quality & linting |

> **No third-party state management, no HTTP client, no database** — fully self-contained.

---

## 🚀 Getting Started

### Prerequisites
- Flutter SDK `>=3.5.0` installed — [Install Flutter](https://docs.flutter.dev/get-started/install)
- An emulator or physical device connected

### Run the App

```bash
# 1. Clone the repository
git clone https://github.com/khushu-pie/khushi.git
cd khushi

# 2. Install dependencies
flutter pub get

# 3. Run the app
flutter run
```

### Build for Release

```bash
# Android APK
flutter build apk --release

# iOS (Mac only)
flutter build ios --release
```

---

## 📋 Screens at a Glance

| Screen | Description |
|---|---|
| **Dashboard (Home)** | Input form — age, risk checkboxes, timeline radio buttons |
| **Recommendations** | Profile summary + 3 strategy tips + ROI calculator |
| **Market Info** | Expandable cards explaining Mutual Funds, Stocks, FDs, Crypto |
| **Settings** | Light / Dark / Teal theme switcher + About dialog |

---

## 🔮 Future Improvements

- [ ] Persist user profile using `SharedPreferences`
- [ ] Integrate live market data via a financial API (e.g., Alpha Vantage)
- [ ] Add visual portfolio charts using `fl_chart`
- [ ] Introduce `Riverpod` or `Bloc` for scalable state management
- [ ] Multi-language / localization support
- [ ] SIP (Systematic Investment Plan) calculator

---

## 👤 Author

**Khushi** — Built as a personal finance learning tool using Flutter.

- GitHub: [@khushu-pie](https://github.com/khushu-pie)

---

## 📄 License

This project is for educational/personal use. Feel free to fork and build on it!
=======
# InvestLink_Flutter_app
>>>>>>> 9a2d1a5c8dbaf5a27d99f5a28260bced5c0bfe05
