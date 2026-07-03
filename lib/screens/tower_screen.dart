import 'package:flutter/material.dart';
import '../core/app_colors.dart';
import '../core/app_typography.dart';
import '../core/responsive.dart';
import '../widgets/eyebrow_text.dart';
import '../widgets/row_item.dart';
import '../widgets/custom_card.dart';

class TowerScreen extends StatelessWidget {
  const TowerScreen({super.key});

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
              const EyebrowText('Lawful interception support · SP-approval gated', color: AppColors.blue),
              _buildTitle('Mobile / Tower Search'),
              CustomCard(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const EyebrowText('New request'),
                    Padding(
                      padding: const EdgeInsets.symmetric(vertical: 9),
                      child: Row(
                        children: [
                          _buildOption('📱', 'CDR', true),
                          const SizedBox(width: 6),
                          _buildOption('📶', 'TOWER DUMP', false),
                          const SizedBox(width: 6),
                          _buildOption('📳', 'IMEI TRACE', false),
                        ],
                      ),
                    ),
                    const RowItem(keyText: 'CASE LINK (MANDATORY)', valueText: 'FIR 214/2026'),
                    const RowItem(keyText: 'LEGAL BASIS', valueText: 'BNSS §94 notice'),
                    const RowItem(keyText: 'APPROVAL CHAIN', valueText: 'SHO → ACP → SP', valueColor: AppColors.goldSoft),
                    const SizedBox(height: 11),
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton(
                        onPressed: () {},
                        style: ElevatedButton.styleFrom(
                          backgroundColor: AppColors.blue,
                          foregroundColor: const Color(0xFF06141F),
                          padding: const EdgeInsets.symmetric(vertical: 11),
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(7)),
                        ),
                        child: Text(
                          'SUBMIT FOR APPROVAL',
                          style: TextStyle(
                            fontFamily: AppTypography.fontCondensed,
                            fontWeight: FontWeight.w700,
                            fontSize: Responsive.fontSize(13.5),
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 11),
                    Text(
                      'No raw data is returned to this device. Results route to the designated analysis cell only after SP digital sign-off. All requests immutable-logged.',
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
              CustomCard(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: const [
                    EyebrowText('My requests'),
                    RowItem(keyText: 'REQ-7741 · CDR', valueText: 'APPROVED · with cell', valueColor: AppColors.green),
                    RowItem(keyText: 'REQ-7705 · TOWER DUMP', valueText: 'PENDING SP', valueColor: AppColors.goldSoft),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildOption(String icon, String label, bool selected) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 4),
        decoration: BoxDecoration(
          color: selected ? AppColors.blue.withOpacity(0.12) : AppColors.bg,
          border: Border.all(color: selected ? AppColors.blue : AppColors.line),
          borderRadius: BorderRadius.circular(8),
        ),
        child: Column(
          children: [
            Text(icon, style: TextStyle(fontSize: Responsive.fontSize(14))),
            const SizedBox(height: 2),
            Text(
              label,
              style: TextStyle(
                fontFamily: AppTypography.fontMono,
                fontSize: Responsive.fontSize(8),
                color: selected ? AppColors.blue : AppColors.mist,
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
