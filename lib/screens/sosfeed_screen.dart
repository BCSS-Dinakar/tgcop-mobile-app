import 'package:flutter/material.dart';
import '../core/app_colors.dart';
import '../core/app_typography.dart';
import '../core/responsive.dart';
import '../widgets/eyebrow_text.dart';
import '../widgets/tag_widget.dart';
import '../widgets/row_item.dart';
import '../widgets/custom_card.dart';

class SOSFeedScreen extends StatelessWidget {
  const SOSFeedScreen({super.key});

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
              const EyebrowText('Unified SOS — citizen apps + officer devices', color: AppColors.red),
              _buildTitle('SOS Feed'),
              CustomCard(
                borderColor: AppColors.red,
                backgroundColor: AppColors.red.withOpacity(0.05),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        TagWidget.red('CITIZEN SOS · LIVE'),
                        Text(
                          '21:39 · 0.9 km',
                          style: TextStyle(
                            fontFamily: AppTypography.fontMono,
                            fontSize: Responsive.fontSize(9),
                            color: AppColors.mist,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 7),
                    Text(
                      'T-Safe panic trigger — female commuter',
                      style: TextStyle(
                        fontFamily: AppTypography.fontCondensed,
                        fontSize: Responsive.fontSize(14),
                        fontWeight: FontWeight.w700,
                        color: AppColors.white,
                      ),
                    ),
                    const SizedBox(height: 7),
                    const RowItem(keyText: 'SOURCE', valueText: 'T-Safe app · journey TS-9912'),
                    const RowItem(keyText: 'LOCATION', valueText: 'Punjagutta flyover underpass', valueColor: AppColors.redSoft),
                    const RowItem(keyText: 'AUDIO', valueText: '10s ambient clip attached'),
                    const SizedBox(height: 10),
                    Wrap(
                      spacing: 7,
                      children: [
                        ElevatedButton(
                          onPressed: () {},
                          style: ElevatedButton.styleFrom(
                            backgroundColor: AppColors.red,
                            foregroundColor: Colors.white,
                            padding: const EdgeInsets.symmetric(horizontal: 11, vertical: 7),
                            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(7)),
                          ),
                          child: Text(
                            'RESPOND — 3 MIN',
                            style: TextStyle(
                              fontFamily: AppTypography.fontCondensed,
                              fontWeight: FontWeight.w700,
                              fontSize: Responsive.fontSize(11.5),
                            ),
                          ),
                        ),
                        OutlinedButton(
                          onPressed: () {},
                          style: OutlinedButton.styleFrom(
                            side: const BorderSide(color: AppColors.mist),
                            foregroundColor: AppColors.mist,
                            padding: const EdgeInsets.symmetric(horizontal: 11, vertical: 7),
                            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(7)),
                          ),
                          child: Text(
                            'PATCH TO 112',
                            style: TextStyle(
                              fontFamily: AppTypography.fontCondensed,
                              fontWeight: FontWeight.w700,
                              fontSize: Responsive.fontSize(11.5),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              CustomCard(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    TagWidget.green('RESOLVED'),
                    const SizedBox(height: 7),
                    Text(
                      'Officer SOS · HC 88231 · backup reached in 4 min · stood down 20:12',
                      style: TextStyle(
                        fontSize: Responsive.fontSize(11.5),
                        color: AppColors.mist,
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
