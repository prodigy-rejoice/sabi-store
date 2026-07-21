import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:stacked/stacked.dart';
import 'package:stacked_services/stacked_services.dart';
import '../../../app/app.locator.dart';
import '../../../app/app.router.dart';

class SignUpViewModel extends BaseViewModel {
  final NavigationService _navigationService = locator<NavigationService>();
  final FirebaseAuth _auth = FirebaseAuth.instance;
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  String _fullName = '';
  String get fullName => _fullName;

  String _email = '';
  String get email => _email;

  String _password = '';
  String get password => _password;

  String? _errorMessage;
  String? get errorMessage => _errorMessage;

  void setFullName(String val) {
    _fullName = val.trim();
    _errorMessage = null;
    notifyListeners();
  }

  void setEmail(String val) {
    _email = val.trim();
    _errorMessage = null;
    notifyListeners();
  }

  void setPassword(String val) {
    _password = val;
    _errorMessage = null;
    notifyListeners();
  }

  bool get isEmailValid {
    final emailRegex = RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$');
    return emailRegex.hasMatch(_email);
  }

  bool get isPasswordValid => _password.length >= 6;

  bool get isFormValid => _fullName.isNotEmpty && isEmailValid && isPasswordValid;

  Future<void> signUp() async {
    if (!isFormValid) return;

    setBusy(true);
    _errorMessage = null;

    try {
      final credential = await _auth.createUserWithEmailAndPassword(
        email: _email,
        password: _password,
      );

      final user = credential.user;
      if (user != null) {
        await user.updateDisplayName(_fullName);
        await _firestore.collection('businesses').doc(user.uid).set({
          'ownerName': _fullName,
          'email': _email,
          'createdAt': FieldValue.serverTimestamp(),
        }, SetOptions(merge: true));
      }

      setBusy(false);
      _navigationService.navigateToPaymentSetupView();
    } on FirebaseAuthException catch (e) {
      setBusy(false);
      _errorMessage = e.message ?? 'Sign up failed. Please try again.';
      notifyListeners();
    } catch (e) {
      setBusy(false);
      _errorMessage = 'An error occurred during sign up.';
      notifyListeners();
    }
  }

  void navigateToLogin() {
    _navigationService.navigateToLoginView();
  }
}
