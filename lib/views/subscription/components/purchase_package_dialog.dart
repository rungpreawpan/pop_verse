import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:tpop_platform/constant/app_colors.dart';
import 'package:tpop_platform/views/subscription/model/package_model.dart';
import 'package:tpop_platform/widgets/custom_text.dart';

class PurchasePackageDialog extends StatelessWidget {
  final PackageModel package;

  const PurchasePackageDialog({super.key, required this.package});

  @override
  Widget build(BuildContext context) {
    return Dialog(
      backgroundColor: AppColors.card,
      shape:
      RoundedRectangleBorder(borderRadius: BorderRadius.circular(20.0)),
      child: Padding(
        padding: const EdgeInsets.all(28.0),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              padding: const EdgeInsets.all(16.0),
              decoration: const BoxDecoration(
                gradient: AppColors.primaryGradient,
                shape: BoxShape.circle,
              ),
              child: const Icon(Icons.shopping_bag_rounded,
                  color: Colors.white, size: 28.0),
            ),
            const SizedBox(height: 20.0),
            CustomText(
              'purchase_confirm'.tr,
              variant: TextVariant.headline,
              fontSize: 18.0,
            ),
            const SizedBox(height: 10.0),
            CustomText(
              '${'purchase_confirm_msg'.tr} ${package.nameKey}\n${'purchase_confirm_for'.tr} ฿${package.price.toInt()}/${'per_month'.tr.replaceAll('/', '')}',
              textAlign: TextAlign.center,
              height: 1.5,
            ),
            const SizedBox(height: 28.0),
            Row(
              children: [
                Expanded(
                  child: OutlinedButton(
                    onPressed: () {
                      Get.back(result: false);
                    },
                    style: OutlinedButton.styleFrom(
                      side: const BorderSide(color: AppColors.border),
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12.0)),
                      padding: const EdgeInsets.symmetric(vertical: 14.0),
                    ),
                    child: CustomText('cancel'.tr),
                  ),
                ),
                const SizedBox(width: 12.0),
                Expanded(
                  child: DecoratedBox(
                    decoration: BoxDecoration(
                      gradient: AppColors.primaryGradient,
                      borderRadius: BorderRadius.circular(12.0),
                    ),
                    child: ElevatedButton(
                      onPressed: () {
                        Get.back(result: true);
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.transparent,
                        shadowColor: Colors.transparent,
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12.0)),
                        padding: const EdgeInsets.symmetric(vertical: 14.0),
                      ),
                      child: CustomText(
                        'confirm'.tr,
                        color: Colors.white,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
