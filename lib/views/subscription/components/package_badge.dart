import 'package:flutter/material.dart';
import 'package:tpop_platform/widgets/custom_text.dart';

class PackageBadge extends StatelessWidget {
  final String label;
  final Gradient gradient;

  const PackageBadge({super.key, required this.label, required this.gradient});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12.0, vertical: 5.0),
      decoration: BoxDecoration(
        gradient: gradient,
        borderRadius: BorderRadius.circular(20.0),
      ),
      child: CustomText(
        label,
        color: Colors.white,
        fontSize: 11.0,
        fontWeight: FontWeight.w800,
        letterSpacing: 0.5,
      ),
    );
  }
}