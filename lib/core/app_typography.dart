import 'package:flutter/material.dart';
import 'app_colors.dart';

class AppTypography {
  // Base font families mapped from HTML
  // --fd: 'Arial Narrow','Roboto Condensed','Segoe UI',sans-serif;
  static const String fontCondensed = 'RobotoCondensed'; 
  
  // --fb: 'Segoe UI','Helvetica Neue',Arial,sans-serif;
  static const String fontBase = 'SegoeUI'; 
  
  // --fm: 'Consolas','Courier New',monospace;
  static const String fontMono = 'Consolas'; 

  // Example base text styles you can use throughout the app
  static const TextStyle titleStyle = TextStyle(
    fontFamily: fontCondensed,
    color: AppColors.white,
    fontSize: 20,
    fontWeight: FontWeight.bold,
  );

  static const TextStyle bodyStyle = TextStyle(
    fontFamily: fontBase,
    color: AppColors.mist,
    fontSize: 14,
  );

  static const TextStyle monoStyle = TextStyle(
    fontFamily: fontMono,
    color: AppColors.cyan,
    fontSize: 12,
  );
}
