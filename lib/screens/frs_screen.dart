import 'package:flutter/material.dart';
import 'dart:async';
import '../core/app_colors.dart';
import '../core/app_typography.dart';
import '../core/responsive.dart';
import '../widgets/eyebrow_text.dart';
import '../widgets/tag_widget.dart';
import '../widgets/custom_card.dart';

class FRSScreen extends StatefulWidget {
  const FRSScreen({super.key});

  @override
  State<FRSScreen> createState() => _FRSScreenState();
}

class _FRSScreenState extends State<FRSScreen> with SingleTickerProviderStateMixin {
  int _phase = 0; // 0: Idle, 1: Scanning, 2: Matched
  late AnimationController _scanlineController;

  @override
  void initState() {
    super.initState();
    _scanlineController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 1),
    )..repeat(reverse: true);
  }

  @override
  void dispose() {
    _scanlineController.dispose();
    super.dispose();
  }

  void _frsScan() {
    setState(() => _phase = 1);
    Timer(const Duration(milliseconds: 2200), () {
      if (mounted) {
        setState(() => _phase = 2);
      }
    });
  }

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
              const EyebrowText('Facial Recognition System · on-device + server', color: AppColors.cyan),
              _buildTitle('FRS Live Scan'),
              
              CustomCard(
                padding: EdgeInsets.zero,
                child: Column(
                  children: [
                    _buildScanBox(),
                    Padding(
                      padding: const EdgeInsets.all(14),
                      child: _buildResultArea(),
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

  Widget _buildScanBox() {
    return Container(
      height: 220,
      decoration: const BoxDecoration(
        borderRadius: BorderRadius.only(topLeft: Radius.circular(12), topRight: Radius.circular(12)),
        gradient: RadialGradient(
          center: Alignment(0, -0.1),
          radius: 1.0,
          colors: [AppColors.panel2, AppColors.bg],
        ),
      ),
      child: Stack(
        children: [
          // Corners
          _buildCorner(top: 14, left: 14, borderTop: true, borderLeft: true),
          _buildCorner(top: 14, right: 14, borderTop: true, borderRight: true),
          _buildCorner(bottom: 14, left: 14, borderBottom: true, borderLeft: true),
          _buildCorner(bottom: 14, right: 14, borderBottom: true, borderRight: true),
          
          Center(
            child: Container(
              width: 110,
              height: 140,
              decoration: BoxDecoration(
                borderRadius: const BorderRadius.only(
                  topLeft: Radius.circular(55),
                  topRight: Radius.circular(55),
                  bottomLeft: Radius.circular(46), // Equivalent to 46% roughly
                  bottomRight: Radius.circular(46),
                ),
                border: Border.all(
                  color: _phase == 2 ? AppColors.red : AppColors.cyan,
                  width: 2,
                  style: _phase == 1 ? BorderStyle.solid : BorderStyle.none,
                ),
              ),
              child: Stack(
                alignment: Alignment.center,
                children: [
                  if (_phase != 1)
                    Container(
                      decoration: BoxDecoration(
                        borderRadius: const BorderRadius.only(
                          topLeft: Radius.circular(55),
                          topRight: Radius.circular(55),
                          bottomLeft: Radius.circular(46),
                          bottomRight: Radius.circular(46),
                        ),
                        border: Border.all(
                          color: _phase == 2 ? AppColors.red : AppColors.cyan,
                          width: 2,
                        ),
                      ),
                    ),
                  Text(
                    _phase == 2 ? '🚨' : '🧬',
                    style: const TextStyle(fontSize: 42, color: Colors.white70),
                  ),
                  if (_phase == 1)
                    AnimatedBuilder(
                      animation: _scanlineController,
                      builder: (context, child) {
                        return Positioned(
                          top: 10 + (_scanlineController.value * 120),
                          left: 0,
                          right: 0,
                          child: Container(
                            height: 2,
                            decoration: BoxDecoration(
                              color: AppColors.cyan,
                              boxShadow: [
                                BoxShadow(
                                  color: AppColors.cyan.withOpacity(0.5),
                                  blurRadius: 12,
                                  spreadRadius: 2,
                                )
                              ],
                            ),
                          ),
                        );
                      },
                    ),
                ],
              ),
            ),
          ),
          
          Align(
            alignment: Alignment.bottomCenter,
            child: Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: Text(
                _phase == 0
                    ? 'CAMERA FEED · SIMULATED'
                    : _phase == 1
                        ? 'EXTRACTING 512-D EMBEDDING…'
                        : 'MATCH RETURNED · 240ms',
                style: TextStyle(
                  fontFamily: AppTypography.fontMono,
                  fontSize: Responsive.fontSize(9),
                  color: AppColors.cyan,
                  letterSpacing: 1.5,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCorner({double? top, double? bottom, double? left, double? right, bool borderTop = false, bool borderBottom = false, bool borderLeft = false, bool borderRight = false}) {
    return Positioned(
      top: top,
      bottom: bottom,
      left: left,
      right: right,
      child: Opacity(
        opacity: 0.7,
        child: Container(
          width: 22,
          height: 22,
          decoration: BoxDecoration(
            border: Border(
              top: borderTop ? const BorderSide(color: AppColors.cyan, width: 2) : BorderSide.none,
              bottom: borderBottom ? const BorderSide(color: AppColors.cyan, width: 2) : BorderSide.none,
              left: borderLeft ? const BorderSide(color: AppColors.cyan, width: 2) : BorderSide.none,
              right: borderRight ? const BorderSide(color: AppColors.cyan, width: 2) : BorderSide.none,
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildResultArea() {
    if (_phase < 2) {
      return SizedBox(
        width: double.infinity,
        child: ElevatedButton(
          onPressed: _phase == 1 ? null : _frsScan,
          style: ElevatedButton.styleFrom(
            backgroundColor: AppColors.cyan,
            foregroundColor: const Color(0xFF06211F),
            disabledBackgroundColor: AppColors.cyan.withOpacity(0.5),
            padding: const EdgeInsets.symmetric(vertical: 11),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(7)),
          ),
          child: Text(
            _phase == 1 ? 'SCANNING…' : 'CAPTURE & MATCH',
            style: TextStyle(
              fontFamily: AppTypography.fontCondensed,
              fontWeight: FontWeight.w700,
              fontSize: Responsive.fontSize(13.5),
              letterSpacing: 0.6,
            ),
          ),
        ),
      );
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Demo Offender C',
                  style: TextStyle(
                    fontFamily: AppTypography.fontCondensed,
                    fontSize: Responsive.fontSize(16),
                    fontWeight: FontWeight.w700,
                    color: AppColors.white,
                  ),
                ),
                Text(
                  'CR-TG-0871 · gallery: 2.1M faces',
                  style: TextStyle(
                    fontFamily: AppTypography.fontMono,
                    fontSize: Responsive.fontSize(9.5),
                    color: AppColors.mist,
                  ),
                ),
              ],
            ),
            Column(
              children: [
                Text(
                  '96.4%',
                  style: TextStyle(
                    fontFamily: AppTypography.fontCondensed,
                    fontSize: Responsive.fontSize(22),
                    fontWeight: FontWeight.w700,
                    color: AppColors.red,
                  ),
                ),
                Text(
                  'CONFIDENCE',
                  style: TextStyle(
                    fontFamily: AppTypography.fontMono,
                    fontSize: Responsive.fontSize(7.5),
                    color: AppColors.mist,
                  ),
                ),
              ],
            ),
          ],
        ),
        const SizedBox(height: 8),
        TagWidget.red('⚠ WANTED · NBW PENDING'),
        const SizedBox(height: 10),
        Text(
          'Match is investigative lead only — NOT probable cause by itself. Human verification & supervisor sign-off required. Query audit-logged with officer ID + GPS.',
          style: TextStyle(
            fontFamily: AppTypography.fontMono,
            fontSize: Responsive.fontSize(9),
            color: AppColors.mist,
            height: 1.6,
          ),
        ),
        const SizedBox(height: 10),
        OutlinedButton(
          onPressed: () => setState(() => _phase = 0),
          style: OutlinedButton.styleFrom(
            side: const BorderSide(color: AppColors.cyan),
            foregroundColor: AppColors.cyan,
            padding: const EdgeInsets.symmetric(horizontal: 11, vertical: 7),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(7)),
          ),
          child: Text(
            'NEW SCAN',
            style: TextStyle(
              fontFamily: AppTypography.fontCondensed,
              fontWeight: FontWeight.w700,
              fontSize: Responsive.fontSize(11.5),
            ),
          ),
        ),
      ],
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
