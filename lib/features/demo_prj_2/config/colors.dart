import 'package:flutter/material.dart';

/// Color palette for demo_prj_2
/// This file contains all the color definitions used across the demo_prj_2 feature
class AppColors {
  AppColors._(); // Private constructor to prevent instantiation

  /// Primary colors
  static const Color primary = Color(0xFF137fec); // blue [0]
  static const Color primaryDark = Color(0xFF0D5BB8);
  static const Color primaryLight = Color(0xFF4A9FFF);

  /// Background colors
  static const Color background = Color(0xFF101921); // dark background [1]
  static const Color surfaceDark = Color(0xFF1e293b); // dark blue [2]
  static const Color surface = Color(0xFF2d3748);
  static const Color surfaceLight = Color(0xFF3d4757);

  /// Status colors
  static const Color statusPending = Color(0xFFe9580a); // orange [3]
  static const Color statusSuccess = Color(0xFF04996b); // green [4]
  static const Color statusSuccessLight = Color(0xff00ea95); // green light
  static const Color statusPurple = Color(0xFFc084fc); // purple [5]
  static const Color statusError = Color(0xFFed3e5c); // red [6]
  static const Color statusInfo = Color(0xFF22d3ee); // light blue [7]

  /// Neutral colors
  static const Color white = Color(0xFFFFFFFF); // white [8]
  static const Color black = Color(0xFF000000); // black [9]
  static const Color textPrimary = Color(0xFFFFFFFF);
  static const Color textSecondary = Color(0xFFB0BAC9);
  static const Color textDisabled = Color(0xFF7C8799);
  static const Color divider = Color(0xFF3D4757);
  static const Color border = Color(0xFF3D4757);

  /// Legacy color list for backward compatibility
  static const List<Color> colorList = [
    primary, // [0]
    background, // [1]
    surfaceDark, // [2]
    statusPending, // [3]
    statusSuccess, // [4]
    statusPurple, // [5]
    statusError, // [6]
    statusInfo, // [7]
    white, // [8]
    black, // [9]
  ];

  /// Semantic colors
  static Color getStatusColor(String status) {
    switch (status.toLowerCase()) {
      case 'pending':
      case 'unpaid':
        return statusPending;
      case 'paid':
      case 'completed':
      case 'success':
        return statusSuccess;
      case 'overdue':
      case 'error':
        return statusError;
      case 'draft':
      case 'disabled':
        return textDisabled;
      case 'info':
        return statusInfo;
      default:
        return textSecondary;
    }
  }
}

/// Convenience getter for colors list (for backward compatibility)
List<Color> get colors => AppColors.colorList;

