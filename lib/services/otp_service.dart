import 'package:flutter/foundation.dart';

abstract class OtpService {
  Future<bool> sendOtp(String phoneNumber);
  Future<bool> verifyOtp(String phoneNumber, String enteredCode);
}

class MockOtpService implements OtpService {
  @override
  Future<bool> sendOtp(String phoneNumber) async {
    await Future.delayed(const Duration(milliseconds: 600));
    debugPrint('Sent OTP 123456 to $phoneNumber');
    return true;
  }

  @override
  Future<bool> verifyOtp(String phoneNumber, String enteredCode) async {
    await Future.delayed(const Duration(milliseconds: 600));
    return enteredCode.trim() == '123456';
  }
}
