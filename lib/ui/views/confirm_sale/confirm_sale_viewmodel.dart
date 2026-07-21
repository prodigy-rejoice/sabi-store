import 'package:stacked/stacked.dart';
import 'package:stacked_services/stacked_services.dart';
import '../../../app/app.locator.dart';
import '../../../app/app.router.dart';
import '../../../models/product.dart';
import '../../../models/sale.dart';
import '../../../models/sale_draft.dart';
import '../../../repositories/product_repository.dart';
import '../../../repositories/sale_repository.dart';
import '../../common/ui_helpers.dart';

class ConfirmSaleViewModel extends BaseViewModel {
  final NavigationService _navigationService = locator<NavigationService>();
  final DialogService _dialogService = locator<DialogService>();
  final SaleRepository _saleRepository = locator<SaleRepository>();
  final ProductRepository _productRepository = locator<ProductRepository>();

  static const List<String> defaultUnits = [
    'Piece (Pcs)',
    'Bag',
    'Carton',
    'Bottle',
    'Pack',
    'Crate',
    'Kg',
    'Liter',
    'Paint Bucket',
    'Roll',
    'Pair',
    'Derica',
    'Cup',
    'Tin',
    'Sachet',
  ];

  final SaleDraft draft;

  late String itemName;
  late String quantityText;
  late String totalPriceText;
  late bool isPaid;
  late String paymentMethod;
  late String customerName;
  late String amountPaidText;
  late String rawTranscript;

  late String selectedUnit;
  List<String> availableUnits = [];
  Product? matchedProduct;

  String? errorMessage;

  ConfirmSaleViewModel({required this.draft}) {
    itemName = draft.itemName;
    quantityText = draft.quantity % 1 == 0
        ? draft.quantity.toInt().toString()
        : draft.quantity.toString();
    totalPriceText = draft.totalPrice > 0
        ? draft.totalPrice.toCurrency(withSymbol: false, forceDecimals: false)
        : '';

    final pm = draft.paymentMethod.toLowerCase();
    if (pm == 'credit' || pm == 'unpaid') {
      isPaid = false;
      paymentMethod = 'cash';
    } else {
      isPaid = true;
      paymentMethod = (pm == 'transfer' || pm == 'pos' || pm == 'partial') ? pm : 'cash';
    }

    customerName = draft.customerName ?? '';
    amountPaidText = draft.amountPaid != null
        ? draft.amountPaid!.toCurrency(withSymbol: false, forceDecimals: false)
        : '';
    rawTranscript = draft.rawTranscript;

    _initUnits();
  }

  void _initUnits() {
    availableUnits = List.from(defaultUnits);
    final draftUnit = draft.unit.trim();

    if (draftUnit.isNotEmpty) {
      final matchedIdx = availableUnits.indexWhere(
        (u) => u.toLowerCase() == draftUnit.toLowerCase(),
      );
      if (matchedIdx != -1) {
        selectedUnit = availableUnits[matchedIdx];
      } else {
        availableUnits.insert(0, draftUnit);
        selectedUnit = draftUnit;
      }
    } else {
      selectedUnit = availableUnits.first;
    }

    _loadMatchedProduct();
  }

  Future<void> _loadMatchedProduct() async {
    try {
      final products = await _productRepository.getProducts();
      for (final p in products) {
        if (p.name.toLowerCase() == itemName.toLowerCase()) {
          matchedProduct = p;
          bool updated = false;

          final mainUnitIdx = availableUnits.indexWhere(
            (u) => u.toLowerCase() == p.unitType.toLowerCase(),
          );
          if (mainUnitIdx == -1) {
            availableUnits.insert(0, p.unitType);
            updated = true;
          }

          if (p.smallUnitName != null && p.smallUnitName!.isNotEmpty) {
            final smallUnitIdx = availableUnits.indexWhere(
              (u) => u.toLowerCase() == p.smallUnitName!.toLowerCase(),
            );
            if (smallUnitIdx == -1) {
              availableUnits.insert(1, p.smallUnitName!);
              updated = true;
            }
          }

          if (updated) notifyListeners();
          break;
        }
      }
    } catch (_) {}
  }

  void setSelectedUnit(String? unit) {
    if (unit != null) {
      selectedUnit = unit;
      errorMessage = null;
      notifyListeners();
    }
  }

  void setIsPaid(bool val) {
    isPaid = val;
    errorMessage = null;
    notifyListeners();
  }

  void setItemName(String val) {
    itemName = val.trim();
    errorMessage = null;
    notifyListeners();
  }

  void setQuantity(String val) {
    quantityText = val.trim();
    errorMessage = null;
    notifyListeners();
  }

