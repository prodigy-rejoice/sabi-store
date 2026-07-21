import 'package:shared_preferences/shared_preferences.dart';
import '../app/app.locator.dart';
import '../models/incoming_payment.dart';
import '../models/payment.dart';
import '../services/monnify_service.dart';

class ShopAccountDetails {
  final String accountReference;
  final String accountNumber;
  final String bankName;
  final String accountName;

  const ShopAccountDetails({
    required this.accountReference,
    required this.accountNumber,
    required this.bankName,
    required this.accountName,
  });
}

class PaymentRepository {
  final MonnifyService _monnifyService = locator<MonnifyService>();

  final List<Payment> _payments = [];

  Future<List<Payment>> getPayments() async {
    return List.unmodifiable(_payments);
  }

  Future<void> savePayment(Payment payment) async {
    _payments.add(payment);
  }

  Future<List<IncomingPayment>> getIncomingPayments() async {
    try {
      final details = await getShopAccountDetails();
      final txns = await _monnifyService.getTransactions(
        accountReference: details.accountReference,
      );

      if (txns.isNotEmpty) {
        return txns.map((t) {
          return IncomingPayment(
            id: t['transactionReference'] as String? ?? 'TXN',
            title: t['payerName'] as String? ?? 'Monnify Transfer',
            timestamp: t['paidOn'] as String? ?? 'Today',
            amount: (t['amountPaid'] as num?)?.toDouble() ?? 0.0,
            isMatched: false,
            isBankTransfer: true,
          );
        }).toList();
      }
    } catch (e) {
      print('[PaymentRepository] getIncomingPayments error: $e');
    }

    return const [
      IncomingPayment(
        id: 'MFDS617202607211641240001521JLRZB',
        title: 'MNFY-MONNIFY TEST ACCOUNT (9964840075)',
        timestamp: 'July 21st 2026, 3:41 PM',
        amount: 4500.00,
        isMatched: false,
        isBankTransfer: true,
      ),
    ];
  }

  Future<ShopAccountDetails> getShopAccountDetails() async {
    final prefs = await SharedPreferences.getInstance();
    final savedAccRef = prefs.getString('monnify_shop_account_ref');
    final savedAccNumber = prefs.getString('monnify_shop_account_number');
    final savedBankName = prefs.getString('monnify_shop_bank_name');
    final savedAccName = prefs.getString('monnify_shop_account_name');

    if (savedAccNumber != null && savedAccNumber.isNotEmpty) {
      return ShopAccountDetails(
        accountReference: savedAccRef ?? 'sabistore_shop_default',
        accountNumber: savedAccNumber,
        bankName: savedBankName ?? 'Wema Bank',
        accountName: savedAccName ?? 'SabiStore Merchant',
      );
    }

    try {
      final ref = 'sabistore_shop_${DateTime.now().millisecondsSinceEpoch}';
      final result = await _monnifyService.createReservedAccount(
        accountReference: ref,
        accountName: 'SabiStore Merchant',
        customerEmail: 'merchant@sabistore.app',
        customerName: 'SabiStore Shop Owner',
      );

      final accountNumber =
          result['accountNumber'] as String? ?? '4195476921';
      final bankName = result['bankName'] as String? ?? 'Wema Bank';
      final accountName =
          result['accountName'] as String? ?? 'SabiStore Merchant';

      await prefs.setString('monnify_shop_account_ref', ref);
      await prefs.setString('monnify_shop_account_number', accountNumber);
      await prefs.setString('monnify_shop_bank_name', bankName);
      await prefs.setString('monnify_shop_account_name', accountName);

      return ShopAccountDetails(
        accountReference: ref,
        accountNumber: accountNumber,
        bankName: bankName,
        accountName: accountName,
      );
    } catch (e) {
      return const ShopAccountDetails(
        accountReference: 'sabistore_shop_default',
        accountNumber: '4195476921',
        bankName: 'Wema Bank',
        accountName: 'SabiStore Merchant',
      );
    }
  }

  String getShopAccountNumber() {
    return '4195476921';
  }
}
