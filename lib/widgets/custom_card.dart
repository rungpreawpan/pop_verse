import 'package:flutter/material.dart';
import 'package:tpop_platform/constant/app_colors.dart';

class CustomCard extends StatelessWidget {
  final EdgeInsetsGeometry? padding;
  final Color? cardColor;
  final Color? borderColor;
  final Widget child;

  const CustomCard({
    super.key,
    this.padding,
    this.cardColor,
    this.borderColor,
    required this.child,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: padding ?? const EdgeInsets.symmetric(horizontal: 16.0, vertical: 14.0),
      decoration: BoxDecoration(
        color: cardColor ?? AppColors.card,
        borderRadius: BorderRadius.circular(16.0),
        border: Border.all(color: borderColor ?? AppColors.border),
        boxShadow: const [
          BoxShadow(
            color: Color(0x08000000),
            blurRadius: 8.0,
            offset: Offset(0.0, 2.0),
          ),
        ],
      ),
      child: child,
    );
  }
}
