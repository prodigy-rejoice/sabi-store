import 'package:flutter/material.dart';
import 'package:stacked/stacked.dart';
import '../../common/app_colors.dart';
import '../../common/app_strings.dart';
import '../../common/ui_helpers.dart';
import '../inventory/inventory_view.dart';
import '../reports/reports_view.dart';
import '../staff/staff_view.dart';
import 'home_viewmodel.dart';

class HomeView extends StackedView<HomeViewModel> {
  const HomeView({super.key});

  @override
  Widget builder(
    BuildContext context,
    HomeViewModel viewModel,
    Widget? child,
  ) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: IndexedStack(
        index: viewModel.currentIndex,
        children: [
          const _HomeDashboardTab(),
          InventoryView(
            initialLowStockFilter: viewModel.filterLowStockOnInventory,
          ),

          const ReportsView(),
          const StaffView(),
        ],
      ),
      floatingActionButton: null,
      bottomNavigationBar: NavigationBar(
        selectedIndex: viewModel.currentIndex,
        onDestinationSelected: viewModel.setIndex,
        indicatorColor: AppColors.primary.withValues(alpha: 0.15),
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.home_outlined),
            selectedIcon: Icon(Icons.home_rounded, color: AppColors.primary),
            label: 'Home',
          ),
          NavigationDestination(
            icon: Icon(Icons.inventory_2_outlined),
            selectedIcon:
                Icon(Icons.inventory_2_rounded, color: AppColors.primary),
            label: 'Inventory',
          ),
          NavigationDestination(
            icon: Icon(Icons.bar_chart_outlined),
            selectedIcon:
                Icon(Icons.bar_chart_rounded, color: AppColors.primary),
            label: 'Reports',
          ),
          NavigationDestination(
            icon: Icon(Icons.people_outlined),
            selectedIcon: Icon(Icons.people_rounded, color: AppColors.primary),
            label: 'Staff',
          ),
        ],
      ),
    );
  }

  @override
  void onViewModelReady(HomeViewModel viewModel) {
    viewModel.init();
  }

  @override
  HomeViewModel viewModelBuilder(BuildContext context) => HomeViewModel();
}


class _HomeDashboardTab extends ViewModelWidget<HomeViewModel> {
  const _HomeDashboardTab();

