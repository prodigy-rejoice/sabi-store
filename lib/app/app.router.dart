// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format width=80

// **************************************************************************
// StackedNavigatorGenerator
// **************************************************************************

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:flutter/foundation.dart' as _i21;
import 'package:flutter/material.dart' as _i20;
import 'package:flutter/material.dart';
import 'package:monnify_hackathon/models/product.dart' as _i22;
import 'package:monnify_hackathon/models/sale_draft.dart' as _i23;
import 'package:monnify_hackathon/ui/views/add_product/add_product_view.dart'
    as _i9;
import 'package:monnify_hackathon/ui/views/catalog_review/catalog_review_view.dart'
    as _i10;
import 'package:monnify_hackathon/ui/views/catalog_setup_paths/catalog_setup_paths_view.dart'
    as _i8;
import 'package:monnify_hackathon/ui/views/confirm_sale/confirm_sale_view.dart'
    as _i12;
import 'package:monnify_hackathon/ui/views/debts/debts_view.dart' as _i19;
import 'package:monnify_hackathon/ui/views/home/home_view.dart' as _i11;
import 'package:monnify_hackathon/ui/views/inventory/inventory_view.dart'
    as _i14;
import 'package:monnify_hackathon/ui/views/log_sale/log_sale_view.dart' as _i13;
import 'package:monnify_hackathon/ui/views/login/login_view.dart' as _i4;
import 'package:monnify_hackathon/ui/views/onboarding/onboarding_view.dart'
    as _i2;
import 'package:monnify_hackathon/ui/views/otp_verification/otp_verification_view.dart'
    as _i6;
import 'package:monnify_hackathon/ui/views/payment_setup/payment_setup_view.dart'
    as _i7;
import 'package:monnify_hackathon/ui/views/payment_status/payment_status_view.dart'
    as _i17;
import 'package:monnify_hackathon/ui/views/payments/payments_view.dart' as _i18;
import 'package:monnify_hackathon/ui/views/phone_entry/phone_entry_view.dart'
    as _i5;
import 'package:monnify_hackathon/ui/views/reports/reports_view.dart' as _i15;
import 'package:monnify_hackathon/ui/views/sign_up/sign_up_view.dart' as _i3;
import 'package:monnify_hackathon/ui/views/staff/staff_view.dart' as _i16;
import 'package:stacked/stacked.dart' as _i1;
import 'package:stacked_services/stacked_services.dart' as _i24;

class Routes {
  static const onboardingView = '/';

  static const signUpView = '/sign-up-view';

  static const loginView = '/login-view';

  static const phoneEntryView = '/phone-entry-view';

  static const otpVerificationView = '/otp-verification-view';

  static const paymentSetupView = '/payment-setup-view';

  static const catalogSetupPathsView = '/catalog-setup-paths-view';

  static const addProductView = '/add-product-view';

  static const catalogReviewView = '/catalog-review-view';

  static const homeView = '/home-view';

  static const confirmSaleView = '/confirm-sale-view';

  static const logSaleView = '/log-sale-view';

  static const inventoryView = '/inventory-view';

  static const reportsView = '/reports-view';

  static const staffView = '/staff-view';

  static const paymentStatusView = '/payment-status-view';

  static const paymentsView = '/payments-view';

  static const debtsView = '/debts-view';

  static const all = <String>{
    onboardingView,
    signUpView,
    loginView,
    phoneEntryView,
    otpVerificationView,
    paymentSetupView,
    catalogSetupPathsView,
    addProductView,
    catalogReviewView,
    homeView,
    confirmSaleView,
    logSaleView,
    inventoryView,
    reportsView,
    staffView,
    paymentStatusView,
    paymentsView,
    debtsView,
  };
}

class StackedRouter extends _i1.RouterBase {
  final _routes = <_i1.RouteDef>[
    _i1.RouteDef(Routes.onboardingView, page: _i2.OnboardingView),
    _i1.RouteDef(Routes.signUpView, page: _i3.SignUpView),
    _i1.RouteDef(Routes.loginView, page: _i4.LoginView),
    _i1.RouteDef(Routes.phoneEntryView, page: _i5.PhoneEntryView),
    _i1.RouteDef(Routes.otpVerificationView, page: _i6.OtpVerificationView),
    _i1.RouteDef(Routes.paymentSetupView, page: _i7.PaymentSetupView),
    _i1.RouteDef(Routes.catalogSetupPathsView, page: _i8.CatalogSetupPathsView),
    _i1.RouteDef(Routes.addProductView, page: _i9.AddProductView),
    _i1.RouteDef(Routes.catalogReviewView, page: _i10.CatalogReviewView),
    _i1.RouteDef(Routes.homeView, page: _i11.HomeView),
    _i1.RouteDef(Routes.confirmSaleView, page: _i12.ConfirmSaleView),
    _i1.RouteDef(Routes.logSaleView, page: _i13.LogSaleView),
    _i1.RouteDef(Routes.inventoryView, page: _i14.InventoryView),
    _i1.RouteDef(Routes.reportsView, page: _i15.ReportsView),
    _i1.RouteDef(Routes.staffView, page: _i16.StaffView),
    _i1.RouteDef(Routes.paymentStatusView, page: _i17.PaymentStatusView),
    _i1.RouteDef(Routes.paymentsView, page: _i18.PaymentsView),
    _i1.RouteDef(Routes.debtsView, page: _i19.DebtsView),
  ];

