import 'package:flutter/material.dart';
import 'package:letshare/src/resources/app_color.dart';

enum ThemeType { light, dark, letshare }

/// Centralized theme configuration for each theme type
/// Makes it easy to add new themes and manage all colors in one place
class ThemeConfig {
  // Message bubble colors
  final Color primaryMessageColor; // Sender bubble
  final Color secondaryMessageColor; // Receiver bubble

  // Text colors
  final Color primaryTextColor; // Sender text
  final Color secondaryTextColor; // Receiver text
  final Color headerTextColor; // Header/title text
  final Color hintTextColor; // Input hint text
  final Color timeTextColor; // Message time text

  // Background colors
  final Color backgroundColor; // Main background
  final Color headerBackgroundColor; // Header background
  final Color inputBackgroundColor; // Input field background

  // Button colors
  final Color sendButtonColor; // Send button
  final Color closeButtonBackgroundColor; // Close button background
  final Color closeButtonIconColor; // Close button icon

  // Border colors
  final Color borderColor; // Divider/border

  // Other UI elements
  final Color dividerBackgroundColor; // Date divider background
  final Color dividerTextColor; // Date divider text

  const ThemeConfig({
    required this.primaryMessageColor,
    required this.secondaryMessageColor,
    required this.primaryTextColor,
    required this.secondaryTextColor,
    required this.headerTextColor,
    required this.hintTextColor,
    required this.timeTextColor,
    required this.backgroundColor,
    required this.headerBackgroundColor,
    required this.inputBackgroundColor,
    required this.sendButtonColor,
    required this.closeButtonBackgroundColor,
    required this.closeButtonIconColor,
    required this.borderColor,
    required this.dividerBackgroundColor,
    required this.dividerTextColor,
  });

  /// Light Theme Configuration
  static const ThemeConfig light = ThemeConfig(
    // Message colors
    primaryMessageColor: AppColor.hCBD5E1, // Light blue-gray for sender
    secondaryMessageColor: AppColor.hE2E8F0, // Lighter blue-gray for receiver
    // Text colors
    primaryTextColor: AppColor.primaryText, // Dark text for sender
    secondaryTextColor: AppColor.black, // Black text for receiver
    headerTextColor: AppColor.primaryText,
    hintTextColor: AppColor.coolgray40,
    timeTextColor: AppColor.coolgray40,

    // Background colors
    backgroundColor: AppColor.white,
    headerBackgroundColor: AppColor.white,
    inputBackgroundColor: AppColor.hF9F9F9,

    // Button colors
    sendButtonColor: AppColor.primary100,
    closeButtonBackgroundColor: AppColor.coolgray10,
    closeButtonIconColor: AppColor.black,

    // Border and divider
    borderColor: AppColor.coolgray10,
    dividerBackgroundColor: AppColor.coolgray10,
    dividerTextColor: AppColor.coolgray40,
  );

  /// Dark Theme Configuration
  static const ThemeConfig dark = ThemeConfig(
    // Message colors
    primaryMessageColor: AppColor.h334155, // Dark slate for sender
    secondaryMessageColor: AppColor.h64748B, // Medium slate for receiver
    // Text colors
    primaryTextColor: AppColor.white, // White text for sender
    secondaryTextColor: AppColor.white, // White text for receiver
    headerTextColor: AppColor.white,
    hintTextColor: AppColor.h64748B,
    timeTextColor: AppColor.h64748B,

    // Background colors
    backgroundColor: AppColor.h111927, // Very dark background
    headerBackgroundColor: AppColor.h111927,
    inputBackgroundColor: AppColor.h334155,

    // Button colors
    sendButtonColor: AppColor.h45B931, // Green accent
    closeButtonBackgroundColor: AppColor.h334155,
    closeButtonIconColor: AppColor.white,

    // Border and divider
    borderColor: AppColor.h334155,
    dividerBackgroundColor: AppColor.h334155,
    dividerTextColor: AppColor.h64748B,
  );

  /// Letshare Theme Configuration (Eco-friendly green theme)
  static const ThemeConfig letshare = ThemeConfig(
    // Message colors
    primaryMessageColor: AppColor.h45B931, // Vibrant green for sender
    secondaryMessageColor: AppColor.hB8F29E, // Light green for receiver
    // Text colors
    primaryTextColor: AppColor.white, // White text for sender
    secondaryTextColor: AppColor.primaryText, // Dark text for receiver
    headerTextColor: AppColor.white,
    hintTextColor: AppColor.hB8F29E,
    timeTextColor: AppColor.hB8F29E,

    // Background colors
    backgroundColor: AppColor.h084C2E, // Deep forest green
    headerBackgroundColor: AppColor.h084C2E,
    inputBackgroundColor: AppColor.h45B931, // Medium green for input
    // Button colors
    sendButtonColor: AppColor.h45B931,
    closeButtonBackgroundColor: AppColor.h45B931,
    closeButtonIconColor: AppColor.white,

    // Border and divider
    borderColor: AppColor.h45B931,
    dividerBackgroundColor: AppColor.h45B931,
    dividerTextColor: AppColor.hB8F29E,
  );

  /// Get theme config by theme type
  static ThemeConfig getConfig(ThemeType type) {
    switch (type) {
      case ThemeType.light:
        return ThemeConfig.light;
      case ThemeType.dark:
        return ThemeConfig.dark;
      case ThemeType.letshare:
        return ThemeConfig.letshare;
    }
  }

  /// Get theme name for display
  static String getThemeName(ThemeType type) {
    switch (type) {
      case ThemeType.light:
        return 'Light';
      case ThemeType.dark:
        return 'Dark';
      case ThemeType.letshare:
        return 'Letshare';
    }
  }
}
