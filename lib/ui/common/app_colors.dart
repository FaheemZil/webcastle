import 'package:flutter/material.dart';

const Color primaryPink = Color(0xFFFF6B9D);
const Color primaryPinkLight = Color(0xFFFF8E9B);
const Color primaryPinkDark = Color(0xFFE5537A);

// Secondary Colors
const Color gold = Color(0xFFFFD700);
const Color goldLight = Color(0xFFFFA500);
const Color brown = Color(0xFF8B4513);
const Color brownLight = Color(0xFFA0522D);

// Neutral Colors
const Color black = Color(0xFF000000);
const Color white = Color(0xFFFFFFFF);
const Color darkGrey = Color(0xFF2D2D2D);
const Color darkGreyLight = Color(0xFF1A1A1A);
const Color mediumGrey = Color(0xFF9E9E9E);
const Color lightGrey = Color(0xFFE0E0E0);
const Color backgroundGrey = Color(0xFFF8F8F8);

// Category Background Colors
const Color categoryPink = Color(0xFFFFE4E6);
const Color categoryGreen = Color(0xFFE8F5E8);
const Color categoryOrange = Color(0xFFFFF4E6);
const Color categoryBlue = Color(0xFFE6F3FF);

// Status Colors
const Color success = Color(0xFF4CAF50);
const Color error = Color(0xFFFF5252);
const Color warning = Color(0xFFFF9800);
const Color info = Color(0xFF2196F3);

// Transparent Colors
const Color shadowPink = Color(0x4DFF6B9D); // 30% opacity
const Color shadowGrey = Color(0x1A9E9E9E); // 10% opacity

// Social Media Colors
const Color google = Color(0xFF4285F4);
const Color apple = Color(0xFF000000);

// Gradient Definitions
const LinearGradient primaryGradient = LinearGradient(
  colors: [primaryPink, primaryPinkLight],
  begin: Alignment.topLeft,
  end: Alignment.bottomRight,
);

const LinearGradient darkGradient = LinearGradient(
  colors: [darkGrey, darkGreyLight],
  begin: Alignment.centerLeft,
  end: Alignment.centerRight,
);

const LinearGradient goldGradient = LinearGradient(
  colors: [gold, goldLight],
  begin: Alignment.topLeft,
  end: Alignment.bottomRight,
);

const LinearGradient brownGradient = LinearGradient(
  colors: [brown, brownLight],
  begin: Alignment.topLeft,
  end: Alignment.bottomRight,
);

// Text Colors
const Color textPrimary = darkGrey;
const Color textSecondary = mediumGrey;
const Color textOnPrimary = white;
const Color textOnDark = white;

// Background Colors
const Color scaffoldBackground = white;
const Color cardBackground = white;
const Color inputBackground = backgroundGrey;

// Border Colors
const Color borderLight = lightGrey;
const Color borderMedium = mediumGrey;

// Icon Colors
const Color iconPrimary = mediumGrey;
const Color iconSecondary = lightGrey;
const Color iconOnPrimary = white;

/// Helper method to get color with custom opacity
Color withCustomOpacity(Color color, double opacity) {
  return color.withValues(alpha: opacity);
}

/// Color scheme for Material Theme
const ColorScheme lightColorScheme = ColorScheme.light(
  primary: primaryPink,
  secondary: primaryPinkLight,
  surface: white,
  error: error,
  onPrimary: white,
  onSecondary: white,
  onSurface: darkGrey,
  onError: white,
);
