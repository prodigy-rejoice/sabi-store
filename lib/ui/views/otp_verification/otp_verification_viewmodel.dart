import 'package:stacked/stacked.dart';
import 'package:stacked_services/stacked_services.dart';
import '../../../app/app.locator.dart';
import '../../../app/app.router.dart';
import '../../../services/otp_service.dart';

class OtpVerificationViewModel extends BaseViewModel {
  final NavigationService _navigationService = locator<NavigationService>();
  final OtpService _otpService = locator<OtpService>();

  final String phoneNumber;
  OtpVerificationViewModel({required this.phoneNumber});

  String _otpCode = '';
  String get otpCode => _otpCode;

  String? _errorMessage;
  String? get errorMessage => _errorMessage;

  void setOtpCode(String val) {
    _otpCode = val.trim();
    _errorMessage = null;
    notifyListeners();
  }

  bool get isOtpValid => _otpCode.length == 6;

  Future<void> verifyCode() async {
    if (!isOtpValid) return;

    setBusy(true);
    _errorMessage = null;

    final isValid = await _otpService.verifyOtp(phoneNumber, _otpCode);
    setBusy(false);

    if (isValid) {
      _navigationService.navigateToPaymentSetupView();
    } else {
      _errorMessage = 'Invalid verification code. Please try 123456.';
      notifyListeners();
    }
  }
}
