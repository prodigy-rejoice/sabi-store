import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:stacked/stacked.dart';
import '../../common/app_colors.dart';
import '../../common/ui_helpers.dart';
import 'payment_setup_viewmodel.dart';

class PaymentSetupView extends StackedView<PaymentSetupViewModel> {
  const PaymentSetupView({super.key});

  @override
  Widget builder(
    BuildContext context,
    PaymentSetupViewModel viewModel,
    Widget? child,
  ) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        iconTheme: const IconThemeData(color: AppColors.textPrimary),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(
                "Let's set up your payment account",
                style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                      fontWeight: FontWeight.bold,
                      color: AppColors.textPrimary,
                    ),
              ),
              verticalSpaceTiny,
              Text(
                'One last step so customers can pay you directly',
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      color: AppColors.textSecondary,
                    ),
              ),
              verticalSpaceMedium,
              Container(
                padding: const EdgeInsets.all(20.0),
                decoration: BoxDecoration(
                  color: AppColors.surface,
                  borderRadius: BorderRadius.circular(16.0),
                  border: Border.all(color: AppColors.border),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    TextField(
                      controller: TextEditingController(text: viewModel.fullName)
                        ..selection = TextSelection.collapsed(
                            offset: viewModel.fullName.length),
                      onChanged: viewModel.setFullName,
                      textCapitalization: TextCapitalization.words,
                      decoration: InputDecoration(
                        labelText: 'Full Name',
                        hintText: 'e.g. Amina Bello',
                        fillColor: AppColors.background,
                        filled: true,
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12.0),
                          borderSide: const BorderSide(color: AppColors.border),
                        ),
                      ),
                    ),
                    verticalSpaceMedium,
                    TextField(
                      onChanged: viewModel.setPhoneNumber,
                      keyboardType: TextInputType.phone,
                      decoration: InputDecoration(
                        labelText: 'WhatsApp Phone Number (Optional)',
                        hintText: 'e.g. 08012345678',
                        helperText: 'Used for sending automated WhatsApp reports',
                        fillColor: AppColors.background,
                        filled: true,
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12.0),
                          borderSide: const BorderSide(color: AppColors.border),
                        ),
                      ),
                    ),
                    verticalSpaceMedium,
                    SegmentedButton<IdType>(
                      segments: const [
                        ButtonSegment<IdType>(
                          value: IdType.nin,
                          label: Text('NIN'),
                        ),
                        ButtonSegment<IdType>(
                          value: IdType.bvn,
                          label: Text('BVN'),
                        ),
                      ],
                      selected: {viewModel.selectedIdType},
                      onSelectionChanged: (Set<IdType> selection) {
                        viewModel.setIdType(selection.first);
                      },
                    ),
                    verticalSpaceMedium,
                    TextField(
                      onChanged: viewModel.setIdNumber,
                      keyboardType: TextInputType.number,
                      maxLength: 11,
                      inputFormatters: [
                        FilteringTextInputFormatter.digitsOnly,
                      ],
                      decoration: InputDecoration(
                        labelText: viewModel.idLabel,
                        hintText: 'Enter 11-digit number',
                        counterText: '',
                        fillColor: AppColors.background,
                        filled: true,
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12.0),
                          borderSide: const BorderSide(color: AppColors.border),
                        ),
                      ),
                    ),
                    verticalSpaceTiny,
                    Text(
                      viewModel.helperText,
                      style: const TextStyle(
                        fontSize: 12.0,
                        color: AppColors.textSecondary,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    verticalSpaceMedium,
                    const Text(
                      'This is required by Nigerian banking regulation to activate your payment account — we don\'t store or share it beyond that.',
                      style: TextStyle(
                        fontSize: 12.0,
                        color: AppColors.textSecondary,
                        height: 1.4,
                      ),
                    ),
                  ],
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
              ElevatedButton(
                onPressed: viewModel.isFormValid && !viewModel.isBusy
                    ? viewModel.submit
                    : null,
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
                child: viewModel.isBusy
                    ? const SizedBox(
                        height: 20.0,
                        width: 20.0,
                        child: CircularProgressIndicator(
                          strokeWidth: 2.0,
                          valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
                        ),
                      )
                    : const Text(
                        'Continue',
                        style: TextStyle(
                          fontSize: 16.0,
                          fontWeight: FontWeight.bold,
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
  PaymentSetupViewModel viewModelBuilder(BuildContext context) =>
      PaymentSetupViewModel();
}