  final _pagesMap = <Type, _i1.StackedRouteFactory>{
    _i2.OnboardingView: (data) {
      final args = data.getArgs<OnboardingViewArguments>(
        orElse: () => const OnboardingViewArguments(),
      );
      return _i20.MaterialPageRoute<dynamic>(
        builder: (context) => _i2.OnboardingView(key: args.key),
        settings: data,
      );
    },
    _i3.SignUpView: (data) {
      final args = data.getArgs<SignUpViewArguments>(
        orElse: () => const SignUpViewArguments(),
      );
      return _i20.MaterialPageRoute<dynamic>(
        builder: (context) => _i3.SignUpView(key: args.key),
        settings: data,
      );
    },
    _i4.LoginView: (data) {
      final args = data.getArgs<LoginViewArguments>(
        orElse: () => const LoginViewArguments(),
      );
      return _i20.MaterialPageRoute<dynamic>(
        builder: (context) => _i4.LoginView(key: args.key),
        settings: data,
      );
    },
    _i5.PhoneEntryView: (data) {
      final args = data.getArgs<PhoneEntryViewArguments>(
        orElse: () => const PhoneEntryViewArguments(),
      );
      return _i20.MaterialPageRoute<dynamic>(
        builder: (context) => _i5.PhoneEntryView(key: args.key),
        settings: data,
      );
    },
    _i6.OtpVerificationView: (data) {
      final args = data.getArgs<OtpVerificationViewArguments>(nullOk: false);
      return _i20.MaterialPageRoute<dynamic>(
        builder: (context) => _i6.OtpVerificationView(
          key: args.key,
          phoneNumber: args.phoneNumber,
        ),
        settings: data,
      );
    },
    _i7.PaymentSetupView: (data) {
      final args = data.getArgs<PaymentSetupViewArguments>(
        orElse: () => const PaymentSetupViewArguments(),
      );
      return _i20.MaterialPageRoute<dynamic>(
        builder: (context) => _i7.PaymentSetupView(key: args.key),
        settings: data,
      );
    },
    _i8.CatalogSetupPathsView: (data) {
      final args = data.getArgs<CatalogSetupPathsViewArguments>(
        orElse: () => const CatalogSetupPathsViewArguments(),
      );
      return _i20.MaterialPageRoute<dynamic>(
        builder: (context) => _i8.CatalogSetupPathsView(key: args.key),
        settings: data,
      );
    },
    _i9.AddProductView: (data) {
      final args = data.getArgs<AddProductViewArguments>(
        orElse: () => const AddProductViewArguments(),
      );
      return _i20.MaterialPageRoute<dynamic>(
        builder: (context) => _i9.AddProductView(
          key: args.key,
          productToEdit: args.productToEdit,
        ),
        settings: data,
      );
    },
    _i10.CatalogReviewView: (data) {
      final args = data.getArgs<CatalogReviewViewArguments>(
        orElse: () => const CatalogReviewViewArguments(),
      );
      return _i20.MaterialPageRoute<dynamic>(
        builder: (context) => _i10.CatalogReviewView(key: args.key),
        settings: data,
      );
    },
    _i11.HomeView: (data) {
      final args = data.getArgs<HomeViewArguments>(
        orElse: () => const HomeViewArguments(),
      );
      return _i20.MaterialPageRoute<dynamic>(
        builder: (context) => _i11.HomeView(key: args.key),
        settings: data,
      );
    },
    _i12.ConfirmSaleView: (data) {
      final args = data.getArgs<ConfirmSaleViewArguments>(nullOk: false);
      return _i20.MaterialPageRoute<dynamic>(
        builder: (context) => _i12.ConfirmSaleView(
          key: args.key,
          draft: args.draft,
          customTitle: args.customTitle,
        ),
        settings: data,
      );
    },
    _i13.LogSaleView: (data) {
      final args = data.getArgs<LogSaleViewArguments>(
        orElse: () => const LogSaleViewArguments(),
      );
      return _i20.MaterialPageRoute<dynamic>(
        builder: (context) => _i13.LogSaleView(key: args.key),
        settings: data,
      );
    },
    _i14.InventoryView: (data) {
      final args = data.getArgs<InventoryViewArguments>(
        orElse: () => const InventoryViewArguments(),
      );
      return _i20.MaterialPageRoute<dynamic>(
        builder: (context) => _i14.InventoryView(
          key: args.key,
          initialLowStockFilter: args.initialLowStockFilter,
        ),
        settings: data,
      );
    },
    _i15.ReportsView: (data) {
      final args = data.getArgs<ReportsViewArguments>(
        orElse: () => const ReportsViewArguments(),
      );
      return _i20.MaterialPageRoute<dynamic>(
        builder: (context) => _i15.ReportsView(key: args.key),
        settings: data,
      );
    },
    _i16.StaffView: (data) {
      final args = data.getArgs<StaffViewArguments>(
        orElse: () => const StaffViewArguments(),
      );
      return _i20.MaterialPageRoute<dynamic>(
        builder: (context) => _i16.StaffView(key: args.key),
        settings: data,
      );
    },
    _i17.PaymentStatusView: (data) {
      final args = data.getArgs<PaymentStatusViewArguments>(
        orElse: () => const PaymentStatusViewArguments(),
      );
      return _i20.MaterialPageRoute<dynamic>(
        builder: (context) => _i17.PaymentStatusView(key: args.key),
        settings: data,
      );
    },
    _i18.PaymentsView: (data) {
      final args = data.getArgs<PaymentsViewArguments>(
        orElse: () => const PaymentsViewArguments(),
      );
      return _i20.MaterialPageRoute<dynamic>(
        builder: (context) => _i18.PaymentsView(key: args.key),
        settings: data,
      );
    },
    _i19.DebtsView: (data) {
      final args = data.getArgs<DebtsViewArguments>(
        orElse: () => const DebtsViewArguments(),
      );
      return _i20.MaterialPageRoute<dynamic>(
        builder: (context) => _i19.DebtsView(key: args.key),
        settings: data,
      );
    },
  };

