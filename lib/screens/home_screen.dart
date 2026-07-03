import 'package:flutter/material.dart';
import '../core/app_colors.dart';
import '../core/app_typography.dart';
import '../core/responsive.dart';
import 'cctns_screen.dart';
import 'frs_screen.dart';
import 'esakshya_screen.dart';
import 'cctv_screen.dart';
import 'tower_screen.dart';
import 'mo_screen.dart';
import 'point_screen.dart';
import 'c1930_screen.dart';
import 'traffic_screen.dart';
import 'tsafe_screen.dart';
import 'sosfeed_screen.dart';
import 'jrms/jrms_login_screen.dart';
import 'osint_screen.dart';
import 'd112_screen.dart';
import 'hotspot_screen.dart';
import 'hawkeye_screen.dart';
import 'hrms_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: _buildAppBar(),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(Responsive.width(18)),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildHeaderCard(),
            SizedBox(height: Responsive.height(14)),
            _buildReleaseAlert(),
            SizedBox(height: Responsive.height(14)),
            _buildSimulateButton(context),
            SizedBox(height: Responsive.height(14)),
            _buildEyebrow('Preventive policing modules', AppColors.gold),
            SizedBox(height: Responsive.height(9)),
            _buildGrid(),
          ],
        ),
      ),
    );
  }

  PreferredSizeWidget _buildAppBar() {
    return AppBar(
      backgroundColor: const Color(0xFF0B1626),
      elevation: 0,
      centerTitle: false,
      title: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(4),
                child: Image.asset(
                  'assets/app_logo.png',
                  height: Responsive.height(16),
                  width: Responsive.height(16),
                  fit: BoxFit.cover,
                ),
              ),
              const SizedBox(width: 8),
              RichText(
                text: TextSpan(
                  style: TextStyle(
                    fontFamily: AppTypography.fontMono,
                    fontSize: Responsive.fontSize(9.5),
                    color: AppColors.mist,
                  ),
                  children: const [
                    TextSpan(
                      text: 'TGCOP 2.0',
                      style: TextStyle(fontWeight: FontWeight.bold, color: AppColors.gold),
                    ),
                    TextSpan(text: ' · '),
                    TextSpan(
                      text: 'OFFLINE DEMO',
                      style: TextStyle(color: AppColors.cyan),
                    ),
                  ],
                ),
              ),
            ],
          ),
          Row(
            children: [
              Text(
                '21:42 · ▮▮▮ · ',
                style: TextStyle(
                  fontFamily: AppTypography.fontMono,
                  fontSize: Responsive.fontSize(9.5),
                  color: AppColors.mist,
                ),
              ),
              Icon(Icons.lock, color: AppColors.mist, size: Responsive.fontSize(9.5)),
            ],
          ),
        ],
      ),
      bottom: PreferredSize(
        preferredSize: const Size.fromHeight(1.0),
        child: Container(
          color: AppColors.lineSoft,
          height: 1.0,
        ),
      ),
    );
  }

  Widget _buildHeaderCard() {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [AppColors.panel2, AppColors.panel],
        ),
        border: Border.all(color: AppColors.line),
        borderRadius: BorderRadius.circular(14),
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildEyebrow('SI 104522 · Beat 04 · Ameerpet', AppColors.gold),
                  const SizedBox(height: 2),
                  Text(
                    'Command Deck',
                    style: TextStyle(
                      fontFamily: AppTypography.fontCondensed,
                      fontSize: Responsive.fontSize(19),
                      fontWeight: FontWeight.w700,
                      color: AppColors.white,
                    ),
                  ),
                ],
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 2.5),
                    decoration: BoxDecoration(
                      color: AppColors.green.withOpacity(0.12),
                      border: Border.all(color: AppColors.green.withOpacity(0.4)),
                      borderRadius: BorderRadius.circular(5),
                    ),
                    child: Text(
                      '● ON DUTY',
                      style: TextStyle(
                        fontFamily: AppTypography.fontMono,
                        fontSize: Responsive.fontSize(9.5),
                        fontWeight: FontWeight.w700,
                        letterSpacing: 0.6,
                        color: AppColors.green,
                      ),
                    ),
                  ),
                  const SizedBox(height: 5),
                  Text(
                    'GPS LOCKED · SYNC 21:42',
                    style: TextStyle(
                      fontFamily: AppTypography.fontMono,
                      fontSize: Responsive.fontSize(9),
                      color: AppColors.mist,
                    ),
                  ),
                ],
              ),
            ],
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              _buildStat('7', 'Tasks', AppColors.gold),
              const SizedBox(width: 8),
              _buildStat('3', 'Alerts', AppColors.red),
              const SizedBox(width: 8),
              _buildStat('12', 'Beat pts', AppColors.green),
              const SizedBox(width: 8),
              _buildStat('92%', 'Sync', AppColors.cyan),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildStat(String n, String l, Color color) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 4),
        decoration: BoxDecoration(
          color: AppColors.bg,
          border: Border.all(color: AppColors.lineSoft),
          borderRadius: BorderRadius.circular(9),
        ),
        child: Column(
          children: [
            Text(
              n,
              style: TextStyle(
                fontFamily: AppTypography.fontCondensed,
                fontSize: Responsive.fontSize(17),
                fontWeight: FontWeight.w700,
                color: color,
              ),
            ),
            Text(
              l.toUpperCase(),
              style: TextStyle(
                fontFamily: AppTypography.fontMono,
                fontSize: Responsive.fontSize(8),
                letterSpacing: 0.8,
                color: AppColors.mist,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildReleaseAlert() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 11, vertical: 8),
      decoration: BoxDecoration(
        color: AppColors.red.withOpacity(0.08),
        border: Border.all(color: AppColors.red.withOpacity(0.4)),
        borderRadius: BorderRadius.circular(9),
      ),
      child: Row(
        children: [
          Icon(Icons.warning, color: AppColors.redSoft, size: Responsive.fontSize(14)),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              'RELEASE ALERT: Burglary offender releasing 14 Jun into your beat zone',
              style: TextStyle(
                fontFamily: AppTypography.fontMono,
                fontSize: Responsive.fontSize(10),
                color: AppColors.redSoft,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSimulateButton(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: ElevatedButton.icon(
        onPressed: () {
          Navigator.push(context, MaterialPageRoute(builder: (context) => const D112Screen(hasIncident: true)));
        },
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.red,
          foregroundColor: Colors.white,
          padding: const EdgeInsets.symmetric(vertical: 11, horizontal: 15),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(7),
          ),
          elevation: 0,
        ),
        icon: Icon(Icons.sensors, size: Responsive.fontSize(16)),
        label: Text(
          'SIMULATE INCOMING 112 DISPATCH',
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

  Widget _buildGrid() {
    final mods = [
      ['Dial 112', Icons.cell_tower, 'Standby', AppColors.red],
      ['CCTNS Search', Icons.folder_copy, 'FIR · Person', AppColors.blue],
      ['FRS', Icons.face, 'Face recognition', AppColors.cyan],
      ['e-Sakshya', Icons.gavel, 'BNSS evidence', AppColors.gold],
      ['CCTV Grid', Icons.videocam, 'Nenu Saitham', AppColors.violet],
      ['Mobile/Tower', Icons.signal_cellular_alt, 'CDR · IMEI', AppColors.blue],
      ['Hotspots', Icons.map, 'Predictive grid', AppColors.red],
      ['MO Offenders', Icons.person_search, 'Modus operandi', AppColors.gold],
      ['Point Book', Icons.menu_book, 'QR check-in', AppColors.green],
      ['Cyber 1930', Icons.phone_in_talk, 'Fraud freeze', AppColors.cyan],
      ['Hawk Eye', Icons.visibility, '3 reports', AppColors.violet],
      ['Traffic', Icons.directions_car, 'e-Challan · ANPR', AppColors.gold],
      ['T-Safe', Icons.explore, '2 live journeys', AppColors.green],
      ['SOS Feed', Icons.emergency, 'Citizen + officer', AppColors.red],
      ['JRMS', Icons.door_front_door, '1 in your zone', AppColors.red],
      ['OSINT', Icons.public, 'Open-source intel', AppColors.blue],
      ['HRMS', Icons.people, 'Duty · leave', AppColors.mist],
    ];

    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 3,
        crossAxisSpacing: 9,
        mainAxisSpacing: 9,
        childAspectRatio: 0.85,
      ),
      itemCount: mods.length,
      itemBuilder: (context, index) {
        final m = mods[index];
        final title = m[0] as String;
        final icon = m[1] as IconData;
        final sub = m[2] as String;
        final color = m[3] as Color;
        
        bool isHot = title == 'JRMS'; // Emulating hot state

        return InkWell(
          onTap: () {
            Widget? screen;
            switch (title) {
              case 'Dial 112': screen = const D112Screen(hasIncident: false); break;
              case 'CCTNS Search': screen = const CCTNSScreen(); break;
              case 'FRS': screen = const FRSScreen(); break;
              case 'e-Sakshya': screen = const ESakshyaScreen(); break;
              case 'CCTV Grid': screen = const CCTVScreen(); break;
              case 'Mobile/Tower': screen = const TowerScreen(); break;
              case 'Hotspots': screen = const HotspotScreen(); break;
              case 'MO Offenders': screen = const MOScreen(); break;
              case 'Point Book': screen = const PointScreen(); break;
              case 'Cyber 1930': screen = const C1930Screen(); break;
              case 'Traffic': screen = const TrafficScreen(); break;
              case 'T-Safe': screen = const TSafeScreen(); break;
              case 'Hawk Eye': screen = const HawkEyeScreen(); break;
              case 'SOS Feed': screen = const SOSFeedScreen(); break;
              case 'JRMS': screen = const JrmsLoginScreen(); break;
              case 'OSINT': screen = const OSINTScreen(); break;
              case 'HRMS': screen = const HRMSScreen(); break;
            }
            if (screen != null) {
              Navigator.push(context, MaterialPageRoute(builder: (context) => screen!));
            }
          },
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 12),
            decoration: BoxDecoration(
              color: AppColors.panel,
              border: Border.all(color: AppColors.line),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(
                width: Responsive.width(34),
                height: Responsive.width(34),
                margin: const EdgeInsets.only(bottom: 7),
                decoration: BoxDecoration(
                  color: color.withOpacity(title == 'HRMS' ? 0.12 : 0.16),
                  borderRadius: BorderRadius.circular(9),
                ),
                child: Center(
                  child: Icon(icon, color: color, size: 20),
                ),
              ),
              Text(
                title,
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontFamily: AppTypography.fontCondensed,
                  fontSize: Responsive.fontSize(11.5),
                  fontWeight: FontWeight.w700,
                  color: AppColors.white,
                  height: 1.15,
                ),
              ),
              const SizedBox(height: 3),
              Text(
                sub.toUpperCase(),
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontFamily: AppTypography.fontMono,
                  fontSize: Responsive.fontSize(7.5),
                  letterSpacing: 0.4,
                  color: isHot ? AppColors.redSoft : AppColors.mist,
                ),
              ),
            ],
          ),
        ),
        );
      },
    );
  }

  Widget _buildEyebrow(String text, Color? color) {
    return Text(
      text.toUpperCase(),
      style: TextStyle(
        fontFamily: AppTypography.fontMono,
        fontSize: Responsive.fontSize(9.5),
        letterSpacing: 2.0,
        color: color ?? AppColors.mist,
      ),
    );
  }
}