  @override
  Widget build(BuildContext context, HomeViewModel viewModel) {
    final bool isActive = viewModel.isRecording || viewModel.isProcessing;

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: const Text(AppStrings.homeTitle),
        backgroundColor: AppColors.primary,
        foregroundColor: Colors.white,
        elevation: 0,
        actions: [
          IconButton(
            icon: const Icon(Icons.logout_rounded),
            tooltip: 'Log Out',
            onPressed: () => _showLogoutBottomSheet(context, viewModel),
          ),
        ],
      ),
      body: RefreshIndicator(
        onRefresh: viewModel.refreshDashboard,
        child: SingleChildScrollView(
          physics: const AlwaysScrollableScrollPhysics(),
          padding: const EdgeInsets.all(20.0),
          child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Container(
              padding: const EdgeInsets.all(20.0),
              decoration: BoxDecoration(
                color: AppColors.primary,
                borderRadius: BorderRadius.circular(16.0),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    "Today's Sales",
                    style: TextStyle(color: Colors.white70, fontSize: 14.0),
                  ),
                  verticalSpaceTiny,
                  Text(
                    formatCurrency(viewModel.todaySales),
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 28.0,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),

            ),
            verticalSpaceSmall,
            InkWell(
              onTap: viewModel.navigateToPayments,
              borderRadius: BorderRadius.circular(12.0),
              child: Container(
                padding: const EdgeInsets.all(14.0),
                decoration: BoxDecoration(
                  color: AppColors.surface,
                  borderRadius: BorderRadius.circular(12.0),
                  border: Border.all(color: AppColors.border),
                ),
                child: Row(
                  children: [
                    CircleAvatar(
                      radius: 18.0,
                      backgroundColor: AppColors.primary.withValues(alpha: 0.1),
                      child: const Icon(
                        Icons.account_balance_wallet_rounded,
                        color: AppColors.primary,
                        size: 20.0,
                      ),
                    ),
                    horizontalSpaceSmall,
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            'Payments & Virtual Account',
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 14.0,
                              color: AppColors.textPrimary,
                            ),
                          ),
                          Text(
                            'Account: ${viewModel.accountNumber} • View incoming',
                            style: const TextStyle(
                              fontSize: 12.0,
                              color: AppColors.textSecondary,
                            ),
                          ),
                        ],
                      ),
                    ),

                    const Icon(
                      Icons.chevron_right_rounded,
                      color: AppColors.textSecondary,
                    ),
                  ],
                ),
              ),
            ),
            verticalSpaceSmall,
            Row(
              children: [
                Expanded(
                  child: InkWell(
                    onTap: viewModel.navigateToLowStockInventory,
                    borderRadius: BorderRadius.circular(12.0),
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 12.0,
                        vertical: 14.0,
                      ),
                      decoration: BoxDecoration(
                        color: AppColors.surface,
                        borderRadius: BorderRadius.circular(12.0),
                        border: Border.all(color: AppColors.border),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              CircleAvatar(
                                radius: 14.0,
                                backgroundColor:
                                    AppColors.warning.withValues(alpha: 0.1),
                                child: const Icon(
                                  Icons.warning_amber_rounded,
                                  color: AppColors.warning,
                                  size: 16.0,
                                ),
                              ),
                              horizontalSpaceTiny,
                              const Expanded(
                                child: Text(
                                  'Stock Alerts',
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: TextStyle(
                                    fontWeight: FontWeight.bold,
                                    fontSize: 13.0,
                                    color: AppColors.textPrimary,
                                  ),
                                ),
                              ),
                            ],
                          ),
                          verticalSpaceSmall,
                          Text(
                            viewModel.lowStockCount > 0
                                ? '${viewModel.lowStockCount} low in stock'
                                : 'Stock is healthy',
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(
                              color: viewModel.lowStockCount > 0
                                  ? AppColors.warning
                                  : AppColors.textSecondary,
                              fontSize: 12.0,
                              fontWeight: viewModel.lowStockCount > 0
                                  ? FontWeight.bold
                                  : FontWeight.normal,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
                horizontalSpaceSmall,
                Expanded(
                  child: InkWell(
                    onTap: viewModel.navigateToDebts,
                    borderRadius: BorderRadius.circular(12.0),
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 12.0,
                        vertical: 14.0,
                      ),
                      decoration: BoxDecoration(
                        color: AppColors.surface,
                        borderRadius: BorderRadius.circular(12.0),
                        border: Border.all(color: AppColors.border),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              CircleAvatar(
                                radius: 14.0,
                                backgroundColor:
                                    AppColors.error.withValues(alpha: 0.1),
                                child: const Icon(
                                  Icons.account_balance_wallet_rounded,
                                  color: AppColors.error,
                                  size: 16.0,
                                ),
                              ),
                              horizontalSpaceTiny,
                              const Expanded(
                                child: Text(
                                  'Debts',
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: TextStyle(
                                    fontWeight: FontWeight.bold,
                                    fontSize: 13.0,
                                    color: AppColors.textPrimary,
                                  ),
                                ),
                              ),
                            ],
                          ),
                          verticalSpaceSmall,
                          Text(
                            viewModel.totalDebt > 0
                                ? '${formatCurrency(viewModel.totalDebt)} owed'
                                : 'No debts',
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(
                              color: viewModel.totalDebt > 0
                                  ? AppColors.error
                                  : AppColors.textSecondary,
                              fontSize: 12.0,
                              fontWeight: viewModel.totalDebt > 0
                                  ? FontWeight.bold
                                  : FontWeight.normal,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
            verticalSpaceLarge,
            if (viewModel.errorMessage != null) ...[
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 16.0,
                  vertical: 12.0,
                ),
                decoration: BoxDecoration(
                  color: AppColors.error.withValues(alpha: 0.08),
                  borderRadius: BorderRadius.circular(12.0),
                  border: Border.all(
                    color: AppColors.error.withValues(alpha: 0.3),
                  ),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Icon(
                          Icons.error_outline_rounded,
                          color: AppColors.error,
                          size: 18.0,
                        ),
                        horizontalSpaceSmall,
                        Expanded(
                          child: Text(
                            viewModel.errorMessage!,
                            style: const TextStyle(
                              color: AppColors.error,
                              fontSize: 13.0,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ),
                      ],
                    ),
                    verticalSpaceSmall,
                    Row(
                      children: [
                        Expanded(
                          child: OutlinedButton(
                            onPressed: viewModel.retryRecording,
                            style: OutlinedButton.styleFrom(
                              foregroundColor: AppColors.error,
                              side: BorderSide(
                                color: AppColors.error.withValues(alpha: 0.5),
                              ),
                              padding:
                                  const EdgeInsets.symmetric(vertical: 10.0),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(8.0),
                              ),
                            ),
                            child: const Text(
                              'Try Again',
                              style: TextStyle(fontWeight: FontWeight.bold),
                            ),
                          ),
                        ),
                        if (viewModel.showSettingsButton) ...[
                          horizontalSpaceSmall,
                          Expanded(
                            child: ElevatedButton(
                              onPressed: viewModel.openMicSettings,
                              style: ElevatedButton.styleFrom(
                                backgroundColor: AppColors.error,
                                foregroundColor: Colors.white,
                                padding:
                                    const EdgeInsets.symmetric(vertical: 10.0),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(8.0),
                                ),
                              ),
                              child: const Text(
                                'Open Settings',
                                style: TextStyle(fontWeight: FontWeight.bold),
                              ),
                            ),
                          ),
                        ],
                      ],
                    ),
                  ],
                ),
              ),
              verticalSpaceMedium,
            ],
            Center(
              child: _PulsingMicButton(
                isRecording: viewModel.isRecording,
                isProcessing: viewModel.isProcessing,
                onTap: viewModel.toggleRecording,
              ),
            ),
            verticalSpaceSmall,
            Text(
              viewModel.loadingLabel,
              textAlign: TextAlign.center,
              style: TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 16.0,
                color: viewModel.isRecording
                    ? AppColors.error
                    : AppColors.textPrimary,
              ),
            ),
            verticalSpaceTiny,
            Text(
              viewModel.isRecording
                  ? 'Speak your sale clearly (max 20 seconds)'
                  : viewModel.isProcessing
                      ? 'Transcribing and parsing your sale...'
                      : 'Tap mic to record or type below',
              textAlign: TextAlign.center,
              style: const TextStyle(
                color: AppColors.textSecondary,
                fontSize: 13.0,
              ),
            ),
            verticalSpaceMedium,
            Center(
              child: OutlinedButton.icon(
                onPressed: isActive ? null : viewModel.navigateToTypeSale,
                icon: const Icon(Icons.edit_note_rounded, size: 20.0),
                label: const Text(
                  'Type Sale',
                  style: TextStyle(
                    fontSize: 14.0,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                style: OutlinedButton.styleFrom(
                  foregroundColor: AppColors.primary,
                  side: const BorderSide(color: AppColors.primary, width: 1.5),
                  padding: const EdgeInsets.symmetric(
                    horizontal: 24.0,
                    vertical: 12.0,
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12.0),
                  ),
                ),
              ),
            ),
            if (viewModel.isRecording) ...[
              verticalSpaceSmall,
              Center(
                child: TextButton(
                  onPressed: viewModel.toggleRecording,
                  child: const Text(
                    'Stop Recording',
                    style: TextStyle(
                      color: AppColors.error,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
            ],
          ],
        ),
      ),
    ),
  );
}

  void _showLogoutBottomSheet(BuildContext context, HomeViewModel viewModel) {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20.0)),
      ),
      builder: (context) {
        return SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(24.0),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  width: 40.0,
                  height: 4.0,
                  decoration: BoxDecoration(
                    color: const Color(0xFFE2E8F0),
                    borderRadius: BorderRadius.circular(2.0),
                  ),
                ),
                verticalSpaceMedium,
                const Icon(
                  Icons.logout_rounded,
                  size: 44.0,
                  color: AppColors.error,
                ),
                verticalSpaceSmall,
                const Text(
                  'Log Out of SabiStore?',
                  style: TextStyle(
                    fontSize: 18.0,
                    fontWeight: FontWeight.bold,
                    color: AppColors.textPrimary,
                  ),
                ),
                verticalSpaceTiny,
                const Text(
                  'Are you sure you want to log out of your account?',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 14.0,
                    color: AppColors.textSecondary,
                  ),
                ),
                verticalSpaceMedium,
                Row(
                  children: [
                    Expanded(
                      child: OutlinedButton(
                        onPressed: () => Navigator.of(context).pop(),
                        style: OutlinedButton.styleFrom(
                          foregroundColor: AppColors.textPrimary,
                          side: const BorderSide(color: AppColors.border),
                          padding: const EdgeInsets.symmetric(vertical: 14.0),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12.0),
                          ),
                        ),
                        child: const Text(
                          'No, Cancel',
                          style: TextStyle(fontWeight: FontWeight.bold),
                        ),
                      ),
                    ),
                    horizontalSpaceSmall,
                    Expanded(
                      child: ElevatedButton(
                        onPressed: () {
                          Navigator.of(context).pop();
                          viewModel.confirmLogout();
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: AppColors.error,
                          foregroundColor: Colors.white,
                          padding: const EdgeInsets.symmetric(vertical: 14.0),
                          elevation: 0,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12.0),
                          ),
                        ),
                        child: const Text(
                          'Yes, Log Out',
                          style: TextStyle(fontWeight: FontWeight.bold),
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}

