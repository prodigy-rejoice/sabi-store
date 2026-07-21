import 'package:stacked/stacked.dart';
import '../../../app/app.locator.dart';
import '../../../models/payment.dart';
import '../../../services/monnify_service.dart';

class PaymentStatusViewModel extends BaseViewModel {
  final MonnifyService _monnifyService = locator<MonnifyService>();

  Payment? payment;

  Future<void> init() async {
    setBusy(true);
    payment = await _monnifyService.createVirtualAccount(
      accountName: 'Demo Store',
      amount: 1000.0,
    );
    setBusy(false);
  }
}
