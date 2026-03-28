import 'package:flutter/material.dart';
import 'package:tpop_platform/constant/app_colors.dart';

class RefreshButton extends StatelessWidget {
  final Function() onRefresh;

  const RefreshButton({super.key, required this.onRefresh});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onRefresh,
      child: Container(
        width: 36.0,
        height: 36.0,
        margin: const EdgeInsets.all(10.0),
        decoration: BoxDecoration(
          color: AppColors.surfaceVariant,
          borderRadius: BorderRadius.circular(12.0),
          border: Border.all(color: AppColors.border),
        ),
        child: Center(
          child: const Icon(
            Icons.refresh_rounded,
            size: 18.0,
            color: AppColors.textSecondary,
          ),
        ),
      ),
    );
  }
}