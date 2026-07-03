import 'package:flutter/material.dart';
import '../core/app_colors.dart';
import '../core/app_typography.dart';
import '../core/responsive.dart';

class EyebrowText extends StatelessWidget {
  final String text;
  final Color? color;

  const EyebrowText(this.text, {super.key, this.color});

  @override
  Widget build(BuildContext context) {
    return Text(
      text.toUpperCase(),
      style: TextStyle(
        fontFamily: AppTypography.fontMono,
        fontSize: Responsive.fontSize(9.5),
        letterSpacing: 2.0,
        color: color ?? AppColors.mist,
      ),
    );
  }
}
