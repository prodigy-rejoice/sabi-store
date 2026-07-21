import 'package:flutter/material.dart';
import 'package:stacked/stacked.dart';
import '../../common/app_colors.dart';
import '../../common/app_strings.dart';
import '../../common/ui_helpers.dart';
import 'log_sale_viewmodel.dart';

class LogSaleView extends StackedView<LogSaleViewModel> {
  const LogSaleView({super.key});

  @override
  Widget builder(
    BuildContext context,
    LogSaleViewModel viewModel,
    Widget? child,
  ) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: const Text(AppStrings.logSaleTitle),
        backgroundColor: AppColors.primary,
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Center(
              child: GestureDetect(
                onTap: viewModel.toggleRecording,
                child: CircleAvatar(
                  radius: 48.0,
                  backgroundColor: viewModel.isRecording
                      ? AppColors.error
                      : AppColors.primary,
                  child: Icon(
                    viewModel.isRecording ? Icons.stop : Icons.mic,
                    color: Colors.white,
                    size: 40.0,
                  ),
                ),
              ),
            ),
            verticalSpaceSmall,
            Text(
              viewModel.isRecording ? 'Listening...' : 'Tap mic to record sale',
              textAlign: TextAlign.center,
              style: const TextStyle(
                color: AppColors.textSecondary,
                fontWeight: FontWeight.w500,
              ),
            ),
            verticalSpaceMedium,
            TextField(
              maxLines: 4,
              onChanged: viewModel.updateText,
              decoration: InputDecoration(
                hintText: 'Or type sale description e.g. "Sold 2 bags of rice for 5000 naira each"',
                fillColor: AppColors.surface,
                filled: true,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12.0),
                  borderSide: const BorderSide(color: AppColors.border),
                ),
              ),
            ),
            const Spacer(),
            ElevatedButton(
              onPressed: viewModel.submitSale,
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.primary,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(vertical: 16.0),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12.0),
                ),
              ),
              child: const Text('Save Sale'),
            ),
          ],
        ),
      ),
    );
  }

  @override
  LogSaleViewModel viewModelBuilder(BuildContext context) =>
      LogSaleViewModel();
}

class GestureDetect extends StatelessWidget {
  final VoidCallback onTap;
  final Widget child;

  const GestureDetect({super.key, required this.onTap, required this.child});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(onTap: onTap, child: child);
  }
}
