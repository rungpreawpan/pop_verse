import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:tpop_platform/views/subscription/components/status_chip.dart';
import '../model/history_model.dart';
import '../../../constant/app_colors.dart';
import '../../../utils/date_formatter.dart';
import '../../../widgets/custom_text.dart';

class HistoryCard extends StatelessWidget {
  final HistoryModel subscription;
  final Animation<double> animation;

  const HistoryCard({
    super.key,
    required this.subscription,
    required this.animation,
  });

  bool get _isActive => subscription.isActive;

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: animation,
      builder: (context, child) => FadeTransition(
        opacity: animation,
        child: SlideTransition(
          position: Tween<Offset>(
            begin: const Offset(0, 0.1),
            end: Offset.zero,
          ).animate(
              CurvedAnimation(parent: animation, curve: Curves.easeOutCubic)),
          child: child,
        ),
      ),
      child: Opacity(
        opacity: _isActive ? 1.0 : 0.65,
        child: Container(
          margin: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 6.0),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(16.0),
            gradient:
                _isActive ? AppColors.activeGradient : AppColors.cardGradient,
            border: Border.all(
              color: _isActive
                  ? AppColors.success.withValues(alpha: 0.4)
                  : AppColors.border,
              width: _isActive ? 1.5 : 1,
            ),
            boxShadow: _isActive
                ? [
                    BoxShadow(
                      color: AppColors.success.withValues(alpha: 0.1),
                      blurRadius: 16.0,
                      offset: const Offset(0.0, 4.0),
                    ),
                  ]
                : null,
          ),
          child: Padding(
            padding: const EdgeInsets.all(20.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildHeader(),
                const SizedBox(height: 16.0),
                _buildDates(),
                const SizedBox(height: 12.0),
                _buildFooter(),
                if (_isActive && subscription.daysLeft > 0) ...[
                  const SizedBox(height: 12.0),
                  _buildDaysLeftBar(),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Expanded(
          child: CustomText(
            subscription.packageName,
            variant: TextVariant.title,
            fontSize: 17.0,
            fontWeight: FontWeight.w700,
          ),
        ),
        const SizedBox(width: 8.0),
        StatusChip(isActive: _isActive),
      ],
    );
  }

  Widget _buildDates() {
    return Row(
      children: [
        Expanded(
          child: _dateLabel(
            label: 'purchase_date'.tr,
            value: DateFormatter.format(subscription.purchaseDate),
          ),
        ),
        Expanded(
          child: _dateLabel(
            label: 'expiry_date'.tr,
            value: DateFormatter.format(subscription.expiryDate),
            valueColor: _isActive ? AppColors.success : AppColors.error,
          ),
        ),
      ],
    );
  }

  Widget _buildFooter() {
    return Row(
      children: [
        const Icon(Icons.payment_rounded,
            size: 14.0, color: AppColors.textHint),
        const SizedBox(width: 6.0),
        CustomText(
          '${'payment_method'.tr}: ${subscription.paymentMethod}',
          variant: TextVariant.hint,
        ),
        const Spacer(),
        CustomText(
          '฿${subscription.price.toInt()}',
          variant: TextVariant.body,
          fontSize: 14.0,
          fontWeight: FontWeight.w600,
          color: AppColors.textSecondary,
        ),
      ],
    );
  }

  Widget _buildDaysLeftBar() {
    const totalDays = 30.0;
    final progress = (subscription.daysLeft / totalDays).clamp(0.0, 1.0);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        CustomText(
          '${subscription.daysLeft} ${'days_left'.tr}',
          color: AppColors.success,
          fontSize: 12.0,
          fontWeight: FontWeight.w600,
        ),
        const SizedBox(height: 6.0),
        ClipRRect(
          borderRadius: BorderRadius.circular(4.0),
          child: LinearProgressIndicator(
            value: progress,
            minHeight: 4,
            backgroundColor: AppColors.border,
            valueColor: const AlwaysStoppedAnimation<Color>(AppColors.success),
          ),
        ),
      ],
    );
  }

  Widget _dateLabel({
    required String label,
    required String value,
    Color? valueColor,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        CustomText(
          label,
          variant: TextVariant.hint,
          fontSize: 11.0,
          fontWeight: FontWeight.w500,
        ),
        const SizedBox(height: 3.0),
        CustomText(
          value,
          fontSize: 13.0,
          fontWeight: FontWeight.w600,
          color: valueColor ?? AppColors.textSecondary,
        ),
      ],
    );
  }
}