  void setTotalPrice(String val) {
    totalPriceText = val.trim();
    errorMessage = null;
    notifyListeners();
  }

  void setPaymentMethod(String method) {
    paymentMethod = method;
    errorMessage = null;
    notifyListeners();
  }

  void setCustomerName(String val) {
    customerName = val.trim();
    errorMessage = null;
    notifyListeners();
  }

  void setAmountPaid(String val) {
    amountPaidText = val.trim();
    errorMessage = null;
    notifyListeners();
  }

  bool get isPartial => isPaid && paymentMethod == 'partial';

  bool get isFormValid {
    final qty = double.tryParse(quantityText);
    final price = double.tryParse(totalPriceText.replaceAll(',', ''));

    if (itemName.isEmpty || qty == null || qty <= 0 || price == null || price <= 0) {
      return false;
    }

    if (!isPaid && customerName.isEmpty) {
      return false;
    }

    if (isPartial) {
      final paid = double.tryParse(amountPaidText.replaceAll(',', ''));
      if (paid == null || paid <= 0) {
        return false;
      }
    }

    return true;
  }

  Future<void> confirmAndSave() async {
    if (!isFormValid) {
      if (!isPaid && customerName.isEmpty) {
        errorMessage = 'Customer name is required for unpaid sales.';
      } else if (isPartial && (double.tryParse(amountPaidText.replaceAll(',', '')) ?? 0) <= 0) {
        errorMessage = 'Please enter a valid amount paid for partial payments.';
      } else {
        errorMessage = 'Please check your item details and price.';
      }
      notifyListeners();
      return;
    }

    setBusy(true);
    errorMessage = null;

    bool saved = false;

    try {
      final qty = double.tryParse(quantityText) ?? 1.0;
      final total = double.tryParse(totalPriceText.replaceAll(',', '')) ?? 0.0;

      int quantityToDeduct = qty.toInt();
      if (matchedProduct != null &&
          matchedProduct!.smallUnitName != null &&
          matchedProduct!.smallUnitQuantity != null &&
          matchedProduct!.smallUnitQuantity! > 0 &&
          selectedUnit.toLowerCase() == matchedProduct!.smallUnitName!.toLowerCase()) {
        final mainUnits = qty / matchedProduct!.smallUnitQuantity!;
        quantityToDeduct = mainUnits.ceil();
      }

      final String saleStatus;
      final double saleAmountPaid;
      final double saleAmountOwed;

      if (!isPaid) {
        saleStatus = 'pending';
        saleAmountPaid = 0.0;
        saleAmountOwed = total;
      } else if (paymentMethod == 'transfer') {
        saleStatus = 'pending';
        saleAmountPaid = 0.0;
        saleAmountOwed = total;
      } else if (paymentMethod == 'partial') {
        final paid = double.tryParse(amountPaidText.replaceAll(',', '')) ?? 0.0;
        saleStatus = 'partial';
        saleAmountPaid = paid;
        saleAmountOwed = total - paid;
      } else {
        saleStatus = 'paid';
        saleAmountPaid = total;
        saleAmountOwed = 0.0;
      }

      final sale = Sale(
        id: DateTime.now().millisecondsSinceEpoch.toString(),
        items: [
          SaleItem(
            productId: matchedProduct?.id ?? itemName,
            productName: itemName,
            quantity: qty.toInt(),
            unitPrice: qty > 0 ? total / qty : total,
            unit: selectedUnit,
          ),
        ],
        totalAmount: total,
        createdAt: DateTime.now(),
        rawText: rawTranscript,
        isPaid: saleStatus == 'paid',
        customerName: customerName.isNotEmpty ? customerName : null,
        paymentMethod: isPaid ? paymentMethod : 'credit',
        amountPaid: saleAmountPaid,
        amountOwed: saleAmountOwed,
        status: saleStatus,
      );

      await _saleRepository.saveSaleAndDeductStock(
        sale: sale,
        itemName: itemName,
        quantityToDeduct: quantityToDeduct,
      );

      saved = true;
    } catch (e) {
      errorMessage = 'Failed to save sale. Please try again.';
    } finally {
      setBusy(false);
      notifyListeners();
    }

    if (saved) {
      _navigationService.clearStackAndShow(Routes.homeView);
    }
  }

  Future<void> discardSale() async {
    final response = await _dialogService.showConfirmationDialog(
      title: 'Discard Sale?',
      description: 'Are you sure you want to discard this sale log?',
      confirmationTitle: 'Discard',
      cancelTitle: 'Cancel',
    );

    if (response != null && response.confirmed) {
      _navigationService.clearStackAndShow(Routes.homeView);
    }
  }
}
