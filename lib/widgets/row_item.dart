import 'package:flutter/material.dart';
import '../core/app_colors.dart';
import '../core/app_typography.dart';
import '../core/responsive.dart';

class RowItem extends StatelessWidget {
  final String keyText;
  final String valueText;
  final Color? valueColor;

  const RowItem({
    super.key,
    required this.keyText,
    required this.valueText,
    this.valueColor,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 4.5),
      decoration: const BoxDecoration(
        border: Border(bottom: BorderSide(color: AppColors.lineSoft)),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            keyText,
            style: TextStyle(
              fontFamily: AppTypography.fontMono,
              fontSize: Responsive.fontSize(10.5),
              color: AppColors.mist,
            ),
          ),
          Text(
            valueText,
            style: TextStyle(
              fontFamily: AppTypography.fontMono,
              fontSize: Responsive.fontSize(10.5),
              color: valueColor ?? AppColors.white,
              fontWeight: FontWeight.w700,
            ),
            textAlign: TextAlign.right,
          ),
        ],
      ),
    );
  }
}
