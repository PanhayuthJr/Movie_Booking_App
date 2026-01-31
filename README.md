# Movie Flutter Application

A feature-rich Flutter application for browsing movies, checking showtimes, and booking tickets. This project demonstrates a modern Flutter development approach using Riverpod for state management.

## 📱 Features

GROUP MEMBERS: 
1. Teng chanthapanhareach
2. Sin manyvathana
3. Thet Panhayuth
4. Oeng Oudom 
5. Run Visal
6. VornVirak  Khemra

- **Movie Discovery**: Browse trending, now playing, and upcoming movies (Home Screen).
- **Movie Details**: View comprehensive movie information including detailed descriptions and visuals (Detail Screen).
- **Cinema & Showtimes**: Find cinemas and check available showtimes (Cinema & Showtime Screens).
- **Seat Selection**: Interactive seat selection interface for booking specific seats (Seat Selection Screen).
- **Booking Flow**: Complete booking experience with a confirmation summary (Booking Confirmation Screen).
- **Location Services**: Select and manage location settings (Location Screen).
- **My Tickets**: View your booked tickets (Ticket Screen).
- **Navigation**: smooth navigation between different sections of the app (Main Navigation Screen).

## 🛠 Tech Stack

- **Framework**: [Flutter](https://flutter.dev/)
- **Language**: [Dart](https://dart.dev/)
- **State Management**: [Riverpod](https://riverpod.dev/)

## 📦 Key Dependencies

This project relies on several key packages to ensure a smooth user experience and efficient development:

- **[flutter_riverpod](https://pub.dev/packages/flutter_riverpod)**: A compile-safe dependency injection and state management system.
- **[dio](https://pub.dev/packages/dio)**: A powerful Http client for Dart, which supports Interceptors, Global configuration, FormData, Request Cancellation, File downloading, Timeout etc.
- **[cached_network_image](https://pub.dev/packages/cached_network_image)**: A flutter library to show images from the internet and keep them in the cache directory.
- **[google_fonts](https://pub.dev/packages/google_fonts)**: A Flutter package to use fonts from google.com.
- **[shimmer](https://pub.dev/packages/shimmer)**: A package provides an easy way to add shimmer effect in Flutter application.
- **[flutter_spinkit](https://pub.dev/packages/flutter_spinkit)**: A collection of loading indicators animated with Flutter.
- **[intl](https://pub.dev/packages/intl)**: Provides internationalization and localization facilities, including message translation, plurals and genders, date/number formatting and parsing, and bidirectional text.

## 📂 Project Structure

The project follows a structured architecture to keep code organized and maintainable:

```
lib/
├── core/           # Core functionality, constants, and global utilities
├── data/           # Data layer including models and data sources
├── presentation/   # UI layer containing screens, widgets, and themes
│   ├── screens/    # Individual screens (e.g., Home, Detail, SeatSelection)
│   └── ...
└── main.dart       # Application entry point
```

## 🚀 Getting Started

### Prerequisites

Ensure you have the following installed on your local development machine:
- [Flutter SDK](https://flutter.dev/docs/get-started/install)
- [Dart SDK](https://dart.dev/get-dart)

### Installation

1. **Clone the repository:**
   ```bash
   git clone <repository-url>
   cd movie_flutter
   ```

2. **Install dependencies:**
   ```bash
   flutter pub get
   ```

3. **Run the application:**
   ```bash
   flutter run
   ```

## 📸 Assets

Images and other static assets are located in the `assets/` directory. Ensure to verify `pubspec.yaml` for asset declarations.
