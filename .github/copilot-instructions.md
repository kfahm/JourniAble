# Copilot Instructions for JourniAble v2

## Project Overview
This is a cross-platform Flutter application named **JourniAble v2**, currently in early development with basic "Hello World" implementation. The project supports Android, iOS, Web, Linux, macOS, and Windows platforms.

## Development Environment
- **Flutter SDK**: Targeting Dart ^3.9.2
- **Primary entry point**: `lib/main.dart` - currently contains minimal MaterialApp with StatelessWidget
- **Build system**: Standard Flutter toolchain with platform-native builds
- **Linting**: Uses `flutter_lints: ^5.0.0` with standard Flutter rules from `analysis_options.yaml`

## Architecture & Patterns
### Current State
- Themed MaterialApp with comprehensive light/dark mode support
- Uses Material 3 design system with custom color scheme based on `#0175C2` (journey blue)
- System theme mode (automatically switches between light/dark based on device setting)
- Standard Flutter project template structure with all platform directories present

### Platform Support
- **Android**: Gradle build system with Kotlin DSL (`build.gradle.kts`)
- **iOS**: Xcode project with Swift AppDelegate
- **Web**: PWA-ready with manifest.json and service worker setup
- **Desktop**: Native builds for Windows (CMake), macOS (Xcode), Linux (CMake/GTK)

## Development Workflow
### Running the App
```bash
flutter run                    # Default platform
flutter run -d chrome          # Web browser
flutter run -d windows         # Windows desktop
flutter run -d android         # Android device/emulator
```

### Building
```bash
flutter build apk             # Android APK
flutter build web             # Web build
flutter build windows         # Windows executable
```

### Key Commands
- `flutter pub get` - Install dependencies
- `flutter analyze` - Static analysis
- `flutter test` - Run tests (no test directory exists yet)

## Project Conventions
### File Organization
- `lib/main.dart` contains theme configuration and main entry point
- Standard Flutter platform directories preserved for all targets
- Theme system uses consistent Material 3 design with custom journey-inspired palette

### Design System
- **Primary Color**: `#0175C2` (journey blue from web manifest)
- **Theme Mode**: System (auto light/dark)
- **Typography**: Custom letter-spacing and font weights for travel/journal aesthetics
- **Components**: Rounded corners (8px buttons, 12px cards), elevated cards for content
- **Consistent Padding**: 16px horizontal, 8px vertical for cards; 24px horizontal, 12px vertical for buttons

### Dependencies
- Minimal dependency footprint - only Flutter SDK and linting
- No state management, routing, or UI libraries added yet
- Ready for expansion with additional packages

## Next Development Steps
When expanding this project, consider:
1. **Architecture**: Implement proper folder structure (`lib/screens/`, `lib/widgets/`, `lib/models/`)
2. **State Management**: Add Provider, Riverpod, or Bloc pattern
3. **Routing**: Implement navigation with go_router or flutter navigator
4. **Testing**: Create `test/` directory with widget and unit tests
5. **Assets**: Add `flutter/assets/` section to pubspec.yaml for images/fonts

## Platform-Specific Notes
- **Web**: PWA manifest configured with blue theme (#0175C2)
- **Windows**: Uses Windows 10+ APIs through flutter_windows.h
- **macOS**: Configured as document-based app with standard window chrome
- **Linux**: GTK-based implementation with standard application structure

This project is ready for rapid development expansion while maintaining cross-platform compatibility.