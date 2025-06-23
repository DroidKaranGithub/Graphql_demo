# Architecture Documentation

## Overview

Avatar Connex is a Flutter-based social/content creation platform built using a feature-based MVVM architecture with Riverpod for state management and dependency injection. The application supports multiple platforms (iOS, Android, Web, Windows) and follows clean architecture principles with clear separation of concerns.

## Architecture Diagram

```
┌─────────────────────────────────────────────────────────────┐
│                     Presentation Layer                        │
│  ┌─────────────────────────────────────────────────────┐    │
│  │                    Feature Modules                    │    │
│  │  ┌──────────┐  ┌──────────┐  ┌──────────────────┐  │    │
│  │  │   Page   │  │ ViewModel│  │      State       │  │    │
│  │  │   (UI)   │←→│(Business)│←→│   (Immutable)    │  │    │
│  │  └──────────┘  └──────────┘  └──────────────────┘  │    │
│  │                    ↓                                 │    │
│  │              ┌──────────┐                           │    │
│  │              │ Widgets  │                           │    │
│  │              └──────────┘                           │    │
│  └─────────────────────────────────────────────────────┘    │
│                           ↓                                  │
│  ┌─────────────────────────────────────────────────────┐    │
│  │                  Common Components                    │    │
│  └─────────────────────────────────────────────────────┘    │
└─────────────────────────────────────────────────────────────┘
                            ↓
┌─────────────────────────────────────────────────────────────┐
│                      Domain Layer                            │
│  ┌─────────────────────────────────────────────────────┐    │
│  │                   Repositories                       │    │
│  │         (Abstract Interfaces & Implementations)      │    │
│  └─────────────────────────────────────────────────────┘    │
└─────────────────────────────────────────────────────────────┘
                            ↓
┌─────────────────────────────────────────────────────────────┐
│                      Data Layer                              │
│  ┌──────────────┐  ┌──────────────┐  ┌───────────────┐     │
│  │   Services   │  │  Network/Dio │  │ Local Storage │     │
│  │  (Descope)   │  │     Client    │  │  (Prefs/DB)  │     │
│  └──────────────┘  └──────────────┘  └───────────────┘     │
└─────────────────────────────────────────────────────────────┘
```

## Core Architecture Patterns

### 1. Feature-Based MVVM

Each feature is self-contained with the following structure:

```
lib/features/
└── feature_name/
    ├── feature_page.dart         # View (UI)
    ├── feature_viewmodel.dart    # ViewModel (Business Logic)
    ├── feature_state.dart        # State (Immutable Data)
    └── widgets/                  # Feature-specific widgets
        └── custom_widget.dart
```

**Key Principles:**
- **Separation of Concerns**: UI, business logic, and state are separated
- **Single Responsibility**: Each component has one clear purpose
- **Testability**: ViewModels can be tested independently of UI

### 2. State Management with Riverpod

The app uses Riverpod with StateNotifier pattern:

```dart
// State (Immutable)
@immutable
class FeatureState {
  const FeatureState({this.data = ''});
  final String data;
  
  FeatureState copyWith({String? data}) {
    return FeatureState(data: data ?? this.data);
  }
}

// ViewModel (Business Logic)
class FeatureViewModel extends StateNotifier<FeatureState> {
  FeatureViewModel(this._repository) : super(const FeatureState());
  
  final Repository _repository;
  
  void updateData(String newData) {
    state = state.copyWith(data: newData);
  }
}

// Provider (Dependency Injection)
final featureViewModelProvider = 
    StateNotifierProvider<FeatureViewModel, FeatureState>((ref) {
  final repository = ref.watch(repositoryProvider);
  return FeatureViewModel(repository);
});
```

### 3. Repository Pattern

Repositories provide abstraction over data sources:

```dart
// Abstract Interface
abstract class AuthRepository {
  Future<bool> login(String username, String password);
  Future<void> logout();
  bool isLoggedIn();
}

// Implementation
class AuthRepositoryImpl implements AuthRepository {
  AuthRepositoryImpl(this._dio, this._descopeService);
  
  final Dio _dio;
  final DescopeService _descopeService;
  
  @override
  Future<bool> login(String username, String password) async {
    // Implementation
  }
}
```

### 4. Navigation Architecture

Uses GoRouter for declarative routing:

- **Route Definitions**: Centralized in `app_router.dart`
- **Route Constants**: Defined in `constants.dart`
- **Route Guards**: Authentication-based redirects
- **Deep Linking**: Path-based routing support

## Project Structure

```
lib/
├── app/                  # App initialization and configuration
├── components/           # Reusable UI components
├── core/                # Core utilities and network setup
├── features/            # Feature modules (MVVM structure)
├── l10n/                # Localization files
├── models/              # Data models
├── repositories/        # Repository interfaces and implementations
├── router/              # Navigation configuration
├── services/            # External service integrations
├── theme/               # App theming and spacing
├── utils/               # Utility functions and constants
├── main_development.dart    # Development entry point
├── main_staging.dart        # Staging entry point
└── main_production.dart     # Production entry point
```

## Key Architectural Components

### 1. Bootstrap Process

The `bootstrap.dart` file handles app initialization:
- Flutter binding initialization
- Error handling setup
- BLoC observer configuration
- Authentication service initialization
- Session restoration

### 2. Dependency Injection

All dependencies are managed through Riverpod providers:

```
dioProvider
    ↓
authRepositoryProvider
    ↓
loginViewModelProvider
    ↓
LoginPage (ConsumerWidget)
```

### 3. Environment Configuration

Three build flavors supported:
- **Development**: For local development
- **Staging**: For testing and QA
- **Production**: For release builds

### 4. Data Flow

```
User Interaction → View → ViewModel → Repository → Service/API
                    ↑                      ↓
                    ←── State Update ←─────
```

## Design Patterns Used

### 1. Factory Pattern
Used in model classes for JSON parsing:
```dart
factory User.fromJson(Map<String, dynamic> json) => User(...);
```

### 2. Singleton Pattern
Service instances managed by Riverpod providers

### 3. Observer Pattern
StateNotifier automatically notifies listeners of state changes

### 4. Repository Pattern
Abstracts data sources behind interfaces

### 5. Provider Pattern
Dependency injection through Riverpod

## Error Handling Strategy

1. **Global Error Handling**: Set up in bootstrap
2. **Repository Level**: Try-catch blocks return success/failure maps
3. **ViewModel Level**: Handle errors and update state accordingly
4. **UI Level**: Display user-friendly error messages

## Security Considerations

1. **Authentication**: Descope service for secure authentication
2. **Session Management**: Automatic session restoration
3. **API Security**: Authorization headers injected via Dio interceptors
4. **Sensitive Data**: Never logged or exposed

## Performance Optimization

1. **Lazy Loading**: Providers are lazily initialized
2. **State Management**: Immutable state prevents unnecessary rebuilds
3. **Asset Optimization**: Images organized by purpose
4. **Route Optimization**: GoRouter's efficient navigation

## Testing Architecture

1. **Unit Tests**: Test ViewModels and business logic
2. **Widget Tests**: Test UI components in isolation
3. **Integration Tests**: Test feature flows
4. **Mocking**: Mocktail for dependency mocking

## Future Considerations

1. **Caching Strategy**: Implement data caching for offline support
2. **Analytics Integration**: Add analytics service layer
3. **Error Reporting**: Integrate crash reporting service
4. **Performance Monitoring**: Add performance tracking
5. **Modularization**: Consider breaking into packages for large features

## Related Documentation

- **[Coding Guidelines](./CODING-GUIDELINES.md)**: Detailed coding standards and best practices
- **[CLAUDE.md](../CLAUDE.md)**: Quick reference guide for development