  @override
  List<_i1.RouteDef> get routes => _routes;

  @override
  Map<Type, _i1.StackedRouteFactory> get pagesMap => _pagesMap;
}

class OnboardingViewArguments {
  const OnboardingViewArguments({this.key});

  final _i21.Key? key;

  @override
  String toString() {
    return '{"key": "$key"}';
  }

  @override
  bool operator ==(covariant OnboardingViewArguments other) {
    if (identical(this, other)) return true;
    return other.key == key;
  }

  @override
  int get hashCode {
    return key.hashCode;
  }
}

class SignUpViewArguments {
  const SignUpViewArguments({this.key});

  final _i21.Key? key;

  @override
  String toString() {
    return '{"key": "$key"}';
  }

  @override
  bool operator ==(covariant SignUpViewArguments other) {
    if (identical(this, other)) return true;
    return other.key == key;
  }

  @override
  int get hashCode {
    return key.hashCode;
  }
}

class LoginViewArguments {
  const LoginViewArguments({this.key});

  final _i21.Key? key;

  @override
  String toString() {
    return '{"key": "$key"}';
  }

  @override
  bool operator ==(covariant LoginViewArguments other) {
    if (identical(this, other)) return true;
    return other.key == key;
  }

  @override
  int get hashCode {
    return key.hashCode;
  }
}

class PhoneEntryViewArguments {
  const PhoneEntryViewArguments({this.key});

  final _i21.Key? key;

  @override
  String toString() {
    return '{"key": "$key"}';
  }

  @override
  bool operator ==(covariant PhoneEntryViewArguments other) {
    if (identical(this, other)) return true;
    return other.key == key;
  }

  @override
  int get hashCode {
    return key.hashCode;
  }
}

class OtpVerificationViewArguments {
  const OtpVerificationViewArguments({this.key, required this.phoneNumber});

  final _i21.Key? key;

  final String phoneNumber;

  @override
  String toString() {
    return '{"key": "$key", "phoneNumber": "$phoneNumber"}';
  }

  @override
  bool operator ==(covariant OtpVerificationViewArguments other) {
    if (identical(this, other)) return true;
    return other.key == key && other.phoneNumber == phoneNumber;
  }

  @override
  int get hashCode {
    return key.hashCode ^ phoneNumber.hashCode;
  }
}

class PaymentSetupViewArguments {
  const PaymentSetupViewArguments({this.key});

  final _i21.Key? key;

  @override
  String toString() {
    return '{"key": "$key"}';
  }

  @override
  bool operator ==(covariant PaymentSetupViewArguments other) {
    if (identical(this, other)) return true;
    return other.key == key;
  }

  @override
  int get hashCode {
    return key.hashCode;
  }
}

class CatalogSetupPathsViewArguments {
  const CatalogSetupPathsViewArguments({this.key});

  final _i21.Key? key;

  @override
  String toString() {
    return '{"key": "$key"}';
  }

  @override
  bool operator ==(covariant CatalogSetupPathsViewArguments other) {
    if (identical(this, other)) return true;
    return other.key == key;
  }

  @override
  int get hashCode {
    return key.hashCode;
  }
}

class AddProductViewArguments {
  const AddProductViewArguments({this.key, this.productToEdit});

  final _i21.Key? key;

  final _i22.Product? productToEdit;

  @override
  String toString() {
    return '{"key": "$key", "productToEdit": "$productToEdit"}';
  }

