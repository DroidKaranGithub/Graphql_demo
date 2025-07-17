# Coding Rules for Avatar Connex Flutter App

## Overview

This document establishes mandatory coding rules for the Avatar Connex Flutter application. These rules ensure code quality, consistency, and maintainability across the team. All developers must follow these standards.

## Core Principles

1. **Consistency**: Follow established patterns throughout the codebase
2. **Readability**: Write clear, self-documenting code
3. **Maintainability**: Structure code for easy modification and extension
4. **Performance**: Optimize for performance without sacrificing readability
5. **Security**: Never expose sensitive information or create vulnerabilities

## Project Structure Rules

### Feature Organization
```
lib/features/
└── feature_name/
    ├── feature_name_page.dart         # Main page/screen
    ├── feature_name_state.dart        # Immutable state class
    ├── feature_name_viewmodel.dart    # Business logic
    └── widgets/                       # Feature-specific widgets
        └── custom_widget.dart
```

**Rules:**
- Each feature MUST be self-contained
- Feature names MUST use snake_case
- Page files MUST end with `_page.dart`
- State files MUST end with `_state.dart`
- ViewModel files MUST end with `_viewmodel.dart`

### File Naming Rules

| File Type | Naming Convention | Example |
|-----------|------------------|---------|
| Pages | `feature_name_page.dart` | `login_page.dart` |
| States | `feature_name_state.dart` | `login_state.dart` |
| ViewModels | `feature_name_viewmodel.dart` | `login_viewmodel.dart` |
| Widgets | `descriptive_name.dart` | `custom_button.dart` |
| Models | `model_name.dart` | `user_model.dart` |
| Repositories | `name_repository.dart` | `auth_repository.dart` |
| Services | `name_service.dart` | `descope_service.dart` |

## Code Style Rules

### Formatting Requirements
- **Line Length**: Maximum 80 characters (STRICT)
- **Indentation**: 2 spaces only (NO tabs)
- **Trailing Commas**: ALWAYS use trailing commas
- **Bracket Style**: Opening brackets on same line

```dart
// ✅ CORRECT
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

// ❌ INCORRECT - Missing trailing commas, wrong indentation
Widget build(BuildContext context) {
    return Container(
        padding: const EdgeInsets.all(16),
        child: Column(
            children: [
                Text('Hello'),
                Text('World')
            ]
        )
    );
}
```

### Import Order Rules
Imports MUST be organized in this exact order:
```dart
// 1. Flutter framework imports
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

// 2. Third-party package imports
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

// 3. Project imports (alphabetical)
import 'package:flutter_avatar_connex/constants.dart';
import 'package:flutter_avatar_connex/features/login/login_state.dart';

// 4. Part files (if any)
part 'user_model.g.dart';
```

## Naming Convention Rules

### Classes and Types
```dart
// ✅ CORRECT - PascalCase
class LoginPage extends ConsumerWidget {}
class UserRepository {}
enum LoginStatus { loading, success, error }

// ❌ INCORRECT
class loginPage {} // Wrong case
class user_repository {} // Wrong case
```

### Variables and Methods
```dart
// ✅ CORRECT - camelCase
String userName = '';
bool isLoading = false;
void updateUserData() {}

// ❌ INCORRECT
String user_name = ''; // Wrong case
bool IsLoading = false; // Wrong case
void UpdateUserData() {} // Wrong case
```

### Constants
```dart
// ✅ CORRECT - PascalCase.camelCase
class ColorConst {
  static const Color primaryColor = Color(0xFF6200EA);
  static const Color backgroundColor = Color(0xFFFAFAFA);
}

class ImageConst {
  static const String logoPath = 'assets/images/logo.svg';
  static const String placeholderPath = 'assets/images/placeholder.png';
}
```

### Private Members
```dart
// ✅ CORRECT - Underscore prefix
class LoginViewModel {
  final AuthRepository _authRepository;
  String _userToken = '';
  
  void _validateInput() {}
}
```

## State Management Rules

### StateNotifier Pattern (MANDATORY)
All ViewModels MUST extend StateNotifier:

