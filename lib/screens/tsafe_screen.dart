import 'package:flutter/material.dart';
import '../core/app_colors.dart';
import '../core/app_typography.dart';
import '../core/responsive.dart';
import '../widgets/eyebrow_text.dart';
import '../widgets/tag_widget.dart';
import '../widgets/custom_card.dart';

class TSafeScreen extends StatelessWidget {
  const TSafeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Map<String, dynamic>> journeys = [
      {'id': 'TS-9912', 'route': 'Hitec City → Uppal', 'desc': 'Cab · TG07T8821', 'eta': '23 min', 'progress': 0.64},
      {'id': 'TS-9904', 'route': 'Secunderabad Stn → Alwal', 'desc': 'Auto · walk segment', 'eta': '11 min', 'progress': 0.81},
    ];

    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(18),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildBackButton(context),
              const EyebrowText('Citizen journey monitoring · opt-in', color: AppColors.green),
              _buildTitle('T-Safe Live Journeys'),
              ...journeys.map((j) {
                return CustomCard(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            j['route'],
                            style: TextStyle(
                              fontFamily: AppTypography.fontCondensed,
                              fontSize: Responsive.fontSize(13.5),
                              fontWeight: FontWeight.w700,
                              color: AppColors.white,
                            ),
                          ),
                          TagWidget.green('● SAFE'),
                        ],
                      ),
                      const SizedBox(height: 3),
                      Text(
                        '${j['id']} · ${j['desc']} · ETA ${j['eta']}',
                        style: TextStyle(
                          fontFamily: AppTypography.fontMono,
                          fontSize: Responsive.fontSize(9),
                          color: AppColors.mist,
                        ),
                      ),
                      Container(
                        margin: const EdgeInsets.only(top: 9, bottom: 4),
                        height: 6,
                        width: double.infinity,
                        decoration: BoxDecoration(
                          color: AppColors.bg,
                          borderRadius: BorderRadius.circular(4),
                        ),
                        child: FractionallySizedBox(
                          alignment: Alignment.centerLeft,
                          widthFactor: j['progress'],
                          child: Container(
                            decoration: BoxDecoration(
                              gradient: const LinearGradient(
                                colors: [AppColors.green, AppColors.cyan],
                              ),
                              borderRadius: BorderRadius.circular(4),
                            ),
                          ),
                        ),
                      ),
                      Text(
                        'Route deviation & stop-too-long alerts armed · auto-escalates to 112',
                        style: TextStyle(
                          fontFamily: AppTypography.fontMono,
                          fontSize: Responsive.fontSize(8),
                          color: AppColors.mist,
                        ),
                      ),
                    ],
                  ),
                );
              }).toList(),
              CustomCard(
                borderColor: AppColors.gold,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const EyebrowText('How it works', color: AppColors.gold),
                    const SizedBox(height: 6),
                    Text(
                      'Citizen shares journey via T-Safe app → live tracking with consent → deviation/SOS auto-creates a 112 incident with last known location pushed to nearest unit (you).',
                      style: TextStyle(
                        fontSize: Responsive.fontSize(11),
                        color: AppColors.mist,
                        height: 1.6,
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