  @override
  bool operator ==(covariant AddProductViewArguments other) {
    if (identical(this, other)) return true;
    return other.key == key && other.productToEdit == productToEdit;
  }

  @override
  int get hashCode {
    return key.hashCode ^ productToEdit.hashCode;
  }
}

class CatalogReviewViewArguments {
  const CatalogReviewViewArguments({this.key});

  final _i21.Key? key;

  @override
  String toString() {
    return '{"key": "$key"}';
  }

  @override
  bool operator ==(covariant CatalogReviewViewArguments other) {
    if (identical(this, other)) return true;
    return other.key == key;
  }

  @override
  int get hashCode {
    return key.hashCode;
  }
}

class HomeViewArguments {
  const HomeViewArguments({this.key});

  final _i21.Key? key;

  @override
  String toString() {
    return '{"key": "$key"}';
  }

  @override
  bool operator ==(covariant HomeViewArguments other) {
    if (identical(this, other)) return true;
    return other.key == key;
  }

  @override
  int get hashCode {
    return key.hashCode;
  }
}

class ConfirmSaleViewArguments {
  const ConfirmSaleViewArguments({
    this.key,
    required this.draft,
    this.customTitle,
  });

  final _i21.Key? key;

  final _i23.SaleDraft draft;

  final String? customTitle;

  @override
  String toString() {
    return '{"key": "$key", "draft": "$draft", "customTitle": "$customTitle"}';
  }

  @override
  bool operator ==(covariant ConfirmSaleViewArguments other) {
    if (identical(this, other)) return true;
    return other.key == key &&
        other.draft == draft &&
        other.customTitle == customTitle;
  }

  @override
  int get hashCode {
    return key.hashCode ^ draft.hashCode ^ customTitle.hashCode;
  }
}

class LogSaleViewArguments {
  const LogSaleViewArguments({this.key});

  final _i21.Key? key;

  @override
  String toString() {
    return '{"key": "$key"}';
  }

  @override
  bool operator ==(covariant LogSaleViewArguments other) {
    if (identical(this, other)) return true;
    return other.key == key;
  }

  @override
  int get hashCode {
    return key.hashCode;
  }
}

class InventoryViewArguments {
  const InventoryViewArguments({this.key, this.initialLowStockFilter = false});

  final _i21.Key? key;

  final bool initialLowStockFilter;

  @override
  String toString() {
    return '{"key": "$key", "initialLowStockFilter": "$initialLowStockFilter"}';
  }

  @override
  bool operator ==(covariant InventoryViewArguments other) {
    if (identical(this, other)) return true;
    return other.key == key &&
        other.initialLowStockFilter == initialLowStockFilter;
  }

  @override
  int get hashCode {
    return key.hashCode ^ initialLowStockFilter.hashCode;
  }
}

class ReportsViewArguments {
  const ReportsViewArguments({this.key});

  final _i21.Key? key;

  @override
  String toString() {
    return '{"key": "$key"}';
  }

  @override
  bool operator ==(covariant ReportsViewArguments other) {
    if (identical(this, other)) return true;
    return other.key == key;
  }

  @override
  int get hashCode {
    return key.hashCode;
  }
}

class StaffViewArguments {
  const StaffViewArguments({this.key});

  final _i21.Key? key;

  @override
  String toString() {
    return '{"key": "$key"}';
  }

  @override
  bool operator ==(covariant StaffViewArguments other) {
    if (identical(this, other)) return true;
    return other.key == key;
  }

  @override
  int get hashCode {
    return key.hashCode;
  }
}

class PaymentStatusViewArguments {
  const PaymentStatusViewArguments({this.key});

  final _i21.Key? key;

  @override
  String toString() {
    return '{"key": "$key"}';
  }

  @override
  bool operator ==(covariant PaymentStatusViewArguments other) {
    if (identical(this, other)) return true;
    return other.key == key;
  }

  @override
  int get hashCode {
    return key.hashCode;
  }
}

class PaymentsViewArguments {
  const PaymentsViewArguments({this.key});

  final _i21.Key? key;

  @override
  String toString() {
    return '{"key": "$key"}';
  }

  @override
  bool operator ==(covariant PaymentsViewArguments other) {
    if (identical(this, other)) return true;
    return other.key == key;
  }

  @override
  int get hashCode {
    return key.hashCode;
  }
}

class DebtsViewArguments {
  const DebtsViewArguments({this.key});

  final _i21.Key? key;

  @override
  String toString() {
    return '{"key": "$key"}';
  }

  @override
  bool operator ==(covariant DebtsViewArguments other) {
    if (identical(this, other)) return true;
    return other.key == key;
  }

  @override
  int get hashCode {
    return key.hashCode;
  }
}

