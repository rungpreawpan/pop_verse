import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:tpop_platform/constant/app_colors.dart';
import 'package:tpop_platform/widgets/custom_text.dart';

class LanguageToggle extends StatelessWidget {
  const LanguageToggle({super.key});

  @override
  Widget build(BuildContext context) {
    final isEn = Get.locale?.languageCode == 'en';

    return GestureDetector(
      onTap: () {
        Get.updateLocale(
          isEn ? const Locale('th', 'TH') : const Locale('en', 'US'),
        );
      },
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12.0, vertical: 8.0),
        decoration: BoxDecoration(
          color: AppColors.surfaceVariant,
          borderRadius: BorderRadius.circular(10.0),
          border: Border.all(color: AppColors.border),
        ),
        child: CustomText(
          isEn ? '🇹🇭 TH' : '🇬🇧 EN',
          variant: TextVariant.label,
          color: AppColors.textPrimary,
          fontSize: 12.0,
        ),
      ),
    );
  }
}