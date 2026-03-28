import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:tpop_platform/constant/app_colors.dart';
import 'package:tpop_platform/constant/app_routes.dart';
import 'package:tpop_platform/views/auth/controller/auth_controller.dart';
import 'package:tpop_platform/widgets/custom_text.dart';

class AccountButton extends StatelessWidget {
  const AccountButton({super.key});

  @override
  Widget build(BuildContext context) {
    final auth = Get.find<AuthController>();
    return GestureDetector(
      onTap: () => Get.toNamed(AppRoutes.account),
      child: Obx(() => Container(
            width: 36.0,
            height: 36.0,
            decoration: BoxDecoration(
              gradient: AppColors.primaryGradient,
              shape: BoxShape.circle,
              boxShadow: [
                BoxShadow(
                  color: AppColors.primary.withValues(alpha: 0.3),
                  blurRadius: 6.0,
                  offset: const Offset(0.0, 2.0),
                ),
              ],
            ),
            child: Center(
              child: CustomText(
                auth.userInitial,
                variant: TextVariant.label,
                color: Colors.white,
                fontWeight: FontWeight.w700,
                fontSize: 14.0,
              ),
            ),
          )),
    );
  }
}
