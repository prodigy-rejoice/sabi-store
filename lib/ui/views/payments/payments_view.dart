import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:stacked/stacked.dart';
import '../../../models/sale.dart';
import '../../common/app_colors.dart';
import '../../common/ui_helpers.dart';
import 'payments_viewmodel.dart';

class PaymentsView extends StackedView<PaymentsViewModel> {
  const PaymentsView({super.key});

  @override
  void onViewModelReady(PaymentsViewModel viewModel) {
    viewModel.init();
  }

  @override
  Widget builder(
    BuildContext context,
    PaymentsViewModel viewModel,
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
          'Transactions',
          style: TextStyle(
            color: AppColors.textPrimary,
            fontSize: 20.0,
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: false,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _ShopAccountCard(viewModel: viewModel),
            verticalSpaceLarge,
            const Text(
              'TRANSACTION HISTORY',
              style: TextStyle(
                fontSize: 11.0,
                fontWeight: FontWeight.bold,
                letterSpacing: 0.8,
                color: AppColors.textSecondary,
              ),
            ),
            verticalSpaceSmall,
            if (viewModel.transactions.isEmpty)
              const SizedBox(
                height: 200,
                child: Center(
                  child: Text(
                    'No transactions yet.\nConfirm a sale to see it here.',
                    textAlign: TextAlign.center,
                    style: TextStyle(color: AppColors.textSecondary),
                  ),
                ),
              )
            else
              ListView.separated(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: viewModel.transactions.length,
                separatorBuilder: (_, __) => verticalSpaceSmall,
                itemBuilder: (context, index) {
                  final sale = viewModel.transactions[index];
                  return _TransactionTile(
                    sale: sale,
                    isMarkingPaid: viewModel.markingPaidId == sale.id,
                    onMarkAsPaid: () => viewModel.markAsPaid(sale.id),
                  );
                },
              ),
            verticalSpaceMedium,
          ],
        ),
      ),
    );
  }

  @override
  PaymentsViewModel viewModelBuilder(BuildContext context) =>
      PaymentsViewModel();
}

class _ShopAccountCard extends StatelessWidget {
  final PaymentsViewModel viewModel;

