import 'package:flutter/material.dart';
import '../core/app_colors.dart';
import '../core/app_typography.dart';
import '../core/responsive.dart';

class TagWidget extends StatelessWidget {
  final String text;
  final Color color;
  final Color? backgroundColor;
  final Color? borderColor;
  final EdgeInsetsGeometry padding;
  final double fontSize;

  const TagWidget(
    this.text, {
    super.key,
    required this.color,
    this.backgroundColor,
    this.borderColor,
    this.padding = const EdgeInsets.symmetric(horizontal: 7, vertical: 2.5),
    this.fontSize = 9.5,
  });

  factory TagWidget.gold(String text) => TagWidget(
        text,
        color: AppColors.gold,
        backgroundColor: AppColors.gold.withOpacity(0.12),
        borderColor: AppColors.gold.withOpacity(0.35),
      );

  factory TagWidget.red(String text) => TagWidget(
        text,
        color: AppColors.redSoft,
        backgroundColor: AppColors.red.withOpacity(0.12),
        borderColor: AppColors.red.withOpacity(0.4),
      );

  factory TagWidget.green(String text) => TagWidget(
        text,
        color: AppColors.green,
        backgroundColor: AppColors.green.withOpacity(0.12),
        borderColor: AppColors.green.withOpacity(0.4),
      );

  factory TagWidget.blue(String text) => TagWidget(
        text,
        color: AppColors.blue,
        backgroundColor: AppColors.blue.withOpacity(0.12),
        borderColor: AppColors.blue.withOpacity(0.4),
      );

  factory TagWidget.cyan(String text) => TagWidget(
        text,
        color: AppColors.cyan,
        backgroundColor: AppColors.cyan.withOpacity(0.12),
        borderColor: AppColors.cyan.withOpacity(0.4),
      );

  factory TagWidget.violet(String text) => TagWidget(
        text,
        color: AppColors.violet,
        backgroundColor: AppColors.violet.withOpacity(0.12),
        borderColor: AppColors.violet.withOpacity(0.4),
      );

  factory TagWidget.mist(String text) => TagWidget(
        text,
        color: AppColors.mist,
        backgroundColor: AppColors.mist.withOpacity(0.1),
        borderColor: AppColors.mist.withOpacity(0.3),
      );

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: padding,
      decoration: BoxDecoration(
        color: backgroundColor ?? color.withOpacity(0.12),
        border: Border.all(color: borderColor ?? color.withOpacity(0.4)),
        borderRadius: BorderRadius.circular(5),
      ),
      child: Text(
        text,
        style: TextStyle(
          fontFamily: AppTypography.fontMono,
          fontSize: Responsive.fontSize(fontSize),
          fontWeight: FontWeight.w700,
          letterSpacing: 0.6,
          color: color,
        ),
      ),
    );
  }
}