extension NavigatorStateExtension on _i24.NavigationService {
  Future<dynamic> navigateToOnboardingView({
    _i21.Key? key,
    int? routerId,
    bool preventDuplicates = true,
    Map<String, String>? parameters,
    Widget Function(BuildContext, Animation<double>, Animation<double>, Widget)?
    transition,
  }) async {
    return navigateTo<dynamic>(
      Routes.onboardingView,
      arguments: OnboardingViewArguments(key: key),
      id: routerId,
      preventDuplicates: preventDuplicates,
      parameters: parameters,
      transition: transition,
    );
  }

  Future<dynamic> navigateToSignUpView({
    _i21.Key? key,
    int? routerId,
    bool preventDuplicates = true,
    Map<String, String>? parameters,
    Widget Function(BuildContext, Animation<double>, Animation<double>, Widget)?
    transition,
  }) async {
    return navigateTo<dynamic>(
      Routes.signUpView,
      arguments: SignUpViewArguments(key: key),
      id: routerId,
      preventDuplicates: preventDuplicates,
      parameters: parameters,
      transition: transition,
    );
  }

  Future<dynamic> navigateToLoginView({
    _i21.Key? key,
    int? routerId,
    bool preventDuplicates = true,
    Map<String, String>? parameters,
    Widget Function(BuildContext, Animation<double>, Animation<double>, Widget)?
    transition,
  }) async {
    return navigateTo<dynamic>(
      Routes.loginView,
      arguments: LoginViewArguments(key: key),
      id: routerId,
      preventDuplicates: preventDuplicates,
      parameters: parameters,
      transition: transition,
    );
  }

  Future<dynamic> navigateToPhoneEntryView({
    _i21.Key? key,
    int? routerId,
    bool preventDuplicates = true,
    Map<String, String>? parameters,
    Widget Function(BuildContext, Animation<double>, Animation<double>, Widget)?
    transition,
  }) async {
    return navigateTo<dynamic>(
      Routes.phoneEntryView,
      arguments: PhoneEntryViewArguments(key: key),
      id: routerId,
      preventDuplicates: preventDuplicates,
      parameters: parameters,
      transition: transition,
    );
  }

  Future<dynamic> navigateToOtpVerificationView({
    _i21.Key? key,
    required String phoneNumber,
    int? routerId,
    bool preventDuplicates = true,
    Map<String, String>? parameters,
    Widget Function(BuildContext, Animation<double>, Animation<double>, Widget)?
    transition,
  }) async {
    return navigateTo<dynamic>(
      Routes.otpVerificationView,
      arguments: OtpVerificationViewArguments(
        key: key,
        phoneNumber: phoneNumber,
      ),
      id: routerId,
      preventDuplicates: preventDuplicates,
      parameters: parameters,
      transition: transition,
    );
  }

  Future<dynamic> navigateToPaymentSetupView({
    _i21.Key? key,
    int? routerId,
    bool preventDuplicates = true,
    Map<String, String>? parameters,
    Widget Function(BuildContext, Animation<double>, Animation<double>, Widget)?
    transition,
  }) async {
    return navigateTo<dynamic>(
      Routes.paymentSetupView,
      arguments: PaymentSetupViewArguments(key: key),
      id: routerId,
      preventDuplicates: preventDuplicates,
      parameters: parameters,
      transition: transition,
    );
  }

  Future<dynamic> navigateToCatalogSetupPathsView({
    _i21.Key? key,
    int? routerId,
    bool preventDuplicates = true,
    Map<String, String>? parameters,
    Widget Function(BuildContext, Animation<double>, Animation<double>, Widget)?
    transition,
  }) async {
    return navigateTo<dynamic>(
      Routes.catalogSetupPathsView,
      arguments: CatalogSetupPathsViewArguments(key: key),
      id: routerId,
      preventDuplicates: preventDuplicates,
      parameters: parameters,
      transition: transition,
    );
  }

  Future<dynamic> navigateToAddProductView({
    _i21.Key? key,
    _i22.Product? productToEdit,
    int? routerId,
    bool preventDuplicates = true,
    Map<String, String>? parameters,
    Widget Function(BuildContext, Animation<double>, Animation<double>, Widget)?
    transition,
  }) async {
    return navigateTo<dynamic>(
      Routes.addProductView,
      arguments: AddProductViewArguments(
        key: key,
        productToEdit: productToEdit,
      ),
      id: routerId,
      preventDuplicates: preventDuplicates,
      parameters: parameters,
      transition: transition,
    );
  }

  Future<dynamic> navigateToCatalogReviewView({
    _i21.Key? key,
    int? routerId,
    bool preventDuplicates = true,
    Map<String, String>? parameters,
    Widget Function(BuildContext, Animation<double>, Animation<double>, Widget)?
    transition,
  }) async {
    return navigateTo<dynamic>(
      Routes.catalogReviewView,
      arguments: CatalogReviewViewArguments(key: key),
      id: routerId,
      preventDuplicates: preventDuplicates,
      parameters: parameters,
      transition: transition,
    );
  }

