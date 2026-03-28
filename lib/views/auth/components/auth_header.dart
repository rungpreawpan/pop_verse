import 'package:flutter/material.dart';
import 'package:tpop_platform/constant/app_colors.dart';

class AuthHeader extends StatelessWidget {
  final List<Widget> children;

  const AuthHeader({super.key, required this.children});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      decoration: const BoxDecoration(
        gradient: AppColors.headerGradient,
        borderRadius: BorderRadius.only(
          bottomLeft: Radius.circular(40.0),
          bottomRight: Radius.circular(40.0),
        ),
      ),
      padding: const EdgeInsets.fromLTRB(24.0, 48.0, 24.0, 40.0),
      child: SafeArea(
        bottom: false,
        child: Column(
          children: children,
        ),
      ),
    );
  }
}