import 'package:flutter/material.dart';
import 'package:stacked/stacked.dart';
import '../../../models/product.dart';
import '../../common/app_colors.dart';
import '../../common/ui_helpers.dart';
import 'inventory_viewmodel.dart';

class InventoryView extends StackedView<InventoryViewModel> {
  final bool initialLowStockFilter;

  const InventoryView({super.key, this.initialLowStockFilter = false});

  @override
  void onViewModelReady(InventoryViewModel viewModel) {
    if (initialLowStockFilter) {
      viewModel.setLowStockFilter(true);
    }
  }


  @override
  Widget builder(
    BuildContext context,
    InventoryViewModel viewModel,
    Widget? child,
  ) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: const Text(
          'Inventory',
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
            : Padding(
                padding: const EdgeInsets.all(20.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    TextField(
                      onChanged: viewModel.setSearchQuery,
                      decoration: InputDecoration(
                        hintText: 'Search products...',
                        prefixIcon: const Icon(
                          Icons.search_rounded,
                          color: AppColors.textSecondary,
                        ),
                        fillColor: Colors.white,
                        filled: true,
                        contentPadding: const EdgeInsets.symmetric(
                          horizontal: 16.0,
                          vertical: 12.0,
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
                    ElevatedButton.icon(
                      onPressed: viewModel.navigateToAddProduct,
                      icon: const Icon(Icons.add_rounded, size: 20.0),
                      label: const Text(
                        '+ Add New Product',
                        style: TextStyle(
                          fontSize: 15.0,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.black,
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(vertical: 14.0),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12.0),
                        ),
                      ),
                    ),
                    verticalSpaceMedium,
                    if (viewModel.onlyLowStockFilter) ...[
                      Row(
                        children: [
                          FilterChip(
                            label: const Text('Low Stock Only'),
                            selected: true,
                            onSelected: (_) => viewModel.setLowStockFilter(false),
                            backgroundColor: Colors.black,
                            selectedColor: Colors.black,
                            labelStyle: const TextStyle(color: Colors.white),
                            avatar: const Icon(Icons.warning_amber_rounded, size: 16, color: Colors.white),
                          ),
                          horizontalSpaceSmall,
                          TextButton(
                            onPressed: () => viewModel.setLowStockFilter(false),
                            child: const Text('Clear Filter'),
                          ),
                        ],
                      ),
                      verticalSpaceSmall,
                    ],
                    Row(

                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          'PRODUCT LIST (${viewModel.filteredProducts.length} items)',
                          style: const TextStyle(
                            fontSize: 11.0,
                            fontWeight: FontWeight.bold,
                            letterSpacing: 0.8,
                            color: AppColors.textSecondary,
                          ),
                        ),
                        InkWell(
                          onTap: viewModel.toggleSortOrder,
                          borderRadius: BorderRadius.circular(8.0),
                          child: Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 10.0,
                              vertical: 6.0,
                            ),
                            decoration: BoxDecoration(
                              color: const Color(0xFFF1F5F9),
                              borderRadius: BorderRadius.circular(8.0),
                              border: Border.all(color: AppColors.border),
                            ),
                            child: Row(
                              children: [
                                Text(
                                  viewModel.sortLabel,
                                  style: const TextStyle(
                                    fontSize: 12.0,
                                    fontWeight: FontWeight.bold,
                                    color: AppColors.textPrimary,
                                  ),
                                ),
                                horizontalSpaceTiny,
                                const Icon(
                                  Icons.swap_vert_rounded,
                                  size: 16.0,
                                  color: AppColors.textPrimary,
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                    verticalSpaceSmall,
                    Expanded(
                      child: viewModel.filteredProducts.isEmpty
                          ? Container(
                              padding: const EdgeInsets.all(20.0),
                              decoration: BoxDecoration(
                                color: Colors.white,
                                borderRadius: BorderRadius.circular(16.0),
                                border: Border.all(color: AppColors.border),
                              ),
                              child: const Center(
                                child: Text(
                                  'No products match your search.',
                                  style: TextStyle(color: AppColors.textSecondary),
                                ),
                              ),
                            )
                          : ListView.separated(
                              itemCount: viewModel.filteredProducts.length,
                              separatorBuilder: (context, index) =>
                                  verticalSpaceSmall,
                              itemBuilder: (context, index) {
                                final product = viewModel.filteredProducts[index];
                                return _InventoryItemCard(
                                  product: product,
                                  onTap: () => viewModel.editProduct(product),
                                );
                              },
                            ),
                    ),
                  ],
                ),
              ),
      ),
    );
  }

  @override
  InventoryViewModel viewModelBuilder(BuildContext context) =>
      InventoryViewModel();
}

class _InventoryItemCard extends StatelessWidget {
  final Product product;
  final VoidCallback onTap;

  const _InventoryItemCard({
    required this.product,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final isLowStock = product.stockQuantity <= product.lowStockThreshold;

    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(14.0),
      child: Container(
        padding: const EdgeInsets.all(14.0),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(14.0),
          border: Border.all(
            color: isLowStock ? Colors.black : AppColors.border,
            width: isLowStock ? 1.5 : 1.0,
          ),
        ),
        child: Row(
          children: [
            Container(
              width: 44.0,
              height: 44.0,
              decoration: BoxDecoration(
                color: const Color(0xFFF1F5F9),
                borderRadius: BorderRadius.circular(10.0),
              ),
              child: const Icon(
                Icons.inventory_2_outlined,
                color: AppColors.primary,
                size: 22.0,
              ),
            ),
            horizontalSpaceSmall,
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    product.name,
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 15.0,
                      color: AppColors.textPrimary,
                    ),
                  ),
                  verticalSpaceTiny,
                  Row(
                    children: [
                      Text(
                        '${product.stockQuantity} left',
                        style: TextStyle(
                          fontSize: 13.0,
                          fontWeight:
                              isLowStock ? FontWeight.bold : FontWeight.normal,
                          color: isLowStock
                              ? AppColors.error
                              : AppColors.textSecondary,
                        ),
                      ),
                      if (isLowStock) ...[
                        horizontalSpaceSmall,
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 8.0,
                            vertical: 3.0,
                          ),
                          decoration: BoxDecoration(
                            color: Colors.black,
                            borderRadius: BorderRadius.circular(6.0),
                          ),
                          child: const Text(
                            '⚠ LOW STOCK',
                            style: TextStyle(
                              fontSize: 10.0,
                              fontWeight: FontWeight.bold,
                              color: Colors.white,
                              letterSpacing: 0.5,
                            ),
                          ),
                        ),
                      ],
                    ],
                  ),
                ],
              ),
            ),
            horizontalSpaceSmall,
            Text(
              formatCurrency(product.price),
              style: const TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 15.0,
                color: AppColors.textPrimary,
              ),
            ),
            horizontalSpaceTiny,
            const Icon(
              Icons.chevron_right_rounded,
              color: AppColors.textSecondary,
              size: 20.0,
            ),
          ],
        ),
      ),
    );
  }
}
