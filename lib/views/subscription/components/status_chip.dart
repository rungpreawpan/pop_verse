import 'package:flutter/material.dart';
import 'package:get/get_utils/src/extensions/internacionalization.dart';
import 'package:tpop_platform/constant/app_colors.dart';
import 'package:tpop_platform/widgets/custom_text.dart';

class StatusChip extends StatelessWidget {
  final bool isActive;

  const StatusChip({super.key, required this.isActive});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10.0, vertical: 4.0),
      decoration: BoxDecoration(
        color: isActive
            ? AppColors.success.withValues(alpha: 0.15)
            : AppColors.textHint.withValues(alpha: 0.15),
        borderRadius: BorderRadius.circular(20.0),
        border: Border.all(
          color: isActive
              ? AppColors.success.withValues(alpha: 0.4)
              : AppColors.textHint.withValues(alpha: 0.3),
        ),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 6.0,
            height: 6.0,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: isActive ? AppColors.success : AppColors.textHint,
            ),
          ),
          const SizedBox(width: 5.0),
          CustomText(
            isActive ? 'active'.tr : 'expired'.tr,
            color: isActive ? AppColors.success : AppColors.textHint,
            fontSize: 11.0,
            fontWeight: FontWeight.w600,
          ),
        ],
      ),
    );
  }
}