```dart
class LoginViewModel extends StateNotifier<LoginState> {
  LoginViewModel(this._authRepository) : super(const LoginState());

  final AuthRepository _authRepository;

  // ✅ CORRECT - Public method for UI interaction
  void updateEmail(String email) {
    state = state.copyWith(email: email);
  }

  // ✅ CORRECT - Async operation pattern
  Future<void> login() async {
    state = state.copyWith(isLoading: true, error: '');
    
    try {
      final result = await _authRepository.login(
        state.email,
        state.password,
      );
      
      if (result['success'] == true) {
        state = state.copyWith(
          isLoading: false,
          isLoggedIn: true,
        );
      } else {
        state = state.copyWith(
          isLoading: false,
          error: result['message'] ?? 'Login failed',
        );
      }
    } catch (e) {
      state = state.copyWith(
        isLoading: false,
        error: 'An unexpected error occurred',
      );
    }
  }
}
```

### State Class Rules (MANDATORY)
All state classes MUST be immutable:

```dart
@immutable
class LoginState {
  const LoginState({
    this.email = '',
    this.password = '',
    this.isLoading = false,
    this.error = '',
    this.isLoggedIn = false,
  });

  final String email;
  final String password;
  final bool isLoading;
  final String error;
  final bool isLoggedIn;

  // ✅ MANDATORY - copyWith method for ALL properties
  LoginState copyWith({
    String? email,
    String? password,
    bool? isLoading,
    String? error,
    bool? isLoggedIn,
  }) {
    return LoginState(
      email: email ?? this.email,
      password: password ?? this.password,
      isLoading: isLoading ?? this.isLoading,
      error: error ?? this.error,
      isLoggedIn: isLoggedIn ?? this.isLoggedIn,
    );
  }
}
```

### Provider Rules
```dart
// ✅ CORRECT - Provider naming convention
final loginViewModelProvider = 
    StateNotifierProvider<LoginViewModel, LoginState>((ref) {
  final authRepository = ref.watch(authRepositoryProvider);
  return LoginViewModel(authRepository);
});

final authRepositoryProvider = Provider<AuthRepository>((ref) {
  final dio = ref.watch(dioProvider);
  return AuthRepositoryImpl(dio);
});
```

## Widget Rules

### Page Structure (MANDATORY)
```dart
class LoginPage extends ConsumerWidget {
  const LoginPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(loginViewModelProvider);
    final viewModel = ref.read(loginViewModelProvider.notifier);

    return Scaffold(
      appBar: AppBar(title: const Text('Login')),
      body: _buildBody(context, state, viewModel),
    );
  }

  Widget _buildBody(
    BuildContext context,
    LoginState state,
    LoginViewModel viewModel,
  ) {
    return Column(
      children: [
        _buildEmailField(state, viewModel),
        _buildPasswordField(state, viewModel),
        _buildLoginButton(state, viewModel),
      ],
    );
  }

  // Private helper methods for UI components
  Widget _buildEmailField(LoginState state, LoginViewModel viewModel) {
    return TextFormField(
      onChanged: viewModel.updateEmail,
      decoration: const InputDecoration(labelText: 'Email'),
    );
  }
}
```

### Widget Composition Rules
```dart
// ✅ CORRECT - Reusable widget with proper props
class CustomButton extends StatelessWidget {
  const CustomButton({
    required this.text,
    required this.onPressed,
    super.key,
    this.color = Colors.blue,
    this.height = 48.0,
    this.isLoading = false,
  });

  final String text;
  final VoidCallback? onPressed;
  final Color color;
  final double height;
  final bool isLoading;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: height,
      child: ElevatedButton(
        onPressed: isLoading ? null : onPressed,
        style: ElevatedButton.styleFrom(backgroundColor: color),
        child: isLoading
            ? const CircularProgressIndicator()
            : Text(text),
      ),
    );
  }
}
```

## Repository Pattern Rules

### Interface Definition (MANDATORY)
```dart
abstract class AuthRepository {
  Future<Map<String, dynamic>> login({
    required String email,
    required String password,
  });
  
  Future<Map<String, dynamic>> logout();
  
  Future<bool> isLoggedIn();
  
  Future<Map<String, dynamic>> refreshToken();
}
```

