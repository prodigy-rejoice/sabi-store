import 'package:stacked/stacked_annotations.dart';
import 'package:stacked_services/stacked_services.dart';

import '../repositories/payment_repository.dart';
import '../repositories/product_repository.dart';
import '../repositories/sale_repository.dart';
import '../services/monnify_service.dart';
import '../services/otp_service.dart';
import '../services/report_service.dart';
import '../services/sale_parsing_service.dart';
import '../services/voice_transcription_service.dart';
import '../ui/views/add_product/add_product_view.dart';
import '../ui/views/catalog_review/catalog_review_view.dart';
import '../ui/views/catalog_setup_paths/catalog_setup_paths_view.dart';
import '../ui/views/confirm_sale/confirm_sale_view.dart';
import '../ui/views/home/home_view.dart';
import '../ui/views/debts/debts_view.dart';
import '../ui/views/inventory/inventory_view.dart';
import '../ui/views/log_sale/log_sale_view.dart';
import '../ui/views/login/login_view.dart';
import '../ui/views/onboarding/onboarding_view.dart';
import '../ui/views/otp_verification/otp_verification_view.dart';
import '../ui/views/payment_setup/payment_setup_view.dart';
import '../ui/views/payment_status/payment_status_view.dart';
import '../ui/views/payments/payments_view.dart';
import '../ui/views/phone_entry/phone_entry_view.dart';
import '../ui/views/reports/reports_view.dart';
import '../ui/views/sign_up/sign_up_view.dart';
import '../ui/views/staff/staff_view.dart';

@StackedApp(
  routes: [
    MaterialRoute(page: OnboardingView, initial: true),
    MaterialRoute(page: SignUpView),
    MaterialRoute(page: LoginView),
    MaterialRoute(page: PhoneEntryView),
    MaterialRoute(page: OtpVerificationView),
    MaterialRoute(page: PaymentSetupView),
    MaterialRoute(page: CatalogSetupPathsView),
    MaterialRoute(page: AddProductView),
    MaterialRoute(page: CatalogReviewView),
    MaterialRoute(page: HomeView),
    MaterialRoute(page: ConfirmSaleView),
    MaterialRoute(page: LogSaleView),
    MaterialRoute(page: InventoryView),
    MaterialRoute(page: ReportsView),
    MaterialRoute(page: StaffView),
    MaterialRoute(page: PaymentStatusView),
    MaterialRoute(page: PaymentsView),
    MaterialRoute(page: DebtsView),
  ],
  dependencies: [
    LazySingleton(classType: NavigationService),
    LazySingleton(classType: DialogService),
    LazySingleton(classType: BottomSheetService),
    LazySingleton(classType: SnackbarService),
    LazySingleton(classType: MockOtpService, asType: OtpService),
    LazySingleton(classType: VoiceTranscriptionService),
    LazySingleton(classType: SaleParsingService),
    LazySingleton(classType: MonnifyService),
    LazySingleton(classType: ReportService),
    LazySingleton(classType: ProductRepository),
    LazySingleton(classType: SaleRepository),
    LazySingleton(classType: PaymentRepository),
  ],
)
class App {}
