import 'package:flutter/material.dart';
import '../core/app_colors.dart';
import '../core/app_typography.dart';
import '../core/responsive.dart';
import '../widgets/eyebrow_text.dart';
import '../widgets/tag_widget.dart';
import '../widgets/custom_card.dart';

class C1930Screen extends StatelessWidget {
  const C1930Screen({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Map<String, dynamic>> items = [
      {'id': '1930-48812', 'type': 'UPI fraud', 'amt': '₹84,500', 'status': 'FREEZE INITIATED', 'color': 'gold'},
      {'id': '1930-48796', 'type': 'Investment scam', 'amt': '₹4,20,000', 'status': 'AMOUNT HELD', 'color': 'green'},
      {'id': '1930-48771', 'type': 'OTP phishing', 'amt': '₹12,000', 'status': 'BANK NOTIFIED', 'color': 'blue'},
    ];

    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(18),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildBackButton(context),
              const EyebrowText('National cyber helpline · NCRP linked', color: AppColors.cyan),
              _buildTitle('1930 Fraud Desk'),
              Row(
                children: [
                  _buildStatCard('₹5.1L', 'HELD TODAY', AppColors.green),
                  const SizedBox(width: 8),
                  _buildStatCard('41', 'COMPLAINTS', AppColors.gold),
                  const SizedBox(width: 8),
                  _buildStatCard('8 min', 'AVG FREEZE', AppColors.cyan),
                ],
              ),
              const SizedBox(height: 11),
              ...items.map((x) {
                return CustomCard(
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            '${x['type']} · ${x['amt']}',
                            style: TextStyle(
                              fontFamily: AppTypography.fontCondensed,
                              fontSize: Responsive.fontSize(13.5),
                              fontWeight: FontWeight.w700,
                              color: AppColors.white,
                            ),
                          ),
                          const SizedBox(height: 2),
                          Text(
                            '${x['id']} · golden-hour protocol',
                            style: TextStyle(
                              fontFamily: AppTypography.fontMono,
                              fontSize: Responsive.fontSize(9),
                              color: AppColors.mist,
                            ),
                          ),
                        ],
                      ),
                      _buildTag(x['status'], x['color']),
                    ],
                  ),
                );
              }).toList(),
              const SizedBox(height: 10),
              Text(
                'Auto bank-API freeze within golden hour · escalates to cyber PS if > ₹1L',
                style: TextStyle(
                  fontFamily: AppTypography.fontMono,
                  fontSize: Responsive.fontSize(9),
                  color: AppColors.mist,
                  height: 1.6,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildTag(String text, String colorName) {
    switch (colorName) {
      case 'gold':
        return TagWidget.gold(text);
      case 'green':
        return TagWidget.green(text);
      case 'blue':
        return TagWidget.blue(text);
      default:
        return TagWidget.mist(text);
    }
  }

  Widget _buildStatCard(String val, String label, Color color) {
    return Expanded(
      child: CustomCard(
        margin: EdgeInsets.zero,
        padding: const EdgeInsets.all(10),
        child: Column(
          children: [
            Text(
              val,
              style: TextStyle(
                fontFamily: AppTypography.fontCondensed,
                fontSize: Responsive.fontSize(17),
                fontWeight: FontWeight.w700,
                color: color,
              ),
            ),
            const SizedBox(height: 2),
            Text(
              label,
              style: TextStyle(
                fontFamily: AppTypography.fontMono,
                fontSize: Responsive.fontSize(7.5),
                color: AppColors.mist,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildBackButton(BuildContext context) {
    return InkWell(
      onTap: () => Navigator.pop(context),
      child: Padding(
        padding: const EdgeInsets.only(bottom: 8),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(Icons.chevron_left, color: AppColors.mist, size: 16),
            const SizedBox(width: 4),
            Text(
              'COMMAND DECK',
              style: TextStyle(
                fontFamily: AppTypography.fontMono,
                fontSize: Responsive.fontSize(11),
                color: AppColors.mist,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTitle(String title) {
    return Padding(
      padding: const EdgeInsets.only(top: 3, bottom: 12),
      child: Text(
        title,
        style: TextStyle(
          fontFamily: AppTypography.fontCondensed,
          fontSize: Responsive.fontSize(23),
          fontWeight: FontWeight.w700,
          color: AppColors.white,
          letterSpacing: 0.2,
        ),
      ),
    );
  }
}
