import 'package:flutter/material.dart';
import '../core/app_colors.dart';
import '../core/app_typography.dart';
import '../core/responsive.dart';
import '../widgets/eyebrow_text.dart';
import '../widgets/tag_widget.dart';
import '../widgets/row_item.dart';
import '../widgets/custom_card.dart';

class CCTVScreen extends StatelessWidget {
  const CCTVScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Map<String, dynamic>> cams = [
      {'n': 'AMR-MTR-02', 'l': 'Metro Gate 2', 'online': true},
      {'n': 'SRN-JNC-11', 'l': 'SR Nagar X', 'online': true},
      {'n': 'YSF-MKT-07', 'l': 'Yousufguda Mkt', 'online': true},
      {'n': 'AMR-BUS-04', 'l': 'Bus stop east', 'online': false},
    ];

    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(18),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildBackButton(context),
              const EyebrowText('Nenu Saitham · Safe City · TGICCC feed', color: AppColors.violet),
              _buildTitle('CCTV Grid — Beat 04'),
              GridView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  crossAxisSpacing: 9,
                  mainAxisSpacing: 9,
                  childAspectRatio: 1.2,
                ),
                itemCount: cams.length,
                itemBuilder: (context, index) {
                  var c = cams[index];
                  bool online = c['online'];
                  return Container(
                    decoration: BoxDecoration(
                      border: Border.all(color: online ? AppColors.line : AppColors.red),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(9),
                      child: Column(
                        children: [
                          Expanded(
                            child: Container(
                              decoration: BoxDecoration(
                                color: online ? null : const Color(0xFF1A0F12),
                                gradient: online
                                    ? const LinearGradient(
                                        begin: Alignment.topLeft,
                                        end: Alignment.bottomRight,
                                        colors: [Color(0xFF1B3050), Color(0xFF0C1828)],
                                      )
                                    : null,
                              ),
                              child: Stack(
                                children: [
                                  Center(
                                    child: Text(
                                      online ? '🎥' : '⚠',
                                      style: TextStyle(fontSize: Responsive.fontSize(18)),
                                    ),
                                  ),
                                  Positioned(
                                    top: 6,
                                    left: 7,
                                    child: TagWidget.red(online ? '● REC' : 'OFFLINE'),
                                  ),
                                ],
                              ),
                            ),
                          ),
                          Container(
                            width: double.infinity,
                            padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 7),
                            color: AppColors.panel,
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  c['n'],
                                  style: TextStyle(
                                    fontFamily: AppTypography.fontMono,
                                    fontSize: Responsive.fontSize(9.5),
                                    fontWeight: FontWeight.w700,
                                    color: AppColors.white,
                                  ),
                                ),
                                Text(
                                  c['l'],
                                  style: TextStyle(
                                    fontFamily: AppTypography.fontMono,
                                    fontSize: Responsive.fontSize(8.5),
                                    color: AppColors.mist,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
              const SizedBox(height: 11),
              CustomCard(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const EyebrowText('AI video analytics — tonight', color: AppColors.violet),
                    const SizedBox(height: 7),
                    const RowItem(keyText: 'ANPR HITS (BOLO)', valueText: '2 — flagged to patrol', valueColor: AppColors.redSoft),
                    const RowItem(keyText: 'LOITERING ALERT', valueText: '1 · bus stop east 21:14', valueColor: AppColors.goldSoft),
                    const RowItem(keyText: 'CAM UPTIME (BEAT)', valueText: '94.6%', valueColor: AppColors.green),
                    const SizedBox(height: 10),
                    OutlinedButton(
                      onPressed: () {},
                      style: OutlinedButton.styleFrom(
                        side: const BorderSide(color: AppColors.violet),
                        foregroundColor: AppColors.violet,
                        padding: const EdgeInsets.symmetric(horizontal: 11, vertical: 7),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(7)),
                      ),
                      child: Text(
                        'REQUEST FOOTAGE PULL (LOGGED)',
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
