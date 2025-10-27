import 'package:flutter_avatar_connex/features/explore_page/graphql/queries/get_categories_list.graphql.dart';

class SignupState {
  const SignupState({
    this.email = '',
    this.password = '',
    this.confirmPassword = '',
    this.isLoading = false,
    this.isCaegoryLoading = false,
    this.emailError = '',
    this.passwordError = '',
    this.confirmPasswordError = '',
    this.newCategoryList,
    this.selectedCategories,
    this.selectedCategoriesIndex,
    this.firstName = '',
    this.lastName = '',
    this.firstNameError = '',
    this.lastNameError = '',
    this.profileImagePath,
  });

  final String email;
  final String password;
  final String confirmPassword;
  final bool isLoading;
  final bool isCaegoryLoading;
  final String emailError;
  final String passwordError;
  final String confirmPasswordError;
  final Query$GetCategories? newCategoryList;
  final List<String>? selectedCategories;
  final List<int>? selectedCategoriesIndex;
  final String firstName;
  final String lastName;
  final String firstNameError;
  final String lastNameError;
  final String? profileImagePath;

  bool get hasFirstNameValidationError => firstNameError.isNotEmpty;
  bool get hasLastNameValidationError => lastNameError.isNotEmpty;
  bool get hasEmailValidationError => emailError.isNotEmpty;
  bool get hasPasswordValidationError => passwordError.isNotEmpty;
  bool get hasConfirmPasswordValidationError => confirmPasswordError.isNotEmpty;

  SignupState copyWith({
    String? email,
    String? password,
    String? confirmPassword,
    bool? isLoading,
    bool? isCaegoryLoading,
    String? emailError,
    String? passwordError,
    String? confirmPasswordError,
    Query$GetCategories? newCategoryList,
    List<String>? selectedCategories,
    List<int>? selectedCategoriesIndex,
    String? firstName,
    String? lastName,
    String? firstNameError,
    String? lastNameError,
    String? profileImagePath,
  }) {
    return SignupState(
      email: email ?? this.email,
      password: password ?? this.password,
      confirmPassword: confirmPassword ?? this.confirmPassword,
      isLoading: isLoading ?? this.isLoading,
      isCaegoryLoading: isCaegoryLoading ?? this.isCaegoryLoading,
      emailError: emailError ?? this.emailError,
      passwordError: passwordError ?? this.passwordError,
      confirmPasswordError: confirmPasswordError ?? this.confirmPasswordError,
      newCategoryList: newCategoryList ?? this.newCategoryList,
      selectedCategories: selectedCategories ?? this.selectedCategories,
      firstName: firstName ?? this.firstName,
      lastName: lastName ?? this.lastName,
      firstNameError: firstNameError ?? this.firstNameError,
      lastNameError: lastNameError ?? this.lastNameError,
      profileImagePath: profileImagePath ?? this.profileImagePath,
    );
  }
}
