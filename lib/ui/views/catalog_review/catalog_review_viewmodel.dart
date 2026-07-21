import 'package:stacked/stacked.dart';
import 'package:stacked_services/stacked_services.dart';
import '../../../app/app.locator.dart';
import '../../../app/app.router.dart';
import '../../../models/product.dart';
import '../../../repositories/product_repository.dart';

class CatalogReviewViewModel extends BaseViewModel {
  final NavigationService _navigationService = locator<NavigationService>();
  final ProductRepository _productRepository = locator<ProductRepository>();

  List<Product> products = [];

  Future<void> init() async {
    setBusy(true);
    products = await _productRepository.getProducts();
    setBusy(false);
  }

  int get totalItemsCount => products.length;

  double get totalValue {
    return products.fold(
      0.0,
      (sum, item) => sum + (item.price * (item.stockQuantity > 0 ? item.stockQuantity : 1)),
    );
  }

  String get formattedTotalValue {
    return '₦${totalValue.toStringAsFixed(2)}';
  }

  void addAnotherItem() {
    _navigationService.replaceWithAddProductView();
  }

  void confirmAll() {
    _navigationService.clearStackAndShow(Routes.homeView);
  }
}