### Implementation Rules
```dart
class AuthRepositoryImpl implements AuthRepository {
  AuthRepositoryImpl(this._dio, this._descopeService);

  final Dio _dio;
  final DescopeService _descopeService;

  @override
  Future<Map<String, dynamic>> login({
    required String email,
    required String password,
  }) async {
    try {
      final response = await _dio.post<Map<String, dynamic>>(
        '/auth/login',
        data: {
          'email': email,
          'password': password,
        },
      );

      return {
        'success': true,
        'data': response.data,
      };
    } on DioException catch (e) {
      return {
        'success': false,
        'message': _handleDioError(e),
      };
    } catch (e) {
      return {
        'success': false,
        'message': 'An unexpected error occurred',
      };
    }
  }

  String _handleDioError(DioException e) {
    switch (e.response?.statusCode) {
      case 400:
        return 'Invalid credentials';
      case 401:
        return 'Unauthorized access';
      case 500:
        return 'Server error';
      default:
        return 'Network error';
    }
  }
}
```

## Navigation Rules

### GoRouter Usage (MANDATORY)
```dart
// ✅ CORRECT - Route navigation
context.go(RoutePath.home);

// ✅ CORRECT - Navigation with parameters
context.go('${RoutePath.user}/$userId');

// ✅ CORRECT - Navigation with extra data
context.go(RoutePath.details, extra: {'userId': userId});

// ✅ MANDATORY - Check mounted before navigation in async contexts
Future<void> performAsyncAction() async {
  await someAsyncOperation();
  
  if (!context.mounted) return;
  
  context.go(RoutePath.success);
}
```

## Error Handling Rules

### Repository Level (MANDATORY)
```dart
Future<Map<String, dynamic>> performOperation() async {
  try {
    final result = await _service.operation();
    return {
      'success': true,
      'data': result,
    };
  } on SpecificException catch (e) {
    return {
      'success': false,
      'message': 'Specific error: ${e.message}',
    };
  } catch (e) {
    return {
      'success': false,
      'message': 'An unexpected error occurred',
    };
  }
}
```

### ViewModel Level (MANDATORY)
```dart
Future<void> performAction() async {
  state = state.copyWith(isLoading: true, error: '');
  
  final result = await _repository.performOperation();
  
  if (result['success'] == true) {
    state = state.copyWith(
      isLoading: false,
      data: result['data'],
    );
  } else {
    state = state.copyWith(
      isLoading: false,
      error: result['message'] ?? 'Operation failed',
    );
  }
}
```

## Testing Rules

### Test File Structure (MANDATORY)
```dart
void main() {
  late MockAuthRepository mockAuthRepository;
  late LoginViewModel loginViewModel;

  setUp(() {
    mockAuthRepository = MockAuthRepository();
    loginViewModel = LoginViewModel(mockAuthRepository);
  });

  group('LoginViewModel', () {
    test('should update email when updateEmail is called', () {
      // Arrange
      const email = 'test@example.com';

      // Act
      loginViewModel.updateEmail(email);

      // Assert
      expect(loginViewModel.state.email, equals(email));
    });

    test('should handle successful login', () async {
      // Arrange
      when(() => mockAuthRepository.login(
        email: any(named: 'email'),
        password: any(named: 'password'),
      )).thenAnswer((_) async => {
        'success': true,
        'data': {'token': 'test-token'},
      });

      // Act
      await loginViewModel.login();

      // Assert
      expect(loginViewModel.state.isLoading, isFalse);
      expect(loginViewModel.state.isLoggedIn, isTrue);
      expect(loginViewModel.state.error, isEmpty);
    });
  });
}
```

## Security Rules (MANDATORY)

### Critical Security Issues Found in Codebase

⚠️ **IMMEDIATE ATTENTION REQUIRED** - The following security vulnerabilities have been identified and MUST be fixed:

#### 1. Hardcoded Descope Project ID
**File**: `lib/bootstrap.dart:45` and `lib/services/descope_service.dart:24`
```dart
// ❌ CRITICAL SECURITY ISSUE - Hardcoded secrets
Descope.setup('P2uwMzPpOM1sK2VTPyaTPeWg3vom');
```

**Required Fix**:
```dart
// ✅ CORRECT - Use environment variables
Descope.setup(dotenv.env['DESCOPE_PROJECT_ID']!);
```