  Future<dynamic> navigateToHomeView({
    _i21.Key? key,
    int? routerId,
    bool preventDuplicates = true,
    Map<String, String>? parameters,
    Widget Function(BuildContext, Animation<double>, Animation<double>, Widget)?
    transition,
  }) async {
    return navigateTo<dynamic>(
      Routes.homeView,
      arguments: HomeViewArguments(key: key),
      id: routerId,
      preventDuplicates: preventDuplicates,
      parameters: parameters,
      transition: transition,
    );
  }

  Future<dynamic> navigateToConfirmSaleView({
    _i21.Key? key,
    required _i23.SaleDraft draft,
    String? customTitle,
    int? routerId,
    bool preventDuplicates = true,
    Map<String, String>? parameters,
    Widget Function(BuildContext, Animation<double>, Animation<double>, Widget)?
    transition,
  }) async {
    return navigateTo<dynamic>(
      Routes.confirmSaleView,
      arguments: ConfirmSaleViewArguments(
        key: key,
        draft: draft,
        customTitle: customTitle,
      ),
      id: routerId,
      preventDuplicates: preventDuplicates,
      parameters: parameters,
      transition: transition,
    );
  }

  Future<dynamic> navigateToLogSaleView({
    _i21.Key? key,
    int? routerId,
    bool preventDuplicates = true,
    Map<String, String>? parameters,
    Widget Function(BuildContext, Animation<double>, Animation<double>, Widget)?
    transition,
  }) async {
    return navigateTo<dynamic>(
      Routes.logSaleView,
      arguments: LogSaleViewArguments(key: key),
      id: routerId,
      preventDuplicates: preventDuplicates,
      parameters: parameters,
      transition: transition,
    );
  }

  Future<dynamic> navigateToInventoryView({
    _i21.Key? key,
    bool initialLowStockFilter = false,
    int? routerId,
    bool preventDuplicates = true,
    Map<String, String>? parameters,
    Widget Function(BuildContext, Animation<double>, Animation<double>, Widget)?
    transition,
  }) async {
    return navigateTo<dynamic>(
      Routes.inventoryView,
      arguments: InventoryViewArguments(
        key: key,
        initialLowStockFilter: initialLowStockFilter,
      ),
      id: routerId,
      preventDuplicates: preventDuplicates,
      parameters: parameters,
      transition: transition,
    );
  }

  Future<dynamic> navigateToReportsView({
    _i21.Key? key,
    int? routerId,
    bool preventDuplicates = true,
    Map<String, String>? parameters,
    Widget Function(BuildContext, Animation<double>, Animation<double>, Widget)?
    transition,
  }) async {
    return navigateTo<dynamic>(
      Routes.reportsView,
      arguments: ReportsViewArguments(key: key),
      id: routerId,
      preventDuplicates: preventDuplicates,
      parameters: parameters,
      transition: transition,
    );
  }

  Future<dynamic> navigateToStaffView({
    _i21.Key? key,
    int? routerId,
    bool preventDuplicates = true,
    Map<String, String>? parameters,
    Widget Function(BuildContext, Animation<double>, Animation<double>, Widget)?
    transition,
  }) async {
    return navigateTo<dynamic>(
      Routes.staffView,
      arguments: StaffViewArguments(key: key),
      id: routerId,
      preventDuplicates: preventDuplicates,
      parameters: parameters,
      transition: transition,
    );
  }

  Future<dynamic> navigateToPaymentStatusView({
    _i21.Key? key,
    int? routerId,
    bool preventDuplicates = true,
    Map<String, String>? parameters,
    Widget Function(BuildContext, Animation<double>, Animation<double>, Widget)?
    transition,
  }) async {
    return navigateTo<dynamic>(
      Routes.paymentStatusView,
      arguments: PaymentStatusViewArguments(key: key),
      id: routerId,
      preventDuplicates: preventDuplicates,
      parameters: parameters,
      transition: transition,
    );
  }

  Future<dynamic> navigateToPaymentsView({
    _i21.Key? key,
    int? routerId,
    bool preventDuplicates = true,
    Map<String, String>? parameters,
    Widget Function(BuildContext, Animation<double>, Animation<double>, Widget)?
    transition,
  }) async {
    return navigateTo<dynamic>(
      Routes.paymentsView,
      arguments: PaymentsViewArguments(key: key),
      id: routerId,
      preventDuplicates: preventDuplicates,
      parameters: parameters,
      transition: transition,
    );
  }

  Future<dynamic> navigateToDebtsView({
    _i21.Key? key,
    int? routerId,
    bool preventDuplicates = true,
    Map<String, String>? parameters,
    Widget Function(BuildContext, Animation<double>, Animation<double>, Widget)?
    transition,
  }) async {
    return navigateTo<dynamic>(
      Routes.debtsView,
      arguments: DebtsViewArguments(key: key),
      id: routerId,
      preventDuplicates: preventDuplicates,
      parameters: parameters,
      transition: transition,
    );
  }

