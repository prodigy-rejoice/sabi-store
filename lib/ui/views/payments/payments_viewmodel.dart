import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:share_plus/share_plus.dart';
import 'package:stacked/stacked.dart';
import 'package:stacked_services/stacked_services.dart';
import '../../../app/app.locator.dart';
import '../../../models/sale.dart';
import '../../../repositories/payment_repository.dart';
import '../../../repositories/sale_repository.dart';

class PaymentsViewModel extends BaseViewModel {
  final NavigationService _navigationService = locator<NavigationService>();
  final PaymentRepository _paymentRepository = locator<PaymentRepository>();
  final SaleRepository _saleRepository = locator<SaleRepository>();
  final SnackbarService _snackbarService = locator<SnackbarService>();

  ShopAccountDetails? _shopAccountDetails;

  List<Sale> _transactions = [];
  List<Sale> get transactions => _transactions;

  StreamSubscription<List<Sale>>? _salesSubscription;

  String? _markingPaidId;
  String? get markingPaidId => _markingPaidId;

  String get accountNumber {
    final raw = _shopAccountDetails?.accountNumber ?? '4195476921';
    if (raw.length == 10) {
      return '${raw.substring(0, 4)} ${raw.substring(4, 7)} ${raw.substring(7)}';
    }
    return raw;
  }

  String get bankName => _shopAccountDetails?.bankName ?? 'Wema Bank';

  void init() {
    _loadAccountDetails();
    _subscribeToTransactions();
  }

  void _subscribeToTransactions() {
    _salesSubscription?.cancel();
    _salesSubscription = _saleRepository.salesStream().listen((sales) {
      _transactions = List.of(sales)
        ..sort((a, b) => b.createdAt.compareTo(a.createdAt));
      notifyListeners();
    });
  }

  Future<void> _loadAccountDetails() async {
    try {
      _shopAccountDetails = await _paymentRepository.getShopAccountDetails();
      notifyListeners();
    } catch (_) {}
  }

  Future<void> markAsPaid(String saleId) async {
    _markingPaidId = saleId;
    notifyListeners();
    await _saleRepository.markAsPaid(saleId);
    _markingPaidId = null;
    notifyListeners();
  }

  void goBack() {
    _navigationService.back();
  }

  Future<void> copyAccountNumber(BuildContext context) async {
    final cleanNumber = accountNumber.replaceAll(' ', '');
    await Clipboard.setData(ClipboardData(text: cleanNumber));

    if (context.mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Account number $cleanNumber copied to clipboard'),
          duration: const Duration(seconds: 2),
          behavior: SnackBarBehavior.floating,
        ),
      );
    } else {
      _snackbarService.showSnackbar(
        message: 'Account number $cleanNumber copied to clipboard',
        duration: const Duration(seconds: 2),
      );
    }
  }

  Future<void> shareAccountNumber() async {
    final text =
        'SabiStore Shop Account Number: $accountNumber ($bankName / Monnify)';
    await Share.share(text);
  }

  @override
  void dispose() {
    _salesSubscription?.cancel();
    super.dispose();
  }
}
