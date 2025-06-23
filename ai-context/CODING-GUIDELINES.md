# Coding Guidelines

## Overview

This document outlines the coding standards and best practices for the Avatar Connex Flutter application. Following these guidelines ensures consistency, maintainability, and quality across the codebase.

## Code Style and Formatting

### Linting Configuration

The project uses [Very Good Analysis](https://pub.dev/packages/very_good_analysis) v6.0.0 with the following customization:

```yaml
include: package:very_good_analysis/analysis_options.6.0.0.yaml
linter:
  rules:
    public_member_api_docs: false
```

### Naming Conventions

| Element | Convention | Example |
|---------|-----------|---------|
| Files | snake_case | `login_page.dart`, `user_repository.dart` |
| Classes | PascalCase | `LoginPage`, `UserRepository` |
| Methods/Variables | camelCase | `getUserData()`, `isLoading` |
| Constants | PascalCase.camelCase | `ColorConst.primaryColor` |
| Private Members | _camelCase | `_authRepository`, `_fetchData()` |
| Enums | PascalCase | `LoginErrorType` |
| Enum Values | camelCase | `LoginErrorType.passwordError` |

### File Organization

Each Dart file should follow this structure:

```dart
// 1. Package imports
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

// 2. Project imports
import 'package:flutter_avatar_connex/constants.dart';
import 'package:flutter_avatar_connex/features/login/login_state.dart';

// 3. Part files (if any)
part 'user_model.g.dart';

// 4. Main class/widget
class LoginPage extends ConsumerWidget {
  // Implementation
}

// 5. Private helper widgets/methods
class _LoginForm extends StatelessWidget {
  // Implementation
}

// 6. Providers (at the bottom)
final loginViewModelProvider = 
    StateNotifierProvider<LoginViewModel, LoginState>((ref) {
  return LoginViewModel();
});
```

### Code Formatting Rules

1. **Line Length**: Maximum 80 characters
2. **Trailing Commas**: Always use trailing commas for better formatting
3. **Indentation**: 2 spaces (no tabs)
4. **Brackets**: Opening brackets on the same line

```dart
// Good
Widget build(BuildContext context) {
  return Container(
    padding: const EdgeInsets.all(16),
    child: Column(
      children: [
        Text('Hello'),
        Text('World'),
      ],
    ),
  );
}
```

## State Management Guidelines

### StateNotifier Pattern

All ViewModels must follow this pattern:

```dart
class FeatureViewModel extends StateNotifier<FeatureState> {
  FeatureViewModel(this._repository) : super(const FeatureState());

  final Repository _repository;

  // Public methods for UI interactions
  void updateData(String value) {
    state = state.copyWith(data: value);
  }

  // Async operations
  Future<void> fetchData() async {
    state = state.copyWith(isLoading: true);
    
    try {
      final data = await _repository.getData();
      state = state.copyWith(
        data: data,
        isLoading: false,
      );
    } catch (e) {
      state = state.copyWith(
        error: e.toString(),
        isLoading: false,
      );
    }
  }
}
```

### State Class Guidelines

1. **Immutability**: All state classes must be immutable
2. **CopyWith**: Implement copyWith method for all properties
3. **Default Values**: Provide sensible defaults

```dart
@immutable
class FeatureState {
  const FeatureState({
    this.data = '',
    this.isLoading = false,
    this.error = '',
  });

  final String data;
  final bool isLoading;
  final String error;

  FeatureState copyWith({
    String? data,
    bool? isLoading,
    String? error,
  }) {
    return FeatureState(
      data: data ?? this.data,
      isLoading: isLoading ?? this.isLoading,
      error: error ?? this.error,
    );
  }
}
```

### Provider Naming Convention

```dart
// ViewModels
final featureViewModelProvider = 
    StateNotifierProvider<FeatureViewModel, FeatureState>((ref) {
  return FeatureViewModel();
});

// Repositories
final repositoryProvider = Provider<Repository>((ref) {
  return RepositoryImpl();
});

// Services
final serviceProvider = Provider<Service>((ref) {
  return Service();
});
```

## Widget Guidelines

### ConsumerWidget vs ConsumerStatefulWidget

Use `ConsumerWidget` for stateless widgets:
```dart
class FeaturePage extends ConsumerWidget {
  const FeaturePage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(featureViewModelProvider);
    return Container();
  }
}
```

Use `ConsumerStatefulWidget` when local state is needed:
```dart
class FeaturePage extends ConsumerStatefulWidget {
  const FeaturePage({super.key});

  @override
  ConsumerState<FeaturePage> createState() => _FeaturePageState();
}
```

### Widget Composition

1. **Extract Reusable Widgets**: Move to separate files in `widgets/` folder
2. **Private Widgets**: Use underscore prefix for page-specific widgets
3. **Props Pattern**: Use named parameters with required/optional modifiers

```dart
class CustomButton extends StatelessWidget {
  const CustomButton({
    required this.text,
    required this.onPressed,
    super.key,
    this.color = Colors.blue,
    this.height = 48.0,
  });

  final String text;
  final VoidCallback onPressed;
  final Color color;
  final double height;
}
```

## Repository Pattern Guidelines

### Repository Interface

```dart
abstract class UserRepository {
  Future<User> getUser(String id);
  Future<void> updateUser(User user);
  Future<void> deleteUser(String id);
}
```

### Repository Implementation

```dart
class UserRepositoryImpl implements UserRepository {
  UserRepositoryImpl(this._dio);

  final Dio _dio;

  @override
  Future<User> getUser(String id) async {
    try {
      final response = await _dio.get<Map<String, dynamic>>('/users/$id');
      return User.fromJson(response.data!);
    } on DioException catch (e) {
      throw _handleError(e);
    }
  }

  Exception _handleError(DioException e) {
    // Error handling logic
  }
}
```

## Error Handling

### Repository Level

Always return structured responses:

```dart
Future<Map<String, dynamic>> login({
  required String username,
  required String password,
}) async {
  try {
    final response = await _dio.post('/login', data: {
      'username': username,
      'password': password,
    });
    
    return {
      'success': true,
      'data': response.data,
    };
  } catch (e) {
    return {
      'success': false,
      'message': e.toString(),
    };
  }
}
```

### ViewModel Level

Handle errors gracefully:

```dart
Future<void> performAction() async {
  state = state.copyWith(isLoading: true, error: '');
  
  final result = await _repository.doSomething();
  
  if (result['success'] == true) {
    state = state.copyWith(
      data: result['data'],
      isLoading: false,
    );
  } else {
    state = state.copyWith(
      error: result['message'] ?? 'An error occurred',
      isLoading: false,
    );
  }
}
```

## Navigation Guidelines

### Using GoRouter

```dart
// Navigation with routes
context.go(RoutePath.home);

// Navigation with parameters
context.go('${RoutePath.user}/$userId');

// Navigation with extra data
context.go(
  RoutePath.details,
  extra: {'data': myData},
);

// Always check mounted before navigation in async contexts
if (context.mounted) {
  context.go(RoutePath.success);
}
```

## Async Safety Guidelines

### BuildContext Usage

Always check `mounted` after async operations:

```dart
Future<void> submitForm() async {
  final result = await _repository.submit(data);
  
  if (!context.mounted) return;
  
  if (result.success) {
    context.go(RoutePath.success);
  } else {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(result.message)),
    );
  }
}
```

## Testing Guidelines

### Test File Naming

- Test files must end with `_test.dart`
- Mirror the source file structure

### Test Structure

```dart
void main() {
  late MockRepository mockRepository;
  late FeatureViewModel viewModel;

  setUp(() {
    mockRepository = MockRepository();
    viewModel = FeatureViewModel(mockRepository);
  });

  group('FeatureViewModel', () {
    test('should update state when data is fetched', () async {
      // Arrange
      when(() => mockRepository.getData())
          .thenAnswer((_) async => 'test data');

      // Act
      await viewModel.fetchData();

      // Assert
      expect(viewModel.state.data, equals('test data'));
      expect(viewModel.state.isLoading, isFalse);
    });
  });
}
```

## Common Patterns

### Feature Module Structure

Every feature should follow this structure:
```
feature_name/
├── feature_page.dart
├── feature_state.dart
├── feature_viewmodel.dart
├── widgets/
│   ├── feature_header.dart
│   └── feature_list_item.dart
└── models/
    └── feature_model.dart
```

### Constants Organization

```dart
// colors
class ColorConst {
  static const Color primaryColor = Color(0xFF6200EA);
  static const Color secondaryColor = Color(0xFF03DAC6);
}

// images
class ImageConst {
  static const String logo = 'assets/images/logo.svg';
  static const String placeholder = 'assets/images/placeholder.png';
}

// routes
class RoutePath {
  static const String home = '/home';
  static const String login = '/login';
}
```

## Security Guidelines

1. **Never log sensitive information**
2. **Never commit API keys or secrets**
3. **Always validate user input**
4. **Use HTTPS for all network requests**
5. **Implement proper session management**

## Performance Guidelines

1. **Use const constructors** where possible
2. **Avoid rebuilding widgets unnecessarily**
3. **Implement proper image caching**
4. **Use lazy loading for lists**
5. **Dispose controllers and subscriptions properly**

## Documentation

While public API documentation is not required, add comments for:
- Complex business logic
- Non-obvious implementations
- TODOs with ticket references
- Workarounds with explanations

```dart
// TODO(#123): Refactor this once the API is updated
// Workaround for API returning null instead of empty array
final items = response.data?['items'] as List? ?? [];
```

## Code Review Checklist

Before submitting PR, ensure:
- [ ] Code follows naming conventions
- [ ] No linting errors (`flutter analyze`)
- [ ] Tests are written for new features
- [ ] Error handling is implemented
- [ ] Context safety is maintained
- [ ] Constants are used instead of magic values
- [ ] Code is formatted (80 char limit)
- [ ] Trailing commas are used
- [ ] No sensitive data is exposed

## Related Documentation

- **[Architecture Documentation](./ARCHITECTURE.md)**: System design and patterns
- **[CLAUDE.md](../CLAUDE.md)**: Quick reference guide