<p align="center">
  <img src="assets/images/nomadcare_banner.png" alt="NomadCare Banner" width="100%">
</p>

<h1 align="center">NomadCare 🌍🩺</h1>

<p align="center">
  <strong>Your Trusted Medical Companion Anywhere in the World.</strong>
</p>

<p align="center">
  <img src="https://img.shields.io/badge/Flutter-v3.44.3-02569B?style=for-the-badge&logo=flutter&logoColor=white" alt="Flutter Version">
  <img src="https://img.shields.io/badge/Dart-v3.12.2-0175C2?style=for-the-badge&logo=dart&logoColor=white" alt="Dart Version">
  <img src="https://img.shields.io/badge/Platforms-Android%20%7C%20iOS%20%7C%20Web%20%7C%20Desktop-grey?style=for-the-badge" alt="Platforms Supported">
  <img src="https://img.shields.io/badge/License-MIT-4CAF50?style=for-the-badge" alt="License">
</p>

---

## 📖 Overview

**NomadCare** is a comprehensive cross-platform application designed for digital nomads, expats, and global travelers. Finding reliable healthcare in a foreign country can be daunting due to language barriers, unfamiliar systems, and location challenges. NomadCare solves this by putting localized emergency contacts, interactive translation tools, location-aware doctor directories, and secure appointment booking right in your pocket.

---

## 🗺️ Table of Contents
- [✨ Key Features](#-key-features)
- [🏗️ Architecture & Project Structure](#%EF%B8%8F-architecture--project-structure)
- [⚙️ Tech Stack & Dependencies](#%EF%B8%8F-tech-stack--dependencies)
- [🚀 Getting Started](#-getting-started)
- [🧪 Verification & Testing](#-verification--testing)
- [📄 License](#-license)

---

## ✨ Key Features

| Feature | Description | Screen Components |
|---|---|---|
| **🗺️ Onboarding & Location** | Explains why location access is requested and handles onboarding slides smoothly. | `SplashScreen`, `OnboardingScreen`, `LocationPermissionScreen` |
| **🔍 Smart Doctor Finder** | Search for nearby specialists, view clinics, and check distance and reviews. | `SymptomSearchScreen`, `DoctorsNearYouScreen`, `DoctorProfileScreen` |
| **📅 Appointment Booking** | Book consultation slots directly with verified local doctors. | `BookAppointmentScreen` |
| **🗣️ Medical Translator** | Real-time translation interface tailored for medical symptoms and instructions. | `TranslateScreen` |
| **🚨 Emergency Hub** | Quick access to localized emergency helpline numbers and coordinates. | `EmergencyScreen` |
| **🔑 Secure Access** | Protected patient login flow for secure access to medical history. | `LoginScreen` |
| **🛡️ Admin Verification** | Audit panel to verify doctor licenses, language capabilities, and pricing transparency. | `LicenseVerificationScreen`, `LanguageVerificationScreen`, `PricingAuditScreen`, `FraudDetectionScreen` |

---

## 🏗️ Architecture & Project Structure

NomadCare utilizes a **Feature-First Clean Architecture** approach, splitting the codebase into clean, self-contained domain modules for maximum scalability.

```text
lib/
├── core/                        # Application-wide shared code
│   ├── router/                  # Declarative app navigation configuration
│   └── theme/                   # Brand styling, typography, and color tokens
└── features/                    # Independent modules by feature
    ├── admin/                   # Back-office administration & verification
    ├── auth/                    # Authentication flow & user registration
    ├── doctor_search/           # Doctor directory, map search, & booking
    ├── emergency/               # Panic button & local emergency helpline info
    ├── home/                    # Main hub & custom dashboards
    ├── onboarding/              # Startup, onboarding sliders, & permissions
    └── translator/              # Multi-language translation tool
```

---

## ⚙️ Tech Stack & Dependencies

| Library / Tool | Purpose | Version |
|---|---|---|
| **[Flutter SDK](https://flutter.dev/)** | Cross-platform frontend framework | `^3.12.2` (Dart `^3.12.2`) |
| **[Riverpod](https://riverpod.dev/)** | State management, caching, and dependency injection | `^3.3.2` |
| **[GoRouter](https://pub.dev/packages/go_router)** | Declarative, URL-based router | `^17.3.0` |
| **[Google Fonts](https://pub.dev/packages/google_fonts)** | Custom typography | `^8.1.0` |
| **[Smooth Page Indicator](https://pub.dev/packages/smooth_page_indicator)** | Visual slider indicator for onboarding flow | `^2.0.1` |
| **[Cached Network Image](https://pub.dev/packages/cached_network_image)** | Smooth, cached remote avatar/profile loading | `^3.4.1` |

---

## 🚀 Getting Started

### Prerequisites
Make sure you have Flutter installed. Verify your installation by running:
```bash
flutter doctor
```

### Installation & Run

1. **Clone the repository:**
   ```bash
   git clone https://github.com/Silpika29/Nomad-Care.git
   cd Nomad-Care
   ```

2. **Install all packages:**
   ```bash
   flutter pub get
   ```

3. **Launch the application:**
   - Run on an emulator or connected device:
     ```bash
     flutter run
     ```
   - Run in web browser:
     ```bash
     flutter run -d chrome
     ```

---

## 🧪 Verification & Testing

To execute automated unit and widget tests:
```bash
flutter test
```

---

## 📄 License

This project is licensed under the MIT License - see the [LICENSE](LICENSE) file for details.
