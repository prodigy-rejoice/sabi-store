import 'package:stacked/stacked.dart';
import 'package:stacked_services/stacked_services.dart';
import '../../../app/app.locator.dart';
import '../../../app/app.router.dart';
import '../../../services/otp_service.dart';

class PhoneEntryViewModel extends BaseViewModel {
  final NavigationService _navigationService = locator<NavigationService>();
  final OtpService _otpService = locator<OtpService>();

  String _phoneNumber = '';
  String get phoneNumber => _phoneNumber;

  String? _errorMessage;
  String? get errorMessage => _errorMessage;

  void setPhoneNumber(String val) {
    _phoneNumber = val.trim();
    _errorMessage = null;
    notifyListeners();
  }

  bool get isPhoneNumberValid {
    final clean = _phoneNumber.replaceAll(RegExp(r'\D'), '');
    return (clean.length == 11 && clean.startsWith('0')) ||
        (clean.length == 10 && !clean.startsWith('0'));
  }

  String get formattedPhoneNumber {
    final clean = _phoneNumber.replaceAll(RegExp(r'\D'), '');
    if (clean.startsWith('0')) {
      return '+234${clean.substring(1)}';
    }
    return '+234$clean';
  }

  Future<void> submit() async {
    if (!isPhoneNumberValid) return;

    setBusy(true);
    _errorMessage = null;

    try {
      final success = await _otpService.sendOtp(formattedPhoneNumber);
      setBusy(false);

      if (success) {
        _navigationService.navigateToOtpVerificationView(
          phoneNumber: formattedPhoneNumber,
        );
      } else {
        _errorMessage = 'Failed to send verification code. Please try again.';
        notifyListeners();
      }
    } catch (e) {
      setBusy(false);
      _errorMessage = 'An error occurred. Please check network and retry.';
      notifyListeners();
    }
  }
}
