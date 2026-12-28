import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

import '../../core/theme/app_colors.dart';
import '../../core/theme/app_dimens.dart';
import '../../core/theme/app_theme.dart';

/// The design system's components (the canvas `.lm-*` classes) as widgets.
/// Screens compose these instead of styling Material widgets by hand.

/// Status colour of a tag, badge or alert.
enum LmTone { neutral, success, warning, danger, info, lume }

extension LmToneColors on LmTone {
  Color surface(LmColors lm) => switch (this) {
    LmTone.neutral => lm.neutralSurface,
    LmTone.success => lm.successSurface,
    LmTone.warning => lm.warningSurface,
    LmTone.danger => lm.dangerSurface,
    LmTone.info => lm.infoSurface,
    LmTone.lume => lm.lumeSurface,
  };

  Color text(LmColors lm) => switch (this) {
    LmTone.neutral => lm.textSecondary,
    LmTone.success => lm.successText,
    LmTone.warning => lm.warningText,
    LmTone.danger => lm.dangerText,
    LmTone.info => lm.infoText,
    LmTone.lume => lm.lumeText,
  };
}

enum LmButtonKind { normal, primary, ghost, danger, dangerSoft, lume }

enum LmButtonSize { sm, lg }

/// `.lm-btn`. Flat, 48pt tall on a phone (32pt for [LmButtonSize.sm]),
/// radius 10. With only an [icon] it is a square icon button and [tooltip]
/// is its accessible name. [tile] puts the icon in the dark tile the canvas
/// draws on the main action of a screen.
class LmButton extends StatelessWidget {
  const LmButton({
    super.key,
    this.label,
    this.icon,
    this.onPressed,
    this.kind = LmButtonKind.normal,
    this.size = LmButtonSize.lg,
    this.tile = false,
    this.block = false,
    this.tooltip,
    this.busy = false,
  }) : assert(label != null || icon != null);

  final String? label;
  final IconData? icon;
  final VoidCallback? onPressed;
  final LmButtonKind kind;
  final LmButtonSize size;
  final bool tile;
  final bool block;
  final String? tooltip;

  /// Shows a spinner in place of the icon and blocks presses.
  final bool busy;

  @override
  Widget build(BuildContext context) {
    final lm = context.lm;
    final enabled = onPressed != null && !busy;
    final height = size == LmButtonSize.sm ? Controls.sm : Controls.lg;
    final iconOnly = label == null;

    final (Color bg, Color fg, Color pressed) = switch (kind) {
      LmButtonKind.normal => (lm.control, lm.text, lm.controlHover),
      LmButtonKind.primary => (lm.brand, lm.onBrand, lm.brandHover),
      LmButtonKind.ghost => (Colors.transparent, lm.textSecondary, lm.control),
      LmButtonKind.danger => (lm.danger, lm.onDanger, lm.dangerText),
      LmButtonKind.dangerSoft => (
        lm.dangerSurface,
        lm.dangerText,
        lm.dangerSurface,
      ),
      LmButtonKind.lume => (lm.lumeSurface, lm.lumeText, lm.lumeSurface),
    };
    final background = enabled || kind == LmButtonKind.ghost
        ? bg
        : lm.surfaceSunken;
    final foreground = enabled ? fg : lm.textDisabled;

    Widget? glyph;
    if (busy) {
      glyph = SizedBox(
        width: 16,
        height: 16,
        child: CircularProgressIndicator(strokeWidth: 2, color: foreground),
      );
    } else if (icon != null) {
      glyph = Icon(icon, size: iconOnly ? 18 : 16, color: foreground);
      if (tile && !iconOnly) {
        final side = size == LmButtonSize.sm ? 22.0 : 26.0;
        glyph = Container(
          width: side,
          height: side,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: enabled ? lm.onBrand : lm.border,
            borderRadius: Radii.tag,
          ),
          child: Icon(
            icon,
            size: 16,
            color: enabled ? lm.brand : lm.textDisabled,
          ),
        );
      }
    }

