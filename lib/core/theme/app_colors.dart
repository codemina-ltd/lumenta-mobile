import 'package:flutter/material.dart';

/// Fixed palette values, taken from the Lumenta design tokens.
///
/// These constants do not change with the theme. New UI should read the
/// theme-aware tokens through `context.lm` (see [LmColors]) and only fall
/// back to these for a colour that is the same in light and dark.
class AppColors {
  const AppColors._();

  // Chrome / dark surfaces
  static const deepForest = Color(0xFF0A1F1C); // text, nav, inverse
  static const forest2 = Color(0xFF121E1B); // surface (dark)

  // Accents
  static const signal = Color(0xFF00C896); // brand
  static const signalDeep = Color(0xFF008F6B); // brand, readable on both themes
  static const ember = Color(0xFFD5492B); // danger, readable on both themes

  // Light surfaces
  static const paper = Color(0xFFF2F5F1); // canvas
  static const paperWarm = Color(0xFFE6ECE7); // neutral surface

  // Text / lines
  static const slate = Color(0xFF40504A); // secondary text
  static const mist = Color(0xFFD8E0DA); // border

  // Data / status
  static const lilac = Color(0xFF8A5BD6); // Lume, readable on both themes
  static const amber = Color(0xFFC77A00); // warning, readable on both themes

  // Text on dark chrome
  static const onDarkHigh = Color(0xFFEAF2EE);
  static const onDarkMed = Color(0xFFB6C5BE);
  static const onDarkLow = Color(0xFF96A79F);

  /// Surface of cards on the light canvas.
  static const paperRaised = Color(0xFFFFFFFF);

  /// Border on light surfaces.
  static const hairline = Color(0xFFD8E0DA);

  /// Dark-theme surface steps.
  static const forest3 = Color(0xFF24352F);
  static const forestLine = Color(0xFF273833);

  /// Text hierarchy on light surfaces.
  static const inkHigh = deepForest;
  static const inkMed = Color(0xFF40504A);
  static const inkLow = Color(0xFF586760);

  /// Status surfaces on the light theme.
  static const signalTint = Color(0xFFD9F4E9);
  static const emberTint = Color(0xFFFCE5DF);
  static const amberTint = Color(0xFFFDEFCF);
  static const lilacTint = Color(0xFFECE6FA);

  /// Lume (AI agent) accent.
  static const lume = Color(0xFF8A5BD6);
  static const lumeOnDark = Color(0xFFC9B8FF);
}

/// The Lumenta design tokens, one set per theme. Read with `context.lm`.
@immutable
class LmColors extends ThemeExtension<LmColors> {
  const LmColors({
    required this.canvas,
    required this.surface,
    required this.surfaceSunken,
    required this.neutralSurface,
    required this.surfaceRaised,
    required this.surfaceHover,
    required this.surfaceSelected,
    required this.control,
    required this.controlHover,
    required this.border,
    required this.borderStrong,
    required this.text,
    required this.textSecondary,
    required this.textMuted,
    required this.textDisabled,
    required this.brand,
    required this.brandHover,
    required this.onBrand,
    required this.brandText,
    required this.focus,
    required this.inverse,
    required this.onInverse,
    required this.onInverseMuted,
    required this.successText,
    required this.successSurface,
    required this.warningText,
    required this.warningSurface,
    required this.dangerText,
    required this.dangerSurface,
    required this.danger,
    required this.onDanger,
    required this.infoText,
    required this.infoSurface,
    required this.lumeText,
    required this.lumeSurface,
    required this.scrim,
    required this.chart1,
    required this.shadow,
  });

  final Color canvas;
  final Color surface;
  final Color surfaceSunken;
  final Color neutralSurface;
  final Color surfaceRaised;
  final Color surfaceHover;
  final Color surfaceSelected;
  final Color control;
  final Color controlHover;
  final Color border;
  final Color borderStrong;
  final Color text;
  final Color textSecondary;
  final Color textMuted;
  final Color textDisabled;
  final Color brand;
  final Color brandHover;
  final Color onBrand;
  final Color brandText;
  final Color focus;
  final Color inverse;
  final Color onInverse;
  final Color onInverseMuted;
  final Color successText;
  final Color successSurface;
  final Color warningText;
  final Color warningSurface;
  final Color dangerText;
  final Color dangerSurface;
  final Color danger;
  final Color onDanger;
  final Color infoText;
  final Color infoSurface;
  final Color lumeText;
  final Color lumeSurface;
  final Color scrim;
  final Color chart1;

