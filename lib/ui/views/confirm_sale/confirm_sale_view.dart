import 'package:flutter/material.dart';
import 'package:stacked/stacked.dart';
import '../../../models/sale_draft.dart';
import '../../common/app_colors.dart';
import '../../common/ui_helpers.dart';
import 'confirm_sale_viewmodel.dart';

class ConfirmSaleView extends StackedView<ConfirmSaleViewModel> {
  final SaleDraft draft;
  final String? customTitle;

  const ConfirmSaleView({
    super.key,
    required this.draft,
    this.customTitle,
  });

  @override
  Widget builder(
    BuildContext context,
    ConfirmSaleViewModel viewModel,
    Widget? child,
  ) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: Text(
          customTitle ?? 'Confirm Sale',
          style: const TextStyle(
            fontWeight: FontWeight.bold,
            color: AppColors.textPrimary,
          ),
        ),
        backgroundColor: Colors.white,
        foregroundColor: AppColors.textPrimary,
        elevation: 0,
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Container(
                padding: const EdgeInsets.all(16.0),
                decoration: BoxDecoration(
                  color: const Color(0xFFF8FAFC),
                  borderRadius: BorderRadius.circular(16.0),
                  border: Border.all(color: AppColors.border),
                ),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Icon(
                      Icons.mic_rounded,
                      size: 20.0,
                      color: AppColors.textSecondary,
                    ),
                    horizontalSpaceSmall,
                    Expanded(
                      child: Text(
                        '"${viewModel.rawTranscript.isEmpty ? "No transcript available" : viewModel.rawTranscript}"',
                        style: const TextStyle(
                          fontStyle: FontStyle.italic,
                          color: AppColors.textSecondary,
                          fontSize: 14.0,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              verticalSpaceMedium,
              const _FieldLabel(label: 'ITEM NAME'),
              verticalSpaceTiny,
              TextField(
                controller: TextEditingController(text: viewModel.itemName)
                  ..selection = TextSelection.collapsed(
                    offset: viewModel.itemName.length,
                  ),
                onChanged: viewModel.setItemName,
                decoration: InputDecoration(
                  suffixIcon: const Icon(
                    Icons.edit_outlined,
                    color: AppColors.textSecondary,
                    size: 20.0,
                  ),
                  fillColor: Colors.white,
                  filled: true,
                  contentPadding: const EdgeInsets.symmetric(
                    horizontal: 16.0,
                    vertical: 14.0,
                  ),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12.0),
                    borderSide: const BorderSide(color: AppColors.border),
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12.0),
                    borderSide: const BorderSide(color: AppColors.border),
                  ),
                ),
              ),
              verticalSpaceMedium,
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const _FieldLabel(label: 'QUANTITY'),
                        verticalSpaceTiny,
                        TextField(
                          controller: TextEditingController(
                            text: viewModel.quantityText,
                          )..selection = TextSelection.collapsed(
                              offset: viewModel.quantityText.length,
                            ),
                          onChanged: viewModel.setQuantity,
                          keyboardType: const TextInputType.numberWithOptions(
                            decimal: true,
                          ),
                          decoration: InputDecoration(
                            suffixIcon: const Icon(
                              Icons.edit_outlined,
                              color: AppColors.textSecondary,
                              size: 18.0,
                            ),
                            fillColor: Colors.white,
                            filled: true,
                            contentPadding: const EdgeInsets.symmetric(
                              horizontal: 16.0,
                              vertical: 14.0,
                            ),
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(12.0),
                              borderSide:
                                  const BorderSide(color: AppColors.border),
                            ),
                            enabledBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(12.0),
                              borderSide:
                                  const BorderSide(color: AppColors.border),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  horizontalSpaceSmall,
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const _FieldLabel(label: 'UNIT'),
                        verticalSpaceTiny,
                        DropdownButtonFormField<String>(
                          initialValue: viewModel.selectedUnit,
                          onChanged: viewModel.setSelectedUnit,
                          isExpanded: true,
                          decoration: InputDecoration(
                            fillColor: Colors.white,
                            filled: true,
                            contentPadding: const EdgeInsets.symmetric(
                              horizontal: 12.0,
                              vertical: 14.0,
                            ),
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(12.0),
                              borderSide:
                                  const BorderSide(color: AppColors.border),
                            ),
                            enabledBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(12.0),
                              borderSide:
                                  const BorderSide(color: AppColors.border),
                            ),
                          ),
                          items: viewModel.availableUnits
                              .map(
                                (unit) => DropdownMenuItem(
                                  value: unit,
                                  child: Text(
                                    unit,
                                    overflow: TextOverflow.ellipsis,
                                    style: const TextStyle(fontSize: 14.0),
                                  ),
                                ),
                              )
                              .toList(),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              verticalSpaceMedium,
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const _FieldLabel(label: 'TOTAL PRICE (₦)'),
                      if (viewModel.totalPriceText.isEmpty ||
                          (double.tryParse(viewModel.totalPriceText.replaceAll(',', '')) ?? 0) <= 0)
                        const Text(
                          'Required',
                          style: TextStyle(
                            fontSize: 11.0,
                            color: AppColors.error,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                    ],
                  ),
                  verticalSpaceTiny,
                  TextField(
                    controller: TextEditingController(
                      text: viewModel.totalPriceText,
                    )..selection = TextSelection.collapsed(
                        offset: viewModel.totalPriceText.length,
                      ),
                    onChanged: viewModel.setTotalPrice,
                    keyboardType: const TextInputType.numberWithOptions(
                      decimal: true,
                    ),
                    inputFormatters: [
                      CurrencyInputFormatter(),
                    ],
                    decoration: InputDecoration(
                      prefixText: '₦ ',
                      hintText: '0.00',
                      suffixIcon: const Icon(
                        Icons.edit_outlined,
                        color: AppColors.textSecondary,
                        size: 18.0,
                      ),
                      fillColor: (viewModel.totalPriceText.isEmpty ||
                              (double.tryParse(viewModel.totalPriceText.replaceAll(',', '')) ?? 0) <= 0)
                          ? const Color(0xFFFFF3F3)
                          : Colors.white,
                      filled: true,
                      contentPadding: const EdgeInsets.symmetric(
                        horizontal: 16.0,
                        vertical: 14.0,
                      ),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12.0),
                        borderSide: BorderSide(
                          color: (viewModel.totalPriceText.isEmpty ||
                                  (double.tryParse(viewModel.totalPriceText.replaceAll(',', '')) ?? 0) <= 0)
                              ? AppColors.error
                              : AppColors.border,
                        ),
                      ),
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12.0),
                        borderSide: BorderSide(
                          color: (viewModel.totalPriceText.isEmpty ||
                                  (double.tryParse(viewModel.totalPriceText.replaceAll(',', '')) ?? 0) <= 0)
                              ? AppColors.error
                              : AppColors.border,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
              verticalSpaceMedium,
              const _FieldLabel(label: 'STATUS'),
              verticalSpaceTiny,
              Container(
                padding: const EdgeInsets.all(4.0),
                decoration: BoxDecoration(
                  color: const Color(0xFFF1F5F9),
                  borderRadius: BorderRadius.circular(14.0),
                ),
                child: Row(
                  children: [
                    Expanded(
                      child: InkWell(
                        onTap: () => viewModel.setIsPaid(true),
                        borderRadius: BorderRadius.circular(12.0),
                        child: Container(
                          padding: const EdgeInsets.symmetric(vertical: 12.0),
                          decoration: BoxDecoration(
                            color: viewModel.isPaid
                                ? Colors.white
                                : Colors.transparent,
                            borderRadius: BorderRadius.circular(12.0),
                            boxShadow: viewModel.isPaid
                                ? [
                                    BoxShadow(
                                      color: Colors.black.withValues(alpha: 0.05),
                                      blurRadius: 4.0,
                                      spreadRadius: 1.0,
                                    ),
                                  ]
                                : [],
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(
                                Icons.check_circle_rounded,
                                size: 18.0,
                                color: viewModel.isPaid
                                    ? AppColors.success
                                    : AppColors.textSecondary,
                              ),
                              horizontalSpaceTiny,
                              Text(
                                'Paid',
                                style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                  color: viewModel.isPaid
                                      ? AppColors.textPrimary
                                      : AppColors.textSecondary,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                    Expanded(
                      child: InkWell(
                        onTap: () => viewModel.setIsPaid(false),
                        borderRadius: BorderRadius.circular(12.0),
                        child: Container(
                          padding: const EdgeInsets.symmetric(vertical: 12.0),
                          decoration: BoxDecoration(
                            color: !viewModel.isPaid
                                ? Colors.white
                                : Colors.transparent,
                            borderRadius: BorderRadius.circular(12.0),
                            boxShadow: !viewModel.isPaid
                                ? [
                                    BoxShadow(
                                      color: Colors.black.withValues(alpha: 0.05),
                                      blurRadius: 4.0,
                                      spreadRadius: 1.0,
                                    ),
                                  ]
                                : [],
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(
                                Icons.cancel_rounded,
                                size: 18.0,
                                color: !viewModel.isPaid
                                    ? AppColors.error
                                    : AppColors.textSecondary,
                              ),
                              horizontalSpaceTiny,
                              Text(
                                'Unpaid',
                                style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                  color: !viewModel.isPaid
                                      ? AppColors.textPrimary
                                      : AppColors.textSecondary,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              if (viewModel.isPaid) ...[
                verticalSpaceMedium,
                const _FieldLabel(label: 'PAYMENT METHOD'),
                verticalSpaceTiny,
                Row(
                  children: [
                    Expanded(
                      child: _PaymentMethodOption(
                        icon: Icons.payments_outlined,
                        label: 'Cash',
                        isSelected: viewModel.paymentMethod == 'cash',
                        onTap: () => viewModel.setPaymentMethod('cash'),
                      ),
                    ),
                    horizontalSpaceSmall,
                    Expanded(
                      child: _PaymentMethodOption(
                        icon: Icons.account_balance_outlined,
                        label: 'Transfer',
                        isSelected: viewModel.paymentMethod == 'transfer',
                        onTap: () => viewModel.setPaymentMethod('transfer'),
                      ),
                    ),
                  ],
                ),
                verticalSpaceSmall,
                Row(
                  children: [
                    Expanded(
                      child: _PaymentMethodOption(
                        icon: Icons.credit_card_outlined,
                        label: 'POS',
                        isSelected: viewModel.paymentMethod == 'pos',
                        onTap: () => viewModel.setPaymentMethod('pos'),
                      ),
                    ),
                    horizontalSpaceSmall,
                    Expanded(
                      child: _PaymentMethodOption(
                        icon: Icons.pie_chart_outline_rounded,
                        label: 'Partial',
                        isSelected: viewModel.paymentMethod == 'partial',
                        onTap: () => viewModel.setPaymentMethod('partial'),
                      ),
                    ),
                  ],
                ),
                if (viewModel.isPartial) ...[
                  verticalSpaceMedium,
                  const _FieldLabel(label: 'AMOUNT PAID (₦)'),
                  verticalSpaceTiny,
                  TextField(
                    onChanged: viewModel.setAmountPaid,
                    keyboardType: const TextInputType.numberWithOptions(
                      decimal: true,
                    ),
                    inputFormatters: [
                      CurrencyInputFormatter(),
                    ],
                    decoration: InputDecoration(
                      hintText: 'e.g. 1000.00',
                      prefixText: '₦ ',
                      fillColor: Colors.white,
                      filled: true,
                      contentPadding: const EdgeInsets.symmetric(
                        horizontal: 16.0,
                        vertical: 14.0,
                      ),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12.0),
                        borderSide: const BorderSide(color: AppColors.border),
                      ),
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12.0),
                        borderSide: const BorderSide(color: AppColors.border),
                      ),
                    ),
                  ),
                ],
              ],
              verticalSpaceMedium,
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  _FieldLabel(
                    label: !viewModel.isPaid
                        ? 'CUSTOMER NAME (REQUIRED)'
                        : 'CUSTOMER NAME (OPTIONAL)',
                  ),
                  if (!viewModel.isPaid)
                    const Text(
                      'Required for unpaid sales',
                      style: TextStyle(
                        fontSize: 11.0,
                        color: AppColors.error,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                ],
              ),
              verticalSpaceTiny,
              TextField(
                controller: TextEditingController(text: viewModel.customerName)
                  ..selection = TextSelection.collapsed(
                    offset: viewModel.customerName.length,
                  ),
                onChanged: viewModel.setCustomerName,
                textCapitalization: TextCapitalization.words,
                decoration: InputDecoration(
                  hintText: 'Enter customer name...',
                  suffixIcon: const Icon(
                    Icons.person_outline_rounded,
                    color: AppColors.textSecondary,
                    size: 20.0,
                  ),
                  fillColor: Colors.white,
                  filled: true,
                  contentPadding: const EdgeInsets.symmetric(
                    horizontal: 16.0,
                    vertical: 14.0,
                  ),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12.0),
                    borderSide: BorderSide(
                      color: !viewModel.isPaid && viewModel.customerName.isEmpty
                          ? AppColors.error
                          : AppColors.border,
                    ),
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12.0),
                    borderSide: BorderSide(
                      color: !viewModel.isPaid && viewModel.customerName.isEmpty
                          ? AppColors.error
                          : AppColors.border,
                    ),
                  ),
                ),
              ),
              verticalSpaceMedium,
              if (viewModel.errorMessage != null) ...[
                Text(
                  viewModel.errorMessage!,
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    color: AppColors.error,
                    fontSize: 14.0,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                verticalSpaceSmall,
              ],
              ElevatedButton.icon(
                onPressed: viewModel.isFormValid && !viewModel.isBusy
                    ? viewModel.confirmAndSave
                    : null,
                icon: const Text(''),
                label: viewModel.isBusy
                    ? const SizedBox(
                        height: 20.0,
                        width: 20.0,
                        child: CircularProgressIndicator(
                          strokeWidth: 2.0,
                          valueColor:
                              AlwaysStoppedAnimation<Color>(Colors.white),
                        ),
                      )
                    : const Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            'Confirm & Save ',
                            style: TextStyle(
                              fontSize: 16.0,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          Icon(Icons.check_rounded, size: 20.0),
                        ],
                      ),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.black,
                  disabledBackgroundColor: Colors.black38,
                  foregroundColor: Colors.white,
                  disabledForegroundColor: Colors.white70,
                  padding: const EdgeInsets.symmetric(vertical: 16.0),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12.0),
                  ),
                ),
              ),
              verticalSpaceSmall,
              TextButton(
                onPressed: viewModel.discardSale,
                child: const Text(
                  'Discard Sale',
                  style: TextStyle(
                    color: AppColors.textSecondary,
                    fontSize: 15.0,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  ConfirmSaleViewModel viewModelBuilder(BuildContext context) =>
      ConfirmSaleViewModel(draft: draft);
}

class _PaymentMethodOption extends StatelessWidget {
  final IconData icon;
  final String label;
  final bool isSelected;
  final VoidCallback onTap;

  const _PaymentMethodOption({
    required this.icon,
    required this.label,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12.0),
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 14.0, horizontal: 12.0),
        decoration: BoxDecoration(
          color: isSelected ? Colors.white : const Color(0xFFF8FAFC),
          borderRadius: BorderRadius.circular(12.0),
          border: Border.all(
            color: isSelected ? Colors.black : AppColors.border,
            width: isSelected ? 2.0 : 1.0,
          ),
        ),
        child: Column(
          children: [
            Icon(
              icon,
              color: isSelected ? Colors.black : AppColors.textSecondary,
              size: 22.0,
            ),
            verticalSpaceTiny,
            Text(
              label,
              style: TextStyle(
                fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                color: isSelected ? Colors.black : AppColors.textSecondary,
                fontSize: 13.0,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _FieldLabel extends StatelessWidget {
  final String label;
  const _FieldLabel({required this.label});

  @override
  Widget build(BuildContext context) {
    return Text(
      label,
      style: const TextStyle(
        fontSize: 11.0,
        fontWeight: FontWeight.bold,
        letterSpacing: 0.8,
        color: AppColors.textSecondary,
      ),
    );
  }
}
