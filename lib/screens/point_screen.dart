import 'package:flutter/material.dart';
import '../core/app_colors.dart';
import '../core/app_typography.dart';
import '../core/responsive.dart';
import '../widgets/eyebrow_text.dart';
import '../widgets/custom_card.dart';

class PointScreen extends StatefulWidget {
  const PointScreen({super.key});

  @override
  State<PointScreen> createState() => _PointScreenState();
}

class _PointScreenState extends State<PointScreen> {
  final List<String> _pts = ['Metro Gate 2', 'SR Nagar Jn', 'Bank row', 'Jewellery lane', 'Bus stand', 'Park gate'];
  final List<bool> _points = [true, true, true, false, false, false]; // S.points simulation

  @override
  Widget build(BuildContext context) {
    int done = _points.where((p) => p).length;

    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(18),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildBackButton(context),
              const EyebrowText('Digital point book · geofenced QR + NFC', color: AppColors.green),
              _buildTitle('Beat Points — Night'),
              CustomCard(
                child: Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const EyebrowText('Progress'),
                        Text(
                          '$done/6 VISITED',
                          style: TextStyle(
                            fontFamily: AppTypography.fontMono,
                            fontSize: Responsive.fontSize(10),
                            color: AppColors.green,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 9),
                    Container(
                      height: 7,
                      width: double.infinity,
                      decoration: BoxDecoration(
                        color: AppColors.bg,
                        borderRadius: BorderRadius.circular(4),
                      ),
                      child: FractionallySizedBox(
                        alignment: Alignment.centerLeft,
                        widthFactor: done / 6,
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
                    const SizedBox(height: 12),
                    ...List.generate(_pts.length, (index) {
                      bool isDone = _points[index];
                      return Container(
                        padding: const EdgeInsets.symmetric(vertical: 8),
                        decoration: BoxDecoration(
                          border: index < _pts.length - 1
                              ? const Border(bottom: BorderSide(color: AppColors.lineSoft))
                              : null,
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Row(
                              children: [
                                Container(
                                  width: 24,
                                  height: 24,
                                  decoration: BoxDecoration(
                                    color: isDone ? AppColors.green.withOpacity(0.15) : AppColors.bg,
                                    border: Border.all(color: isDone ? AppColors.green : AppColors.line),
                                    borderRadius: BorderRadius.circular(6),
                                  ),
                                  child: Center(
                                    child: Text(
                                      isDone ? '✓' : '📍',
                                      style: const TextStyle(fontSize: 11),
                                    ),
                                  ),
                                ),
                                const SizedBox(width: 9),
                                Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      _pts[index],
                                      style: TextStyle(
                                        fontSize: Responsive.fontSize(12),
                                        color: AppColors.white,
                                      ),
                                    ),
                                    if (isDone)
                                      Text(
                                        'QR scanned · GPS verified',
                                        style: TextStyle(
                                          fontFamily: AppTypography.fontMono,
                                          fontSize: Responsive.fontSize(8),
                                          color: AppColors.mist,
                                        ),
                                      ),
                                  ],
                                ),
                              ],
                            ),
                            if (!isDone)
                              OutlinedButton(
                                onPressed: () {
                                  setState(() {
                                    _points[index] = true;
                                  });
                                },
                                style: OutlinedButton.styleFrom(
                                  side: const BorderSide(color: AppColors.green),
                                  foregroundColor: AppColors.green,
                                  padding: const EdgeInsets.symmetric(horizontal: 11, vertical: 7),
                                  minimumSize: Size.zero,
                                  tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                                ),
                                child: Text(
                                  'SCAN QR',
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
                    }),
                  ],
                ),
              ),
              const SizedBox(height: 10),
              Text(
                'Spoof-proof: scan valid only inside 30m geofence · supervisor sees live',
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
