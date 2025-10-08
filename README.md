# CityUHK Mobile App - Navigation Improvement

A Flutter application designed to improve the CityUHK Mobile app's information architecture, UX, and navigation. This project focuses on reducing cognitive stress and time spent finding features through better user experience design.

## 🎯 Project Overview

This project addresses key usability issues in the CityUHK Mobile app by implementing three core features:
- **Onboarding Flow**: Mandatory 5-step tour for new users with skip options
- **Redesigned Homepage**: Minimalist design with next event widget and grid layout
- **Customizable Bottom Navbar**: Up to 5 customizable navigation buttons

### Key Features

- 🚀 **Clean Architecture**: Modular design with presentation, domain, and data layers
- 🎨 **CityU Branding**: Official color scheme (#A50034, #F58220, #6A1B9A) and Helvetica typography
- 🌙 **Dark/Light Mode**: System-adaptive theming with user preferences
- 📱 **Responsive Design**: Optimized for iOS 15+ and Android 10+
- 🔄 **Offline Support**: Cached data with retry mechanisms
- ⚡ **Performance**: <1s app load time, <2 taps for daily tasks

## 🛠 Tech Stack

- **Framework**: Flutter 3.9.2+
- **State Management**: Provider
- **Navigation**: GoRouter
- **Local Storage**: Hive
- **Dependency Injection**: GetIt
- **Architecture**: Clean Architecture with MVVM pattern

## 📦 Dependencies

### Core Dependencies
- `go_router: ^12.0.0` - Navigation and routing
- `provider: ^6.0.5` - State management
- `hive: ^2.2.3` - Local storage and caching
- `get_it: ^7.6.4` - Dependency injection
- `connectivity_plus: ^6.0.3` - Network connectivity detection

### UI Dependencies
- `intro_slider: ^4.2.1` - Onboarding flow
- `qr_flutter: ^4.1.0` - QR code generation
- `equatable: ^2.0.5` - Value equality
- `dartz: ^0.10.1` - Functional programming

## 🚀 Getting Started

### Prerequisites
- Flutter SDK 3.9.2 or higher
- Dart SDK 3.0.0 or higher
- iOS 15+ / Android 10+ for testing

### Installation

1. **Clone the repository**
   ```bash
   git clone <repository-url>
   cd hci_individual_project
   ```

2. **Install dependencies**
   ```bash
   flutter pub get
   ```

3. **Generate code (if needed)**
   ```bash
   flutter packages pub run build_runner build
   ```

4. **Run the application**
   ```bash
   flutter run
   ```

## 📱 App Structure

```
lib/
├── core/                    # Core functionality
│   ├── constants/          # App constants and configurations
│   ├── errors/             # Error handling and exceptions
│   ├── theme/              # App theming and styling
│   └── utils/              # Utility functions and services
├── data/                   # Data layer
│   ├── datasources/        # Data sources (mock/API)
│   ├── models/             # Data models
│   ├── repositories/       # Repository implementations
│   └── mocks/              # Mock data and JSON files
├── domain/                 # Business logic layer
│   ├── entities/           # Business entities
│   ├── repositories/       # Repository interfaces
│   └── usecases/           # Business use cases
├── presentation/           # UI layer
│   ├── pages/              # App screens and pages
│   ├── widgets/            # Reusable UI components
│   ├── providers/          # State management providers
│   └── routes/             # Navigation and routing
└── main.dart              # App entry point
```

## 🎨 Design System

### Color Palette
- **Primary**: #A50034 (CityU Burgundy)
- **Secondary**: #F58220 (Orange) / #6A1B9A (Purple)
- **Background**: System adaptive (light/dark)
- **Surface**: Transparent with burgundy accents

### Typography
- **Font Family**: Helvetica
- **Material 3**: Design system integration

## 🔧 Key Features Implementation

### 1. Onboarding Flow
- 5-step mandatory tour for new users
- Skip/remove options per element
- Rivian-inspired minimalist design
- Accessibility support

### 2. Homepage Design
- App bar with CityU logo and login status
- Half-screen next event widget with semester week count
- 2-column grid layout for quick access
- Scrollable feeds for News/CAP/CityUTube

### 3. Customizable Navigation
- Up to 5 customizable bottom navbar buttons
- Drag-to-reorder functionality
- Settings page for customization
- Persistent user preferences

### 4. Offline Support
- Intelligent caching with TTL support
- Network connectivity detection
- Retry mechanisms for failed loads
- Graceful degradation

## 📊 Performance Metrics

- **App Load Time**: <1 second
- **Daily Task Access**: <2 taps
- **Feature Find Time**: 50% reduction
- **User Satisfaction**: >4/5 ease score

## 🧪 Testing

### Running Tests
```bash
# Run unit tests
flutter test

# Run widget tests
flutter test test/widget_test.dart

# Run integration tests
flutter test integration_test/
```

### Test Coverage
- Unit tests for business logic
- Widget tests for UI components
- Integration tests for user flows

## 📸 Screenshots

The project includes comprehensive screenshots demonstrating:
- Homepage in light and dark modes
- Onboarding flow progression
- Settings page with customization options
- Different screen sizes and orientations
- Error states and offline scenarios

## 🔮 Future Enhancements

- Real API integration (currently uses mock data)
- Advanced personalization features
- Push notifications
- Advanced analytics and user behavior tracking
- Multi-language support

## 🤝 Contributing

This is an individual HCI project. For questions or feedback, please refer to the project documentation in the `ai/` folder.

## 📄 Licensel

This project is part of an academic HCI individual project and is not intended for commercial use.

## 📚 Resources

- [Flutter Documentation](https://docs.flutter.dev/)
- [Clean Architecture Guide](https://blog.cleancoder.com/uncle-bob/2012/08/13/the-clean-architecture.html)
- [CityU Brand Guidelines](https://www.cityu.edu.hk/brand/)
- [Material Design 3](https://m3.material.io/)

---

**Project Status**: Development Complete ✅  
**Last Updated**: October 2025  
**Platform Support**: iOS 15+, Android 10+
