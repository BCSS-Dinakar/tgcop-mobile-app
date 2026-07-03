import 'package:flutter/material.dart';
import '../core/app_colors.dart';
import '../core/app_typography.dart';
import '../core/responsive.dart';
import '../widgets/eyebrow_text.dart';
import '../widgets/tag_widget.dart';
import '../widgets/custom_card.dart';

class MOScreen extends StatelessWidget {
  const MOScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Map<String, dynamic>> persons = [
      {
        'id': 'CR-TG-2214',
        'name': 'Demo Offender A',
        'age': 34,
        'addr': 'Begumpet, HYD',
        'flags': ['HISTORY SHEETER'],
        'cases': 4,
        'mo': 'Chain snatching · two-wheeler · pillion grab',
        'seen': 'SR Nagar, 4d ago',
        'risk': 72
      },
      {
        'id': 'CR-TG-0871',
        'name': 'Demo Offender C',
        'age': 41,
        'addr': 'Warangal',
        'flags': ['WANTED · NBW'],
        'cases': 7,
        'mo': 'House break-in (day) · rear entry · gold targets',
        'seen': 'Unknown',
        'risk': 91
      },
    ];

    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(18),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildBackButton(context),
              const EyebrowText('Modus operandi bureau · pattern matching', color: AppColors.gold),
              _buildTitle('MO Offenders'),
              Wrap(
                spacing: 7,
                runSpacing: 7,
                children: [
                  TagWidget.gold('Chain snatching'),
                  TagWidget.mist('House break-in'),
                  TagWidget.mist('2W theft'),
                  TagWidget.mist('Cyber'),
                ],
              ),
              const SizedBox(height: 11),
              ...persons.map((p) => _buildOffenderCard(p)).toList(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildOffenderCard(Map<String, dynamic> p) {
    int risk = p['risk'];
    bool isHighRisk = risk > 80;
    return CustomCard(
      borderColor: isHighRisk ? AppColors.red : AppColors.line,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    p['name'],
                    style: TextStyle(
                      fontFamily: AppTypography.fontCondensed,
                      fontSize: Responsive.fontSize(15),
                      fontWeight: FontWeight.w700,
                      color: AppColors.white,
                    ),
                  ),
                  Text(
                    '${p['id']} · ${p['cases']} cases',
                    style: TextStyle(
                      fontFamily: AppTypography.fontMono,
                      fontSize: Responsive.fontSize(9),
                      color: AppColors.mist,
                    ),
                  ),
                ],
              ),
              Column(
                children: [
                  Container(
                    width: 40,
                    height: 40,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      border: Border.all(
                        color: isHighRisk ? AppColors.red : AppColors.gold,
                        width: 3,
                      ),
                    ),
                    child: Center(
                      child: Text(
                        risk.toString(),
                        style: TextStyle(
                          fontFamily: AppTypography.fontCondensed,
                          fontSize: Responsive.fontSize(13),
                          fontWeight: FontWeight.w700,
                          color: isHighRisk ? AppColors.redSoft : AppColors.goldSoft,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    'RISK',
                    style: TextStyle(
                      fontFamily: AppTypography.fontMono,
                      fontSize: Responsive.fontSize(6.5),
                      color: AppColors.mist,
                    ),
                  ),
                ],
              ),
            ],
          ),
          const SizedBox(height: 7),
          RichText(
            text: TextSpan(
              style: TextStyle(
                fontSize: Responsive.fontSize(11.5),
                color: AppColors.mist,
                height: 1.5,
              ),
              children: [
                const TextSpan(
                  text: 'MO: ',
                  style: TextStyle(color: AppColors.goldSoft, fontWeight: FontWeight.bold),
                ),
                TextSpan(text: p['mo']),
              ],
            ),
          ),
          const SizedBox(height: 4),
          Text(
            'Last sighting: ${p['seen']}',
            style: TextStyle(
              fontFamily: AppTypography.fontMono,
              fontSize: Responsive.fontSize(9),
              color: AppColors.mist,
            ),
          ),
        ],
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