#### 2. Insecure Token Storage
**File**: `lib/repositories/auth/auth_repository_impl.dart:10`
```dart
// ❌ CRITICAL SECURITY ISSUE - Tokens stored in memory only
String? _token;
```

**Required Fix**:
```dart
// ✅ CORRECT - Use secure storage
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

class AuthRepositoryImpl implements AuthRepository {
  static const _storage = FlutterSecureStorage();
  static const _tokenKey = 'auth_token';
  
  @override
  Future<void> storeToken(String token) async {
    await _storage.write(key: _tokenKey, value: token);
  }
  
  @override
  Future<String?> getToken() async {
    return await _storage.read(key: _tokenKey);
  }
}
```

#### 3. Sensitive Data Logging
**File**: `lib/services/descope_service.dart:30-53`
```dart
// ❌ CRITICAL SECURITY ISSUE - Logging sensitive data
debugPrint('Success during Descope flow session: ${session.sessionJwt}');
```

**Required Fix**:
```dart
// ✅ CORRECT - Never log sensitive data
debugPrint('Success during Descope flow session: [TOKEN_REDACTED]');
```

#### 4. Android Permission Documentation
**File**: `android/app/src/main/AndroidManifest.xml`
The manifest correctly includes required permissions, but documentation should specify:
- `CAMERA` permission (line 8) - Required for avatar creation
- `RECORD_AUDIO` permission (line 9) - Required for audio features
- `READ_MEDIA_VIDEO` permission (line 10) - Required for video processing
- `WRITE_EXTERNAL_STORAGE` permission (line 11) - Required for media storage

### Mandatory Security Practices

#### Environment Variables
```dart
// ✅ CORRECT - Always use environment variables for secrets
class SecurityConfig {
  static const String descopeProjectId = String.fromEnvironment(
    'DESCOPE_PROJECT_ID',
    defaultValue: '',
  );
  
  static const String apiBaseUrl = String.fromEnvironment(
    'API_BASE_URL',
    defaultValue: '',
  );
}
```

#### Secure Storage Implementation
```dart
// ✅ MANDATORY - Use secure storage for sensitive data
class SecureTokenRepository {
  static const _storage = FlutterSecureStorage(
    aOptions: AndroidOptions(
      encryptedSharedPreferences: true,
    ),
    iOptions: IOSOptions(
      accessibility: IOSAccessibility.first_unlock_this_device,
    ),
  );
  
  static const _tokenKey = 'auth_token';
  static const _refreshTokenKey = 'refresh_token';
  
  Future<void> storeTokens({
    required String accessToken,
    required String refreshToken,
  }) async {
    await Future.wait([
      _storage.write(key: _tokenKey, value: accessToken),
      _storage.write(key: _refreshTokenKey, value: refreshToken),
    ]);
  }
  
  Future<String?> getAccessToken() async {
    return await _storage.read(key: _tokenKey);
  }
  
  Future<void> clearTokens() async {
    await _storage.deleteAll();
  }
}
```

#### Data Protection Rules
```dart
// ✅ CORRECT - Never log sensitive data
void _handleLoginResponse(Map<String, dynamic> response) {
  if (response['success'] == true) {
    // Store token securely, never log it
    await _secureStorage.write('token', response['token']);
    debugPrint('Login successful for user: [USER_ID_REDACTED]');
  }
}

// ❌ FORBIDDEN - Never do this
void _handleLoginResponse(Map<String, dynamic> response) {
  print('Login response: $response'); // NEVER LOG SENSITIVE DATA
  debugPrint('Token: ${response['token']}'); // NEVER LOG TOKENS
}
```

#### Input Validation
```dart
// ✅ CORRECT - Always validate user input
bool _isValidEmail(String email) {
  return RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$').hasMatch(email);
}

void updateEmail(String email) {
  if (_isValidEmail(email)) {
    state = state.copyWith(email: email);
  }
}
```

#### Network Security
```dart
// ✅ CORRECT - Always use HTTPS and certificate pinning
class NetworkSecurityConfig {
  static Dio createSecureDio() {
    final dio = Dio();
    
    // Add certificate pinning in production
    if (kReleaseMode) {
      dio.interceptors.add(CertificatePinningInterceptor());
    }
    
    // Add token interceptor
    dio.interceptors.add(TokenInterceptor());
    
    return dio;
  }
}
```

