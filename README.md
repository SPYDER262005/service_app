<div align="center">

# 🛠️ Service App

### Your Premium On-Demand Home Services Platform

[![Flutter](https://img.shields.io/badge/Flutter-3.x-02569B?style=for-the-badge&logo=flutter&logoColor=white)](https://flutter.dev)
[![Dart](https://img.shields.io/badge/Dart-3.x-0175C2?style=for-the-badge&logo=dart&logoColor=white)](https://dart.dev)
[![License](https://img.shields.io/badge/License-MIT-green?style=for-the-badge)](LICENSE)
[![Platform](https://img.shields.io/badge/Platform-Android%20%7C%20iOS%20%7C%20Web%20%7C%20Windows-blueviolet?style=for-the-badge&logo=flutter)](https://flutter.dev/multi-platform)
[![Version](https://img.shields.io/badge/Version-1.0.0-orange?style=for-the-badge)](https://github.com/SPYDER262005/service_app/releases)

<br/>

> **Service App** is a beautifully crafted, cross-platform Flutter application that connects users with professional home service providers — from security guards and plumbers to gardeners and personal care experts. Book trusted professionals at your doorstep with just a few taps.

<br/>

[🚀 Features](#-features) • [📱 Screens](#-screens) • [🏗️ Architecture](#️-architecture) • [⚙️ Getting Started](#️-getting-started) • [📦 Dependencies](#-dependencies) • [🤝 Contributing](#-contributing)

</div>

---

## ✨ Features

### 🏠 Core Experience
| Feature | Description |
|---|---|
| 🔍 **Smart Search** | Instantly find services with intelligent filtering |
| 🗂️ **9+ Service Categories** | Security, Cleaning, Repair, Plumbing, Electric, Gardening, Painting, Laundry, Personal Care |
| 🎯 **Service Discovery** | Beautiful cards with category-specific colors and icons |
| 🛎️ **Flash Sale Banners** | Dynamic promo banners to highlight best deals |
| 🔔 **Real-time Notifications** | Payments, offers, and system-level updates |

### 📅 Booking & Scheduling
| Feature | Description |
|---|---|
| 📆 **Full Interactive Calendar** | Select any date with a full-month calendar picker |
| 👨‍🔧 **Provider Profiles** | Detailed profiles with ratings and expertise |
| 💳 **Payment Flow** | Smooth end-to-end booking and payment process |
| 🔄 **Live Tracking** | Real-time status tracking of service professionals |
| 📋 **Bookings Manager** | View, manage, and track all your bookings in one place |

### 👥 Team & Business Tools
| Feature | Description |
|---|---|
| 👥 **Team Management** | View, add, and manage 24+ service professionals |
| 📊 **Business Analytics** | Interactive charts with Month/Year filtering |
| 📈 **Project Stats** | Visual project completion and revenue insights |
| 🚪 **Gate Entry Tracker** | Log and track entry/exit of staff in real time |
| 🔐 **Security Settings** | Comprehensive account security controls |

### 👤 User Experience
| Feature | Description |
|---|---|
| 🌗 **Light & Dark Themes** | Elegant, adaptive theming powered by Material 3 |
| 🎨 **Staggered Animations** | Smooth, physics-based UI animations throughout |
| 🖼️ **Smart Avatar System** | Local avatar generation — no broken image URLs |
| 🌐 **Cross-Platform** | Works on Android, iOS, Web, Windows, Linux & macOS |
| 📱 **Responsive Layouts** | Adaptive grids for mobile, tablet, and desktop |

---

## 📱 Screens

```
📂 Service App
├── 🔐 Login Page          — Email-based user authentication & session management
├── 🏠 Home Screen         — Search, promotions, recent activities & service grid
├── 🛒 Service Screen      — Browse all available service categories
├── 📋 Service Details     — Detailed view of a specific service
├── 👨‍🔧 Provider Profile   — Professional profile with ratings and booking option
├── 📅 Booking Calendar    — Date selection with full-calendar picker
├── 💳 Payment Screen      — Secure payment confirmation flow
├── 📍 Live Tracking       — Real-time provider tracking on a map view
├── ⭐ Review Screen       — Rate and review your service experience
├── 🔍 Search Screen       — Search across all services and providers
├── 📊 Business Analytics  — Revenue, project stats with period filters
├── 📈 Project Stats       — Individual project performance breakdown
├── 👥 Members Screen      — Full team directory with add/remove actions
├── 🧑‍🤝‍🧑 My Staff Screen  — Manage your personal staff list
├── 🔔 Notifications       — All alerts: bookings, payments, system updates
├── 🆘 Support Screen      — Help center and customer support
├── 🔒 Security Settings   — Password, 2FA, and account security
└── 👤 Profile Screen      — User profile, workspace settings & preferences
```

---

## 🏗️ Architecture

```
lib/
├── main.dart                        # App entry point
├── main_wrapper.dart                # Bottom navigation & routing wrapper
├── theme.dart                       # Material 3 theme configuration (Light/Dark)
│
├── 📄 Screens (Root Level)
│   ├── home_screen.dart             # Main home with search, promo & service grid
│   ├── service_screen.dart          # Service category listing
│   ├── service_details_screen.dart  # Service detail view
│   ├── service_card.dart            # Reusable service category card
│   ├── bookings_screen.dart         # User bookings list
│   ├── bookings_manager.dart        # Booking state management
│   ├── profile_screen.dart          # User profile & settings hub
│   ├── login_page.dart              # Authentication screen
│   └── custom_bar.dart              # Custom navigation bar
│
├── 📁 screens/
│   ├── booking_calendar_screen.dart # Full interactive calendar for booking
│   ├── business_analytics_screen.dart # Revenue & analytics dashboard
│   ├── live_tracking_screen.dart    # Real-time provider tracking
│   ├── members_screen.dart          # Team members management
│   ├── my_staff_screen.dart         # Personal staff management
│   ├── notifications_screen.dart    # Notifications center
│   ├── payment_screen.dart          # Booking payment flow
│   ├── project_stats_screen.dart    # Project analytics
│   ├── provider_profile_screen.dart # Service provider detail page
│   ├── review_screen.dart           # Rating & review submission
│   ├── search_screen.dart           # Service search functionality
│   ├── security_settings_screen.dart # Security & privacy settings
│   └── support_screen.dart          # Help & support center
│
├── 📁 models/                       # Data models
├── 📁 providers/                    # State management providers
├── 📁 services/                     # API & data services
├── 📁 widgets/                      # Reusable UI components
│   ├── gate_entry_card.dart         # Staff entry/exit log card
│   └── app_avatar.dart              # Smart local avatar widget
└── 📁 utils/                        # Helpers & utilities
```

---

## ⚙️ Getting Started

### Prerequisites

Make sure you have the following installed:

- [Flutter SDK](https://docs.flutter.dev/get-started/install) `^3.x`
- [Dart SDK](https://dart.dev/get-dart) `^3.10.1`
- [Android Studio](https://developer.android.com/studio) or [VS Code](https://code.visualstudio.com/) with Flutter extension
- Git

### Installation

**1. Clone the repository**
```bash
git clone https://github.com/SPYDER262005/service_app.git
cd service_app
```

**2. Install dependencies**
```bash
flutter pub get
```

**3. Run the app**

```bash
# Run on connected Android/iOS device
flutter run

# Run on Chrome (Web)
flutter run -d chrome

# Run on Windows Desktop
flutter run -d windows
```

**4. Build for Production**
```bash
# Build Android APK
flutter build apk --release

# Build for Web
flutter build web --release

# Build for Windows
flutter build windows --release
```

---

## 📦 Dependencies

| Package | Version | Purpose |
|---------|---------|---------|
| `flutter` | SDK | Core framework |
| `google_fonts` | ^7.0.2 | Premium typography with Google Fonts |
| `flutter_staggered_animations` | ^1.1.1 | Smooth staggered UI animations |
| `intl` | ^0.20.2 | Date/time formatting and internationalization |
| `cupertino_icons` | ^1.0.8 | iOS-style icon set |

---

## 🎨 Design System

The app uses a rich **Material 3** design system with:

- 🎨 **Custom Color Palette** — Vibrant, curated colors per service category
- 🌈 **Gradient Banners** — Dynamic gradient promo cards
- 📐 **Responsive Grids** — 2-column (mobile) → 3-column (tablet) → 4-column (desktop)
- ✨ **Micro-animations** — Staggered fade + slide animations on every list
- 🌗 **Adaptive Theming** — Fully supports Light and Dark mode
- 🔤 **Google Fonts** — Modern, clean typography throughout

---

## 🗂️ Service Categories

| Category | Color |
|----------|-------|
| 🔒 Security | Indigo `#3F51B5` |
| 🧹 Cleaning | Cyan `#00BCD4` |
| 🔧 Repair | Lime `#CDDC39` |
| 🚿 Plumbing | Blue `#2196F3` |
| ⚡ Electric | Deep Purple `#673AB7` |
| 🌿 Gardening | Green `#4CAF50` |
| 🖌️ Painting | Pink `#E91E63` |
| 👕 Laundry | Teal `#009688` |
| 💆 Personal Care | Deep Orange `#FF5722` |

---

## 🚀 Recent Updates (Phase 2)

- ✅ **Image System Overhaul** — Replaced all external URLs with a robust local avatar system using initials
- ✅ **Full Team Management** — View, add, message, and remove 24+ team members
- ✅ **Smart Booking** — Replaced fixed-provider logic with "Best Available Professional" assignment
- ✅ **Full Calendar Picker** — Interactive, month-browsable date picker for bookings
- ✅ **Business Analytics** — Added Month/Year dropdowns + Recent Activities section
- ✅ **User Session** — Persistent session management across screens
- ✅ **Dynamic Notifications** — Payments, offers, and system alerts with diverse content

---

## 🤝 Contributing

Contributions, issues, and feature requests are welcome! Feel free to check the [issues page](https://github.com/SPYDER262005/service_app/issues).

1. **Fork** the project
2. Create your feature branch: `git checkout -b feature/AmazingFeature`
3. Commit your changes: `git commit -m 'Add some AmazingFeature'`
4. Push to the branch: `git push origin feature/AmazingFeature`
5. Open a **Pull Request**

---

## 📄 License

This project is licensed under the **MIT License** — see the [LICENSE](LICENSE) file for details.

---

## 👨‍💻 Author

**Prathamesh Renose**

[![GitHub](https://img.shields.io/badge/GitHub-SPYDER262005-181717?style=for-the-badge&logo=github)](https://github.com/SPYDER262005)

---

<div align="center">

Made with ❤️ using Flutter

⭐ **Star this repo if you find it helpful!** ⭐

</div>
