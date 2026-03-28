import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:tpop_platform/constant/app_colors.dart';
import 'package:tpop_platform/constant/app_routes.dart';
import 'package:tpop_platform/views/auth/components/menu_button.dart';
import 'package:tpop_platform/widgets/custom_alert_dialog.dart';
import 'package:tpop_platform/widgets/custom_back_button.dart';
import 'package:tpop_platform/widgets/custom_text.dart';
import 'controller/auth_controller.dart';

class AccountPage extends StatefulWidget {
  const AccountPage({super.key});

  @override
  State<AccountPage> createState() => _AccountPageState();
}

class _AccountPageState extends State<AccountPage> {
  final AuthController _authController = Get.find();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: CustomBackButton(),
        title: CustomText(
          'account'.tr,
          variant: TextVariant.headline,
          fontSize: 22.0,
          fontWeight: FontWeight.w700,
        ),
        centerTitle: true,
      ),
      backgroundColor: AppColors.background,
      body: Container(
        decoration: const BoxDecoration(gradient: AppColors.bgGradient),
        child: SafeArea(
          child: Column(
            children: [
              Expanded(
                child: SingleChildScrollView(
                  child: Column(
                    children: [
                      Obx(() => _header()),
                      const SizedBox(height: 8.0),
                      _content(),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  _header() {
    return Container(
      margin: const EdgeInsets.fromLTRB(20.0, 4.0, 20.0, 0.0),
      padding: const EdgeInsets.all(24.0),
      decoration: BoxDecoration(
        gradient: AppColors.headerGradient,
        borderRadius: BorderRadius.circular(20.0),
        boxShadow: [
          BoxShadow(
            color: AppColors.primary.withValues(alpha: 0.25),
            blurRadius: 16.0,
            offset: const Offset(0.0, 6.0),
          ),
        ],
      ),
      child: Row(
        children: [
          Container(
            width: 64.0,
            height: 64.0,
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.25),
              shape: BoxShape.circle,
              border: Border.all(
                color: Colors.white.withValues(alpha: 0.5),
                width: 2.0,
              ),
            ),
            child: Center(
              child: CustomText(
                _authController.userInitial,  // reads displayName.value reactively
                variant: TextVariant.display,
                color: Colors.white,
                fontWeight: FontWeight.w800,
                fontSize: 26.0,
              ),
            ),
          ),
          const SizedBox(width: 16.0),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CustomText(
                  _authController.displayName.value,
                  variant: TextVariant.title,
                  color: Colors.white,
                  fontWeight: FontWeight.w700,
                  fontSize: 18.0,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 4.0),
                Row(
                  children: [
                    const Icon(Icons.email_outlined,
                        size: 13.0, color: Colors.white70),
                    const SizedBox(width: 4.0),
                    Expanded(
                      child: CustomText(
                        _authController.userEmail.value.isNotEmpty
                            ? _authController.userEmail.value
                            : 'no_email'.tr,
                        variant: TextVariant.label,
                        color: Colors.white.withValues(alpha: 0.85),
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  _content() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20.0, 20.0, 20.0, 20.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          MenuButton(
            onTap: () {
              Get.toNamed(AppRoutes.purchaseHistory);
            },
            header: 'account_menu'.tr,
            icon: Icons.subscriptions_rounded,
            title: 'my_subscriptions'.tr,
          ),
          const SizedBox(height: 12.0),
          MenuButton(
            onTap: () {
              Get.dialog(
                CustomAlertDialog(
                  title: 'sign_out_confirm_title'.tr,
                  subTitle: 'sign_out_confirm_msg'.tr,
                  onConfirm: () {
                    Get.back();
                    _authController.signOut();
                  },
                  onCancel: () {
                    Get.back();
                  },
                ),
              );
            },
            header: 'account_danger_zone'.tr,
            icon: Icons.logout_rounded,
            title: 'sign_out'.tr,
          ),
        ],
      ),
    );
  }
}