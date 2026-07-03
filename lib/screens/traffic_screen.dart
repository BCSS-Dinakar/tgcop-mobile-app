import 'package:flutter/material.dart';
import '../core/app_colors.dart';
import '../core/app_typography.dart';
import '../core/responsive.dart';
import '../widgets/eyebrow_text.dart';
import '../widgets/tag_widget.dart';
import '../widgets/custom_card.dart';

class TrafficScreen extends StatefulWidget {
  const TrafficScreen({super.key});

  @override
  State<TrafficScreen> createState() => _TrafficScreenState();
}

class _TrafficScreenState extends State<TrafficScreen> {
  bool _challanIssued = false;
  String _selectedViolation = 'No helmet · ₹1,000';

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
              const EyebrowText('IeCS 2.0 · ANPR · RLVD integrated', color: AppColors.gold),
              _buildTitle('Traffic Enforcement'),
              CustomCard(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const EyebrowText('ANPR live — patrol cam'),
                    const SizedBox(height: 8),
                    Container(
                      padding: const EdgeInsets.all(10),
                      decoration: BoxDecoration(
                        color: AppColors.bg,
                        borderRadius: BorderRadius.circular(8),
                        border: Border.all(color: AppColors.red.withOpacity(0.4)),
                      ),
                      child: Row(
                        children: [
                          Container(
                            padding: const EdgeInsets.symmetric(vertical: 4, horizontal: 10),
                            decoration: BoxDecoration(
                              color: Colors.white.withOpacity(0.12),
                              borderRadius: BorderRadius.circular(5),
                              border: Border.all(color: Colors.white.withOpacity(0.25)),
                            ),
                            child: Text(
                              'TG10XY7777',
                              style: TextStyle(
                                fontFamily: AppTypography.fontMono,
                                fontSize: Responsive.fontSize(15),
                                fontWeight: FontWeight.w700,
                                color: AppColors.white,
                              ),
                            ),
                          ),
                          const SizedBox(width: 10),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                TagWidget.red('⚠ STOLEN FLAG'),
                                const SizedBox(height: 3),
                                Text(
                                  '5 pending challans · insurance expired',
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
                  ],
                ),
              ),
              _buildChallanSection(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildChallanSection() {
    if (!_challanIssued) {
      return CustomCard(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const EyebrowText('Quick e-challan'),
            const SizedBox(height: 6),
            TextField(
              controller: TextEditingController(text: 'TG09AB1234'),
              style: TextStyle(
                fontFamily: AppTypography.fontMono,
                fontSize: Responsive.fontSize(13),
                color: AppColors.white,
              ),
              decoration: InputDecoration(
                filled: true,
                fillColor: AppColors.bg,
                contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(7),
                  borderSide: const BorderSide(color: AppColors.line),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(7),
                  borderSide: const BorderSide(color: AppColors.gold, width: 2),
                ),
              ),
            ),
            const SizedBox(height: 6),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(horizontal: 12),
              decoration: BoxDecoration(
                color: AppColors.bg,
                borderRadius: BorderRadius.circular(7),
                border: Border.all(color: AppColors.line),
              ),
              child: DropdownButtonHideUnderline(
                child: DropdownButton<String>(
                  value: _selectedViolation,
                  isExpanded: true,
                  dropdownColor: AppColors.bg,
                  style: TextStyle(
                    fontFamily: AppTypography.fontMono,
                    fontSize: Responsive.fontSize(13),
                    color: AppColors.white,
                  ),
                  items: [
                    'No helmet · ₹1,000',
                    'Wrong-side · ₹1,500',
                    'Signal jump · ₹1,000',
                    'Triple riding · ₹1,200'
                  ].map((String value) {
                    return DropdownMenuItem<String>(
                      value: value,
                      child: Text(value),
                    );
                  }).toList(),
                  onChanged: (newValue) {
                    setState(() {
                      _selectedViolation = newValue!;
                    });
                  },
                ),
              ),
            ),
            const SizedBox(height: 10),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {
                  setState(() {
                    _challanIssued = true;
                  });
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.gold,
                  foregroundColor: const Color(0xFF081120),
                  padding: const EdgeInsets.symmetric(vertical: 11),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(7)),
                ),
                child: Text(
                  'GENERATE CHALLAN',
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
            '✓ CHN-TG-2026-771204 issued',
            style: TextStyle(
              fontFamily: AppTypography.fontCondensed,
              fontSize: Responsive.fontSize(15),
              fontWeight: FontWeight.w700,
              color: AppColors.green,
            ),
          ),
          const SizedBox(height: 5),
          Text(
            'SMS to owner · evidence photo hashed · synced to IeCS',
            style: TextStyle(
              fontFamily: AppTypography.fontMono,
              fontSize: Responsive.fontSize(9.5),
              color: AppColors.mist,
            ),
          ),
          const SizedBox(height: 9),
          OutlinedButton(
            onPressed: () {
              setState(() {
                _challanIssued = false;
              });
            },
            style: OutlinedButton.styleFrom(
              side: const BorderSide(color: AppColors.gold),
              foregroundColor: AppColors.gold,
              padding: const EdgeInsets.symmetric(horizontal: 11, vertical: 7),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(7)),
            ),
            child: Text(
              'ISSUE ANOTHER',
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
