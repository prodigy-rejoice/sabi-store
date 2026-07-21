import 'package:flutter/material.dart';
import 'package:stacked/stacked.dart';
import '../../common/app_colors.dart';
import '../../common/app_strings.dart';
import '../../common/ui_helpers.dart';
import 'payment_status_viewmodel.dart';

class PaymentStatusView extends StackedView<PaymentStatusViewModel> {
  const PaymentStatusView({super.key});

  @override
  Widget builder(
    BuildContext context,
    PaymentStatusViewModel viewModel,
    Widget? child,
  ) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: const Text(AppStrings.paymentStatusTitle),
        backgroundColor: AppColors.primary,
        foregroundColor: Colors.white,
      ),
      body: viewModel.isBusy
          ? const Center(child: CircularProgressIndicator())
          : Padding(
              padding: const EdgeInsets.all(20.0),
              child: Card(
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16.0),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(20.0),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Icon(
                        Icons.account_balance_rounded,
                        size: 64.0,
                        color: AppColors.primary,
                      ),
                      verticalSpaceMedium,
                      const Text(
                        'Virtual Account Details',
                        style: TextStyle(
                          fontSize: 18.0,
                          fontWeight: FontWeight.bold,
                          color: AppColors.textPrimary,
                        ),
                      ),
                      verticalSpaceSmall,
                      Text(
                        'Status: ${viewModel.payment?.status ?? "PENDING"}',
                        style: const TextStyle(
                          color: AppColors.warning,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
    );
  }

  @override
  void onViewModelReady(PaymentStatusViewModel viewModel) {
    viewModel.init();
  }

  @override
  PaymentStatusViewModel viewModelBuilder(BuildContext context) =>
      PaymentStatusViewModel();
}