  const _ShopAccountCard({required this.viewModel});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 24.0),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16.0),
        border: Border.all(color: AppColors.border),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.03),
            blurRadius: 10.0,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        children: [
          const Text(
            'YOUR SHOP ACCOUNT NUMBER',
            style: TextStyle(
              fontSize: 11.0,
              fontWeight: FontWeight.w700,
              color: AppColors.textSecondary,
              letterSpacing: 1.2,
            ),
          ),
          verticalSpaceSmall,
          Text(
            viewModel.accountNumber,
            style: const TextStyle(
              fontSize: 26.0,
              fontWeight: FontWeight.w800,
              color: AppColors.textPrimary,
              letterSpacing: 1.5,
            ),
          ),
          verticalSpaceTiny,
          Text(
            viewModel.bankName.toUpperCase(),
            style: const TextStyle(
              fontSize: 12.0,
              fontWeight: FontWeight.w700,
              color: AppColors.primary,
              letterSpacing: 1.0,
            ),
          ),
          verticalSpaceMedium,
          Row(
            children: [
              Expanded(
                child: OutlinedButton.icon(
                  onPressed: () => viewModel.copyAccountNumber(context),
                  style: OutlinedButton.styleFrom(
                    backgroundColor: Colors.white,
                    foregroundColor: AppColors.textPrimary,
                    side: const BorderSide(color: AppColors.border),
                    padding: const EdgeInsets.symmetric(vertical: 12.0),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12.0),
                    ),
                  ),
                  icon: const Icon(
                    Icons.copy_rounded,
                    size: 16.0,
                    color: AppColors.textPrimary,
                  ),
                  label: const Text(
                    'Copy',
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 14.0,
                    ),
                  ),
                ),
              ),
              horizontalSpaceSmall,
              Expanded(
                child: ElevatedButton.icon(
                  onPressed: viewModel.shareAccountNumber,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.black,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(vertical: 12.0),
                    elevation: 0,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12.0),
                    ),
                  ),
                  icon: const Icon(
                    Icons.share_rounded,
                    size: 16.0,
                    color: Colors.white,
                  ),
                  label: const Text(
                    'Share',
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 14.0,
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

class _TransactionTile extends StatelessWidget {
  final Sale sale;
  final bool isMarkingPaid;
  final VoidCallback onMarkAsPaid;

  const _TransactionTile({
    required this.sale,
    required this.isMarkingPaid,
    required this.onMarkAsPaid,
  });

  @override
  Widget build(BuildContext context) {
    final isPending = sale.status == 'pending' || sale.status == 'partial';
    final dateStr = DateFormat('MMM d, h:mm a').format(sale.createdAt);
    final itemLabel = sale.items.isNotEmpty
        ? '${sale.items.first.productName} ×${sale.items.first.quantity}'
        : 'Sale';

    return Container(
      padding: const EdgeInsets.all(16.0),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14.0),
        border: Border.all(
          color: isPending ? const Color(0xFFFFD580) : AppColors.border,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              CircleAvatar(
                radius: 20.0,
                backgroundColor: _methodColor(sale.paymentMethod)
                    .withValues(alpha: 0.12),
                child: Icon(
                  _methodIcon(sale.paymentMethod),
                  color: _methodColor(sale.paymentMethod),
                  size: 18.0,
                ),
              ),
              horizontalSpaceSmall,
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      itemLabel,
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 15.0,
                        color: AppColors.textPrimary,
                      ),
                    ),
                    if (sale.customerName != null) ...[
                      verticalSpaceTiny,
                      Text(
                        sale.customerName!,
                        style: const TextStyle(
                          fontSize: 12.0,
                          color: AppColors.textSecondary,
                        ),
                      ),
                    ],
                  ],
                ),
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text(
                    formatCurrency(sale.totalAmount),
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 15.0,
                      color: AppColors.textPrimary,
                    ),
                  ),
                  verticalSpaceTiny,
                  _StatusBadge(status: sale.status),
                ],
              ),
            ],
          ),
          verticalSpaceSmall,
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  _MethodBadge(method: sale.paymentMethod),
                  horizontalSpaceTiny,
                  Text(
                    dateStr,
                    style: const TextStyle(
                      fontSize: 11.0,
                      color: AppColors.textSecondary,
                    ),
                  ),
                ],
              ),
              if (isPending)
                SizedBox(
                  height: 30.0,
                  child: isMarkingPaid
                      ? const SizedBox(
                          width: 18.0,
                          height: 18.0,
                          child: CircularProgressIndicator(strokeWidth: 2.0),
                        )
                      : TextButton(
                          onPressed: onMarkAsPaid,
                          style: TextButton.styleFrom(
                            foregroundColor: AppColors.success,
                            padding: const EdgeInsets.symmetric(
                                horizontal: 12.0, vertical: 4.0),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(8.0),
                              side: const BorderSide(color: AppColors.success),
                            ),
                          ),
                          child: const Text(
                            'Mark as Paid',
                            style: TextStyle(
                              fontSize: 12.0,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                ),
            ],
          ),
          if (sale.status == 'partial') ...[
            verticalSpaceTiny,
            Text(
              'Paid: ${formatCurrency(sale.amountPaid)}  •  Owed: ${formatCurrency(sale.amountOwed)}',
              style: const TextStyle(
                fontSize: 11.0,
                color: AppColors.textSecondary,
              ),
            ),
          ],
        ],
      ),
    );
  }

  Color _methodColor(String method) {
    switch (method) {
      case 'pos':
        return const Color(0xFF8B5CF6);
      case 'transfer':
        return AppColors.primary;
      case 'partial':
        return const Color(0xFFF59E0B);
      case 'credit':
        return AppColors.error;
      default:
        return AppColors.success;
    }
  }

  IconData _methodIcon(String method) {
    switch (method) {
      case 'pos':
        return Icons.credit_card_rounded;
      case 'transfer':
        return Icons.account_balance_rounded;
      case 'partial':
        return Icons.call_split_rounded;
      case 'credit':
        return Icons.person_rounded;
      default:
        return Icons.payments_rounded;
    }
  }
}

class _StatusBadge extends StatelessWidget {
  final String status;
  const _StatusBadge({required this.status});

  @override
  Widget build(BuildContext context) {
    final Color bg;
    final Color fg;
    final String label;

    switch (status) {
      case 'pending':
        bg = const Color(0xFFFFF3CD);
        fg = const Color(0xFF92650A);
        label = 'PENDING';
        break;
      case 'partial':
        bg = const Color(0xFFEDE9FE);
        fg = const Color(0xFF6D28D9);
        label = 'PARTIAL';
        break;
      default:
        bg = AppColors.success.withValues(alpha: 0.12);
        fg = AppColors.success;
        label = 'PAID';
    }

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8.0, vertical: 2.0),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(4.0),
      ),
      child: Text(
        label,
        style: TextStyle(
          fontSize: 10.0,
          fontWeight: FontWeight.bold,
          color: fg,
          letterSpacing: 0.5,
        ),
      ),
    );
  }
}

class _MethodBadge extends StatelessWidget {
  final String method;
  const _MethodBadge({required this.method});

  @override
  Widget build(BuildContext context) {
    final labels = {
      'cash': 'CASH',
      'pos': 'POS',
      'transfer': 'TRANSFER',
      'partial': 'PARTIAL',
      'credit': 'CREDIT',
    };
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 6.0, vertical: 2.0),
      decoration: BoxDecoration(
        color: const Color(0xFFF1F5F9),
        borderRadius: BorderRadius.circular(4.0),
      ),
      child: Text(
        labels[method] ?? method.toUpperCase(),
        style: const TextStyle(
          fontSize: 10.0,
          fontWeight: FontWeight.bold,
          color: AppColors.textSecondary,
          letterSpacing: 0.4,
        ),
      ),
    );
  }
}