  Future<dynamic> replaceWithOnboardingView({
    _i21.Key? key,
    int? routerId,
    bool preventDuplicates = true,
    Map<String, String>? parameters,
    Widget Function(BuildContext, Animation<double>, Animation<double>, Widget)?
    transition,
  }) async {
    return replaceWith<dynamic>(
      Routes.onboardingView,
      arguments: OnboardingViewArguments(key: key),
      id: routerId,
      preventDuplicates: preventDuplicates,
      parameters: parameters,
      transition: transition,
    );
  }

  Future<dynamic> replaceWithSignUpView({
    _i21.Key? key,
    int? routerId,
    bool preventDuplicates = true,
    Map<String, String>? parameters,
    Widget Function(BuildContext, Animation<double>, Animation<double>, Widget)?
    transition,
  }) async {
    return replaceWith<dynamic>(
      Routes.signUpView,
      arguments: SignUpViewArguments(key: key),
      id: routerId,
      preventDuplicates: preventDuplicates,
      parameters: parameters,
      transition: transition,
    );
  }

  Future<dynamic> replaceWithLoginView({
    _i21.Key? key,
    int? routerId,
    bool preventDuplicates = true,
    Map<String, String>? parameters,
    Widget Function(BuildContext, Animation<double>, Animation<double>, Widget)?
    transition,
  }) async {
    return replaceWith<dynamic>(
      Routes.loginView,
      arguments: LoginViewArguments(key: key),
      id: routerId,
      preventDuplicates: preventDuplicates,
      parameters: parameters,
      transition: transition,
    );
  }

  Future<dynamic> replaceWithPhoneEntryView({
    _i21.Key? key,
    int? routerId,
    bool preventDuplicates = true,
    Map<String, String>? parameters,
    Widget Function(BuildContext, Animation<double>, Animation<double>, Widget)?
    transition,
  }) async {
    return replaceWith<dynamic>(
      Routes.phoneEntryView,
      arguments: PhoneEntryViewArguments(key: key),
      id: routerId,
      preventDuplicates: preventDuplicates,
      parameters: parameters,
      transition: transition,
    );
  }

  Future<dynamic> replaceWithOtpVerificationView({
    _i21.Key? key,
    required String phoneNumber,
    int? routerId,
    bool preventDuplicates = true,
    Map<String, String>? parameters,
    Widget Function(BuildContext, Animation<double>, Animation<double>, Widget)?
    transition,
  }) async {
    return replaceWith<dynamic>(
      Routes.otpVerificationView,
      arguments: OtpVerificationViewArguments(
        key: key,
        phoneNumber: phoneNumber,
      ),
      id: routerId,
      preventDuplicates: preventDuplicates,
      parameters: parameters,
      transition: transition,
    );
  }

  Future<dynamic> replaceWithPaymentSetupView({
    _i21.Key? key,
    int? routerId,
    bool preventDuplicates = true,
    Map<String, String>? parameters,
    Widget Function(BuildContext, Animation<double>, Animation<double>, Widget)?
    transition,
  }) async {
    return replaceWith<dynamic>(
      Routes.paymentSetupView,
      arguments: PaymentSetupViewArguments(key: key),
      id: routerId,
      preventDuplicates: preventDuplicates,
      parameters: parameters,
      transition: transition,
    );
  }

  Future<dynamic> replaceWithCatalogSetupPathsView({
    _i21.Key? key,
    int? routerId,
    bool preventDuplicates = true,
    Map<String, String>? parameters,
    Widget Function(BuildContext, Animation<double>, Animation<double>, Widget)?
    transition,
  }) async {
    return replaceWith<dynamic>(
      Routes.catalogSetupPathsView,
      arguments: CatalogSetupPathsViewArguments(key: key),
      id: routerId,
      preventDuplicates: preventDuplicates,
      parameters: parameters,
      transition: transition,
    );
  }

  Future<dynamic> replaceWithAddProductView({
    _i21.Key? key,
    _i22.Product? productToEdit,
    int? routerId,
    bool preventDuplicates = true,
    Map<String, String>? parameters,
    Widget Function(BuildContext, Animation<double>, Animation<double>, Widget)?
    transition,
  }) async {
    return replaceWith<dynamic>(
      Routes.addProductView,
      arguments: AddProductViewArguments(
        key: key,
        productToEdit: productToEdit,
      ),
      id: routerId,
      preventDuplicates: preventDuplicates,
      parameters: parameters,
      transition: transition,
    );
  }

  Future<dynamic> replaceWithCatalogReviewView({
    _i21.Key? key,
    int? routerId,
    bool preventDuplicates = true,
    Map<String, String>? parameters,
    Widget Function(BuildContext, Animation<double>, Animation<double>, Widget)?
    transition,
  }) async {
    return replaceWith<dynamic>(
      Routes.catalogReviewView,
      arguments: CatalogReviewViewArguments(key: key),
      id: routerId,
      preventDuplicates: preventDuplicates,
      parameters: parameters,
      transition: transition,
    );
  }