class _PulsingMicButton extends StatefulWidget {
  final bool isRecording;
  final bool isProcessing;
  final VoidCallback? onTap;

  const _PulsingMicButton({
    required this.isRecording,
    required this.isProcessing,
    required this.onTap,
  });

  @override
  State<_PulsingMicButton> createState() => _PulsingMicButtonState();
}

class _PulsingMicButtonState extends State<_PulsingMicButton>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _scaleAnimation;
  late Animation<double> _opacityAnimation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1600),
    )..repeat();

    _scaleAnimation = Tween<double>(begin: 1.0, end: 1.35).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeOut),
    );

    _opacityAnimation = Tween<double>(begin: 0.5, end: 0.0).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeOut),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final Color pulseColor = widget.isRecording
        ? AppColors.error
        : widget.isProcessing
            ? AppColors.primary
            : AppColors.accent;

    return GestureDetector(
      onTap: widget.isProcessing ? null : widget.onTap,
      child: AnimatedBuilder(
        animation: _controller,
        builder: (context, child) {
          return Stack(
            alignment: Alignment.center,
            children: [
              Transform.scale(
                scale: _scaleAnimation.value,
                child: Container(
                  width: 96.0,
                  height: 96.0,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: pulseColor.withValues(alpha: _opacityAnimation.value),
                  ),
                ),
              ),
              Container(
                padding: const EdgeInsets.all(24.0),
                decoration: BoxDecoration(
                  color: pulseColor,
                  shape: BoxShape.circle,
                  boxShadow: [
                    BoxShadow(
                      color: pulseColor.withValues(alpha: 0.35),
                      blurRadius: 16.0,
                      spreadRadius: 4.0,
                    ),
                  ],
                ),
                child: widget.isProcessing
                    ? const SizedBox(
                        height: 48.0,
                        width: 48.0,
                        child: CircularProgressIndicator(
                          strokeWidth: 3.0,
                          valueColor:
                              AlwaysStoppedAnimation<Color>(Colors.white),
                        ),
                      )
                    : Icon(
                        widget.isRecording
                            ? Icons.stop_rounded
                            : Icons.mic_rounded,
                        size: 48.0,
                        color: Colors.white,
                      ),
              ),
            ],
          );
        },
      ),
    );
  }
}
