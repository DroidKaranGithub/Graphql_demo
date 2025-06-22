# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## Project Overview

This is a Flutter application called Avatar Connex - a social/content creation platform with avatar-based interactions. The app supports iOS, Android, Web, and Windows platforms.

## Key Development Commands

### Running the Application

The app has 3 build flavors: development, staging, and production.

```bash
# Development
flutter run --flavor development --target lib/main_development.dart

# Staging
flutter run --flavor staging --target lib/main_staging.dart

# Production
flutter run --flavor production --target lib/main_production.dart
```

### Testing

```bash
# Run all tests with coverage
flutter test --coverage --test-randomize-ordering-seed random

# Generate and view coverage report
genhtml coverage/lcov.info -o coverage/
open coverage/index.html
```

### Code Quality

```bash
# Run static analysis
flutter analyze

# The project uses Very Good Analysis with strict linting rules
# Current issues are mostly formatting (line length, trailing commas)
```

### Localization

```bash
# Generate translations after modifying ARB files
flutter gen-l10n --arb-dir="lib/l10n/arb"
```

## Architecture

The codebase follows **clean architecture** with **MVVM pattern** using Riverpod/StateNotifier:

```
/lib/
├── features/           # Feature modules (main business logic)
│   └── [feature_name]/
│       ├── [feature]_page.dart         # View
│       ├── [feature]_viewmodel.dart    # ViewModel (extends StateNotifier)
│       ├── [feature]_state.dart        # State class
│       └── widgets/                    # Feature-specific widgets
├── repositories/       # Repository pattern for data operations
├── models/            # Data models
├── components/        # Reusable UI components
├── router/           # Navigation (go_router)
├── services/         # External services (Descope auth)
└── utils/            # Constants and utilities
```

## Key Technologies

- **State Management**: flutter_riverpod (v2.6.1) and flutter_bloc (v8.1.x)
- **Navigation**: go_router (v14.8.1)
- **Authentication**: Descope SDK
- **Network**: Dio (v5.8.0+1)
- **Media**: camera, image_picker, video_player
- **UI**: flutter_svg, google_fonts, dotted_border

## Important Patterns

### 1. State Management Pattern
ViewModels extend `StateNotifier` and emit state objects:
```dart
class FeatureViewModel extends StateNotifier<FeatureState> {
  FeatureViewModel() : super(const FeatureState());
}
```

### 2. Repository Pattern
Abstract repositories define contracts, implementations handle data:
```dart
abstract class AuthRepository {
  // Contract methods
}

class AuthRepositoryImpl implements AuthRepository {
  // Implementation
}
```

### 3. Feature Structure
Each feature is self-contained with clear separation of concerns.

## Key Features

- **Authentication**: Descope integration with MFA support
- **Creator Dashboard**: Analytics and content management
- **Chat System**: Real-time messaging with AI suggestions
- **Media Handling**: Photo/video capture and playback
- **Subscription System**: Credits and payment processing
- **Internationalization**: Multi-language support (EN/ES)

## Development Guidelines

1. **Follow existing patterns**: Check neighboring files for conventions
2. **State management**: Use Riverpod providers and StateNotifier
3. **Navigation**: Use go_router for all navigation
4. **Code style**: Follow Very Good Analysis rules (80 char line limit)
5. **Testing**: Write tests for new features in appropriate test directories
6. **Localization**: Add new strings to app_en.arb and app_es.arb

## Common Tasks

### Adding a New Feature
1. Create feature folder under `/lib/features/`
2. Implement page, viewmodel, state, and widgets
3. Add route to `app_router.dart`
4. Write tests in `/test/features/`

### Working with Assets
- Images: `/assets/images/`
- Icons: `/assets/images/icons/`
- Videos: `/assets/videos/`

### Debugging
- VSCode launch configurations are pre-configured for all flavors
- Use the appropriate flavor when debugging

## Notes

- The app uses Very Good CLI conventions
- Maintain the 80-character line limit
- Always use trailing commas for better formatting
- Avoid using BuildContext across async gaps
- Never expose or log sensitive information