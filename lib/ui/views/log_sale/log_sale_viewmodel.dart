import 'package:stacked/stacked.dart';
import 'package:stacked_services/stacked_services.dart';
import '../../../app/app.locator.dart';
import '../../../app/app.router.dart';
import '../../../services/sale_parsing_service.dart';

class LogSaleViewModel extends BaseViewModel {
  final NavigationService _navigationService = locator<NavigationService>();
  final SaleParsingService _saleParsingService = locator<SaleParsingService>();

  bool isRecording = false;
  String inputText = '';

  void toggleRecording() {
    isRecording = !isRecording;
    notifyListeners();
  }

  void updateText(String val) {
    inputText = val;
    notifyListeners();
  }

  Future<void> submitSale() async {
    setBusy(true);

    final textToParse = inputText.isNotEmpty
        ? inputText
        : 'Sold 2 bags of rice for 5000 naira each';

    final draft = await _saleParsingService.parseSaleFromText(textToParse);

    setBusy(false);
    _navigationService.navigateToConfirmSaleView(draft: draft);
  }
}
