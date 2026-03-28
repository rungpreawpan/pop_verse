import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:tpop_platform/constant/app_colors.dart';
import 'package:tpop_platform/views/subscription/components/package_badge.dart';
import 'package:tpop_platform/views/subscription/model/package_model.dart';
import 'package:tpop_platform/widgets/custom_button.dart';
import 'package:tpop_platform/widgets/custom_text.dart';

class PackageCard extends StatelessWidget {
  final PackageModel package;
  final VoidCallback onBuyPressed;
  final VoidCallback onTap;
  final bool isLoading;
  final Animation<double> animation;

  const PackageCard({
    super.key,
    required this.package,
    required this.onBuyPressed,
    required this.onTap,
    required this.animation,
    this.isLoading = false,
  });

  Color get _accentColor {
    final hex = package.accentHex.replaceAll('#', '');
    final value = int.tryParse('FF$hex', radix: 16) ?? 0xFFFF8C87;
    return Color(value);
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: animation,
      builder: (context, child) => FadeTransition(
        opacity: animation,
        child: SlideTransition(
          position: Tween<Offset>(
            begin: const Offset(0, 0.15),
            end: Offset.zero,
          ).animate(
              CurvedAnimation(parent: animation, curve: Curves.easeOutCubic)),
          child: child,
        ),
      ),
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 8.0),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(20.0),
          color: AppColors.card,
          border: Border.all(
            color: package.isBestValue
                ? AppColors.gold.withValues(alpha: 0.7)
                : AppColors.border,
            width: package.isBestValue ? 2 : 1,
          ),
          boxShadow: [
            BoxShadow(
              color: package.isBestValue
                  ? AppColors.gold.withValues(alpha: 0.18)
                  : AppColors.shadow,
              blurRadius: package.isBestValue ? 24 : 16,
              offset: const Offset(0.0, 6.0),
            ),
          ],
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(20.0),
          child: Stack(
            children: [
              Positioned(
                top: -30,
                right: -30,
                child: Container(
                  width: 100.0,
                  height: 100.0,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: _accentColor.withValues(alpha: 0.06),
                  ),
                ),
              ),
              Material(
                color: Colors.transparent,
                child: Padding(
                  padding: const EdgeInsets.all(24.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      InkWell(
                        onTap: onTap,
                        borderRadius: BorderRadius.circular(16.0),
                        child: Padding(
                          padding: const EdgeInsets.all(4.0),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              _buildHeader(),
                              const SizedBox(height: 8.0),
                              CustomText(package.descriptionKey),
                              const SizedBox(height: 20.0),
                              _buildPrice(),
                              const SizedBox(height: 20.0),
                              Divider(
                                color: AppColors.border.withValues(alpha: 0.6),
                                height: 1.0,
                              ),
                              const SizedBox(height: 16.0),
                              _buildBenefits(),
                            ],
                          ),
                        ),
                      ),
                      const SizedBox(height: 24.0),
                      CustomButton(
                        label: 'buy_now'.tr,
                        onPressed: isLoading ? null : onBuyPressed,
                        isLoading: isLoading,
                        gradient: package.isBestValue
                            ? AppColors.premiumGradient
                            : package.isPopular
                                ? AppColors.primaryGradient
                                : LinearGradient(
                                    colors: [
                                      _accentColor,
                                      _accentColor.withValues(alpha: 0.75),
                                    ],
                                  ),
                      ),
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

  Widget _buildHeader() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        CustomText(
          package.nameKey,
          variant: TextVariant.headline,
        ),
        if (package.isBestValue)
          PackageBadge(
              label: 'best_value'.tr, gradient: AppColors.premiumGradient)
        else if (package.isPopular)
          PackageBadge(
              label: 'popular'.tr, gradient: AppColors.primaryGradient),
      ],
    );
  }

  Widget _buildPrice() {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        CustomText(
          'baht'.tr,
          color: _accentColor,
          fontSize: 18.0,
          fontWeight: FontWeight.w600,
        ),
        const SizedBox(width: 2.0),
        CustomText(
          package.price.toInt().toString(),
          variant: TextVariant.display,
          fontSize: 40.0,
          fontWeight: FontWeight.w800,
          height: 1.0,
        ),
        const SizedBox(width: 4.0),
        Padding(
          padding: const EdgeInsets.only(bottom: 4.0),
          child: CustomText('per_month'.tr, variant: TextVariant.hint),
        ),
      ],
    );
  }

  Widget _buildBenefits() {
    return Column(
      children: package.benefits.map((b) {
        return Padding(
          padding: const EdgeInsets.only(bottom: 10.0),
          child: Row(
            children: [
              CustomText(b.iconKey, fontSize: 16.0),
              const SizedBox(width: 10.0),
              CustomText(b.labelKey.tr),
            ],
          ),
        );
      }).toList(),
    );
  }
}
