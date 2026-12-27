import 'package:flutter/material.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

import '../../core/i18n/arb/app_localizations.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_dimens.dart';
import '../../core/theme/app_theme.dart';
import 'lm.dart';

/// Circular avatar showing initials over a soft brand-tinted disc. The tint is
/// derived deterministically from the initials so a given contact always keeps
/// the same color.
class InitialsAvatar extends StatelessWidget {
  const InitialsAvatar({super.key, required this.initials, this.radius = 24});

  final String initials;
  final double radius;

  @override
  Widget build(BuildContext context) {
    final lm = context.lm;
    return Container(
      width: radius * 2,
      height: radius * 2,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: lm.neutralSurface,
      ),
      alignment: Alignment.center,
      child: Text(
        initials,
        style: context.text.labelSmall?.copyWith(
          color: lm.textSecondary,
          fontWeight: FontWeight.w600,
          fontSize: radius >= 28 ? 20 : (radius >= 20 ? 14 : 12),
          height: 1,
        ),
      ),
    );
  }
}

class ErrorRetry extends StatelessWidget {
  const ErrorRetry({super.key, required this.onRetry, this.message});

  final VoidCallback onRetry;
  final String? message;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(Insets.xxxl),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            _IconDisc(icon: LucideIcons.cloudOff, color: AppColors.ember),
            const SizedBox(height: Insets.xl),
            Text(
              message ?? l10n.loadingError,
              textAlign: TextAlign.center,
              style: context.text.bodyMedium?.copyWith(
                color: context.scheme.onSurfaceVariant,
              ),
            ),
            const SizedBox(height: Insets.xl),
            LmButton(
              label: l10n.retry,
              icon: LucideIcons.refreshCw,
              onPressed: onRetry,
            ),
          ],
        ),
      ),
    );
  }
}

/// Centered empty-state message with a friendly illustration disc.
class EmptyState extends StatelessWidget {
  const EmptyState({super.key, required this.message, this.icon, this.title});

  final String message;
  final IconData? icon;
  final String? title;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(Insets.xxxl),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            _IconDisc(icon: icon ?? LucideIcons.inbox, color: AppColors.signal),
            const SizedBox(height: Insets.xl),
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
              style: context.text.bodyMedium?.copyWith(
                color: context.scheme.onSurfaceVariant,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _IconDisc extends StatelessWidget {
  const _IconDisc({required this.icon, required this.color});

  final IconData icon;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 56,
      height: 56,
      decoration: BoxDecoration(
        borderRadius: Radii.card,
        color: context.lm.neutralSurface,
      ),
      child: Icon(icon, size: 24, color: context.lm.textSecondary),
    );
  }
}

class StatusPill extends StatelessWidget {
  const StatusPill({
    super.key,
    required this.label,
    required this.color,
    this.background,
    this.icon,
  });

  final String label;
  final Color color;
  final Color? background;
  final IconData? icon;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: icon != null ? Insets.sm : Insets.md,
        vertical: 4,
      ),
      decoration: BoxDecoration(
        color: background ?? color.withValues(alpha: 0.14),
        borderRadius: Radii.tag,
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (icon != null) ...[
            Icon(icon, size: 13, color: color),
            const SizedBox(width: 4),
          ],
          Text(
            label,
            style: context.text.labelSmall?.copyWith(
              color: color,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }
}
