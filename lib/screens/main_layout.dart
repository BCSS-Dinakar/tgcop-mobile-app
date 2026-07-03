import 'package:flutter/material.dart';
import '../core/app_colors.dart';
import '../core/app_typography.dart';
import '../core/responsive.dart';
import 'home_screen.dart';
import 'd112_screen.dart';
import 'hotspot_screen.dart';
import 'hawkeye_screen.dart';
import 'hrms_screen.dart';

class MainLayout extends StatefulWidget {
  const MainLayout({super.key});

  @override
  State<MainLayout> createState() => MainLayoutState();
}

class MainLayoutState extends State<MainLayout> {
  int _currentIndex = 0;
  
  // This could be updated to hold actual widgets once they are created.
  // We can use a key or a method to change the active screen.
  final List<Widget> _pages = [
    const HomeScreen(),
    const D112Screen(hasIncident: false),
    const HotspotScreen(),
    const HawkEyeScreen(),
    const HRMSScreen(),
  ];

  void navigateToTab(int index) {
    setState(() {
      _currentIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _pages[_currentIndex],
      floatingActionButton: _buildSosFab(),
      floatingActionButtonLocation: FloatingActionButtonLocation.endFloat,
      bottomNavigationBar: _buildNavBar(),
    );
  }

  Widget _buildSosFab() {
    return Container(
      margin: EdgeInsets.only(bottom: Responsive.height(20)),
      width: Responsive.width(52),
      height: Responsive.width(52),
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        gradient: const RadialGradient(
          center: Alignment(-0.3, -0.4),
          colors: [AppColors.red, Color(0xFF9C181C)],
        ),
        boxShadow: [
          BoxShadow(
            color: AppColors.red.withOpacity(0.55),
            blurRadius: 13,
            spreadRadius: 0,
          ),
        ],
      ),
      child: ElevatedButton(
        onPressed: () {
          // Show SOS overlay
        },
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.transparent,
          shadowColor: Colors.transparent,
          padding: EdgeInsets.zero,
          shape: const CircleBorder(),
        ),
        child: Text(
          'SOS',
          style: TextStyle(
            fontFamily: AppTypography.fontCondensed,
            fontWeight: FontWeight.w700,
            fontSize: Responsive.fontSize(12),
            color: Colors.white,
          ),
        ),
      ),
    );
  }

  Widget _buildNavBar() {
    return Container(
      decoration: const BoxDecoration(
        color: Color(0xFF0B1626),
        border: Border(top: BorderSide(color: AppColors.lineSoft)),
      ),
      child: SafeArea(
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            _buildNavItem(0, Icons.shield, 'Deck'),
            _buildNavItem(1, Icons.cell_tower, '112'),
            _buildNavItem(2, Icons.map, 'Hotspots'),
            _buildNavItem(3, Icons.visibility, 'Hawk Eye'),
            _buildNavItem(4, Icons.people, 'HRMS'),
          ],
        ),
      ),
    );
  }

  Widget _buildNavItem(int index, IconData icon, String label) {
    bool isOn = _currentIndex == index;
    return Expanded(
      child: InkWell(
        onTap: () => navigateToTab(index),
        child: Padding(
          padding: EdgeInsets.only(top: Responsive.height(9), bottom: Responsive.height(10)),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                icon,
                size: Responsive.fontSize(22),
                color: isOn ? AppColors.gold : AppColors.mist,
              ),
              SizedBox(height: Responsive.height(3)),
              Text(
                label.toUpperCase(),
                style: TextStyle(
                  fontFamily: AppTypography.fontMono,
                  fontSize: Responsive.fontSize(7.8),
                  letterSpacing: 0.8,
                  color: isOn ? AppColors.gold : AppColors.mist,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
