import 'package:flutter/material.dart';

import 'app_colors.dart';

/// Spacing scale (4-pt grid). Use these instead of magic numbers so rhythm
/// stays consistent across every screen.
class Insets {
  const Insets._();

  static const double xs = 4;
  static const double sm = 8;
  static const double md = 12;
  static const double lg = 16;
  static const double xl = 20;
  static const double xxl = 24;
  static const double xxxl = 32;
  static const double huge = 48;
}

/// Corner radii, from the design tokens: small 6 (tags, checkboxes), medium
/// 10 (buttons, fields, chips), large 14 (cards, sheets, dialogs).
class Radii {
  const Radii._();

  static const double sm = 6;
  static const double md = 10;
  static const double lg = 14;
  static const double xl = 14;
  static const double pill = 999;

  static const BorderRadius card = BorderRadius.all(Radius.circular(lg));
  static const BorderRadius field = BorderRadius.all(Radius.circular(md));
  static const BorderRadius tag = BorderRadius.all(Radius.circular(sm));
  static const BorderRadius sheet = BorderRadius.vertical(
    top: Radius.circular(xl),
  );
}

/// Motion tokens — calm, confident easing. Short for feedback, medium for
/// transitions. Always pair [emphasized] with these durations.
class Motion {
  const Motion._();

  static const Duration fast = Duration(milliseconds: 150);
  static const Duration normal = Duration(milliseconds: 240);
  static const Duration slow = Duration(milliseconds: 360);

  static const Curve emphasized = Curves.easeOutCubic;
  static const Curve standard = Curves.easeInOut;
}

/// Control heights, from the design tokens. Touch controls use [lg].
class Controls {
  const Controls._();

  static const double sm = 32;
  static const double md = 40;
  static const double lg = 48;
  static const double field = 56;
}

/// Elevation. The design system is flat: surfaces are separated by a border,
/// and only overlays (menus, sheets, dialogs, toasts) cast a shadow.
class Shadows {
  const Shadows._();

  /// Cards and list surfaces cast no shadow.
  static List<BoxShadow> soft(Brightness brightness) => const [];

  /// The tab bar casts no shadow; it has a top border.
  static List<BoxShadow> dock(Brightness brightness) => const [];

  /// The overlay shadow.
  static List<BoxShadow> lifted(Brightness brightness) => [
    BoxShadow(
      color: brightness == Brightness.dark
          ? const Color(0x8F000000)
          : AppColors.deepForest.withValues(alpha: 0.16),
      blurRadius: 32,
      offset: const Offset(0, 12),
    ),
  ];
}
