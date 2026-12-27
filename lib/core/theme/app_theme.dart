import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';

import 'app_colors.dart';
import 'app_dimens.dart';

/// Brand chat-bubble colors, exposed via [ThemeExtension] so widgets can read
/// inbound/outbound tints without hard-coding palette values.
@immutable
class ChatColors extends ThemeExtension<ChatColors> {
  const ChatColors({
    required this.outboundBubble,
    required this.outboundText,
    required this.inboundBubble,
    required this.inboundText,
  });

  final Color outboundBubble;
  final Color outboundText;
  final Color inboundBubble;
  final Color inboundText;

  @override
  ChatColors copyWith({
    Color? outboundBubble,
    Color? outboundText,
    Color? inboundBubble,
    Color? inboundText,
  }) => ChatColors(
    outboundBubble: outboundBubble ?? this.outboundBubble,
    outboundText: outboundText ?? this.outboundText,
    inboundBubble: inboundBubble ?? this.inboundBubble,
    inboundText: inboundText ?? this.inboundText,
  );

  @override
  ChatColors lerp(ThemeExtension<ChatColors>? other, double t) {
    if (other is! ChatColors) return this;
    return ChatColors(
      outboundBubble: Color.lerp(outboundBubble, other.outboundBubble, t)!,
      outboundText: Color.lerp(outboundText, other.outboundText, t)!,
      inboundBubble: Color.lerp(inboundBubble, other.inboundBubble, t)!,
      inboundText: Color.lerp(inboundText, other.inboundText, t)!,
    );
  }
}

/// Brand surface accents that aren't part of the Material [ColorScheme] —
/// gradients for brand moments and the hairline used for soft separators.
@immutable
class BrandColors extends ThemeExtension<BrandColors> {
  const BrandColors({
    required this.brandGradient,
    required this.accentGradient,
    required this.hairline,
    required this.raisedSurface,
  });

  final List<Color> brandGradient;
  final List<Color> accentGradient;
  final Color hairline;
  final Color raisedSurface;