### Android Security Configuration

#### Required Permissions Documentation
All permissions in `AndroidManifest.xml` must be documented with their purpose:

```xml
<!-- Required for avatar creation and video calls -->
<uses-permission android:name="android.permission.CAMERA"/>

<!-- Required for audio recording in video calls -->
<uses-permission android:name="android.permission.RECORD_AUDIO"/>

<!-- Required for media file access -->
<uses-permission android:name="android.permission.READ_MEDIA_VIDEO"/>
<uses-permission android:name="android.permission.WRITE_EXTERNAL_STORAGE"/>
<uses-permission android:name="android.permission.READ_EXTERNAL_STORAGE"/>
```

### Security Checklist (MANDATORY)

Before any code deployment, verify:
- [ ] No hardcoded secrets or API keys
- [ ] All tokens stored in secure storage
- [ ] No sensitive data in logs
- [ ] HTTPS used for all network calls
- [ ] Certificate pinning implemented for production
- [ ] Input validation on all user inputs
- [ ] Proper error handling without data leakage
- [ ] Android permissions properly justified
- [ ] iOS privacy strings properly configured

## Performance Rules

### Widget Optimization
```dart
// ✅ CORRECT - Use const constructors
const Text('Static text');
const SizedBox(height: 16);

// ✅ CORRECT - Extract widgets to avoid rebuilds
class _StaticHeader extends StatelessWidget {
  const _StaticHeader();

  @override
  Widget build(BuildContext context) {
    return const Text('Header');
  }
}
```

### State Management Optimization
```dart
// ✅ CORRECT - Only update necessary state
void updateEmail(String email) {
  if (state.email != email) {
    state = state.copyWith(email: email);
  }
}
```

## Code Quality Rules

### Linting Compliance (MANDATORY)
- All code MUST pass `flutter analyze` with ZERO warnings
- Use Very Good Analysis v6.0.0 configuration
- Line length MUST NOT exceed 80 characters
- ALL trailing commas are MANDATORY

### Code Review Requirements
Before submitting any PR, ensure:
- [ ] All tests pass
- [ ] Code follows naming conventions
- [ ] No linting errors
- [ ] Error handling is implemented
- [ ] Context safety is maintained
- [ ] No sensitive data is exposed
- [ ] Performance is optimized
- [ ] Documentation is updated if needed

## Enforcement

### Automated Checks
- Pre-commit hooks MUST run linting and formatting
- CI/CD pipeline MUST enforce these rules
- Pull requests MUST pass all checks before merge

### Manual Review
- Code reviews MUST verify adherence to these rules
- Any violation MUST be fixed before approval
- Patterns MUST be consistent across the codebase

## Common Violations and Fixes

### Line Length Issues
```dart
// ❌ INCORRECT - Too long
final provider = StateNotifierProvider<LoginViewModel, LoginState>((ref) => LoginViewModel(ref.watch(authRepositoryProvider)));

// ✅ CORRECT - Properly formatted
final provider = StateNotifierProvider<LoginViewModel, LoginState>((ref) {
  final authRepository = ref.watch(authRepositoryProvider);
  return LoginViewModel(authRepository);
});
```

### Missing Trailing Commas
```dart
// ❌ INCORRECT
return Column(
  children: [
    Text('Hello'),
    Text('World')
  ]
);

// ✅ CORRECT
return Column(
  children: [
    Text('Hello'),
    Text('World'),
  ],
);
```

### Context Safety Issues
```dart
// ❌ INCORRECT - Context used after async gap
Future<void> submit() async {
  await repository.submit();
  Navigator.pop(context); // UNSAFE
}

// ✅ CORRECT - Check mounted
Future<void> submit() async {
  await repository.submit();
  if (!context.mounted) return;
  Navigator.pop(context);
}
```

## Summary

These rules are NON-NEGOTIABLE and must be followed by all team members. Consistency in following these patterns ensures:
- Maintainable and readable code
- Efficient development workflow
- Reduced bugs and issues
- Better team collaboration
- Scalable architecture

For questions or clarifications, refer to the existing codebase patterns or consult the team lead.