    final content = iconOnly
        ? glyph!
        : Row(
            mainAxisSize: block ? MainAxisSize.max : MainAxisSize.min,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              if (glyph != null) ...[
                glyph,
                SizedBox(width: tile ? 10 : Insets.sm),
              ],
              Flexible(
                child: Text(
                  label!,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: context.text.labelLarge?.copyWith(color: foreground),
                ),
              ),
            ],
          );

    final button = Material(
      color: background,
      borderRadius: Radii.field,
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: enabled ? onPressed : null,
        highlightColor: pressed,
        splashColor: Colors.transparent,
        child: Container(
          height: height,
          width: iconOnly ? height : (block ? double.infinity : null),
          padding: iconOnly
              ? EdgeInsets.zero
              : EdgeInsetsDirectional.only(
                  start: tile && glyph != null
                      ? 7
                      : (size == LmButtonSize.sm ? Insets.md : Insets.lg),
                  end: size == LmButtonSize.sm ? Insets.md : Insets.lg,
                ),
          // Hug the label unless this is a block or a square icon button
          // (a plain centred child would stretch to the parent's width).
          child: Center(
            widthFactor: block || iconOnly ? null : 1,
            child: content,
          ),
        ),
      ),
    );

    final named = Semantics(
      button: true,
      enabled: enabled,
      label: iconOnly ? tooltip : null,
      child: button,
    );
    return tooltip == null ? named : Tooltip(message: tooltip, child: named);
  }
}

/// `.lm-tag`. A small status label; [dot] draws the leading dot the canvas
/// uses on status tags (plain tags such as "Lead" have none).
class LmTag extends StatelessWidget {
  const LmTag(
    this.label, {
    super.key,
    this.tone = LmTone.neutral,
    this.dot = true,
  });

  final String label;
  final LmTone tone;
  final bool dot;

  @override
  Widget build(BuildContext context) {
    final lm = context.lm;
    final fg = tone.text(lm);
    return Container(
      height: 22,
      padding: const EdgeInsets.symmetric(horizontal: Insets.sm),
      decoration: BoxDecoration(
        color: tone.surface(lm),
        borderRadius: Radii.tag,
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (dot) ...[
            Container(
              width: 6,
              height: 6,
              decoration: BoxDecoration(color: fg, shape: BoxShape.circle),
            ),
            const SizedBox(width: 6),
          ],
          Flexible(
            child: Text(
              label,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: context.text.labelSmall?.copyWith(color: fg),
            ),
          ),
        ],
      ),
    );
  }
}

/// `.lm-count`. A neutral count pill.
class LmCount extends StatelessWidget {
  const LmCount(this.count, {super.key});

  final int count;

  @override
  Widget build(BuildContext context) {
    final lm = context.lm;
    return Container(
      constraints: const BoxConstraints(minWidth: 20),
      height: 20,
      padding: const EdgeInsets.symmetric(horizontal: 6),
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: lm.neutralSurface,
        borderRadius: BorderRadius.circular(Radii.pill),
      ),
      child: Text(
        '$count',
        style: context.text.labelSmall?.copyWith(color: lm.textSecondary),
      ),
    );
  }
}

/// `.lm-avatar`. Initials on the neutral surface: 24 (sm), 32, 36 (list
/// rows) or 56 (lg). [image] replaces the initials when given.
class LmAvatar extends StatelessWidget {
  const LmAvatar({
    super.key,
    required this.initials,
    this.size = 32,
    this.lume = false,
    this.image,
  });

  final String initials;
  final double size;
  final bool lume;
  final Widget? image;

  @override
  Widget build(BuildContext context) {
    final lm = context.lm;
    final picture = image;
    if (picture != null) {
      return ClipOval(
        child: SizedBox(width: size, height: size, child: picture),
      );
    }
    return Container(
      width: size,
      height: size,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: lume ? lm.lumeSurface : lm.neutralSurface,
        shape: BoxShape.circle,
      ),
      child: Text(
        initials,
        maxLines: 1,
        style: context.text.labelSmall?.copyWith(
          color: lume ? lm.lumeText : lm.textSecondary,
          fontSize: size >= 56 ? 20 : 12,
          height: 1,
          fontWeight: size <= 24 ? FontWeight.w500 : FontWeight.w600,
        ),
      ),
    );
  }
}

/// `.lm-badge`. A 36pt rounded square holding an icon.
class LmBadge extends StatelessWidget {
  const LmBadge(
    this.icon, {
    super.key,
    this.tone = LmTone.neutral,
    this.size = 36,
  });

