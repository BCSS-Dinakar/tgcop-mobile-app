import 'package:flutter/material.dart';

class Responsive {
  static late double screenWidth;
  static late double screenHeight;
  static late double textScaleFactor;
  static late bool isInitialized = false;

  static void init(BuildContext context) {
    screenWidth = MediaQuery.of(context).size.width;
    screenHeight = MediaQuery.of(context).size.height;
    textScaleFactor = MediaQuery.of(context).textScaleFactor;
    isInitialized = true;
  }

  // Width extension relative to a base width (e.g., 400 as per HTML's mobile view)
  static double width(double pixels) {
    if (!isInitialized) return pixels;
    return (pixels / 400.0) * screenWidth; 
  }

  // Height extension relative to a base height (e.g., 790 as per HTML's mobile view)
  static double height(double pixels) {
    if (!isInitialized) return pixels;
    return (pixels / 790.0) * screenHeight;
  }

  // Proportional font sizing
  static double fontSize(double size) {
    if (!isInitialized) return size;
    return size * textScaleFactor;
  }
}
