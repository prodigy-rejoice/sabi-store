import 'package:stacked/stacked.dart';
import 'package:stacked_services/stacked_services.dart';
import '../../../app/app.locator.dart';
import '../../../app/app.router.dart';
import '../../../models/product.dart';
import '../../../repositories/product_repository.dart';

class InventoryViewModel extends StreamViewModel<List<Product>> {
  final NavigationService _navigationService = locator<NavigationService>();
  final DialogService _dialogService = locator<DialogService>();
  final ProductRepository _productRepository = locator<ProductRepository>();

  String _searchQuery = '';
  String get searchQuery => _searchQuery;

  bool _isAscending = true;
  bool get isAscending => _isAscending;

  bool _onlyLowStockFilter = false;
  bool get onlyLowStockFilter => _onlyLowStockFilter;

  String get sortLabel => _isAscending ? 'A-Z' : 'Z-A';

  @override
  Stream<List<Product>> get stream => _productRepository.productsStream();

  void setSearchQuery(String val) {
    _searchQuery = val.trim().toLowerCase();
    notifyListeners();
  }

  void toggleSortOrder() {
    _isAscending = !_isAscending;
    notifyListeners();
  }

  void setLowStockFilter(bool val) {
    _onlyLowStockFilter = val;
    notifyListeners();
  }

  List<Product> get filteredProducts {
    final list = (data ?? []).where((p) {
      final matchesSearch = p.name.toLowerCase().contains(_searchQuery);
      final matchesLowStock = !_onlyLowStockFilter || (p.stockQuantity <= p.lowStockThreshold);
      return matchesSearch && matchesLowStock;
    }).toList();

    list.sort((a, b) {
      final comp = a.name.toLowerCase().compareTo(b.name.toLowerCase());
      return _isAscending ? comp : -comp;
    });

    return list;
  }

  void navigateToAddProduct() {
    _navigationService.navigateToAddProductView();
  }

  void editProduct(Product product) {
    _navigationService.navigateToAddProductView(productToEdit: product);
  }

  Future<void> openFilterDialog() async {
    await _dialogService.showDialog(
      title: 'Filter Inventory',
      description: 'Showing low stock items filter can be toggled via the filter chips.',
      buttonTitle: 'OK',
    );
  }
}
