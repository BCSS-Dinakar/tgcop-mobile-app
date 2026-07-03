import 'package:flutter/material.dart';
import '../core/app_colors.dart';
import '../core/app_typography.dart';
import '../core/responsive.dart';
import '../widgets/eyebrow_text.dart';
import '../widgets/row_item.dart';
import '../widgets/custom_card.dart';

class ESakshyaScreen extends StatefulWidget {
  const ESakshyaScreen({super.key});

  @override
  State<ESakshyaScreen> createState() => _ESakshyaScreenState();
}

class _ESakshyaScreenState extends State<ESakshyaScreen> {
  int _step = 0;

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
              const EyebrowText('e-Sakshya · BNSS §105/§173 evidence capture', color: AppColors.gold),
              _buildTitle('e-Sakshya Recorder'),
              _buildBody(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildBody() {
    if (_step == 0) {
      return CustomCard(
        child: Column(
          children: [
            const RowItem(keyText: 'CASE REF', valueText: 'FIR 214/2026 · PS Ameerpet'),
            const RowItem(keyText: 'EVIDENCE TYPE', valueText: 'Scene videography · 4K'),
            const RowItem(keyText: 'OFFICER', valueText: 'SI 104522 · GPS LOCKED'),
            Container(
              margin: const EdgeInsets.symmetric(vertical: 12),
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                border: Border.all(color: AppColors.line, width: 1, style: BorderStyle.none),
                // Emulating dashed border with a simple solid one for now
                borderRadius: BorderRadius.circular(9),
                color: Colors.transparent,
              ),
              child: Column(
                children: [
                  const Text('📷', style: TextStyle(fontSize: 24)),
                  const SizedBox(height: 6),
                  Text(
                    'Max 4 min clip · auto geotag + timestamp watermark',
                    style: TextStyle(
                      fontFamily: AppTypography.fontMono,
                      fontSize: Responsive.fontSize(10),
                      color: AppColors.mist,
                    ),
                    textAlign: TextAlign.center,
                  ),
                ],
              ),
            ),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () => setState(() => _step = 1),
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.gold,
                  foregroundColor: const Color(0xFF081120),
                  padding: const EdgeInsets.symmetric(vertical: 11),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(7)),
                ),
                child: Text(
                  '● RECORD EVIDENCE (SIMULATED)',
                  style: TextStyle(
                    fontFamily: AppTypography.fontCondensed,
                    fontWeight: FontWeight.w700,
                    fontSize: Responsive.fontSize(13.5),
                  ),
                ),
              ),
            ),
          ],
        ),
      );
    }

    return CustomCard(
      borderColor: AppColors.green,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            '✓ Evidence sealed',
            style: TextStyle(
              fontFamily: AppTypography.fontCondensed,
              fontSize: Responsive.fontSize(16),
              color: AppColors.green,
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 9),
          const RowItem(keyText: 'FILE', valueText: 'ES-2026-0612-0041.mp4 · 212 MB'),
          const RowItem(keyText: 'SHA-256 HASH', valueText: '9f2a…c41b', valueColor: AppColors.goldSoft),
          const RowItem(keyText: 'GEOTAG', valueText: '17.4375°N 78.4483°E ±3m'),
          const RowItem(keyText: 'CHAIN OF CUSTODY', valueText: 'Block #1 created', valueColor: AppColors.green),
          const RowItem(keyText: 'UPLOAD', valueText: 'NIC cloud · encrypted', valueColor: AppColors.green),
          const SizedBox(height: 10),
          Text(
            'Hash registered before upload — any alteration breaks chain. Certificate auto-generated for court submission under BSA §63.',
            style: TextStyle(
              fontFamily: AppTypography.fontMono,
              fontSize: Responsive.fontSize(9),
              color: AppColors.mist,
              height: 1.6,
            ),
          ),
          const SizedBox(height: 10),
          OutlinedButton(
            onPressed: () => setState(() => _step = 0),
            style: OutlinedButton.styleFrom(
              side: const BorderSide(color: AppColors.gold),
              foregroundColor: AppColors.gold,
              padding: const EdgeInsets.symmetric(horizontal: 11, vertical: 7),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(7)),
            ),
            child: Text(
              'CAPTURE NEXT ITEM',
              style: TextStyle(
                fontFamily: AppTypography.fontCondensed,
                fontWeight: FontWeight.w700,
                fontSize: Responsive.fontSize(11.5),
              ),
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
