import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart' hide TextDirection;
import 'package:lucide_icons_flutter/lucide_icons.dart';

import '../../core/format.dart';
import '../../core/i18n/arb/app_localizations.dart';
import '../../core/theme/app_dimens.dart';
import '../../core/theme/app_theme.dart';
import '../../data/models/reminder.dart';
import '../shared/lm.dart';
import '../shared/skeletons.dart';
import '../shared/widgets.dart';
import 'reminders_controller.dart';

/// The operator's own open reminders in three urgency sections. Tap a
/// client-linked reminder to jump into the conversation; the trailing menu
/// (house pattern — bottom sheet, mirrors the inbox) completes or snoozes.
class RemindersScreen extends ConsumerWidget {
  const RemindersScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final state = ref.watch(remindersControllerProvider);
    final controller = ref.read(remindersControllerProvider.notifier);

    if (state.loading && state.items.isEmpty) {
      return const SkeletonList();
    }
    if (state.error != null && state.items.isEmpty) {
      return ErrorRetry(onRetry: controller.refresh);
    }

    final sections = <(String, List<Reminder>, LmTone)>[
      (l10n.remindersOverdue, state.overdue, LmTone.danger),
      (l10n.remindersToday, state.dueToday, LmTone.warning),
      (l10n.remindersUpcoming, state.upcoming, LmTone.neutral),
    ];
    final nonEmpty = sections.where((s) => s.$2.isNotEmpty).toList();

    if (nonEmpty.isEmpty) {
      return RefreshIndicator(
        onRefresh: controller.refresh,
        child: LayoutBuilder(
          builder: (context, constraints) => SingleChildScrollView(
            physics: const AlwaysScrollableScrollPhysics(),
            child: ConstrainedBox(
              constraints: BoxConstraints(minHeight: constraints.maxHeight),
              child: LmEmpty(
                title: l10n.remindersEmptyTitle,
                message: l10n.remindersEmptyBody,
              ),
            ),
          ),
        ),
      );
    }

