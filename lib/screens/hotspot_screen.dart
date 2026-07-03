import 'package:flutter/material.dart';
import '../core/app_colors.dart';
import '../core/app_typography.dart';
import '../core/responsive.dart';
import '../widgets/eyebrow_text.dart';
import '../widgets/row_item.dart';
import '../widgets/custom_card.dart';

class HotspotScreen extends StatelessWidget {
  const HotspotScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // HEAT array from HTML
    final List<int> heat = [
      1, 1, 2, 1, 0, 0, 1, 0,
      1, 3, 4, 2, 1, 0, 0, 0,
      0, 2, 5, 3, 1, 1, 0, 0,
      0, 1, 3, 2, 0, 2, 3, 1,
      0, 0, 1, 1, 0, 3, 5, 2,
      1, 0, 0, 0, 1, 2, 4, 2,
      0, 1, 0, 0, 0, 1, 2, 1
    ];

    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(18),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildBackButton(context),
              const EyebrowText('Predictive analytics · 30-day pattern model', color: AppColors.red),
              _buildTitle('Crime Hotspot Grid'),
              CustomCard(
                padding: const EdgeInsets.all(12),
                child: Column(
                  children: [
                    GridView.builder(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 8,
                        crossAxisSpacing: 3,
                        mainAxisSpacing: 3,
                      ),
                      itemCount: heat.length,
                      itemBuilder: (context, index) {
                        int v = heat[index];
                        Color bg = v == 0
                            ? AppColors.bg
                            : AppColors.red.withOpacity(0.12 + (v / 5) * 0.75);
                        return Container(
                          decoration: BoxDecoration(
                            color: bg,
                            borderRadius: BorderRadius.circular(4),
                            border: Border.all(
                              color: v >= 4 ? AppColors.red : AppColors.lineSoft,
                            ),
                          ),
                          child: Center(
                            child: Text(
                              v >= 4 ? v.toString() : '',
                              style: TextStyle(
                                fontFamily: AppTypography.fontMono,
                                fontSize: Responsive.fontSize(8),
                                fontWeight: FontWeight.w700,
                                color: Colors.white,
                              ),
                            ),
                          ),
                        );
                      },
                    ),
                    const SizedBox(height: 9),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          'BEAT 04 SECTOR MAP · 250m CELLS',
                          style: TextStyle(
                            fontFamily: AppTypography.fontMono,
                            fontSize: Responsive.fontSize(8.5),
                            color: AppColors.mist,
                          ),
                        ),
                        Text(
                          'RED = INCIDENT DENSITY',
                          style: TextStyle(
                            fontFamily: AppTypography.fontMono,
                            fontSize: Responsive.fontSize(8.5),
                            color: AppColors.mist,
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
                    const EyebrowText("Tonight's model output", color: AppColors.red),
                    const SizedBox(height: 7),
                    const RowItem(keyText: 'TOP RISK CELL', valueText: 'SR Nagar Jn · vehicle theft', valueColor: AppColors.redSoft),
                    const RowItem(keyText: 'PATTERN', valueText: '2W theft · 22:00–01:00 · Fri/Sat'),
                    const RowItem(keyText: 'RECOMMENDED', valueText: 'Static picket 22:30 + ANPR', valueColor: AppColors.goldSoft),
                    const RowItem(keyText: 'MO MATCH', valueText: 'Offender A pattern · 72%', valueColor: AppColors.redSoft),
                    const SizedBox(height: 10),
                    ElevatedButton(
                      onPressed: () {},
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.red,
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(vertical: 7, horizontal: 11),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(7)),
                      ),
                      child: Text(
                        'ACCEPT PATROL TASKING',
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
