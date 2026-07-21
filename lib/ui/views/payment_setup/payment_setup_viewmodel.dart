import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:stacked/stacked.dart';
import 'package:stacked_services/stacked_services.dart';
import '../../../app/app.locator.dart';
import '../../../app/app.router.dart';
import '../../../services/monnify_service.dart';

enum IdType { nin, bvn }

class PaymentSetupViewModel extends BaseViewModel {
  final NavigationService _navigationService = locator<NavigationService>();
  final MonnifyService _monnifyService = locator<MonnifyService>();
  final FirebaseAuth _auth = FirebaseAuth.instance;
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  String _fullName = '';
  String get fullName => _fullName;

  String _phoneNumber = '';
  String get phoneNumber => _phoneNumber;

  IdType _selectedIdType = IdType.nin;
  IdType get selectedIdType => _selectedIdType;

  String _idNumber = '';
  String get idNumber => _idNumber;

  String? _errorMessage;
  String? get errorMessage => _errorMessage;

  String get email => _auth.currentUser?.email ?? 'merchant@sabistore.app';

  PaymentSetupViewModel() {
    if (_auth.currentUser?.displayName != null &&
        _auth.currentUser!.displayName!.isNotEmpty) {
      _fullName = _auth.currentUser!.displayName!;
    }
  }

  void setFullName(String val) {
    _fullName = val.trim();
    _errorMessage = null;
    notifyListeners();
  }

  void setPhoneNumber(String val) {
    _phoneNumber = val.trim();
    _errorMessage = null;
    notifyListeners();
  }

  void setIdType(IdType type) {
    _selectedIdType = type;
    notifyListeners();
  }

  void setIdNumber(String val) {
    _idNumber = val.trim();
    _errorMessage = null;
    notifyListeners();
  }

  bool get isIdNumberValid {
    final idRegex = RegExp(r'^\d{11}$');
    return idRegex.hasMatch(_idNumber);
  }

  bool get isFormValid {
    return _fullName.isNotEmpty && isIdNumberValid;
  }

  String get idLabel {
    return _selectedIdType == IdType.nin ? 'Enter your NIN' : 'Enter your BVN';
  }

  String get helperText {
    return _selectedIdType == IdType.nin
        ? 'Dial *346# to retrieve your NIN'
        : 'Dial *565*0# to retrieve your BVN';
  }

  Future<void> submit() async {
    if (!isFormValid) return;

    setBusy(true);
    _errorMessage = null;

    try {
      final user = _auth.currentUser;
      if (user != null) {
        await _firestore.collection('businesses').doc(user.uid).set({
          'fullName': _fullName,
          'email': email,
          'whatsappPhone': _phoneNumber,
          'idType': _selectedIdType.name,
          'updatedAt': FieldValue.serverTimestamp(),
        }, SetOptions(merge: true));
      }

      final success = await _monnifyService.reserveAccountForBusiness(
        name: _fullName,
        email: email,
        idNumber: _idNumber,
      );

      setBusy(false);

      if (success) {
        _navigationService.navigateToCatalogSetupPathsView();
      } else {
        _errorMessage = 'Failed to set up payment account. Please try again.';
        notifyListeners();
      }
    } catch (e) {
      setBusy(false);
      _errorMessage = 'An error occurred. Please check your network and retry.';
      notifyListeners();
    }
  }
}
