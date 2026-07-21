import 'package:flutter/material.dart';
import 'package:stacked/stacked.dart';
import '../../common/app_colors.dart';
import '../../common/ui_helpers.dart';
import 'catalog_setup_paths_viewmodel.dart';

class CatalogSetupPathsView extends StackedView<CatalogSetupPathsViewModel> {
  const CatalogSetupPathsView({super.key});

  @override
  Widget builder(
    BuildContext context,
    CatalogSetupPathsViewModel viewModel,
    Widget? child,
  ) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: const Text('Catalog Setup'),
        backgroundColor: AppColors.primary,
        foregroundColor: Colors.white,
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(
                'How would you like to build your catalog?',
                style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                      fontWeight: FontWeight.bold,
                      color: AppColors.textPrimary,
                    ),
              ),
              verticalSpaceTiny,
              const Text(
                'Choose how you want to add your products.',
                style: TextStyle(color: AppColors.textSecondary),
              ),
              verticalSpaceLarge,
              ElevatedButton.icon(
                onPressed: viewModel.navigateToAddProduct,
                icon: const Icon(Icons.add_box_rounded),
                label: const Text('Add Products Manually'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.black,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 16.0),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12.0),
                  ),
                ),
              ),
              verticalSpaceMedium,
              OutlinedButton(
                onPressed: viewModel.navigateToHome,
                style: OutlinedButton.styleFrom(
                  foregroundColor: AppColors.textPrimary,
                  side: const BorderSide(color: AppColors.border),
                  padding: const EdgeInsets.symmetric(vertical: 16.0),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12.0),
                  ),
                ),
                child: const Text('Skip to Dashboard'),
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  CatalogSetupPathsViewModel viewModelBuilder(BuildContext context) =>
      CatalogSetupPathsViewModel();
}