  final IconData icon;
  final LmTone tone;
  final double size;

  @override
  Widget build(BuildContext context) {
    final lm = context.lm;
    return Container(
      width: size,
      height: size,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: tone.surface(lm),
        borderRadius: size > 40 ? Radii.card : Radii.field,
      ),
      child: Icon(icon, size: size > 40 ? 24 : 18, color: tone.text(lm)),
    );
  }
}

/// `.lm-card`. A bordered surface, radius 14. [title] adds the card header
/// (with an optional [count] and [trailing]); children are stacked under it.
class LmCard extends StatelessWidget {
  const LmCard({
    super.key,
    this.title,
    this.count,
    this.trailing,
    this.padding,
    required this.children,
  });

  final String? title;
  final int? count;
  final Widget? trailing;

  /// Padding around the children; rows ([LmItem]) bring their own.
  final EdgeInsetsGeometry? padding;
  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    final lm = context.lm;
    final body = Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      mainAxisSize: MainAxisSize.min,
      children: children,
    );
    // A Material, so rows inside it show their press state on the card.
    return Material(
      color: lm.surface,
      clipBehavior: Clip.antiAlias,
      shape: RoundedRectangleBorder(
        borderRadius: Radii.card,
        side: BorderSide(color: lm.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        mainAxisSize: MainAxisSize.min,
        children: [
          if (title != null)
            Container(
              constraints: const BoxConstraints(minHeight: Controls.lg),
              padding: const EdgeInsets.symmetric(
                horizontal: Insets.lg,
                vertical: Insets.sm,
              ),
              decoration: BoxDecoration(
                border: Border(bottom: BorderSide(color: lm.border)),
              ),
              child: Row(
                children: [
                  Flexible(
                    child: Text(
                      title!,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: context.text.titleMedium,
                    ),
                  ),
                  if (count != null) ...[
                    const SizedBox(width: Insets.sm),
                    LmCount(count!),
                  ],
                  if (trailing != null) ...[const Spacer(), trailing!],
                ],
              ),
            ),
          if (padding == null)
            body
          else
            Padding(padding: padding!, child: body),
        ],
      ),
    );
  }
}

/// `.lm-item`. A list row: leading, a title with an optional second line,
/// trailing. Rows after the first draw a top border ([first] turns it off).
class LmItem extends StatelessWidget {
  const LmItem({
    super.key,
    this.leading,
    required this.title,
    this.subtitle,
    this.titleTrailing,
    this.trailing,
    this.onTap,
    this.onLongPress,
    this.first = false,
    this.strong = true,
    this.selected = false,
    this.gap = 14,
    this.padding = const EdgeInsets.symmetric(
      horizontal: Insets.lg,
      vertical: 14,
    ),
  });

  final Widget? leading;
  final Widget title;
  final Widget? subtitle;

  /// Sits at the end of the title line (a time or a tag).
  final Widget? titleTrailing;
  final Widget? trailing;
  final VoidCallback? onTap;
  final VoidCallback? onLongPress;
  final bool first;

  /// Title weight: 600 (default) or 500 for a row that has been read.
  final bool strong;
  final bool selected;
  final double gap;
  final EdgeInsetsGeometry padding;

  @override
  Widget build(BuildContext context) {
    final lm = context.lm;
    final row = Container(
      padding: padding,
      decoration: BoxDecoration(
        color: selected ? lm.surfaceSelected : null,
        border: first ? null : Border(top: BorderSide(color: lm.border)),
      ),
      child: Row(
        children: [
          if (leading != null) ...[leading!, SizedBox(width: gap)],
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: DefaultTextStyle.merge(
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: context.text.bodyMedium!.copyWith(
                          fontWeight: strong
                              ? FontWeight.w600
                              : FontWeight.w500,
                        ),
                        child: title,
                      ),
                    ),
                    if (titleTrailing != null) ...[
                      const SizedBox(width: Insets.sm),
                      titleTrailing!,
                    ],
                  ],
                ),
                if (subtitle != null)
                  DefaultTextStyle.merge(
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: context.text.bodyMedium!.copyWith(
                      color: lm.textSecondary,
                    ),
                    child: subtitle!,
                  ),
              ],
            ),
          ),
          if (trailing != null) ...[
            const SizedBox(width: Insets.sm),
            trailing!,
          ],
        ],
      ),
    );
    if (onTap == null && onLongPress == null) return row;
    return InkWell(onTap: onTap, onLongPress: onLongPress, child: row);
  }
}

