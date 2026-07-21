import 'package:firebase_auth/firebase_auth.dart';
import 'package:stacked/stacked.dart';
import 'package:stacked_services/stacked_services.dart';
import '../../../app/app.locator.dart';
import '../../../app/app.router.dart';

class LoginViewModel extends BaseViewModel {
  final NavigationService _navigationService = locator<NavigationService>();
  final FirebaseAuth _auth = FirebaseAuth.instance;

  String _email = '';
  String get email => _email;

  String _password = '';
  String get password => _password;

  String? _errorMessage;
  String? get errorMessage => _errorMessage;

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

  bool get isPasswordValid => _password.isNotEmpty;

  bool get isFormValid => isEmailValid && isPasswordValid;

  Future<void> login() async {
    if (!isFormValid) return;

    setBusy(true);
    _errorMessage = null;

    try {
      await _auth.signInWithEmailAndPassword(
        email: _email,
        password: _password,
      );

      setBusy(false);
      _navigationService.clearStackAndShow(Routes.homeView);
    } on FirebaseAuthException catch (e) {
      setBusy(false);
      _errorMessage = e.message ?? 'Login failed. Please check your credentials.';
      notifyListeners();
    } catch (e) {
      setBusy(false);
      _errorMessage = 'An error occurred during login.';
      notifyListeners();
    }
  }

  void navigateToSignUp() {
    _navigationService.navigateToSignUpView();
  }
}
