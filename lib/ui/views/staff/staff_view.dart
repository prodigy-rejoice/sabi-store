import 'package:flutter/material.dart';
import 'package:stacked/stacked.dart';
import '../../common/app_colors.dart';
import 'staff_viewmodel.dart';

class StaffView extends StackedView<StaffViewModel> {
  const StaffView({super.key});

  @override
  Widget builder(
    BuildContext context,
    StaffViewModel viewModel,
    Widget? child,
  ) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: const Text('Staff'),
        backgroundColor: AppColors.primary,
        foregroundColor: Colors.white,
      ),
      body: const Center(
        child: Text(
          'Coming soon',
          style: TextStyle(
            fontSize: 18.0,
            color: AppColors.textSecondary,
            fontWeight: FontWeight.w500,
          ),
        ),
      ),
    );
  }

  @override
  StaffViewModel viewModelBuilder(BuildContext context) => StaffViewModel();
}
