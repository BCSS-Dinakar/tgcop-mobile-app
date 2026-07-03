import 'package:flutter/material.dart';
import '../core/app_colors.dart';
import '../core/app_typography.dart';
import '../core/responsive.dart';
import '../widgets/eyebrow_text.dart';
import '../widgets/tag_widget.dart';
import '../widgets/row_item.dart';
import '../widgets/custom_card.dart';

class HRMSScreen extends StatelessWidget {
  const HRMSScreen({super.key});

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
              const EyebrowText('Human Resources', color: AppColors.blue),
              _buildTitle('My Service'),
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    width: 60,
                    height: 70,
                    decoration: BoxDecoration(
                      color: AppColors.panel2,
                      borderRadius: BorderRadius.circular(8),
                      border: Border.all(color: AppColors.line),
                    ),
                  ),
                  const SizedBox(width: 11),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Kumar D.',
                          style: TextStyle(
                            fontFamily: AppTypography.fontCondensed,
                            fontSize: Responsive.fontSize(20),
                            fontWeight: FontWeight.w700,
                            color: AppColors.white,
                          ),
                        ),
                        Text(
                          'SI · TS-104522',
                          style: TextStyle(
                            fontFamily: AppTypography.fontMono,
                            fontSize: Responsive.fontSize(10),
                            color: AppColors.mist,
                          ),
                        ),
                        const SizedBox(height: 5),
                        TagWidget.green('ON DUTY'),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 11),
              CustomCard(
                child: Column(
                  children: const [
                    RowItem(keyText: 'CURRENT POSTING', valueText: 'PS Ameerpet'),
                    RowItem(keyText: 'LAST PROMOTION', valueText: '12 Oct 2021'),
                    RowItem(keyText: 'LEAVE BALANCE', valueText: '14 EL · 8 CL', valueColor: AppColors.green),
                  ],
                ),
              ),
              CustomCard(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const EyebrowText('Pending Requests'),
                    const SizedBox(height: 6),
                    Text(
                      'Leave application — 3 days',
                      style: TextStyle(
                        fontSize: Responsive.fontSize(13.5),
                        color: AppColors.white,
                      ),
                    ),
                    Text(
                      'Pending SHO approval',
                      style: TextStyle(
                        fontFamily: AppTypography.fontMono,
                        fontSize: Responsive.fontSize(9),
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
