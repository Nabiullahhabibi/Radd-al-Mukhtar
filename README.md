# Radd al-Mukhtar (Working Title)

> A professional, offline-first Flutter application for studying **Hanafi Fiqh** from **Radd al-Muḥtār ʿalā al-Durr al-Mukhtār**, designed for Pashto-speaking Muslims.

---

## 📖 Overview

Radd al-Mukhtar is a Flutter application that transforms the classical Islamic reference book **Radd al-Muḥtār ʿalā al-Durr al-Mukhtār** into a modern, searchable, and user-friendly mobile experience.

The application is designed with a strong emphasis on:

- Offline access
- Fast navigation
- Comfortable reading
- Arabic and Pashto content
- Clean Architecture
- Scalability
- Professional Flutter engineering

Version 1 focuses on delivering a high-quality offline reading experience while providing a solid architecture for future expansion.

---

## ✨ Features

### Reading

- Offline access
- Organized chapters
- Topic-based navigation
- Arabic text
- Pashto translation
- References
- Page numbers

### Personalization

- Light Theme
- Dark Theme
- System Theme
- Adjustable font size
- Font family selection
- Line height adjustment

### Productivity

- Fast search
- Bookmarks
- Favorites
- Reading history

### Engineering

- Clean Architecture
- Feature First Structure
- Riverpod State Management
- Drift (SQLite)
- Material 3
- Responsive UI

---

## 🚀 Planned Features

Future versions may include:

- Multiple books
- Library screen
- Notes
- Highlights
- Cross references
- Audio support
- AI-assisted search
- Cloud synchronization
- Desktop support
- Web support

---

## 🏗️ Technology Stack

| Technology | Purpose |
|------------|---------|
| Flutter | UI Framework |
| Dart | Programming Language |
| Riverpod | State Management |
| Drift (SQLite) | Local Database |
| go_router | Navigation |
| Freezed | Immutable Models & Code Generation |
| Material 3 | Design System |

---

## 📂 Project Structure

```text
lib/
│
├── app/
├── core/
├── shared/
├── features/
├── l10n/
└── main.dart
```

Each feature follows the same architecture:

```text
feature/
│
├── data/
├── domain/
└── presentation/
```

---

## 🏛️ Architecture

The project follows:

- Clean Architecture
- Feature First Architecture
- Repository Pattern
- SOLID Principles
- Offline First Design

Dependency flow:

```text
Presentation
      ↓
Domain
      ↓
Data
```

---

## 🗄️ Database

The application uses **Drift (SQLite)** for local storage.

Main entities:

- Books
- Chapters
- Topics
- Bookmarks
- Favorites
- Reading History
- Settings

The database is designed to support multiple books in future versions.

---

## 📱 Screens

Version 1 includes:

- Home
- Chapters
- Topics
- Reader
- Search
- Bookmarks
- Favorites
- Reading History
- Settings

---

## 🌍 Localization

### Version 1

- Pashto UI
- Arabic Content
- Pashto Translation

### Planned

- English
- Urdu
- Dari
- Arabic UI

Localization uses Flutter's `l10n` system.

---

## 📚 Documentation

Project documentation is available in the `docs/` directory.

```text
docs/
│
├── 00_PROJECT_OVERVIEW.md
├── 01_PRODUCT_DISCOVERY.md
├── 02_SRS.md
├── 03_DOMAIN_ANALYSIS.md
├── 04_DATABASE_DESIGN.md
├── 05_SYSTEM_ARCHITECTURE.md
├── 06_UI_UX_DESIGN.md
├── 10_FEATURE_SPECIFICATIONS.md
├── 12_TESTING.md
├── 13_DEPLOYMENT.md
├── 14_MAINTENANCE.md
├── 15_PROJECT_RULES.md
├── 16_CODING_STANDARDS.md
└── 17_ROADMAP.md
```

---

## ⚙️ Getting Started

### Prerequisites

- Flutter SDK
- Dart SDK
- Android Studio or VS Code
- Git

### Installation

```bash
git clone <repository-url>

cd radd-al-mukhtar

flutter pub get

flutter run
```

---

## 🧪 Development

Useful commands:

```bash
flutter analyze

dart format .

flutter test

dart run build_runner build --delete-conflicting-outputs
```

---

## 🎯 Project Goals

The project aims to provide:

- A professional offline reading experience
- Fast and reliable search
- Beautiful typography
- Excellent performance
- Long-term maintainability
- A scalable architecture for future expansion

---

## 🛣️ Roadmap

### Version 1.0

- Offline Reader
- Search
- Bookmarks
- Favorites
- Reading History
- Settings

### Future Versions

- Multiple Books
- Library
- Notes
- Highlights
- AI Search
- Audio
- Cloud Synchronization
- Multi-platform Support

See `docs/17_ROADMAP.md` for the complete roadmap.

---

## 🤝 Contributing

This project currently follows a documentation-first development process.

All new features should:

- Follow Clean Architecture
- Follow Feature First Structure
- Respect the project rules
- Follow coding standards
- Include appropriate tests

---

## 📄 License

License information will be added before the first public release.

---

## 🙏 Acknowledgements

This application is intended to make the study of **Hanafi Fiqh** more accessible by presenting the original Arabic text alongside a Pashto translation in a modern, offline-first Flutter application.

---

## 📌 Status

**Current Version:** Planning & Development

**Target Release:** Version 1.0 (Android)

The project is actively being developed following the documentation available in the `docs/` directory.