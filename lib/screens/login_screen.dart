import 'package:flutter/material.dart';
import '../core/app_colors.dart';
import '../core/app_typography.dart';
import '../core/responsive.dart';
import 'main_layout.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    Responsive.init(context);

    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: const BoxDecoration(
          gradient: RadialGradient(
            center: Alignment(0, -0.8), // Approx 50% -10%
            radius: 1.0,
            colors: [
              AppColors.panel2,
              AppColors.bg,
            ],
            stops: [0.0, 0.6],
          ),
        ),
        child: SafeArea(
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: Responsive.width(26)),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // Logo Icon
                Container(
                  width: Responsive.width(70),
                  height: Responsive.width(70),
                  margin: EdgeInsets.only(bottom: Responsive.height(12)),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(18),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.3),
                        blurRadius: 32,
                        offset: const Offset(0, 8),
                      ),
                    ],
                  ),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(18),
                    child: Image.asset(
                      'assets/app_logo.png',
                      fit: BoxFit.cover,
                    ),
                  ),
                ),

                // Title
                RichText(
                  text: TextSpan(
                    style: TextStyle(
                      fontFamily: AppTypography.fontCondensed,
                      fontSize: Responsive.fontSize(32),
                      fontWeight: FontWeight.w700,
                      color: AppColors.white,
                    ),
                    children: const [
                      TextSpan(text: 'TGCOP '),
                      TextSpan(
                        text: '2.0',
                        style: TextStyle(color: AppColors.gold),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 4),

                // Subtitle (Eyebrow style)
                Text(
                  'Telangana Police · Preventive Policing Suite'.toUpperCase(),
                  style: TextStyle(
                    fontFamily: AppTypography.fontMono,
                    fontSize: Responsive.fontSize(9.5),
                    letterSpacing: 2.0,
                    color: AppColors.mist,
                  ),
                  textAlign: TextAlign.center,
                ),

                const SizedBox(height: 8),

                // Tag
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 2.5),
                  decoration: BoxDecoration(
                    color: AppColors.cyan.withOpacity(0.12),
                    border: Border.all(
                      color: AppColors.cyan.withOpacity(0.4),
                    ),
                    borderRadius: BorderRadius.circular(5),
                  ),
                  child: Text(
                    'OFFLINE DEMO · MOCK DATA ONLY',
                    style: TextStyle(
                      fontFamily: AppTypography.fontMono,
                      fontSize: Responsive.fontSize(9.5),
                      fontWeight: FontWeight.w700,
                      letterSpacing: 0.6,
                      color: AppColors.cyan,
                    ),
                  ),
                ),

                SizedBox(height: Responsive.height(24)),

                // Card
                Container(
                  padding: const EdgeInsets.all(14),
                  decoration: BoxDecoration(
                    color: AppColors.panel,
                    border: Border.all(color: AppColors.line),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _buildEyebrow('Service ID'),
                      const SizedBox(height: 6),
                      Container(
                        width: double.infinity,
                        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                        decoration: BoxDecoration(
                          color: AppColors.bg,
                          border: Border.all(color: AppColors.line),
                          borderRadius: BorderRadius.circular(7),
                        ),
                        child: Text(
                          'TG-SI-104522',
                          style: TextStyle(
                            fontFamily: AppTypography.fontMono,
                            fontSize: Responsive.fontSize(13),
                            color: AppColors.white,
                          ),
                        ),
                      ),
                      const SizedBox(height: 10),
                      _buildEyebrow('Biometric'),
                      const SizedBox(height: 8),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                        decoration: BoxDecoration(
                          color: AppColors.bg,
                          border: Border.all(color: AppColors.line),
                          borderRadius: BorderRadius.circular(7),
                        ),
                        child: Row(
                          children: [
                            Text(
                              '👆',
                              style: TextStyle(fontSize: Responsive.fontSize(18)),
                            ),
                            const SizedBox(width: 10),
                            Expanded(
                              child: Text(
                                'FINGERPRINT VERIFIED · DEVICE BOUND',
                                style: TextStyle(
                                  fontFamily: AppTypography.fontMono,
                                  fontSize: Responsive.fontSize(11),
                                  color: AppColors.green,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),

                SizedBox(height: Responsive.height(16)),

                // Button
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: () {
                      Navigator.pushReplacement(
                        context,
                        MaterialPageRoute(builder: (context) => const MainLayout()),
                      );
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.gold,
                      foregroundColor: const Color(0xFF081120),
                      padding: const EdgeInsets.symmetric(vertical: 11, horizontal: 15),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(7),
                      ),
                      elevation: 0,
                    ),
                    child: Text(
                      'ENTER COMMAND DECK',
                      style: TextStyle(
                        fontFamily: AppTypography.fontCondensed,
                        fontWeight: FontWeight.w700,
                        fontSize: Responsive.fontSize(13.5),
                        letterSpacing: 0.8,
                      ),
                    ),
                  ),
                ),

                SizedBox(height: Responsive.height(24)),

                // Footer Note
                Text(
                  'Zero-trust · TLS 1.3 · Every action audit-logged · DPDP compliant',
                  style: TextStyle(
                    fontFamily: AppTypography.fontMono,
                    fontSize: Responsive.fontSize(9.5),
                    color: AppColors.mist,
                  ),
                  textAlign: TextAlign.center,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildEyebrow(String text) {
    return Text(
      text.toUpperCase(),
      style: TextStyle(
        fontFamily: AppTypography.fontMono,
        fontSize: Responsive.fontSize(9.5),
        letterSpacing: 2.0,
        color: AppColors.mist,
      ),
    );
  }
}
