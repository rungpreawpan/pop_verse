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

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => LoginPageState();
}

class LoginPageState extends State<LoginPage> {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();

  bool _obscurePassword = true;

  late final AuthController _auth;

  @override
  void initState() {
    super.initState();
    _auth = Get.find<AuthController>();
    _auth.resetUiState();
  }

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    if (!_formKey.currentState!.validate()) return;
    final ok = await _auth.signIn(
        _emailController.text.trim(), _passwordController.text);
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
            _loginHeader(),
            _loginForm(),
          ],
        ),
      ),
    );
  }

  _loginHeader() {
    return AuthHeader(
      children: [
        Container(
          width: 72.0,
          height: 72.0,
          decoration: BoxDecoration(
            color: Colors.white.withValues(alpha: 0.25),
            shape: BoxShape.circle,
          ),
          child: const Icon(
            Icons.music_note_rounded,
            color: Colors.white,
            size: 38.0,
          ),
        ),
        const SizedBox(height: 16.0),
        CustomText(
          'app_name'.tr,
          variant: TextVariant.display,
          color: Colors.white,
          fontWeight: FontWeight.w800,
          letterSpacing: 1.5,
        ),
        const SizedBox(height: 6.0),
        CustomText(
          'login_subtitle'.tr,
          variant: TextVariant.body,
          color: Colors.white.withValues(alpha: 0.88),
        ),
      ],
    );
  }

  _loginForm() {
    return AuthForm(
      formKey: _formKey,
      children: [
        CustomText(
          'login_title'.tr,
          variant: TextVariant.headline,
          fontWeight: FontWeight.w700,
        ),
        const SizedBox(height: 24.0),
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
            if (validate == null || validate.isEmpty) {
              return 'password_required'.tr;
            }
            if (validate.length < 6) return 'password_min_length'.tr;
            return null;
          },
        ),
        const SizedBox(height: 36.0),
        Obx(() {
          return CustomButton(
            label: 'login_btn'.tr,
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
          children: [
            const Expanded(child: Divider(color: AppColors.divider)),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12.0),
              child: CustomText(
                'or'.tr,
                variant: TextVariant.label,
                color: AppColors.textHint,
              ),
            ),
            const Expanded(child: Divider(color: AppColors.divider)),
          ],
        ),
        const SizedBox(height: 20.0),
        OutlinedButton(
          onPressed: () {
            Get.toNamed(AppRoutes.register);
          },
          style: OutlinedButton.styleFrom(
            foregroundColor: AppColors.primary,
            side: const BorderSide(color: AppColors.primaryLight, width: 1.5),
            padding: const EdgeInsets.symmetric(vertical: 14.0),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(14.0),
            ),
          ),
          child: CustomText(
            'create_account'.tr,
            variant: TextVariant.body,
            color: AppColors.primary,
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(height: 16.0),
      ],
    );
  }
}
