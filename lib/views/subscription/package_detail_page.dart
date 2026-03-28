import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:tpop_platform/constant/app_colors.dart';
import 'package:tpop_platform/views/subscription/components/package_badge.dart';
import 'package:tpop_platform/views/subscription/model/package_model.dart';
import 'package:tpop_platform/widgets/custom_back_button.dart';
import 'package:tpop_platform/widgets/custom_button.dart';
import 'package:tpop_platform/widgets/custom_text.dart';

class PackageDetailPage extends StatelessWidget {
  final PackageModel package;
  final VoidCallback onBuyPressed;
  final bool isLoading;

  const PackageDetailPage({
    super.key,
    required this.package,
    required this.onBuyPressed,
    this.isLoading = false,
  });

  Color get _accentColor {
    final hex = package.accentHex.replaceAll('#', '');
    final value = int.tryParse('FF$hex', radix: 16) ?? 0xFFFF8C87;
    return Color(value);
  }

  Gradient get _buttonGradient {
    if (package.isBestValue) return AppColors.premiumGradient;
    if (package.isPopular) return AppColors.primaryGradient;
    return LinearGradient(
      colors: [
        _accentColor,
        _accentColor.withValues(alpha: 0.75),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        leading: const CustomBackButton(),
        title: CustomText(
          package.nameKey,
          variant: TextVariant.headline,
          fontWeight: FontWeight.w700,
        ),
        centerTitle: true,
      ),
      body: Container(
        decoration: const BoxDecoration(gradient: AppColors.bgGradient),
        child: SafeArea(
          child: Column(
            children: [
              Expanded(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.fromLTRB(20.0, 8.0, 20.0, 20.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _buildHeroCard(),
                      const SizedBox(height: 20.0),
                      _buildSectionTitle('package_overview'.tr),
                      const SizedBox(height: 8.0),
                      CustomText(
                        package.descriptionKey,
                        variant: TextVariant.body,
                        color: AppColors.textSecondary,
                        fontSize: 15.0,
                      ),
                      const SizedBox(height: 20.0),
                      _buildSectionTitle('included_benefits'.tr),
                      const SizedBox(height: 12.0),
                      ...package.benefits.map(_buildBenefitTile),
                    ],
                  ),
                ),
              ),
              Container(
                padding: const EdgeInsets.fromLTRB(20.0, 12.0, 20.0, 20.0),
                decoration: BoxDecoration(
                  color: Colors.white.withValues(alpha: 0.96),
                  border: const Border(
                    top: BorderSide(color: AppColors.border),
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: AppColors.shadow.withValues(alpha: 0.08),
                      blurRadius: 18.0,
                      offset: const Offset(0.0, -4.0),
                    ),
                  ],
                ),
                child: CustomButton(
                  label: 'buy_now'.tr,
                  onPressed: isLoading ? null : onBuyPressed,
                  isLoading: isLoading,
                  gradient: _buttonGradient,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildHeroCard() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(24.0),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            _accentColor.withValues(alpha: 0.18),
            Colors.white,
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(24.0),
        border: Border.all(
          color: package.isBestValue
              ? AppColors.gold.withValues(alpha: 0.7)
              : _accentColor.withValues(alpha: 0.25),
          width: package.isBestValue ? 2 : 1,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 56.0,
                height: 56.0,
                decoration: BoxDecoration(
                  color: _accentColor.withValues(alpha: 0.12),
                  borderRadius: BorderRadius.circular(18.0),
                ),
                child: Icon(
                  Icons.workspace_premium_rounded,
                  color: _accentColor,
                  size: 30.0,
                ),
              ),
              const SizedBox(width: 16.0),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    CustomText(
                      package.nameKey,
                      variant: TextVariant.headline,
                      fontWeight: FontWeight.w800,
                    ),
                    const SizedBox(height: 6.0),
                    Row(
                      children: [
                        if (package.isBestValue)
                          PackageBadge(
                            label: 'best_value'.tr,
                            gradient: AppColors.premiumGradient,
                          )
                        else if (package.isPopular)
                          PackageBadge(
                            label: 'popular'.tr,
                            gradient: AppColors.primaryGradient,
                          ),
                        if (package.isBestValue || package.isPopular)
                          const SizedBox(width: 8.0),
                        CustomText(
                          '${package.durationMonths} ${package.durationMonths > 1 ? 'month_count_plural'.tr : 'month_count'.tr}',
                          variant: TextVariant.label,
                          color: AppColors.textSecondary,
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 24.0),
          Row(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              CustomText(
                'baht'.tr,
                color: _accentColor,
                fontSize: 20.0,
                fontWeight: FontWeight.w700,
              ),
              const SizedBox(width: 4.0),
              CustomText(
                package.price.toInt().toString(),
                variant: TextVariant.display,
                fontSize: 46.0,
                fontWeight: FontWeight.w800,
                height: 1.0,
              ),
              const SizedBox(width: 8.0),
              Padding(
                padding: const EdgeInsets.only(bottom: 6.0),
                child: CustomText(
                  'per_month'.tr,
                  variant: TextVariant.hint,
                  color: AppColors.textSecondary,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildSectionTitle(String title) {
    return CustomText(
      title,
      variant: TextVariant.title,
      fontWeight: FontWeight.w700,
    );
  }

  Widget _buildBenefitTile(PackageBenefit benefit) {
    return Container(
      margin: const EdgeInsets.only(bottom: 10.0),
      padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 14.0),
      decoration: BoxDecoration(
        color: AppColors.card,
        borderRadius: BorderRadius.circular(16.0),
        border: Border.all(color: AppColors.border),
      ),
      child: Row(
        children: [
          CustomText(benefit.iconKey, fontSize: 18.0),
          const SizedBox(width: 12.0),
          Expanded(
            child: CustomText(
              benefit.labelKey.tr,
              variant: TextVariant.body,
              fontWeight: FontWeight.w500,
            ),
          ),
          Icon(
            Icons.check_circle_rounded,
            color: _accentColor,
            size: 20.0,
          ),
        ],
      ),
    );
  }
}