    // One card per section, as the canvas draws them: a header with the
    // count, then a row per reminder (tick to finish, title, when).
    return RefreshIndicator(
      onRefresh: controller.refresh,
      child: ListView.separated(
        padding: const EdgeInsets.fromLTRB(Insets.lg, 0, Insets.lg, Insets.xxl),
        itemCount: nonEmpty.length,
        separatorBuilder: (_, _) => const SizedBox(height: 14),
        itemBuilder: (context, s) {
          final (title, rows, tone) = nonEmpty[s];
          return LmCard(
            title: title,
            count: rows.length,
            children: [
              for (final (i, reminder) in rows.indexed)
                _ReminderTile(
                  reminder: reminder,
                  tone: tone,
                  first: i == 0,
                  onDone: () => _complete(context, ref, l10n, reminder),
                  onOpen: reminder.clientId == null
                      ? null
                      : () => context.push(_chatRoute(reminder)),
                  onActions: () => _showActions(context, ref, l10n, reminder),
                ),
            ],
          );
        },
      ),
    );
  }

  Future<void> _complete(
    BuildContext context,
    WidgetRef ref,
    AppLocalizations l10n,
    Reminder reminder,
  ) async {
    final messenger = ScaffoldMessenger.of(context);
    final ok = await ref
        .read(remindersControllerProvider.notifier)
        .complete(reminder.id);
    messenger.showSnackBar(
      SnackBar(
        content: Text(ok ? l10n.reminderCompleted : l10n.reminderActionFailed),
      ),
    );
  }

  String _chatRoute(Reminder reminder) => reminder.messageId == null
      ? '/chats/${reminder.clientId}'
      : '/chats/${reminder.clientId}?messageId=${reminder.messageId}';

  Future<void> _showActions(
    BuildContext context,
    WidgetRef ref,
    AppLocalizations l10n,
    Reminder reminder,
  ) async {
    final controller = ref.read(remindersControllerProvider.notifier);
    final messenger = ScaffoldMessenger.of(context);

    Future<void> run(Future<bool> op, String successText) async {
      final ok = await op;
      messenger.showSnackBar(
        SnackBar(content: Text(ok ? successText : l10n.reminderActionFailed)),
      );
    }

    DateTime tomorrowNine() {
      final now = DateTime.now();
      return DateTime(now.year, now.month, now.day + 1, 9);
    }

    await showModalBottomSheet<void>(
      context: context,
      showDragHandle: true,
      builder: (sheetContext) => SafeArea(
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              ListTile(
                leading: const Icon(Icons.check_circle_outline_rounded),
                title: Text(l10n.reminderComplete),
                onTap: () {
                  Navigator.pop(sheetContext);
                  run(controller.complete(reminder.id), l10n.reminderCompleted);
                },
              ),
              const Divider(height: 1),
              for (final (label, until) in <(String, DateTime)>[
                (
                  l10n.reminderSnooze15m,
                  DateTime.now().add(const Duration(minutes: 15)),
                ),
                (
                  l10n.reminderSnooze1h,
                  DateTime.now().add(const Duration(hours: 1)),
                ),
                (
                  l10n.reminderSnooze3h,
                  DateTime.now().add(const Duration(hours: 3)),
                ),
                (l10n.reminderSnoozeTomorrow, tomorrowNine()),
              ])
                ListTile(
                  leading: const Icon(Icons.snooze_rounded),
                  title: Text(label),
                  onTap: () {
                    Navigator.pop(sheetContext);
                    run(
                      controller.snooze(reminder.id, until),
                      l10n.reminderSnoozed,
                    );
                  },
                ),
              if (reminder.clientId != null) ...[
                const Divider(height: 1),
                ListTile(
                  leading: const Icon(Icons.forum_outlined),
                  title: Text(l10n.reminderOpenConversation),
                  onTap: () {
                    Navigator.pop(sheetContext);
                    context.push(_chatRoute(reminder));
                  },
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}

class _ReminderTile extends StatelessWidget {
  const _ReminderTile({
    required this.reminder,
    required this.tone,
    required this.first,
    required this.onDone,
    required this.onOpen,
    required this.onActions,
  });

  final Reminder reminder;
  final LmTone tone;
  final bool first;
  final VoidCallback onDone;
  final VoidCallback? onOpen;
  final VoidCallback onActions;

  /// The "when" tag: a time for today, otherwise the day.
  String _when(BuildContext context) {
    final locale = Localizations.localeOf(context).toString();
    final due = reminder.dueAtDate;
    final now = DateTime.now();
    final sameDay =
        due.year == now.year && due.month == now.month && due.day == now.day;
    final time = DateFormat.jm(locale).format(due);
    if (sameDay) return time;
    final day = due.isBefore(now)
        ? Fmt.listTimestamp(context, due)
        : DateFormat.MMMd(locale).format(due);
    return '$day, $time';
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final notes = reminder.notes?.trim();
    return LmItem(
      first: first,
      onTap: onOpen ?? onActions,
      onLongPress: onActions,
      gap: 2,
      padding: const EdgeInsetsDirectional.only(
        start: Insets.xs,
        end: Insets.xs,
        top: Insets.xs,
        bottom: Insets.xs,
      ),
      leading: LmCheck(
        value: false,
        label: l10n.remindersMarkDone(reminder.title),
        onChanged: (_) => onDone(),
      ),
      title: Text(reminder.title),
      subtitle: Text(
        notes != null && notes.isNotEmpty
            ? notes
            : (reminder.clientId == null
                  ? l10n.remindersNoClient
                  : l10n.reminderOpenConversation),
      ),
      trailing: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (reminder.priority == ReminderPriority.high) ...[
            Icon(
              LucideIcons.flag,
              size: 14,
              color: context.lm.dangerText,
              semanticLabel: l10n.reminderPriorityHigh,
            ),
            const SizedBox(width: Insets.sm),
          ],
          ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 140),
            child: LmTag(
              _when(context),
              tone: tone,
              dot: tone != LmTone.neutral,
            ),
          ),
          // Snooze and the other actions, one tap away.
          LmButton(
            icon: LucideIcons.ellipsis,
            kind: LmButtonKind.ghost,
            tooltip: l10n.reminderActions,
            onPressed: onActions,
          ),
        ],
      ),
    );
  }
}
