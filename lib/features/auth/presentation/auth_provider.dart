import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../data/auth_service.dart';

class AuthProvider extends ChangeNotifier {
  final AuthService _authService = AuthService();

  // Login state — pre-filled with test credentials for demo/recruiter access
  final TextEditingController loginEmailController = TextEditingController(text: 'testeingemail@gmail.com');
  final TextEditingController loginPasswordController = TextEditingController(text: 'HEkmFDlfhZVdjJ92');
  bool isLoginLoading = false;
  String? loginError;

  // Signup state
  final TextEditingController signupEmailController = TextEditingController();
  final TextEditingController signupPasswordController = TextEditingController();
  final TextEditingController confirmPasswordController = TextEditingController();
  bool isSignupLoading = false;
  String? signupError;

  // Validation
  bool isEmailValid = true;
  bool isPasswordValid = true;
  bool doPasswordsMatch = true;
  String passwordMessage = '';

  User? get currentUser => _authService.currentUser;

  void validateEmail(String email) {
    isEmailValid = RegExp(r'^[\w-]+(\.[\w-]+)*@[\w-]+(\.[\w-]+)+$').hasMatch(email);
    notifyListeners();
  }

  void validatePassword(String password) {
    if (password.length < 6) {
      isPasswordValid = false;
      passwordMessage = 'At least 6 characters';
    } else if (!RegExp(r'[A-Z]').hasMatch(password)) {
      isPasswordValid = false;
      passwordMessage = 'Need an uppercase letter';
    } else if (!RegExp(r'[0-9]').hasMatch(password)) {
      isPasswordValid = false;
      passwordMessage = 'Need a number';
    } else {
      isPasswordValid = true;
      passwordMessage = '';
    }
    notifyListeners();
  }

  void validatePasswordsMatch(String password, String confirm) {
    doPasswordsMatch = password == confirm && confirm.isNotEmpty;
    notifyListeners();
  }

  Future<User?> signIn() async {
    isLoginLoading = true;
    loginError = null;
    notifyListeners();

    final result = await _authService.signInWithEmail(
      loginEmailController.text,
      loginPasswordController.text,
    );

    isLoginLoading = false;
    User? user;
    result.when(
      success: (u) => user = u,
      failure: (message, error) {
        loginError = message;
        notifyListeners();
      },
    );
    notifyListeners();
    return user;
  }

  Future<User?> signUp() async {
    if (!isEmailValid || !isPasswordValid || !doPasswordsMatch) {
      signupError = 'Please fix the errors above.';
      notifyListeners();
      return null;
    }

    isSignupLoading = true;
    signupError = null;
    notifyListeners();

    final result = await _authService.signUpWithEmail(
      signupEmailController.text,
      signupPasswordController.text,
    );

    isSignupLoading = false;
    User? user;
    result.when(
      success: (u) => user = u,
      failure: (message, error) {
        signupError = message;
        notifyListeners();
      },
    );
    notifyListeners();
    return user;
  }

  Future<String?> signOut() async {
    final result = await _authService.signOut();
    return result.when(
      success: (_) => null,
      failure: (message, _) => message,
    );
  }

  Future<bool> checkEmailVerified() async {
    final result = await _authService.checkEmailVerified();
    return result.when(
      success: (verified) => verified,
      failure: (_, __) => false,
    );
  }

  Future<String?> sendVerificationEmail() async {
    final result = await _authService.sendEmailVerification();
    return result.when(
      success: (_) => null,
      failure: (message, _) => message,
    );
  }

  void resetLogin() {
    loginEmailController.clear();
    loginPasswordController.clear();
    loginError = null;
    notifyListeners();
  }

  void resetSignup() {
    signupEmailController.clear();
    signupPasswordController.clear();
    confirmPasswordController.clear();
    signupError = null;
    notifyListeners();
  }

  @override
  void dispose() {
    loginEmailController.dispose();
    loginPasswordController.dispose();
    signupEmailController.dispose();
    signupPasswordController.dispose();
    confirmPasswordController.dispose();
    super.dispose();
  }
}