  Future<dynamic> replaceWithHomeView({
    _i21.Key? key,
    int? routerId,
    bool preventDuplicates = true,
    Map<String, String>? parameters,
    Widget Function(BuildContext, Animation<double>, Animation<double>, Widget)?
    transition,
  }) async {
    return replaceWith<dynamic>(
      Routes.homeView,
      arguments: HomeViewArguments(key: key),
      id: routerId,
      preventDuplicates: preventDuplicates,
      parameters: parameters,
      transition: transition,
    );
  }

  Future<dynamic> replaceWithConfirmSaleView({
    _i21.Key? key,
    required _i23.SaleDraft draft,
    String? customTitle,
    int? routerId,
    bool preventDuplicates = true,
    Map<String, String>? parameters,
    Widget Function(BuildContext, Animation<double>, Animation<double>, Widget)?
    transition,
  }) async {
    return replaceWith<dynamic>(
      Routes.confirmSaleView,
      arguments: ConfirmSaleViewArguments(
        key: key,
        draft: draft,
        customTitle: customTitle,
      ),
      id: routerId,
      preventDuplicates: preventDuplicates,
      parameters: parameters,
      transition: transition,
    );
  }

  Future<dynamic> replaceWithLogSaleView({
    _i21.Key? key,
    int? routerId,
    bool preventDuplicates = true,
    Map<String, String>? parameters,
    Widget Function(BuildContext, Animation<double>, Animation<double>, Widget)?
    transition,
  }) async {
    return replaceWith<dynamic>(
      Routes.logSaleView,
      arguments: LogSaleViewArguments(key: key),
      id: routerId,
      preventDuplicates: preventDuplicates,
      parameters: parameters,
      transition: transition,
    );
  }

  Future<dynamic> replaceWithInventoryView({
    _i21.Key? key,
    bool initialLowStockFilter = false,
    int? routerId,
    bool preventDuplicates = true,
    Map<String, String>? parameters,
    Widget Function(BuildContext, Animation<double>, Animation<double>, Widget)?
    transition,
  }) async {
    return replaceWith<dynamic>(
      Routes.inventoryView,
      arguments: InventoryViewArguments(
        key: key,
        initialLowStockFilter: initialLowStockFilter,
      ),
      id: routerId,
      preventDuplicates: preventDuplicates,
      parameters: parameters,
      transition: transition,
    );
  }

  Future<dynamic> replaceWithReportsView({
    _i21.Key? key,
    int? routerId,
    bool preventDuplicates = true,
    Map<String, String>? parameters,
    Widget Function(BuildContext, Animation<double>, Animation<double>, Widget)?
    transition,
  }) async {
    return replaceWith<dynamic>(
      Routes.reportsView,
      arguments: ReportsViewArguments(key: key),
      id: routerId,
      preventDuplicates: preventDuplicates,
      parameters: parameters,
      transition: transition,
    );
  }

  Future<dynamic> replaceWithStaffView({
    _i21.Key? key,
    int? routerId,
    bool preventDuplicates = true,
    Map<String, String>? parameters,
    Widget Function(BuildContext, Animation<double>, Animation<double>, Widget)?
    transition,
  }) async {
    return replaceWith<dynamic>(
      Routes.staffView,
      arguments: StaffViewArguments(key: key),
      id: routerId,
      preventDuplicates: preventDuplicates,
      parameters: parameters,
      transition: transition,
    );
  }

  Future<dynamic> replaceWithPaymentStatusView({
    _i21.Key? key,
    int? routerId,
    bool preventDuplicates = true,
    Map<String, String>? parameters,
    Widget Function(BuildContext, Animation<double>, Animation<double>, Widget)?
    transition,
  }) async {
    return replaceWith<dynamic>(
      Routes.paymentStatusView,
      arguments: PaymentStatusViewArguments(key: key),
      id: routerId,
      preventDuplicates: preventDuplicates,
      parameters: parameters,
      transition: transition,
    );
  }

  Future<dynamic> replaceWithPaymentsView({
    _i21.Key? key,
    int? routerId,
    bool preventDuplicates = true,
    Map<String, String>? parameters,
    Widget Function(BuildContext, Animation<double>, Animation<double>, Widget)?
    transition,
  }) async {
    return replaceWith<dynamic>(
      Routes.paymentsView,
      arguments: PaymentsViewArguments(key: key),
      id: routerId,
      preventDuplicates: preventDuplicates,
      parameters: parameters,
      transition: transition,
    );
  }

  Future<dynamic> replaceWithDebtsView({
    _i21.Key? key,
    int? routerId,
    bool preventDuplicates = true,
    Map<String, String>? parameters,
    Widget Function(BuildContext, Animation<double>, Animation<double>, Widget)?
    transition,
  }) async {
    return replaceWith<dynamic>(
      Routes.debtsView,
      arguments: DebtsViewArguments(key: key),
      id: routerId,
      preventDuplicates: preventDuplicates,
      parameters: parameters,
      transition: transition,
    );
  }
}
