import 'dart:async';
import 'package:stacked/stacked.dart';
import 'package:stacked_services/stacked_services.dart';
import '../../../app/app.locator.dart';
import '../../../models/sale.dart';
import '../../../repositories/sale_repository.dart';

class DebtsViewModel extends BaseViewModel {
  final NavigationService _navigationService = locator<NavigationService>();
  final SaleRepository _saleRepository = locator<SaleRepository>();

  List<Sale> _debts = [];
  List<Sale> get debts => _debts;

  StreamSubscription<List<Sale>>? _salesSubscription;

  String? _markingPaidId;
  String? get markingPaidId => _markingPaidId;

  double get totalDebt =>
      _debts.fold(0.0, (sum, sale) => sum + sale.amountOwed);

  void init() {
    _subscribeToDebts();
  }

  void _subscribeToDebts() {
    _salesSubscription?.cancel();
    setBusy(true);
    _salesSubscription = _saleRepository.salesStream().listen((sales) {
      _debts = sales
          .where((s) => s.amountOwed > 0 || !s.isPaid || s.status == 'pending' || s.status == 'partial')
          .toList()
        ..sort((a, b) => b.createdAt.compareTo(a.createdAt));
      setBusy(false);
      notifyListeners();
    }, onError: (_) {
      setBusy(false);
    });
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

  @override
  void dispose() {
    _salesSubscription?.cancel();
    super.dispose();
  }
}
