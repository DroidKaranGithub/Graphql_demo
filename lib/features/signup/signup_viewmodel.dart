import 'package:flutter/material.dart';
import 'package:flutter_avatar_connex/constants.dart';
import 'package:flutter_avatar_connex/core/logging/app_logger.dart';
import 'package:flutter_avatar_connex/features/signup/signup_state.dart';
import 'package:flutter_avatar_connex/repositories/user/user_registration_repository.dart';
import 'package:flutter_avatar_connex/repositories/user/user_registration_repository_impl.dart';
import 'package:flutter_avatar_connex/services/graphql_service.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

class SignupViewModel extends StateNotifier<SignupState> {
  SignupViewModel(this._graphQLService, this._userRegistrationRepository)
      : super(const SignupState());

  final GraphQLService _graphQLService;
  final UserRegistrationRepository _userRegistrationRepository;

  final firstNameController = TextEditingController();
  final lastNameController = TextEditingController();

  Future<void> init() async {
    state = state.copyWith(isLoading: true);
    await getCategories();
  }

  // Validation methods
  String _validateFirstName(String firstName) {
    if (firstName.trim().isEmpty) {
      return 'First name is required';
    }
    if (firstName.trim().length < 2) {
      return 'First name must be at least 2 characters';
    }
    if (firstName.trim().length > 50) {
      return 'First name must be less than 50 characters';
    }
    return '';
  }

  String _validateLastName(String lastName) {
    if (lastName.trim().isEmpty) {
      return 'Last name is required';
    }
    if (lastName.trim().length < 2) {
      return 'Last name must be at least 2 characters';
    }
    if (lastName.trim().length > 50) {
      return 'Last name must be less than 50 characters';
    }
    return '';
  }

  void updateFirstName(String firstName) {
    final firstNameError = _validateFirstName(firstName);
    state = state.copyWith(
      firstName: firstName,
      firstNameError: firstNameError,
    );
    firstNameController.text = firstName;
  }

  void updateLastName(String lastName) {
    final lastNameError = _validateLastName(lastName);
    state = state.copyWith(
      lastName: lastName,
      lastNameError: lastNameError,
    );
    lastNameController.text = lastName;
  }

  void updateEmail(String email) {
    final emailError = _validateEmail(email);
    state = state.copyWith(
      email: email,
      emailError: emailError,
    );
  }

  void updatePassword(String password) {
    final passwordError = _validatePassword(password);
    // Also validate confirm password if it exists
    String? confirmPasswordError;
    if (state.confirmPassword.isNotEmpty) {
      confirmPasswordError = _validateConfirmPassword(
        password,
        state.confirmPassword,
      );
    }

    state = state.copyWith(
      password: password,
      passwordError: passwordError,
      confirmPasswordError: confirmPasswordError,
    );
  }

  void updateConfirmPassword(String confirmPassword) {
    final confirmPasswordError = _validateConfirmPassword(
      state.password,
      confirmPassword,
    );
    state = state.copyWith(
      confirmPassword: confirmPassword,
      confirmPasswordError: confirmPasswordError,
    );
  }

  Future<bool> signup(BuildContext context) async {
    // Validate all fields before signup
    final emailError = _validateEmail(state.email);
    final passwordError = _validatePassword(state.password);
    final confirmPasswordError = _validateConfirmPassword(
      state.password,
      state.confirmPassword,
    );

    if (emailError.isNotEmpty ||
        passwordError.isNotEmpty ||
        confirmPasswordError.isNotEmpty) {
      state = state.copyWith(
        emailError: emailError,
        passwordError: passwordError,
        confirmPasswordError: confirmPasswordError,
      );
      return false;
    }

    state = state.copyWith(isLoading: true);

    // (signup): Implement actual signup API call
    await Future<void>.delayed(const Duration(seconds: 2)); // Simulate API call

    state = state.copyWith(isLoading: false);

    // For now, always return true for demo
    return true;
  }

  // Validation methods
  String _validateEmail(String email) {
    if (email.trim().isEmpty) {
      return 'Email is required';
    }

    final emailRegex = RegExp(r'^[^@]+@[^@]+\.[^@]+$');
    if (!emailRegex.hasMatch(email.trim())) {
      return 'Please enter a valid email address';
    }

    return '';
  }

  String _validatePassword(String password) {
    if (password.isEmpty) {
      return 'Password is required';
    }
    if (password.length < 8) {
      return 'Password must be at least 8 characters';
    }
    if (!RegExp(r'^(?=.*[a-z])(?=.*[A-Z])(?=.*\d).+$').hasMatch(password)) {
      return 'Password must contain uppercase, lowercase, and number';
    }
    return '';
  }

  String _validateConfirmPassword(String password, String confirmPassword) {
    if (confirmPassword.isEmpty) {
      return 'Please confirm your password';
    }

    if (password != confirmPassword) {
      return 'Passwords do not match';
    }

    return '';
  }

  void setProfileImage(String path) {
    state = state.copyWith(profileImagePath: path);
  }

  Future<bool> registerUser(BuildContext context) async {
    try {
      // Validate all fields before saving
      final firstNameError = _validateFirstName(state.firstName);
      final lastNameError = _validateLastName(state.lastName);

      if (firstNameError.isNotEmpty || lastNameError.isNotEmpty) {
        state = state.copyWith(
          firstNameError: firstNameError,
          lastName: lastNameError,
        );
        return false;
      }
      state = state.copyWith(isLoading: true);
      final registrationResult =
          await _userRegistrationRepository.registerDescopeUserApi(
        firstName: state.firstName,
        lastName: state.lastName,
        categories: state.selectedCategories ?? [],
        profileImagePath: state.profileImagePath ?? '',
      );

      if (registrationResult['success'] == true) {
        AppLogger.auth('User registered successfully');
        if (context.mounted) {
          await context.push(RoutePath.dashBoard);
        }
      } else {
        AppLogger.error('Registration failed', 'DESCOPE');
        if (context.mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              behavior: SnackBarBehavior.floating,
              duration: Duration(seconds: 3),
              content: Text(
                'Registration failed',
              ),
            ),
          );
        }
      }
      state = state.copyWith(isLoading: false);
      // For now, always return true for demo
      return true;
    } catch (e) {
      AppLogger.error('Registration error', 'USER', e);
      rethrow;
    }
  }

  void selectUnselectCat(String category) {
    final selectedCategories =
        List<String>.from(state.selectedCategories ?? []);

    if (selectedCategories.contains(category)) {
      selectedCategories.remove(category);
    } else {
      selectedCategories.add(category);
    }
    state = state.copyWith(
      selectedCategories: selectedCategories,
    );

    debugPrint('Selected Categories: ${state.selectedCategories}');
  }

  Future<void> getCategories() async {
    try {
      final response = await _graphQLService.getCategoryList();
      state = state.copyWith(
        newCategoryList: response,
      );
    } catch (e) {
      AppLogger.error('Error fetching categories: $e');
    } finally {
      state = state.copyWith(
        isLoading: false,
      );
    }
  }

  @override
  void dispose() {
    firstNameController.dispose();
    lastNameController.dispose();
    super.dispose();
  }
}

final signupViewModelProvider =
    StateNotifierProvider.autoDispose<SignupViewModel, SignupState>((ref) {
  final graphQL = ref.read(graphqlServiceProvider);
  final userRegistrationRepository =
      ref.read(userRegistrationRepositoryProvider);
  return SignupViewModel(graphQL, userRegistrationRepository)..init();
});