  /// Colour of the one shadow the system has, under overlays.
  final Color shadow;

  static const light = LmColors(
    canvas: Color(0xFFF2F5F1),
    surface: Color(0xFFFFFFFF),
    surfaceSunken: Color(0xFFE9EEE9),
    neutralSurface: Color(0xFFE6ECE7),
    surfaceRaised: Color(0xFFFFFFFF),
    surfaceHover: Color(0xFFF1F5F1),
    surfaceSelected: Color(0xFFD9F4E9),
    control: Color(0xFFDCE4DE),
    controlHover: Color(0xFFCDD8D0),
    border: Color(0xFFD8E0DA),
    borderStrong: Color(0xFF7B8A83),
    text: Color(0xFF0A1F1C),
    textSecondary: Color(0xFF40504A),
    textMuted: Color(0xFF586760),
    textDisabled: Color(0xFF94A29B),
    brand: Color(0xFF00C896),
    brandHover: Color(0xFF00B386),
    onBrand: Color(0xFF0A1F1C),
    brandText: Color(0xFF006B50),
    focus: Color(0xFF006B50),
    inverse: Color(0xFF0A1F1C),
    onInverse: Color(0xFFFFFFFF),
    onInverseMuted: Color(0xFFB4C6BE),
    successText: Color(0xFF1C6A2E),
    successSurface: Color(0xFFE1F3E3),
    warningText: Color(0xFF7A4A00),
    warningSurface: Color(0xFFFDEFCF),
    dangerText: Color(0xFFA5280F),
    dangerSurface: Color(0xFFFCE5DF),
    danger: Color(0xFFBF3218),
    onDanger: Color(0xFFFFFFFF),
    infoText: Color(0xFF1C4DA0),
    infoSurface: Color(0xFFE3ECFB),
    lumeText: Color(0xFF57399F),
    lumeSurface: Color(0xFFECE6FA),
    scrim: Color(0x7A0A1F1C),
    chart1: Color(0xFF008F6B),
    shadow: Color(0x290A1F1C),
  );

  static const dark = LmColors(
    canvas: Color(0xFF0A1311),
    surface: Color(0xFF121E1B),
    surfaceSunken: Color(0xFF0D1816),
    neutralSurface: Color(0xFF24352F),
    surfaceRaised: Color(0xFF1A2925),
    surfaceHover: Color(0xFF1B2B27),
    surfaceSelected: Color(0xFF123C30),
    control: Color(0xFF2A3D37),
    controlHover: Color(0xFF354B44),
    border: Color(0xFF273833),
    borderStrong: Color(0xFF6F827A),
    text: Color(0xFFEAF2EE),
    textSecondary: Color(0xFFB6C5BE),
    textMuted: Color(0xFF96A79F),
    textDisabled: Color(0xFF5B6C65),
    brand: Color(0xFF00C896),
    brandHover: Color(0xFF2ADAAD),
    onBrand: Color(0xFF0A1F1C),
    brandText: Color(0xFF3FDDB0),
    focus: Color(0xFF3FDDB0),
    inverse: Color(0xFFEAF2EE),
    onInverse: Color(0xFF0A1F1C),
    onInverseMuted: Color(0xFF40504A),
    successText: Color(0xFF84DB96),
    successSurface: Color(0xFF17321E),
    warningText: Color(0xFFF6C667),
    warningSurface: Color(0xFF372A0E),
    dangerText: Color(0xFFFF9F8B),
    dangerSurface: Color(0xFF3F1C15),
    danger: Color(0xFFFF7F66),
    onDanger: Color(0xFF2A0B05),
    infoText: Color(0xFF9AC0FF),
    infoSurface: Color(0xFF182C4B),
    lumeText: Color(0xFFC9B8FF),
    lumeSurface: Color(0xFF2B2249),
    scrim: Color(0xA3000000),
    chart1: Color(0xFF00A67C),
    shadow: Color(0x8F000000),
  );

  @override
  LmColors copyWith() => this;

  @override
  LmColors lerp(ThemeExtension<LmColors>? other, double t) {
    if (other is! LmColors) return this;
    return t < 0.5 ? this : other;
  }
}
