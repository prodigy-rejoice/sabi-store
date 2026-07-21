import 'package:stacked/stacked.dart';
import 'package:stacked_services/stacked_services.dart';
import '../../../app/app.locator.dart';
import '../../../models/product.dart';
import '../../../repositories/product_repository.dart';

class AddProductViewModel extends BaseViewModel {
  final NavigationService _navigationService = locator<NavigationService>();
  final ProductRepository _productRepository = locator<ProductRepository>();

  final Product? productToEdit;

  final List<String> unitTypes = const [
    'Bag',
    'Piece (Pcs)',
    'Carton',
    'Bottle',
    'Pack',
    'Crate',
    'Kg',
    'Liter',
    'Paint Bucket',
    'Roll',
    'Pair',
  ];

  String _name = '';
  String get name => _name;

  String _selectedUnitType = 'Bag';
  String get selectedUnitType => _selectedUnitType;

  String _priceText = '';
  String get priceText => _priceText;

  int _stockCount = 0;
  int get stockCount => _stockCount;

  String _smallUnitName = '';
  String get smallUnitName => _smallUnitName;

  String _quantityPerUnitText = '';
  String get quantityPerUnitText => _quantityPerUnitText;

  String? _imagePath;
  String? get imagePath => _imagePath;

  final String _category = 'General';
  String get category => _category;

  AddProductViewModel({this.productToEdit}) {
    if (productToEdit != null) {
      _name = productToEdit!.name;
      _selectedUnitType = productToEdit!.unitType;
      _priceText = productToEdit!.price.toString();
      _stockCount = productToEdit!.stockQuantity;
      _smallUnitName = productToEdit!.smallUnitName ?? '';
      _quantityPerUnitText = productToEdit!.smallUnitQuantity != null
          ? productToEdit!.smallUnitQuantity.toString()
          : '';
      _imagePath = productToEdit!.imagePath;
    }
  }

  String get titleText => productToEdit != null ? 'Edit Product' : 'Add Product';

  void setName(String val) {
    _name = val.trim();
    notifyListeners();
  }

  void setUnitType(String? val) {
    if (val != null) {
      _selectedUnitType = val;
      notifyListeners();
    }
  }

  void setPrice(String val) {
    _priceText = val.trim();
    notifyListeners();
  }

  void incrementStock() {
    _stockCount++;
    notifyListeners();
  }

  void decrementStock() {
    if (_stockCount > 0) {
      _stockCount--;
      notifyListeners();
    }
  }

  void setStockCount(int count) {
    if (count >= 0) {
      _stockCount = count;
      notifyListeners();
    }
  }

  void setStockText(String val) {
    final parsed = int.tryParse(val.trim());
    _stockCount = parsed ?? 0;
    notifyListeners();
  }

  void setSmallUnitName(String val) {
    _smallUnitName = val.trim();
    notifyListeners();
  }

  void setQuantityPerUnit(String val) {
    _quantityPerUnitText = val.trim();
    notifyListeners();
  }

  void pickImage() {
    _imagePath = 'assets/images/placeholder_product.png';
    notifyListeners();
  }

  String get calibrationSentence {
    final qty = _quantityPerUnitText.isEmpty ? 'X' : _quantityPerUnitText;
    final smallUnit = _smallUnitName.isEmpty ? 'Small Unit' : _smallUnitName;
    return '"There are $qty $smallUnit in 1 $_selectedUnitType"';
  }

  bool get isFormValid {
    final price = double.tryParse(_priceText.replaceAll(',', ''));
    return _name.isNotEmpty && price != null && price > 0;
  }

  Future<void> saveProduct() async {
    if (!isFormValid) return;

    setBusy(true);

    final smallQty = int.tryParse(_quantityPerUnitText);

    final product = Product(
      id: productToEdit?.id ?? DateTime.now().millisecondsSinceEpoch.toString(),
      name: _name,
      unitType: _selectedUnitType,
      price: double.parse(_priceText.replaceAll(',', '')),
      stockQuantity: _stockCount,
      category: _category,
      smallUnitName: _smallUnitName.isNotEmpty ? _smallUnitName : null,
      smallUnitQuantity: smallQty,
      imagePath: _imagePath,
      lowStockThreshold: productToEdit?.lowStockThreshold ?? 5,
    );

    if (productToEdit != null) {
      await _productRepository.updateProduct(product);
    } else {
      await _productRepository.addProduct(product);
    }

    setBusy(false);
    _navigationService.back();
  }

  void cancel() {
    _navigationService.back();
  }
}
