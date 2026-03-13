import 'package:flutter/material.dart';
import '../constants/app_constants.dart';

extension ContextX on BuildContext {
  double get screenWidth  => MediaQuery.of(this).size.width;
  double get screenHeight => MediaQuery.of(this).size.height;
  bool get isMobile  => screenWidth < AppConstants.mobileBreakpoint;
  bool get isTablet  => screenWidth >= AppConstants.mobileBreakpoint && screenWidth < AppConstants.tabletBreakpoint;
  bool get isDesktop => screenWidth >= AppConstants.tabletBreakpoint;
  TextTheme  get tt => Theme.of(this).textTheme;
  ColorScheme get cs => Theme.of(this).colorScheme;
}
