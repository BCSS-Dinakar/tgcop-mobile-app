import 'package:flutter/material.dart';
import '../core/app_colors.dart';
import '../core/app_typography.dart';
import '../core/responsive.dart';
import '../widgets/eyebrow_text.dart';
import '../widgets/tag_widget.dart';
import '../widgets/row_item.dart';
import '../widgets/custom_card.dart';

class OSINTScreen extends StatelessWidget {
  const OSINTScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(18),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildBackButton(context),
              const EyebrowText('Open Source Intelligence', color: AppColors.blue),
              _buildTitle('OSINT Monitor'),
              CustomCard(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    TagWidget.red('⚠ PROTEST PLANNED'),
                    const SizedBox(height: 6),
                    Text(
                      'Dharna at Indira Park',
                      style: TextStyle(
                        fontFamily: AppTypography.fontCondensed,
                        fontSize: Responsive.fontSize(15),
                        fontWeight: FontWeight.w700,
                        color: AppColors.white,
                      ),
                    ),
                    const SizedBox(height: 4),
                    const RowItem(keyText: 'SOURCE', valueText: 'X (Twitter) · 1.2k mentions'),
                    const RowItem(keyText: 'SENTIMENT', valueText: 'Hostile (AI scan)', valueColor: AppColors.redSoft),
                    const RowItem(keyText: 'DATE/TIME', valueText: 'Tomorrow 10:00 AM'),
                    const SizedBox(height: 10),
                    ElevatedButton(
                      onPressed: () {},
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.blue,
                        foregroundColor: const Color(0xFF06141F),
                        padding: const EdgeInsets.symmetric(horizontal: 11, vertical: 7),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(7)),
                      ),
                      child: Text(
                        'VIEW RAW DATA',
                        style: TextStyle(
                          fontFamily: AppTypography.fontCondensed,
                          fontWeight: FontWeight.w700,
                          fontSize: Responsive.fontSize(11.5),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              CustomCard(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    TagWidget.gold('VIRAL RUMOUR'),
                    const SizedBox(height: 6),
                    Text(
                      'Fake kidnapping video',
                      style: TextStyle(
                        fontFamily: AppTypography.fontCondensed,
                        fontSize: Responsive.fontSize(15),
                        fontWeight: FontWeight.w700,
                        color: AppColors.white,
                      ),
                    ),
                    const SizedBox(height: 4),
                    const RowItem(keyText: 'SOURCE', valueText: 'WhatsApp · forwarded ~40k times'),
                    const SizedBox(height: 8),
                    Text(
                      'TG FactCheck unit has drafted a rebuttal. Publish to official handles?',
                      style: TextStyle(
                        fontFamily: AppTypography.fontMono,
                        fontSize: Responsive.fontSize(9),
                        color: AppColors.mist,
                        height: 1.6,
                      ),
                    ),
                    const SizedBox(height: 8),
                    ElevatedButton(
                      onPressed: () {},
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.gold,
                        foregroundColor: const Color(0xFF06141F),
                        padding: const EdgeInsets.symmetric(horizontal: 11, vertical: 7),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(7)),
                      ),
                      child: Text(
                        'PUBLISH REBUTTAL',
                        style: TextStyle(
                          fontFamily: AppTypography.fontCondensed,
                          fontWeight: FontWeight.w700,
                          fontSize: Responsive.fontSize(11.5),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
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
