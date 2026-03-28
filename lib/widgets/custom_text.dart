import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../constant/app_colors.dart';

enum TextVariant { display, headline, title, body, label, hint }

class CustomText extends StatelessWidget {
  final String text;
  final TextVariant variant;
  final Color? color;
  final double? fontSize;
  final FontWeight? fontWeight;
  final TextAlign? textAlign;
  final int? maxLines;
  final TextOverflow? overflow;
  final double? height;
  final double? letterSpacing;

  const CustomText(
    this.text, {
    super.key,
    this.variant = TextVariant.body,
    this.color,
    this.fontSize,
    this.fontWeight,
    this.textAlign,
    this.maxLines,
    this.overflow,
    this.height,
    this.letterSpacing,
  });

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      textAlign: textAlign,
      maxLines: maxLines,
      overflow: overflow,
      style: _style,
    );
  }

  TextStyle get _style {
    switch (variant) {
      case TextVariant.display:
        return GoogleFonts.kanit(
          color: color ?? AppColors.textPrimary,
          fontSize: fontSize ?? 28,
          fontWeight: fontWeight ?? FontWeight.bold,
          height: height,
          letterSpacing: letterSpacing,
        );
      case TextVariant.headline:
        return GoogleFonts.kanit(
          color: color ?? AppColors.textPrimary,
          fontSize: fontSize ?? 20,
          fontWeight: fontWeight ?? FontWeight.w700,
          height: height,
          letterSpacing: letterSpacing,
        );
      case TextVariant.title:
        return GoogleFonts.kanit(
          color: color ?? AppColors.textPrimary,
          fontSize: fontSize ?? 16,
          fontWeight: fontWeight ?? FontWeight.w600,
          height: height,
          letterSpacing: letterSpacing,
        );
      case TextVariant.body:
        return GoogleFonts.kanit(
          color: color ?? AppColors.textSecondary,
          fontSize: fontSize ?? 13,
          fontWeight: fontWeight ?? FontWeight.normal,
          height: height,
          letterSpacing: letterSpacing,
        );
      case TextVariant.label:
        return GoogleFonts.kanit(
          color: color ?? AppColors.textPrimary,
          fontSize: fontSize ?? 12,
          fontWeight: fontWeight ?? FontWeight.w600,
          letterSpacing: letterSpacing ?? 0.8,
          height: height,
        );
      case TextVariant.hint:
        return GoogleFonts.kanit(
          color: color ?? AppColors.textHint,
          fontSize: fontSize ?? 12,
          fontWeight: fontWeight ?? FontWeight.normal,
          height: height,
          letterSpacing: letterSpacing,
        );
    }
  }
}
