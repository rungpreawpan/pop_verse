import 'package:flutter/material.dart';
import 'package:tpop_platform/constant/app_colors.dart';
import 'package:tpop_platform/widgets/custom_card.dart';
import 'package:tpop_platform/widgets/custom_text.dart';

class MenuButton extends StatelessWidget {
  final Function() onTap;
  final String header;
  final IconData icon;
  final String title;

  const MenuButton({
    super.key,
    required this.onTap,
    required this.header,
    required this.icon,
    required this.title,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        CustomText(
          header,
          variant: TextVariant.label,
          color: AppColors.textSecondary,
          fontWeight: FontWeight.w600,
          letterSpacing: 0.5,
        ),
        const SizedBox(height: 10.0),
        _card(),
      ],
    );
  }

  _card() {
    return InkWell(
      onTap: onTap,
      child: CustomCard(
        child: Row(
          children: [
            Container(
              width: 40.0,
              height: 40.0,
              decoration: BoxDecoration(
                color: AppColors.surfaceVariant,
                borderRadius: BorderRadius.circular(12.0),
              ),
              child: Icon(icon, color: AppColors.primary, size: 20.0),
            ),
            const SizedBox(width: 14.0),
            Expanded(
              child: CustomText(
                title,
                variant: TextVariant.body,
                fontWeight: FontWeight.w600,
                // color: titleColor,
              ),
            ),
            Icon(Icons.chevron_right_rounded,
                size: 20.0, color: AppColors.textHint),
          ],
        ),
      ),
    );
  }
}