/// `.lm-chip`. A filter chip with an optional count; [selected] paints the
/// selected surface and the brand border.
class LmChip extends StatelessWidget {
  const LmChip({
    super.key,
    required this.label,
    required this.selected,
    required this.onTap,
    this.count,
  });

  final String label;
  final bool selected;
  final VoidCallback onTap;
  final int? count;

  @override
  Widget build(BuildContext context) {
    final lm = context.lm;
    return Semantics(
      button: true,
      selected: selected,
      child: Material(
        color: selected ? lm.surfaceSelected : lm.surface,
        shape: RoundedRectangleBorder(
          borderRadius: Radii.field,
          side: BorderSide(color: selected ? lm.brandText : lm.borderStrong),
        ),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: onTap,
          child: Container(
            height: Controls.sm,
            padding: const EdgeInsets.symmetric(horizontal: Insets.md),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(label, style: context.text.labelMedium),
                if (count != null) ...[
                  const SizedBox(width: 6),
                  Text(
                    '$count',
                    style: context.text.labelMedium?.copyWith(
                      color: lm.textMuted,
                    ),
                  ),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// `.lm-seg`. A segmented control; the selected segment is inverse.
class LmSeg<T> extends StatelessWidget {
  const LmSeg({
    super.key,
    required this.value,
    required this.options,
    required this.onChanged,
  });

  final T value;
  final List<(T, String)> options;
  final ValueChanged<T> onChanged;

  @override
  Widget build(BuildContext context) {
    final lm = context.lm;
    return Container(
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(color: lm.control, borderRadius: Radii.field),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          for (final (i, (v, label)) in options.indexed) ...[
            if (i > 0) const SizedBox(width: 2),
            Semantics(
              button: true,
              selected: v == value,
              child: Material(
                color: v == value ? lm.inverse : Colors.transparent,
                borderRadius: Radii.tag,
                clipBehavior: Clip.antiAlias,
                child: InkWell(
                  onTap: () => onChanged(v),
                  child: Container(
                    height: Controls.sm,
                    alignment: Alignment.center,
                    padding: const EdgeInsets.symmetric(horizontal: Insets.md),
                    child: Text(
                      label,
                      style: context.text.labelMedium?.copyWith(
                        color: v == value ? lm.onInverse : lm.textSecondary,
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }
}

/// `input.lm-box`. A 20pt checkbox, brand-filled when checked.
class LmCheck extends StatelessWidget {
  const LmCheck({
    super.key,
    required this.value,
    required this.onChanged,
    required this.label,
    this.round = false,
  });

  final bool value;
  final ValueChanged<bool>? onChanged;

  /// Accessible name ("Mark done: Call about the quote").
  final String label;

  /// Draws the radio shape.
  final bool round;

  @override
  Widget build(BuildContext context) {
    final lm = context.lm;
    return Semantics(
      label: label,
      checked: value,
      button: true,
      child: InkResponse(
        radius: 22,
        onTap: onChanged == null ? null : () => onChanged!(!value),
        child: Padding(
          // 20pt box in a 44pt touch target.
          padding: const EdgeInsets.all(12),
          child: Container(
            width: 20,
            height: 20,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: value ? lm.brand : lm.surface,
              border: Border.all(
                color: value ? lm.brandText : lm.borderStrong,
                width: 1.5,
              ),
              borderRadius: round ? null : Radii.tag,
              shape: round ? BoxShape.circle : BoxShape.rectangle,
            ),
            child: value
                ? Icon(
                    round ? LucideIcons.circle : LucideIcons.check,
                    size: round ? 8 : 14,
                    color: lm.onBrand,
                  )
                : null,
          ),
        ),
      ),
    );
  }
}

/// `.lm-alert`. A tinted notice with a leading icon.
class LmAlert extends StatelessWidget {
  const LmAlert({
    super.key,
    required this.icon,
    required this.child,
    this.tone = LmTone.info,
  });

  final IconData icon;
  final Widget child;
  final LmTone tone;

  @override
  Widget build(BuildContext context) {
    final lm = context.lm;
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: Insets.lg,
        vertical: Insets.md,
      ),
      decoration: BoxDecoration(
        color: tone.surface(lm),
        borderRadius: Radii.field,
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.only(top: 2),
            child: Icon(icon, size: 16, color: tone.text(lm)),
          ),
          const SizedBox(width: Insets.md),
          Expanded(child: child),
        ],
      ),
    );
  }
}

/// `.lm-bar`. A thin progress bar; [value] is 0..1.
class LmMeter extends StatelessWidget {
  const LmMeter({super.key, required this.value, this.color});

  final double value;
  final Color? color;

  @override
  Widget build(BuildContext context) {
    final lm = context.lm;
    return ClipRRect(
      borderRadius: BorderRadius.circular(Radii.pill),
      child: SizedBox(
        height: 6,
        child: LinearProgressIndicator(
          value: value.clamp(0, 1).toDouble(),
          backgroundColor: lm.neutralSurface,
          color: color ?? lm.chart1,
          minHeight: 6,
        ),
      ),
    );
  }
}

/// The phone page bar (`.lm-phone .bar`): an optional back button, the page
/// title and up to a few icon actions. Sits under the status bar.
class LmPageBar extends StatelessWidget implements PreferredSizeWidget {
  const LmPageBar({
    super.key,
    this.title,
    this.titleWidget,
    this.onBack,
    this.backTooltip,
    this.actions = const [],
    this.sectionTitle = false,
  });

  final String? title;

  /// Replaces [title] (the chat bar shows a person here).
  final Widget? titleWidget;

  /// Shows the back button when set.
  final VoidCallback? onBack;
  final String? backTooltip;
  final List<Widget> actions;

  /// Uses the smaller section-title size (sheets such as client details).
  final bool sectionTitle;

  @override
  Size get preferredSize => const Size.fromHeight(76);

  @override
  Widget build(BuildContext context) {
    final style = sectionTitle
        ? context.text.titleLarge
        : context.text.headlineSmall;
    // The bar stands in for an AppBar, so it also sets the status-bar icons
    // to suit the theme.
    final dark = Theme.of(context).brightness == Brightness.dark;
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: dark ? SystemUiOverlayStyle.light : SystemUiOverlayStyle.dark,
      child: SafeArea(
        bottom: false,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(
            Insets.lg,
            Insets.lg,
            Insets.lg,
            Insets.md,
          ),
          // One height for every bar, with or without buttons.
          child: ConstrainedBox(
            constraints: const BoxConstraints(minHeight: Controls.lg),
            child: Row(
              children: [
                if (onBack != null) ...[
                  LmButton(
                    icon: Directionality.of(context) == TextDirection.rtl
                        ? LucideIcons.chevronRight
                        : LucideIcons.chevronLeft,
                    kind: LmButtonKind.ghost,
                    tooltip:
                        backTooltip ??
                        MaterialLocalizations.of(context).backButtonTooltip,
                    onPressed: onBack,
                  ),
                  const SizedBox(width: Insets.sm),
                ],
                Expanded(
                  child:
                      titleWidget ??
                      Semantics(
                        header: true,
                        child: Text(
                          title ?? '',
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: style,
                        ),
                      ),
                ),
                for (final action in actions) ...[
                  const SizedBox(width: Insets.sm),
                  action,
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// `.lm-empty`. A centred empty state: title, one line of help and an
/// optional action.
class LmEmpty extends StatelessWidget {
  const LmEmpty({super.key, this.title, required this.message, this.action});

  final String? title;
  final String message;
  final Widget? action;

  @override
  Widget build(BuildContext context) {
    final lm = context.lm;
    return Center(
      child: Padding(
        padding: const EdgeInsets.symmetric(
          horizontal: Insets.xxl,
          vertical: Insets.huge,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (title != null) ...[
              Text(
                title!,
                textAlign: TextAlign.center,
                style: context.text.titleMedium,
              ),
              const SizedBox(height: Insets.sm),
            ],
            Text(
              message,
              textAlign: TextAlign.center,
              style: context.text.bodyMedium?.copyWith(color: lm.textSecondary),
            ),
            if (action != null) ...[const SizedBox(height: Insets.lg), action!],
          ],
        ),
      ),
    );
  }
}
