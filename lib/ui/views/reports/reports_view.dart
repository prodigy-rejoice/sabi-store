import 'package:flutter/material.dart';
import 'package:stacked/stacked.dart';
import '../../common/app_colors.dart';
import '../../common/ui_helpers.dart';
import 'reports_viewmodel.dart';

class ReportsView extends StackedView<ReportsViewModel> {
  const ReportsView({super.key});

  @override
  Widget builder(
    BuildContext context,
    ReportsViewModel viewModel,
    Widget? child,
  ) {
    final dateStr =
        '${viewModel.selectedDate.day}/${viewModel.selectedDate.month}/${viewModel.selectedDate.year}';

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: const Text(
          'Business Reports',
          style: TextStyle(
            fontWeight: FontWeight.bold,
            color: AppColors.textPrimary,
          ),
        ),
        backgroundColor: Colors.white,
        foregroundColor: AppColors.textPrimary,
        elevation: 0,
      ),
      body: SafeArea(
        child: viewModel.isBusy
            ? const Center(child: CircularProgressIndicator())
            : SingleChildScrollView(
                padding: const EdgeInsets.all(20.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text(
                          'DAILY SUMMARY',
                          style: TextStyle(
                            fontSize: 11.0,
                            fontWeight: FontWeight.bold,
                            letterSpacing: 0.8,
                            color: AppColors.textSecondary,
                          ),
                        ),
                        ActionChip(
                          avatar: const Icon(
                            Icons.calendar_today_rounded,
                            size: 14.0,
                            color: AppColors.textPrimary,
                          ),
                          label: Text(dateStr),
                          onPressed: () async {
                            final picked = await showDatePicker(
                              context: context,
                              initialDate: viewModel.selectedDate,
                              firstDate: DateTime(2020),
                              lastDate: DateTime.now(),
                            );
                            if (picked != null) {
                              viewModel.updateDate(picked);
                            }
                          },
                          backgroundColor: const Color(0xFFF1F5F9),
                          side: const BorderSide(color: AppColors.border),
                        ),
                      ],
                    ),
                    verticalSpaceSmall,
                    Container(
                      padding: const EdgeInsets.all(20.0),
                      decoration: BoxDecoration(
                        color: Colors.black,
                        borderRadius: BorderRadius.circular(16.0),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              const Text(
                                'Total Sales',
                                style: TextStyle(
                                  color: Colors.white70,
                                  fontSize: 13.0,
                                ),
                              ),
                              Container(
                                padding: const EdgeInsets.all(6.0),
                                decoration: BoxDecoration(
                                  color: Colors.white.withValues(alpha: 0.15),
                                  shape: BoxShape.circle,
                                ),
                                child: const Icon(
                                  Icons.trending_up_rounded,
                                  color: Colors.white,
                                  size: 16.0,
                                ),
                              ),
                            ],
                          ),
                          verticalSpaceTiny,
                          Text(
                            formatCurrency(viewModel.summary?.totalSales ?? 0.0),
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 28.0,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          verticalSpaceMedium,
                          const Divider(color: Colors.white24, height: 1.0),
                          verticalSpaceMedium,
                          Row(
                            children: [
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    const Text(
                                      'COLLECTED',
                                      style: TextStyle(
                                        color: Colors.white54,
                                        fontSize: 10.0,
                                        fontWeight: FontWeight.bold,
                                        letterSpacing: 0.6,
                                      ),
                                    ),
                                    verticalSpaceTiny,
                                    Text(
                                      formatCurrency(
                                          viewModel.summary?.totalCollected ??
                                              0.0),
                                      style: const TextStyle(
                                        color: Colors.white,
                                        fontSize: 16.0,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    const Text(
                                      'OWED',
                                      style: TextStyle(
                                        color: Colors.white54,
                                        fontSize: 10.0,
                                        fontWeight: FontWeight.bold,
                                        letterSpacing: 0.6,
                                      ),
                                    ),
                                    verticalSpaceTiny,
                                    Text(
                                      formatCurrency(
                                          viewModel.summary?.totalOwed ?? 0.0),
                                      style: TextStyle(
                                        color: (viewModel.summary?.totalOwed ?? 0) > 0
                                            ? const Color(0xFFFF6B6B)
                                            : Colors.white,
                                        fontSize: 16.0,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                    verticalSpaceMedium,
                    Row(
                      children: [
                        Expanded(
                          child: Container(
                            padding: const EdgeInsets.all(14.0),
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(12.0),
                              border: Border.all(color: AppColors.border),
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                const Text(
                                  'TRANSACTIONS',
                                  style: TextStyle(
                                    fontSize: 10.0,
                                    fontWeight: FontWeight.bold,
                                    letterSpacing: 0.6,
                                    color: AppColors.textSecondary,
                                  ),
                                ),
                                verticalSpaceTiny,
                                Text(
                                  '${viewModel.summary?.totalTransactions ?? 0}',
                                  style: const TextStyle(
                                    fontSize: 22.0,
                                    fontWeight: FontWeight.bold,
                                    color: AppColors.textPrimary,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                        horizontalSpaceSmall,
                        Expanded(
                          child: Container(
                            padding: const EdgeInsets.all(14.0),
                            decoration: BoxDecoration(
                              color: (viewModel.summary?.totalOwed ?? 0) > 0
                                  ? const Color(0xFFFFF3F3)
                                  : Colors.white,
                              borderRadius: BorderRadius.circular(12.0),
                              border: Border.all(
                                color: (viewModel.summary?.totalOwed ?? 0) > 0
                                    ? AppColors.error
                                    : AppColors.border,
                              ),
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                const Text(
                                  'OUTSTANDING',
                                  style: TextStyle(
                                    fontSize: 10.0,
                                    fontWeight: FontWeight.bold,
                                    letterSpacing: 0.6,
                                    color: AppColors.error,
                                  ),
                                ),
                                verticalSpaceTiny,
                                Text(
                                  formatCurrency(
                                      viewModel.summary?.totalOwed ?? 0.0),
                                  style: const TextStyle(
                                    fontSize: 18.0,
                                    fontWeight: FontWeight.bold,
                                    color: AppColors.error,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                    if (viewModel.summary?.itemsSold.isNotEmpty ?? false) ...[
                      verticalSpaceMedium,
                      const Text(
                        'ITEMS SOLD TODAY',
                        style: TextStyle(
                          fontSize: 11.0,
                          fontWeight: FontWeight.bold,
                          letterSpacing: 0.8,
                          color: AppColors.textSecondary,
                        ),
                      ),
                      verticalSpaceSmall,
                      Container(
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(14.0),
                          border: Border.all(color: AppColors.border),
                        ),
                        child: Column(
                          children: [
                            ...viewModel.summary!.itemsSold.asMap().entries.map((entry) {
                              final idx = entry.key;
                              final item = entry.value;
                              final isLast =
                                  idx == viewModel.summary!.itemsSold.length - 1;
                              return Column(
                                children: [
                                  Padding(
                                    padding: const EdgeInsets.symmetric(
                                        horizontal: 16.0, vertical: 12.0),
                                    child: Row(
                                      children: [
                                        Container(
                                          width: 36.0,
                                          height: 36.0,
                                          decoration: BoxDecoration(
                                            color: const Color(0xFFF1F5F9),
                                            borderRadius:
                                                BorderRadius.circular(8.0),
                                          ),
                                          child: Center(
                                            child: Text(
                                              '×${item.quantity}',
                                              style: const TextStyle(
                                                fontWeight: FontWeight.bold,
                                                fontSize: 12.0,
                                                color: AppColors.textPrimary,
                                              ),
                                            ),
                                          ),
                                        ),
                                        horizontalSpaceSmall,
                                        Expanded(
                                          child: Text(
                                            item.name,
                                            style: const TextStyle(
                                              fontWeight: FontWeight.w600,
                                              fontSize: 14.0,
                                              color: AppColors.textPrimary,
                                            ),
                                          ),
                                        ),
                                        Text(
                                          formatCurrency(item.totalPrice),
                                          style: const TextStyle(
                                            fontWeight: FontWeight.bold,
                                            fontSize: 14.0,
                                            color: AppColors.textPrimary,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                  if (!isLast)
                                    const Divider(
                                        height: 1.0, color: AppColors.border),
                                ],
                              );
                            }),
                          ],
                        ),
                      ),
                    ],
                    verticalSpaceMedium,
                    if (viewModel.successMessage != null) ...[
                      Text(
                        viewModel.successMessage!,
                        textAlign: TextAlign.center,
                        style: const TextStyle(
                          color: AppColors.success,
                          fontWeight: FontWeight.bold,
                          fontSize: 14.0,
                        ),
                      ),
                      verticalSpaceSmall,
                    ],
                    if (viewModel.errorMessage != null) ...[
                      Text(
                        viewModel.errorMessage!,
                        textAlign: TextAlign.center,
                        style: const TextStyle(
                          color: AppColors.error,
                          fontWeight: FontWeight.bold,
                          fontSize: 14.0,
                        ),
                      ),
                      verticalSpaceSmall,
                    ],
                    ElevatedButton.icon(
                      onPressed:
                          viewModel.isSending ? null : viewModel.sendReportEmail,
                      icon: viewModel.isSending
                          ? const SizedBox(
                              height: 18.0,
                              width: 18.0,
                              child: CircularProgressIndicator(
                                strokeWidth: 2.0,
                                valueColor:
                                    AlwaysStoppedAnimation<Color>(Colors.white),
                              ),
                            )
                          : const Icon(Icons.description_rounded, size: 20.0),
                      label: const Text(
                        'Send Report to Email',
                        style: TextStyle(
                          fontSize: 15.0,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.black,
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(vertical: 16.0),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12.0),
                        ),
                      ),
                    ),
                    verticalSpaceTiny,
                    const Text(
                      'Sends a full summary to your email',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 12.0,
                        color: AppColors.textSecondary,
                      ),
                    ),
                  ],
                ),
              ),
      ),
    );
  }

  @override
  void onViewModelReady(ReportsViewModel viewModel) {
    viewModel.init();
  }

  @override
  ReportsViewModel viewModelBuilder(BuildContext context) => ReportsViewModel();
}
