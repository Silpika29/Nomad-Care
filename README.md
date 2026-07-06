# NomadCare 🌍🩺

NomadCare is a comprehensive mobile application tailored for digital nomads, expats, and travelers. It provides seamless access to medical care, local doctor searches, medical translation tools, and emergency assistance worldwide.

---

## 🚀 Features

### 1. Onboarding & Authentication
* **Splash & Onboarding Slides**: Interactive slides introducing the app's core value propositions.
* **Smart Location Request**: Explains and requests location permissions to find nearby medical facilities.
* **Secure Authentication**: Simple and intuitive login screen to protect patient records.

### 2. Search & Appointments
* **Symptom Search**: Identify the right kind of specialist based on symptoms.
* **Doctors Near You**: Location-based search to find the closest healthcare providers.
* **Doctor Profiles**: Detailed profiles with ratings, specialty, language spoken, and reviews.
* **Appointment Booking**: Schedule consultations directly within the app.
* **Visit Rating**: Rate visits to maintain high-quality care metrics across the platform.

### 3. Medical Translator
* **Translate Tool**: Cross-language translation screen designed to help travelers communicate symptoms and comprehend instructions from foreign medical staff.

### 4. Emergency Support
* **Emergency Hub**: Instantly view local emergency phone numbers and coordinates to contact assistance when it matters most.

### 5. Admin Panel
* **License & Language Verification**: Verify doctor credentials and language competencies before listing.
* **Fraud Detection & Pricing Audit**: Run safety audits on billing and report fraudulent behavior.
* **User Reports**: Resolve and manage patient feedback.

---

## 🛠️ Tech Stack & Architecture

* **Framework**: [Flutter](https://flutter.dev/) (Dart)
* **State Management**: [Riverpod](https://riverpod.dev/) (`flutter_riverpod`) for modular, testable, and reactive state management.
* **Routing**: [GoRouter](https://pub.dev/packages/go_router) for deep-linkable and declarative routing.
* **UI Utilities**:
  * `google_fonts` for clean, consistent typography.
  * `smooth_page_indicator` for the onboarding flow.
  * `cached_network_image` for fast, cached image loading.

### Folder Structure
The project follows a **Feature-first / Clean Architecture** structure:
```text
lib/
├── core/                  # Shared theme, router, and common utilities
└── features/              # Feature-specific modules
    ├── admin/             # Verification, audit, and admin screens
    ├── auth/              # Authentication flow
    ├── doctor_search/     # Search, profiles, booking, and reviews
    ├── emergency/         # Quick access to emergency contacts
    ├── home/              # Main landing dashboard
    ├── onboarding/        # Location check, splash, and onboarding
    └── translator/        # Language translation screen
```

---

## 🏁 Getting Started

### Prerequisites
Make sure you have the [Flutter SDK](https://docs.flutter.dev/get-started/install) installed on your system.

### Installation
1. Clone the repository:
   ```bash
   git clone https://github.com/Silpika29/Nomad-Care.git
   cd Nomad-Care
   ```

2. Fetch dependencies:
   ```bash
   flutter pub get
   ```

3. Run the application:
   ```bash
   flutter run
   ```
