import 'package:flutter/material.dart';
import 'package:get/get_utils/src/extensions/internacionalization.dart';
import 'package:tpop_platform/constant/app_colors.dart';
import 'package:tpop_platform/widgets/custom_text.dart';

class CustomAlertDialog extends StatelessWidget {
  final String title;
  final String subTitle;
  final Function() onConfirm;
  final Function() onCancel;

  const CustomAlertDialog({
    super.key,
    required this.title,
    required this.subTitle,
    required this.onConfirm,
    required this.onCancel,
  });

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20.0)),
      title: CustomText(
        title,
        variant: TextVariant.title,
        fontWeight: FontWeight.w700,
      ),
      content: CustomText(
        subTitle,
        variant: TextVariant.body,
        color: AppColors.textSecondary,
      ),
      actions: [
        TextButton(
          onPressed: onCancel,
          child: CustomText(
            'cancel'.tr,
            color: AppColors.textSecondary,
            fontWeight: FontWeight.w600,
          ),
        ),
        TextButton(
          onPressed: onConfirm,
          child: CustomText(
            'sign_out'.tr,
            color: AppColors.error,
            fontWeight: FontWeight.w700,
          ),
        ),
      ],
    );
  }
}
