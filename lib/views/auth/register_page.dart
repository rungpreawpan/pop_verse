import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:tpop_platform/constant/app_colors.dart';
import 'package:tpop_platform/constant/app_routes.dart';
import 'package:tpop_platform/views/auth/components/auth_form.dart';
import 'package:tpop_platform/views/auth/components/auth_header.dart';
import 'package:tpop_platform/views/auth/components/auth_textfield.dart';
import 'package:tpop_platform/widgets/custom_button.dart';
import 'package:tpop_platform/widgets/custom_text.dart';
import 'controller/auth_controller.dart';

class RegisterPage extends StatefulWidget {
  const RegisterPage({super.key});

  @override
  State<RegisterPage> createState() => RegisterPageState();
}

class RegisterPageState extends State<RegisterPage> {
  final _formKey = GlobalKey<FormState>();

  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _confirmController = TextEditingController();

  bool _obscurePassword = true;
  bool _obscureConfirm = true;

  late final AuthController _auth;

  @override
  void initState() {
    super.initState();
    _auth = Get.find<AuthController>();
    _auth.resetUiState();
  }

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    _confirmController.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    if (!_formKey.currentState!.validate()) return;
    final ok = await _auth.register(
      _nameController.text.trim(),
      _emailController.text.trim(),
      _passwordController.text,
    );
    if (ok && mounted) {
      Get.offAllNamed(AppRoutes.purchasePackage);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SingleChildScrollView(
        child: Column(
          children: [
            _registerHeader(),
            _registerForm(),
          ],
        ),
      ),
    );
  }

  _registerHeader() {
    return AuthHeader(
      children: [
        const SizedBox(height: 16.0),
        Container(
          width: 64.0,
          height: 64.0,
          decoration: BoxDecoration(
            color: Colors.white.withValues(alpha: 0.25),
            shape: BoxShape.circle,
          ),
          child: const Icon(
            Icons.person_add_rounded,
            color: Colors.white,
            size: 32.0,
          ),
        ),
        const SizedBox(height: 14.0),
        CustomText(
          'register_title'.tr,
          variant: TextVariant.headline,
          color: Colors.white,
          fontWeight: FontWeight.w700,
        ),
        const SizedBox(height: 6.0),
        CustomText(
          'register_subtitle'.tr,
          variant: TextVariant.body,
          color: Colors.white.withValues(alpha: 0.88),
        ),
      ],
    );
  }

  _registerForm() {
    return AuthForm(
      formKey: _formKey,
      children: [
        AuthTextField(
          controller: _nameController,
          label: 'display_name'.tr,
          hint: 'display_name_hint'.tr,
          icon: Icons.person_outline_rounded,
          validator: (v) {
            if (v == null || v.trim().isEmpty) return 'name_required'.tr;
            return null;
          },
        ),
        const SizedBox(height: 16.0),
        AuthTextField(
          controller: _emailController,
          label: 'email'.tr,
          hint: 'email_hint'.tr,
          icon: Icons.email_outlined,
          keyboardType: TextInputType.emailAddress,
          validator: (v) {
            if (v == null || v.trim().isEmpty) return 'email_required'.tr;
            if (!GetUtils.isEmail(v.trim())) return 'email_invalid'.tr;
            return null;
          },
        ),
        const SizedBox(height: 16.0),
        AuthTextField(
          controller: _passwordController,
          label: 'password'.tr,
          hint: 'password_hint'.tr,
          icon: Icons.lock_outline_rounded,
          obscureText: _obscurePassword,
          suffixIcon: IconButton(
            icon: Icon(
              _obscurePassword
                  ? Icons.visibility_outlined
                  : Icons.visibility_off_outlined,
              color: AppColors.textSecondary,
              size: 20.0,
            ),
            onPressed: () {
              _obscurePassword = !_obscurePassword;
              setState(() {});
            },
          ),
          validator: (validate) {
            if (validate == null || validate.isEmpty) return 'password_required'.tr;
            if (validate.length < 6) return 'password_min_length'.tr;
            return null;
          },
        ),
        const SizedBox(height: 16.0),
        AuthTextField(
          controller: _confirmController,
          label: 'confirm_password'.tr,
          hint: 'confirm_password_hint'.tr,
          icon: Icons.lock_outline_rounded,
          obscureText: _obscureConfirm,
          suffixIcon: IconButton(
            icon: Icon(
              _obscureConfirm
                  ? Icons.visibility_outlined
                  : Icons.visibility_off_outlined,
              color: AppColors.textSecondary,
              size: 20.0,
            ),
            onPressed: () {
              _obscureConfirm = !_obscureConfirm;
              setState(() {});
            },
          ),
          validator: (validate) {
            if (validate == null || validate.isEmpty) {
              return 'confirm_password_required'.tr;
            }
            if (validate != _passwordController.text) {
              return 'password_mismatch'.tr;
            }
            return null;
          },
        ),
        const SizedBox(height: 28.0),
        Obx(() {
          return CustomButton(
            label: 'register_btn'.tr,
            isLoading: _auth.isLoading.value,
            onPressed: _auth.isLoading.value ? null : _submit,
          );
        }),
        const SizedBox(height: 12.0),
        Obx(() {
          final msg = _auth.errorMessage.value;
          if (msg.isEmpty) return const SizedBox.shrink();
          return Container(
            padding:
                const EdgeInsets.symmetric(horizontal: 14.0, vertical: 10.0),
            decoration: BoxDecoration(
              color: AppColors.error.withValues(alpha: 0.08),
              borderRadius: BorderRadius.circular(10.0),
              border: Border.all(color: AppColors.error.withValues(alpha: 0.3)),
            ),
            child: Row(
              children: [
                Icon(Icons.error_outline, color: AppColors.error, size: 16.0),
                const SizedBox(width: 8.0),
                Expanded(
                  child: CustomText(
                    msg,
                    variant: TextVariant.label,
                    color: AppColors.error,
                  ),
                ),
              ],
            ),
          );
        }),
        const SizedBox(height: 20.0),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            CustomText(
              'already_have_account'.tr,
              variant: TextVariant.body,
              color: AppColors.textSecondary,
            ),
            TextButton(
              onPressed: () {
                Get.back();
              },
              style: TextButton.styleFrom(
                foregroundColor: AppColors.primary,
                padding: const EdgeInsets.symmetric(horizontal: 6.0),
                minimumSize: const Size(0, 36),
              ),
              child: CustomText(
                'sign_in'.tr,
                variant: TextVariant.body,
                color: AppColors.primary,
                fontWeight: FontWeight.w700,
              ),
            ),
          ],
        ),
        const SizedBox(height: 8.0),
      ],
    );
  }
}
