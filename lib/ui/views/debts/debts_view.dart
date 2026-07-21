import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:stacked/stacked.dart';
import '../../../models/sale.dart';
import '../../common/app_colors.dart';
import '../../common/ui_helpers.dart';
import 'debts_viewmodel.dart';

class DebtsView extends StackedView<DebtsViewModel> {
  const DebtsView({super.key});

  @override
  void onViewModelReady(DebtsViewModel viewModel) {
    viewModel.init();
  }

  @override
  Widget builder(
    BuildContext context,
    DebtsViewModel viewModel,
    Widget? child,
  ) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(
            Icons.chevron_left_rounded,
            color: AppColors.textPrimary,
            size: 28.0,
          ),
          onPressed: viewModel.goBack,
        ),
        title: const Text(
          'Outstanding Debts',
          style: TextStyle(
            color: AppColors.textPrimary,
            fontSize: 20.0,
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: false,
      ),
      body: SafeArea(
        child: viewModel.isBusy
            ? const Center(child: CircularProgressIndicator())
            : SingleChildScrollView(
                padding: const EdgeInsets.all(20.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(20.0),
                      decoration: BoxDecoration(
                        color: const Color(0xFFFFF3F3),
                        borderRadius: BorderRadius.circular(16.0),
                        border: Border.all(color: AppColors.error.withValues(alpha: 0.3)),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Row(
                            children: [
                              Icon(
                                Icons.account_balance_wallet_rounded,
                                color: AppColors.error,
                                size: 20.0,
                              ),
                              horizontalSpaceSmall,
                              Text(
                                'TOTAL OUTSTANDING DEBT',
                                style: TextStyle(
                                  fontSize: 11.0,
                                  fontWeight: FontWeight.bold,
                                  letterSpacing: 0.8,
                                  color: AppColors.error,
                                ),
                              ),
                            ],
                          ),
                          verticalSpaceSmall,
                          Text(
                            formatCurrency(viewModel.totalDebt),
                            style: const TextStyle(
                              fontSize: 28.0,
                              fontWeight: FontWeight.w800,
                              color: AppColors.error,
                            ),
                          ),
                          verticalSpaceTiny,
                          Text(
                            '${viewModel.debts.length} unpaid transaction${viewModel.debts.length == 1 ? "" : "s"}',
                            style: const TextStyle(
                              fontSize: 12.0,
                              color: AppColors.textSecondary,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ],
                      ),
                    ),
                    verticalSpaceLarge,
                    const Text(
                      'DEBTORS & UNPAID SALES',
                      style: TextStyle(
                        fontSize: 11.0,
                        fontWeight: FontWeight.bold,
                        letterSpacing: 0.8,
                        color: AppColors.textSecondary,
                      ),
                    ),
                    verticalSpaceSmall,
                    if (viewModel.debts.isEmpty)
                      const SizedBox(
                        height: 180,
                        child: Center(
                          child: Text(
                            'No outstanding debts!\nAll sales have been paid.',
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              color: AppColors.textSecondary,
                              fontSize: 14.0,
                            ),
                          ),
                        ),
                      )
                    else
                      ListView.separated(
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        itemCount: viewModel.debts.length,
                        separatorBuilder: (_, __) => verticalSpaceSmall,
                        itemBuilder: (context, index) {
                          final sale = viewModel.debts[index];
                          return _DebtTile(
                            sale: sale,
                            isMarkingPaid: viewModel.markingPaidId == sale.id,
                            onMarkAsPaid: () => viewModel.markAsPaid(sale.id),
                          );
                        },
                      ),
                  ],
                ),
              ),
      ),
    );
  }

  @override
  DebtsViewModel viewModelBuilder(BuildContext context) => DebtsViewModel();
}

class _DebtTile extends StatelessWidget {
  final Sale sale;
  final bool isMarkingPaid;
  final VoidCallback onMarkAsPaid;

  const _DebtTile({
    required this.sale,
    required this.isMarkingPaid,
    required this.onMarkAsPaid,
  });

  @override
  Widget build(BuildContext context) {
    final dateStr = DateFormat('MMM d, y • h:mm a').format(sale.createdAt);
    final itemLabel = sale.items.isNotEmpty
        ? '${sale.items.first.productName} ×${sale.items.first.quantity}'
        : 'Sale';
    final customer = sale.customerName ?? 'Unassigned Customer';

    return Container(
      padding: const EdgeInsets.all(16.0),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14.0),
        border: Border.all(color: const Color(0xFFFFD580)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.02),
            blurRadius: 6.0,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const CircleAvatar(
                radius: 18.0,
                backgroundColor: Color(0xFFFFF3F3),
                child: Icon(
                  Icons.person_rounded,
                  color: AppColors.error,
                  size: 18.0,
                ),
              ),
              horizontalSpaceSmall,
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      customer,
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 15.0,
                        color: AppColors.textPrimary,
                      ),
                    ),
                    verticalSpaceTiny,
                    Text(
                      itemLabel,
                      style: const TextStyle(
                        fontSize: 12.0,
                        color: AppColors.textSecondary,
                      ),
                    ),
                  ],
                ),
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text(
                    formatCurrency(sale.amountOwed),
                    style: const TextStyle(
                      fontWeight: FontWeight.w800,
                      fontSize: 16.0,
                      color: AppColors.error,
                    ),
                  ),
                  verticalSpaceTiny,
                  const Text(
                    'OWED',
                    style: TextStyle(
                      fontSize: 10.0,
                      fontWeight: FontWeight.bold,
                      color: AppColors.error,
                      letterSpacing: 0.5,
                    ),
                  ),
                ],
              ),
            ],
          ),
          verticalSpaceSmall,
          const Divider(height: 1.0, color: AppColors.border),
          verticalSpaceSmall,
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    dateStr,
                    style: const TextStyle(
                      fontSize: 11.0,
                      color: AppColors.textSecondary,
                    ),
                  ),
                  if (sale.status == 'partial') ...[
                    verticalSpaceTiny,
                    Text(
                      'Total: ${formatCurrency(sale.totalAmount)}  •  Paid: ${formatCurrency(sale.amountPaid)}',
                      style: const TextStyle(
                        fontSize: 11.0,
                        color: AppColors.textSecondary,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ],
              ),
              SizedBox(
                height: 32.0,
                child: isMarkingPaid
                    ? const SizedBox(
                        width: 20.0,
                        height: 20.0,
                        child: CircularProgressIndicator(strokeWidth: 2.0),
                      )
                    : ElevatedButton.icon(
                        onPressed: onMarkAsPaid,
                        icon: const Icon(Icons.check_circle_outline, size: 14.0),
                        label: const Text(
                          'Mark as Paid',
                          style: TextStyle(
                            fontSize: 12.0,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: AppColors.success,
                          foregroundColor: Colors.white,
                          padding: const EdgeInsets.symmetric(
                            horizontal: 12.0,
                            vertical: 4.0,
                          ),
                          elevation: 0,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(8.0),
                          ),
                        ),
                      ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
