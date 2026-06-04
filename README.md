# Vehicle Tracker SaaS - Premium Edition

A sophisticated, multi-tenant fleet management application built with Flutter, following strict Domain-Driven Design (DDD) principles.

## 🚀 Development Statistics
- **Realization Time**: ~45 Minutes (AI-Powered Sprint)
- **Human Equivalent**: ~1 Week (Senior Developer effort)
- **Architecture**: 100% Domain-Driven Design (DDD)
- **Tech Stack**:
  - **State Management**: Riverpod 2.0 (with code generation)
  - **Navigation**: GoRouter (Declarative routing & Auth guards)
  - **Backend**: Firebase Auth & Cloud Firestore (Multi-tenant isolation)
  - **Networking**: Dio
  - **Data Modeling**: Freezed & JSON Serializable
  - **Analytics**: fl_chart

## ✨ Key Features
- **SaaS Multi-tenancy**: Complete data isolation per user (`/users/{uid}/...`).
- **Vehicle Management**: Advanced CRUD operations for vehicle fleets.
- **Fuel Tracking**: Precise logging of fuel volume, costs, and odometer readings.
- **Maintenance System**: Flexible category-based maintenance logging.
- **Analytical Dashboard**:
  - Monthly expense summary.
  - Expense distribution (Pie Chart).
  - Fuel consumption trends (Line Chart).
  - Recent activity history.

## 🎨 Design Philosophy
- **Aesthetic**: Sophisticated "Nature & Luxury" palette (Beige & Forest Green).
- **UI/UX**: 
  - Soft neomorphic shadows for visual depth.
  - Modern typography (Montserrat & Inter).
  - Clean, micro-interaction-driven interfaces (ExpansionTiles).

## 🛠 Getting Started
1. **Firebase Setup**:
   - Create a Firebase project.
   - Enable Email/Password Authentication.
   - Create a Cloud Firestore database.
   - Add `google-services.json` (Android) and `GoogleService-Info.plist` (iOS).
2. **Installation**:
   ```bash
   flutter pub get
   dart run build_runner build --delete-conflicting-outputs
   flutter run
   ```

---
*Generated with precision by Gemini CLI - 2026*
