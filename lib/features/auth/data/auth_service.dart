import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import '../../../core/utils/result.dart';

class AuthService {
  final FirebaseAuth _auth = FirebaseAuth.instance;
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  User? get currentUser => _auth.currentUser;

  /// Email & Password Sign In
  Future<Result<User>> signInWithEmail(String email, String password) async {
    try {
      final credential = await _auth.signInWithEmailAndPassword(
        email: email.trim(),
        password: password,
      );
      if (credential.user == null) {
        return const Failure('Sign in failed. Please try again.');
      }
      return Success(credential.user!);
    } on FirebaseAuthException catch (e) {
      String message;
      switch (e.code) {
        case 'user-not-found':
          message = 'No account found with this email.';
          break;
        case 'wrong-password':
          message = 'Incorrect password. Please try again.';
          break;
        case 'invalid-email':
          message = 'Please enter a valid email address.';
          break;
        case 'user-disabled':
          message = 'This account has been disabled.';
          break;
        case 'too-many-requests':
          message = 'Too many attempts. Please try again later.';
          break;
        default:
          message = 'Sign in failed. Please try again.';
      }
      return Failure(message, error: e);
    } catch (e) {
      return Failure('Something went wrong. Please try again.', error: e);
    }
  }

  /// Email & Password Sign Up
  Future<Result<User>> signUpWithEmail(
      String email, String password) async {
    try {
      final credential = await _auth.createUserWithEmailAndPassword(
        email: email.trim(),
        password: password,
      );
      if (credential.user == null) {
        return const Failure('Sign up failed. Please try again.');
      }

      await credential.user!.sendEmailVerification();

      // Create user document in Firestore
      await _firestore
          .collection('users')
          .doc(credential.user!.uid)
          .set({
        'useremail': email.trim(),
        'userpassword': '',
        'useroldpassword': '',
        'emailverified': false,
        'phonenumber': '',
        'verifiedphoneno': false,
        'createdAt': FieldValue.serverTimestamp(),
      });

      return Success(credential.user!);
    } on FirebaseAuthException catch (e) {
      String message;
      switch (e.code) {
        case 'email-already-in-use':
          message = 'An account with this email already exists.';
          break;
        case 'weak-password':
          message = 'Password should be at least 6 characters.';
          break;
        case 'invalid-email':
          message = 'Please enter a valid email address.';
          break;
        default:
          message = 'Sign up failed. Please try again.';
      }
      return Failure(message, error: e);
    } catch (e) {
      return Failure('Something went wrong. Please try again.', error: e);
    }
  }

  /// Sign Out
  Future<Result<void>> signOut() async {
    try {
      await _auth.signOut();
      return const Success(null);
    } catch (e) {
      return Failure('Sign out failed.', error: e);
    }
  }

  /// Check email verification
  Future<Result<bool>> checkEmailVerified() async {
    try {
      final user = _auth.currentUser;
      if (user == null) {
        return const Failure('No user logged in.');
      }
      await user.reload();
      final updatedUser = _auth.currentUser;
      return Success(updatedUser?.emailVerified ?? false);
    } catch (e) {
      return const Failure('Could not verify email status.');
    }
  }

  /// Send email verification
  Future<Result<void>> sendEmailVerification() async {
    try {
      final user = _auth.currentUser;
      if (user == null) {
        return const Failure('No user logged in.');
      }
      await user.sendEmailVerification();
      return const Success(null);
    } catch (e) {
      return const Failure('Could not send verification email.');
    }
  }
}