  LinearGradient get brand => LinearGradient(
    colors: brandGradient,
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  LinearGradient get accent => LinearGradient(
    colors: accentGradient,
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  @override
  BrandColors copyWith({
    List<Color>? brandGradient,
    List<Color>? accentGradient,
    Color? hairline,
    Color? raisedSurface,
  }) => BrandColors(
    brandGradient: brandGradient ?? this.brandGradient,
    accentGradient: accentGradient ?? this.accentGradient,
    hairline: hairline ?? this.hairline,
    raisedSurface: raisedSurface ?? this.raisedSurface,
  );

  @override
  BrandColors lerp(ThemeExtension<BrandColors>? other, double t) {
    if (other is! BrandColors) return this;
    return BrandColors(
      brandGradient: [
        Color.lerp(brandGradient.first, other.brandGradient.first, t)!,
        Color.lerp(brandGradient.last, other.brandGradient.last, t)!,
      ],
      accentGradient: [
        Color.lerp(accentGradient.first, other.accentGradient.first, t)!,
        Color.lerp(accentGradient.last, other.accentGradient.last, t)!,
      ],
      hairline: Color.lerp(hairline, other.hairline, t)!,
      raisedSurface: Color.lerp(raisedSurface, other.raisedSurface, t)!,
    );
  }
}

/// Convenience accessors so screens read `context.lm` / `context.chat`.
extension ThemeX on BuildContext {
  /// The design tokens for the current theme.
  ///
  /// Falls back to the built-in sets when the theme carries none (a widget
  /// hosted under a bare `MaterialApp`, as widget tests do).
  LmColors get lm {
    final theme = Theme.of(this);
    return theme.extension<LmColors>() ??
        (theme.brightness == Brightness.dark ? LmColors.dark : LmColors.light);
  }
  BrandColors get brand => Theme.of(this).extension<BrandColors>()!;
  ChatColors get chat => Theme.of(this).extension<ChatColors>()!;
  ColorScheme get scheme => Theme.of(this).colorScheme;
  TextTheme get text => Theme.of(this).textTheme;
}

class AppTheme {
  const AppTheme._();

  /// IBM Plex Mono, for phone numbers, codes and ids.
  static TextStyle get monoStyle =>
      GoogleFonts.ibmPlexMono(fontSize: 13, height: 20 / 13);

  /// Style for emoji-only text (reaction pills/pickers). The text face has
  /// its own monochrome glyphs for some emoji (e.g. U+2764), which would
  /// paint in the text color instead of the color-emoji glyph, so emoji go
  /// straight to the platform emoji font.
  static TextStyle emojiStyle({double? fontSize}) => TextStyle(
    fontSize: fontSize,
    fontFamily: 'Apple Color Emoji',
    fontFamilyFallback: const ['Noto Color Emoji'],
  );

  /// Arabic falls back to IBM Plex Sans Arabic. Creating the styles here
  /// starts loading the three weights the type scale uses.
  static List<String> get _fallback {
    String? family;
    for (final w in const [FontWeight.w400, FontWeight.w500, FontWeight.w600]) {
      family = GoogleFonts.ibmPlexSansArabic(fontWeight: w).fontFamily;
    }
    return [?family];
  }

  static TextStyle _style(
    Color color,
    double size,
    double line,
    FontWeight weight, [
    double tracking = 0,
  ]) => GoogleFonts.ibmPlexSans(
    color: color,
    fontSize: size,
    height: line / size,
    fontWeight: weight,
    letterSpacing: tracking * size,
  ).copyWith(fontFamilyFallback: _fallback);

  /// The design system's type scale on Material's text slots:
  /// figure-lg 32/40, title-page 24/32, title-section 20/28, title-card
  /// 16/24, body 14/20, label 13/18, caption 12/16.
  static TextTheme _textTheme(Color color) {
    const regular = FontWeight.w400;
    const medium = FontWeight.w500;
    const semi = FontWeight.w600;
    return TextTheme(
      displayLarge: _style(color, 32, 40, semi, -0.02),
      displayMedium: _style(color, 32, 40, semi, -0.02),
      displaySmall: _style(color, 32, 40, semi, -0.02),
      headlineLarge: _style(color, 32, 40, semi, -0.02),
      headlineMedium: _style(color, 24, 32, semi, -0.01),
      headlineSmall: _style(color, 24, 32, semi, -0.01),
      titleLarge: _style(color, 20, 28, semi, -0.01),
      titleMedium: _style(color, 16, 24, semi),
      titleSmall: _style(color, 14, 20, semi),
      bodyLarge: _style(color, 14, 20, regular),
      bodyMedium: _style(color, 14, 20, regular),
      bodySmall: _style(color, 12, 16, regular),
      labelLarge: _style(color, 13, 18, semi),
      labelMedium: _style(color, 13, 18, medium),
      labelSmall: _style(color, 12, 16, medium),
    );
  }

  static ThemeData get light => _build(Brightness.light);
  static ThemeData get dark => _build(Brightness.dark);

  static ThemeData _build(Brightness brightness) {
    final isDark = brightness == Brightness.dark;
    final lm = isDark ? LmColors.dark : LmColors.light;

    final scheme = ColorScheme(
      brightness: brightness,
      primary: lm.brand,
      onPrimary: lm.onBrand,
      primaryContainer: lm.surfaceSelected,
      onPrimaryContainer: lm.text,
      secondary: lm.brandText,
      onSecondary: lm.surface,
      secondaryContainer: lm.control,
      onSecondaryContainer: lm.text,
      tertiary: lm.lumeText,
      onTertiary: lm.surface,
      tertiaryContainer: lm.lumeSurface,
      onTertiaryContainer: lm.lumeText,
      error: lm.danger,
      onError: lm.onDanger,
      errorContainer: lm.dangerSurface,
      onErrorContainer: lm.dangerText,
      surface: lm.canvas,
      onSurface: lm.text,
      onSurfaceVariant: lm.textSecondary,
      surfaceContainerLowest: lm.canvas,
      surfaceContainerLow: lm.surface,
      surfaceContainer: lm.surface,
      surfaceContainerHigh: lm.neutralSurface,
      surfaceContainerHighest: lm.control,
      outline: lm.borderStrong,
      outlineVariant: lm.border,
      inverseSurface: lm.inverse,
      onInverseSurface: lm.onInverse,
      inversePrimary: lm.brandText,
      scrim: lm.scrim,
      shadow: lm.shadow,
      surfaceTint: Colors.transparent,
    );

    final textTheme = _textTheme(lm.text);
    const controlShape = RoundedRectangleBorder(borderRadius: Radii.field);
    final overlayShape = RoundedRectangleBorder(
      borderRadius: Radii.card,
      side: BorderSide(color: lm.border),
    );

    // The four button looks of the design system. Material's buttons map
    // onto them: filled = primary, tonal and outlined = the default
    // (control) button, text = ghost.
    ButtonStyle button({
      required Color background,
      required Color foreground,
      Color? pressed,
    }) => ButtonStyle(
      backgroundColor: WidgetStateProperty.resolveWith((states) {
        if (states.contains(WidgetState.disabled)) return lm.surfaceSunken;
        if (states.contains(WidgetState.pressed)) return pressed ?? background;
        return background;
      }),
      foregroundColor: WidgetStateProperty.resolveWith(
        (states) => states.contains(WidgetState.disabled)
            ? lm.textDisabled
            : foreground,
      ),
      iconColor: WidgetStateProperty.resolveWith(
        (states) => states.contains(WidgetState.disabled)
            ? lm.textDisabled
            : foreground,
      ),
      overlayColor: const WidgetStatePropertyAll(Colors.transparent),
      elevation: const WidgetStatePropertyAll(0),
      shadowColor: const WidgetStatePropertyAll(Colors.transparent),
      side: const WidgetStatePropertyAll(BorderSide.none),
      minimumSize: const WidgetStatePropertyAll(Size.fromHeight(Controls.lg)),
      padding: const WidgetStatePropertyAll(
        EdgeInsets.symmetric(horizontal: Insets.lg),
      ),
      iconSize: const WidgetStatePropertyAll(16),
      textStyle: WidgetStatePropertyAll(textTheme.labelLarge),
      shape: const WidgetStatePropertyAll(controlShape),
      splashFactory: NoSplash.splashFactory,
    );

    final base = ThemeData(
      useMaterial3: true,
      colorScheme: scheme,
      brightness: brightness,
      scaffoldBackgroundColor: lm.canvas,
      canvasColor: lm.canvas,
      splashFactory: NoSplash.splashFactory,
      highlightColor: lm.surfaceHover,
      hoverColor: lm.surfaceHover,
      focusColor: lm.surfaceHover,
    );

    OutlineInputBorder field(Color color, [double width = 1]) =>
        OutlineInputBorder(
          borderRadius: Radii.field,
          borderSide: BorderSide(color: color, width: width),
        );

    return base.copyWith(
      textTheme: textTheme,
      primaryTextTheme: textTheme,
      visualDensity: VisualDensity.standard,
      dividerColor: lm.border,
      dividerTheme: DividerThemeData(color: lm.border, thickness: 1, space: 1),
      iconTheme: IconThemeData(color: lm.textSecondary, size: 20),
      appBarTheme: AppBarTheme(
        backgroundColor: lm.canvas,
        surfaceTintColor: Colors.transparent,
        foregroundColor: lm.text,
        elevation: 0,
        scrolledUnderElevation: 0,
        centerTitle: false,
        titleSpacing: Insets.sm,
        titleTextStyle: textTheme.titleLarge,
        iconTheme: IconThemeData(color: lm.textSecondary, size: 20),
        actionsIconTheme: IconThemeData(color: lm.textSecondary, size: 20),
        systemOverlayStyle: isDark
            ? SystemUiOverlayStyle.light
            : SystemUiOverlayStyle.dark,
      ),
      cardTheme: CardThemeData(
        color: lm.surface,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        margin: EdgeInsets.zero,
        shape: overlayShape,
      ),
      listTileTheme: ListTileThemeData(
        contentPadding: const EdgeInsets.symmetric(
          horizontal: Insets.lg,
          vertical: Insets.xs,
        ),
        iconColor: lm.textSecondary,
        titleTextStyle: textTheme.titleSmall,
        subtitleTextStyle: textTheme.bodyMedium?.copyWith(
          color: lm.textSecondary,
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: lm.surface,
        hintStyle: textTheme.bodyMedium?.copyWith(color: lm.textMuted),
        labelStyle: textTheme.bodyMedium?.copyWith(color: lm.textSecondary),
        floatingLabelStyle: textTheme.labelSmall?.copyWith(color: lm.brandText),
        contentPadding: const EdgeInsets.symmetric(
          horizontal: Insets.md,
          vertical: 14,
        ),
        prefixIconColor: lm.textMuted,
        suffixIconColor: lm.textMuted,
        border: field(lm.borderStrong),
        enabledBorder: field(lm.borderStrong),
        disabledBorder: field(lm.border),
        focusedBorder: field(lm.focus, 2),
        errorBorder: field(lm.danger),
        focusedErrorBorder: field(lm.danger, 2),
        errorStyle: textTheme.bodySmall?.copyWith(color: lm.dangerText),
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: button(
          background: lm.brand,
          foreground: lm.onBrand,
          pressed: lm.brandHover,
        ),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: button(
          background: lm.control,
          foreground: lm.text,
          pressed: lm.controlHover,
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: button(
          background: lm.control,
          foreground: lm.text,
          pressed: lm.controlHover,
        ),
      ),
      textButtonTheme: TextButtonThemeData(
        style:
            button(
              background: Colors.transparent,
              foreground: lm.textSecondary,
              pressed: lm.control,
            ).copyWith(
              minimumSize: const WidgetStatePropertyAll(Size(0, Controls.md)),
              padding: const WidgetStatePropertyAll(
                EdgeInsets.symmetric(horizontal: Insets.md),
              ),
            ),
      ),
      iconButtonTheme: IconButtonThemeData(
        style: ButtonStyle(
          foregroundColor: WidgetStateProperty.resolveWith(
            (states) => states.contains(WidgetState.disabled)
                ? lm.textDisabled
                : lm.textSecondary,
          ),
          backgroundColor: WidgetStateProperty.resolveWith(
            (states) => states.contains(WidgetState.pressed)
                ? lm.control
                : Colors.transparent,
          ),
          overlayColor: const WidgetStatePropertyAll(Colors.transparent),
          iconSize: const WidgetStatePropertyAll(20),
          shape: const WidgetStatePropertyAll(controlShape),
        ),
      ),
      chipTheme: ChipThemeData(
        backgroundColor: lm.surface,
        selectedColor: lm.surfaceSelected,
        disabledColor: lm.surfaceSunken,
        checkmarkColor: lm.brandText,
        side: BorderSide(color: lm.borderStrong),
        labelStyle: textTheme.labelMedium,
        secondaryLabelStyle: textTheme.labelMedium,
        shape: controlShape,
        padding: const EdgeInsets.symmetric(horizontal: Insets.sm),
      ),
      checkboxTheme: CheckboxThemeData(
        fillColor: WidgetStateProperty.resolveWith(
          (states) =>
              states.contains(WidgetState.selected) ? lm.brand : lm.surface,
        ),
        checkColor: WidgetStatePropertyAll(lm.onBrand),
        side: BorderSide(color: lm.borderStrong, width: 1.5),
        shape: const RoundedRectangleBorder(borderRadius: Radii.tag),
      ),
      radioTheme: RadioThemeData(
        fillColor: WidgetStateProperty.resolveWith(
          (states) => states.contains(WidgetState.selected)
              ? lm.brandText
              : lm.borderStrong,
        ),
      ),
      switchTheme: SwitchThemeData(
        trackColor: WidgetStateProperty.resolveWith(
          (states) => states.contains(WidgetState.selected)
              ? lm.brand
              : lm.surfaceSunken,
        ),
        thumbColor: WidgetStateProperty.resolveWith(
          (states) => states.contains(WidgetState.selected)
              ? lm.onBrand
              : lm.borderStrong,
        ),
        trackOutlineColor: WidgetStateProperty.resolveWith(
          (states) => states.contains(WidgetState.selected)
              ? lm.brandText
              : lm.borderStrong,
        ),
        trackOutlineWidth: const WidgetStatePropertyAll(1.5),
      ),
      segmentedButtonTheme: SegmentedButtonThemeData(
        style: ButtonStyle(
          backgroundColor: WidgetStateProperty.resolveWith(
            (states) =>
                states.contains(WidgetState.selected) ? lm.inverse : lm.control,
          ),
          foregroundColor: WidgetStateProperty.resolveWith(
            (states) => states.contains(WidgetState.selected)
                ? lm.onInverse
                : lm.textSecondary,
          ),
          side: const WidgetStatePropertyAll(BorderSide.none),
          textStyle: WidgetStatePropertyAll(textTheme.labelMedium),
          shape: const WidgetStatePropertyAll(controlShape),
        ),
      ),
      tabBarTheme: TabBarThemeData(
        labelColor: lm.text,
        unselectedLabelColor: lm.textSecondary,
        labelStyle: textTheme.labelLarge,
        unselectedLabelStyle: textTheme.labelMedium,
        indicatorColor: lm.text,
        indicatorSize: TabBarIndicatorSize.label,
        dividerColor: lm.border,
        overlayColor: const WidgetStatePropertyAll(Colors.transparent),
      ),
      bottomSheetTheme: BottomSheetThemeData(
        backgroundColor: lm.surfaceRaised,
        modalBackgroundColor: lm.surfaceRaised,
        surfaceTintColor: Colors.transparent,
        modalBarrierColor: lm.scrim,
        showDragHandle: true,
        dragHandleColor: lm.borderStrong,
        shape: const RoundedRectangleBorder(borderRadius: Radii.sheet),
      ),
      dialogTheme: DialogThemeData(
        backgroundColor: lm.surfaceRaised,
        surfaceTintColor: Colors.transparent,
        barrierColor: lm.scrim,
        titleTextStyle: textTheme.titleLarge,
        contentTextStyle: textTheme.bodyMedium?.copyWith(
          color: lm.textSecondary,
        ),
        shape: overlayShape,
      ),
      popupMenuTheme: PopupMenuThemeData(
        color: lm.surfaceRaised,
        surfaceTintColor: Colors.transparent,
        elevation: 8,
        shadowColor: lm.shadow,
        textStyle: textTheme.bodyMedium,
        shape: overlayShape,
      ),
      snackBarTheme: SnackBarThemeData(
        behavior: SnackBarBehavior.floating,
        backgroundColor: lm.inverse,
        contentTextStyle: textTheme.bodyMedium?.copyWith(color: lm.onInverse),
        actionTextColor: lm.onInverse,
        elevation: 0,
        shape: controlShape,
      ),
      floatingActionButtonTheme: FloatingActionButtonThemeData(
        backgroundColor: lm.brand,
        foregroundColor: lm.onBrand,
        elevation: 0,
        focusElevation: 0,
        hoverElevation: 0,
        highlightElevation: 0,
        shape: controlShape,
      ),
      progressIndicatorTheme: ProgressIndicatorThemeData(
        color: lm.brandText,
        linearTrackColor: lm.neutralSurface,
        circularTrackColor: Colors.transparent,
      ),
      tooltipTheme: TooltipThemeData(
        decoration: BoxDecoration(
          color: lm.inverse,
          borderRadius: BorderRadius.circular(Radii.md),
        ),
        textStyle: textTheme.labelSmall?.copyWith(color: lm.onInverse),
      ),
      extensions: [
        lm,
        ChatColors(
          outboundBubble: lm.surfaceSelected,
          outboundText: lm.text,
          inboundBubble: lm.neutralSurface,
          inboundText: lm.text,
        ),
        // The design system has no gradients; both are one flat colour.
        BrandColors(
          brandGradient: [AppColors.deepForest, AppColors.deepForest],
          accentGradient: [lm.brand, lm.brand],
          hairline: lm.border,
          raisedSurface: lm.surface,
        ),
      ],
    );
  }
}
