import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:tpop_platform/constant/app_colors.dart';
import 'package:tpop_platform/widgets/custom_text.dart';

class EmptyView extends StatelessWidget {
  final bool isPackagePage;

  const EmptyView({super.key, this.isPackagePage = true,});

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
        CustomText('📦', fontSize: 56.0),
        const SizedBox(height: 16.0),
        CustomText(
          'no_packages'.tr,
          variant: TextVariant.title,
          fontSize: 16.0,
          fontWeight: FontWeight.w600,
          color: AppColors.textSecondary,
        ),
      ],
    );
  }

  _historyPageContent() {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        CustomText('🎵', fontSize: 64.0),
        const SizedBox(height: 20.0),
        CustomText(
          'no_history'.tr,
          variant: TextVariant.headline,
          fontSize: 18.0,
        ),
        const SizedBox(height: 8.0),
        CustomText(
          'no_history_subtitle'.tr,
          textAlign: TextAlign.center,
          variant: TextVariant.hint,
        ),
        const SizedBox(height: 28.0),
        SizedBox(
          width: 200.0,
          child: DecoratedBox(
            decoration: BoxDecoration(
              gradient: AppColors.primaryGradient,
              borderRadius: BorderRadius.circular(12.0),
            ),
            child: ElevatedButton(
              onPressed: () => Get.back(),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.transparent,
                shadowColor: Colors.transparent,
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12.0)),
                padding: const EdgeInsets.symmetric(vertical: 14.0),
              ),
              child: CustomText(
                'choose_plan'.tr,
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