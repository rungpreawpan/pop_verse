import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:tpop_platform/constant/app_colors.dart';
import 'package:tpop_platform/widgets/custom_text.dart';

class ErrorView extends StatelessWidget {
  final bool isPackagePage;
  final VoidCallback onRetry;

  const ErrorView({
    super.key,
    this.isPackagePage = true,
    required this.onRetry,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32.0),
        child: isPackagePage ? _packagePageContent() : _historyPageContent(),
      ),
    );
  }

  _packagePageContent() {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          padding: const EdgeInsets.all(20.0),
          decoration: BoxDecoration(
            color: AppColors.error.withValues(alpha: 0.1),
            shape: BoxShape.circle,
          ),
          child: const Icon(Icons.wifi_off_rounded,
              color: AppColors.error, size: 36.0),
        ),
        const SizedBox(height: 20.0),
        CustomText(
          'error'.tr,
          variant: TextVariant.headline,
          fontSize: 18.0,
        ),
        const SizedBox(height: 8.0),
        CustomText(
          'error_subtitle'.tr,
          textAlign: TextAlign.center,
          variant: TextVariant.hint,
        ),
        const SizedBox(height: 28.0),
        SizedBox(
          width: 160.0,
          child: DecoratedBox(
            decoration: BoxDecoration(
              gradient: AppColors.primaryGradient,
              borderRadius: BorderRadius.circular(12.0),
            ),
            child: ElevatedButton(
              onPressed: onRetry,
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.transparent,
                shadowColor: Colors.transparent,
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12.0)),
                padding: const EdgeInsets.symmetric(vertical: 14.0),
              ),
              child: CustomText(
                'retry'.tr,
                color: Colors.white,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
        ),
      ],
    );
  }

  _historyPageContent() {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          padding: const EdgeInsets.all(20.0),
          decoration: BoxDecoration(
            color: AppColors.error.withValues(alpha: 0.1),
            shape: BoxShape.circle,
          ),
          child: const Icon(Icons.cloud_off_rounded,
              color: AppColors.error, size: 36.0),
        ),
        const SizedBox(height: 20.0),
        CustomText(
          'error'.tr,
          variant: TextVariant.headline,
          fontSize: 18.0,
        ),
        const SizedBox(height: 8.0),
        CustomText(
          'error_subtitle'.tr,
          textAlign: TextAlign.center,
          variant: TextVariant.hint,
        ),
        const SizedBox(height: 28.0),
        SizedBox(
          width: 160.0,
          child: DecoratedBox(
            decoration: BoxDecoration(
              gradient: AppColors.primaryGradient,
              borderRadius: BorderRadius.circular(12.0),
            ),
            child: ElevatedButton(
              onPressed: onRetry,
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.transparent,
                shadowColor: Colors.transparent,
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12.0)),
                padding: const EdgeInsets.symmetric(vertical: 14.0),
              ),
              child: CustomText(
                'retry'.tr,
                color: Colors.white,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
        ),
      ],
    );
  }
}
