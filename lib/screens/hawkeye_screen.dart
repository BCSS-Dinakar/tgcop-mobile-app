import 'package:flutter/material.dart';
import '../core/app_colors.dart';
import '../core/app_typography.dart';
import '../core/responsive.dart';
import '../widgets/eyebrow_text.dart';
import '../widgets/tag_widget.dart';
import '../widgets/custom_card.dart';

class HawkEyeScreen extends StatelessWidget {
  const HawkEyeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Map<String, dynamic>> items = [
      {'id': 'HE-77104', 'type': 'Women safety', 'desc': 'Group loitering near bus stop, Ameerpet', 'time': '21:18', 'status': 'NEW', 'color': 'red', 'actions': true},
      {'id': 'HE-77092', 'type': 'Traffic violation', 'desc': 'Wrong-side driving, SR Nagar X roads (video)', 'time': '20:51', 'status': 'ASSIGNED', 'color': 'gold', 'actions': false},
      {'id': 'HE-77063', 'type': 'Suspicious activity', 'desc': 'Abandoned vehicle 3 days, Yousufguda', 'time': '19:34', 'status': 'RESOLVED', 'color': 'green', 'actions': false},
    ];

    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(18),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildBackButton(context),
              const EyebrowText('Citizen reporting app · two-way channel', color: AppColors.violet),
              _buildTitle('Hawk Eye Inbox'),
              ...items.map((h) => _buildCard(h)).toList(),
              const SizedBox(height: 10),
              Text(
                'Citizen gets live status + officer ETA · anonymous reporting supported · SLA 30 min for women-safety category',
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

  Widget _buildCard(Map<String, dynamic> h) {
    Color borderColor;
    Widget tag;
    switch (h['color']) {
      case 'red':
        borderColor = AppColors.redSoft;
        tag = TagWidget.red(h['status']);
        break;
      case 'gold':
        borderColor = AppColors.goldSoft;
        tag = TagWidget.gold(h['status']);
        break;
      case 'green':
        borderColor = AppColors.green;
        tag = TagWidget.green(h['status']);
        break;
      default:
        borderColor = AppColors.line;
        tag = TagWidget.mist(h['status']);
    }

    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      decoration: BoxDecoration(
        color: AppColors.panel,
        borderRadius: BorderRadius.circular(12),
        border: Border(
          top: const BorderSide(color: AppColors.line),
          right: const BorderSide(color: AppColors.line),
          bottom: const BorderSide(color: AppColors.line),
          left: BorderSide(color: borderColor, width: 3),
        ),
      ),
      padding: const EdgeInsets.all(14),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              tag,
              Text(
                '${h['time']} · ${h['id']}',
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
            h['type'],
            style: TextStyle(
              fontFamily: AppTypography.fontCondensed,
              fontSize: Responsive.fontSize(13.5),
              fontWeight: FontWeight.w700,
              color: AppColors.white,
            ),
          ),
          const SizedBox(height: 3),
          Text(
            h['desc'],
            style: TextStyle(
              fontSize: Responsive.fontSize(11.5),
              color: AppColors.mist,
            ),
          ),
          if (h['actions'])
            Padding(
              padding: const EdgeInsets.only(top: 10),
              child: Wrap(
                spacing: 7,
                children: [
                  ElevatedButton(
                    onPressed: () {},
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.violet,
                      foregroundColor: const Color(0xFF170C2B),
                      padding: const EdgeInsets.symmetric(horizontal: 11, vertical: 7),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(7)),
                    ),
                    child: Text(
                      'ACCEPT & RESPOND',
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
                      'REASSIGN',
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
