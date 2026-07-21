import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:stacked/stacked.dart';
import '../../../models/product.dart';
import '../../common/app_colors.dart';
import '../../common/ui_helpers.dart';
import 'add_product_viewmodel.dart';

class AddProductView extends StackedView<AddProductViewModel> {
  final Product? productToEdit;

  const AddProductView({super.key, this.productToEdit});

  @override
  Widget builder(
    BuildContext context,
    AddProductViewModel viewModel,
    Widget? child,
  ) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: Text(
          viewModel.titleText,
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
              const _FieldLabel(label: 'PRODUCT NAME'),
              verticalSpaceTiny,
              TextField(
                controller: TextEditingController(text: viewModel.name)
                  ..selection = TextSelection.collapsed(offset: viewModel.name.length),
                onChanged: viewModel.setName,
                textCapitalization: TextCapitalization.words,
                decoration: InputDecoration(
                  hintText: 'e.g. Long Grain Rice',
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
                        const _FieldLabel(label: 'UNIT TYPE'),
                        verticalSpaceTiny,
                        DropdownButtonFormField<String>(
                          initialValue: viewModel.selectedUnitType,
                          onChanged: viewModel.setUnitType,
                          decoration: InputDecoration(
                            fillColor: Colors.white,
                            filled: true,
                            contentPadding: const EdgeInsets.symmetric(
                              horizontal: 12.0,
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
                          items: viewModel.unitTypes
                              .map(
                                (type) => DropdownMenuItem(
                                  value: type,
                                  child: Text(
                                    type,
                                    style: const TextStyle(fontSize: 14.0),
                                  ),
                                ),
                              )
                              .toList(),
                        ),
                      ],
                    ),
                  ),
                  horizontalSpaceSmall,
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const _FieldLabel(label: 'PRICE (₦)'),
                        verticalSpaceTiny,
                        TextField(
                          controller: TextEditingController(text: viewModel.priceText)
                            ..selection = TextSelection.collapsed(
                              offset: viewModel.priceText.length,
                            ),
                          onChanged: viewModel.setPrice,
                          keyboardType: const TextInputType.numberWithOptions(
                            decimal: true,
                          ),
                          inputFormatters: [
                            CurrencyInputFormatter(),
                          ],
                          decoration: InputDecoration(
                            hintText: '0.00',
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
                    ),
                  ),
                ],
              ),
              verticalSpaceMedium,
              const _FieldLabel(label: 'CURRENT STOCK'),
              verticalSpaceTiny,
              Row(
                children: [
                  InkWell(
                    onTap: viewModel.decrementStock,
                    borderRadius: BorderRadius.circular(10.0),
                    child: Container(
                      padding: const EdgeInsets.all(12.0),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(10.0),
                        border: Border.all(color: AppColors.border),
                      ),
                      child: const Icon(Icons.remove, size: 20.0),
                    ),
                  ),
                  horizontalSpaceSmall,
                  Expanded(
                    child: TextField(
                      controller: TextEditingController(
                        text: '${viewModel.stockCount}',
                      )..selection = TextSelection.collapsed(
                          offset: '${viewModel.stockCount}'.length,
                        ),
                      onChanged: viewModel.setStockText,
                      keyboardType: TextInputType.number,
                      inputFormatters: [
                        FilteringTextInputFormatter.digitsOnly,
                      ],
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        fontSize: 18.0,
                        fontWeight: FontWeight.bold,
                        color: AppColors.textPrimary,
                      ),
                      decoration: InputDecoration(
                        fillColor: Colors.white,
                        filled: true,
                        contentPadding: const EdgeInsets.symmetric(
                          horizontal: 12.0,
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
                  ),
                  horizontalSpaceSmall,
                  InkWell(
                    onTap: viewModel.incrementStock,
                    borderRadius: BorderRadius.circular(10.0),
                    child: Container(
                      padding: const EdgeInsets.all(12.0),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(10.0),
                        border: Border.all(color: AppColors.border),
                      ),
                      child: const Icon(Icons.add, size: 20.0),
                    ),
                  ),
                ],
              ),
              verticalSpaceMedium,
              Container(
                padding: const EdgeInsets.all(16.0),
                decoration: BoxDecoration(
                  color: const Color(0xFFF9FAFB),
                  borderRadius: BorderRadius.circular(16.0),
                  border: Border.all(color: AppColors.border),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Row(
                      children: [
                        Icon(
                          Icons.balance_rounded,
                          size: 20.0,
                          color: AppColors.textPrimary,
                        ),
                        horizontalSpaceSmall,
                        Text(
                          'UNIT CALIBRATION',
                          style: TextStyle(
                            fontSize: 13.0,
                            fontWeight: FontWeight.bold,
                            letterSpacing: 0.5,
                            color: AppColors.textPrimary,
                          ),
                        ),
                      ],
                    ),
                    verticalSpaceTiny,
                    const Text(
                      'Define how smaller units fit into your main unit for accurate tracking.',
                      style: TextStyle(
                        fontSize: 12.0,
                        color: AppColors.textSecondary,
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
                              const _FieldLabel(label: 'Small Unit Name'),
                              verticalSpaceTiny,
                              TextField(
                                controller: TextEditingController(
                                  text: viewModel.smallUnitName,
                                )..selection = TextSelection.collapsed(
                                    offset: viewModel.smallUnitName.length,
                                  ),
                                onChanged: viewModel.setSmallUnitName,
                                decoration: InputDecoration(
                                  hintText: 'e.g. Derica',
                                  fillColor: Colors.white,
                                  filled: true,
                                  contentPadding: const EdgeInsets.symmetric(
                                    horizontal: 12.0,
                                    vertical: 10.0,
                                  ),
                                  border: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(10.0),
                                    borderSide:
                                        const BorderSide(color: AppColors.border),
                                  ),
                                  enabledBorder: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(10.0),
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
                              const _FieldLabel(label: 'Quantity per Unit'),
                              verticalSpaceTiny,
                              TextField(
                                controller: TextEditingController(
                                  text: viewModel.quantityPerUnitText,
                                )..selection = TextSelection.collapsed(
                                    offset: viewModel.quantityPerUnitText.length,
                                  ),
                                onChanged: viewModel.setQuantityPerUnit,
                                keyboardType: TextInputType.number,
                                inputFormatters: [
                                  FilteringTextInputFormatter.digitsOnly,
                                ],
                                decoration: InputDecoration(
                                  hintText: '0',
                                  fillColor: Colors.white,
                                  filled: true,
                                  contentPadding: const EdgeInsets.symmetric(
                                    horizontal: 12.0,
                                    vertical: 10.0,
                                  ),
                                  border: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(10.0),
                                    borderSide:
                                        const BorderSide(color: AppColors.border),
                                  ),
                                  enabledBorder: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(10.0),
                                    borderSide:
                                        const BorderSide(color: AppColors.border),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                    verticalSpaceSmall,
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.symmetric(
                        horizontal: 16.0,
                        vertical: 12.0,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(10.0),
                        border: Border.all(
                          color: AppColors.border,
                          style: BorderStyle.solid,
                        ),
                      ),
                      child: Text(
                        viewModel.calibrationSentence,
                        textAlign: TextAlign.center,
                        style: const TextStyle(
                          fontStyle: FontStyle.italic,
                          fontSize: 13.0,
                          fontWeight: FontWeight.w500,
                          color: AppColors.textPrimary,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              verticalSpaceMedium,
              const _FieldLabel(label: 'PRODUCT IMAGE (OPTIONAL)'),
              verticalSpaceTiny,
              InkWell(
                onTap: viewModel.pickImage,
                borderRadius: BorderRadius.circular(16.0),
                child: Container(
                  width: double.infinity,
                  padding: const EdgeInsets.symmetric(vertical: 24.0),
                  decoration: BoxDecoration(
                    color: const Color(0xFFF9FAFB),
                    borderRadius: BorderRadius.circular(16.0),
                    border: Border.all(
                      color: AppColors.border,
                      style: BorderStyle.solid,
                    ),
                  ),
                  child: Column(
                    children: [
                      Icon(
                        Icons.camera_alt_outlined,
                        size: 32.0,
                        color: viewModel.imagePath != null
                            ? AppColors.primary
                            : AppColors.textSecondary,
                      ),
                      verticalSpaceTiny,
                      Text(
                        viewModel.imagePath != null
                            ? 'Photo Selected'
                            : 'Tap to upload photo',
                        style: TextStyle(
                          fontSize: 13.0,
                          color: viewModel.imagePath != null
                              ? AppColors.primary
                              : AppColors.textSecondary,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              verticalSpaceLarge,
              ElevatedButton.icon(
                onPressed: viewModel.isFormValid && !viewModel.isBusy
                    ? viewModel.saveProduct
                    : null,
                icon: const Icon(Icons.check_rounded, size: 20.0),
                label: Text(
                  viewModel.productToEdit != null ? 'Update Product' : 'Save Product',
                  style: const TextStyle(
                    fontSize: 16.0,
                    fontWeight: FontWeight.bold,
                  ),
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
                onPressed: viewModel.cancel,
                child: const Text(
                  'Cancel',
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
  AddProductViewModel viewModelBuilder(BuildContext context) =>
      AddProductViewModel(productToEdit: productToEdit);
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
