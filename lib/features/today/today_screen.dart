import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart' hide TextDirection;
import 'package:lucide_icons_flutter/lucide_icons.dart';

import '../../core/format.dart';
import '../../core/i18n/arb/app_localizations.dart';
import '../../core/theme/app_dimens.dart';
import '../../core/theme/app_theme.dart';
import '../../data/models/conversation.dart';
import '../../data/models/reminder.dart';
import '../../data/storage/last_read_store.dart';
import '../chats/chat_list_logic.dart';
import '../chats/chats_controller.dart';
import '../chats/chats_screen.dart';
import '../chats/message_preview.dart';
import '../reminders/reminders_controller.dart';
import '../shared/lm.dart';
import '../shared/skeletons.dart';
import '../shared/widgets.dart';
import '../shell/home_shell.dart';

/// How many waiting chats Today lists before pointing at the Inbox.
const todayChatLimit = 5;

/// Today: the things that need the signed-in member now, in one card. Chats
/// with unread messages come first, then overdue reminders, then the ones
/// due today. Each row carries its own action.
class TodayScreen extends ConsumerWidget {
  const TodayScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final lm = context.lm;
    final chats = ref.watch(chatsControllerProvider(ChatFilter.unread));
    final reminders = ref.watch(remindersControllerProvider);
    final lastRead = ref.watch(lastReadStoreProvider);

    Future<void> refresh() => Future.wait([
      ref.read(chatsControllerProvider(ChatFilter.unread).notifier).refresh(),
      ref.read(remindersControllerProvider.notifier).refresh(),
    ]);

    final firstLoad =
        (chats.loading && chats.items.isEmpty) ||
        (reminders.loading && reminders.items.isEmpty);
    if (firstLoad) return const SkeletonList(count: 5);

    final chatsFailed = chats.error != null && chats.items.isEmpty;
    final remindersFailed = reminders.error != null && reminders.items.isEmpty;
    if (chatsFailed && remindersFailed) return ErrorRetry(onRetry: refresh);

    final waiting = arrangeConversations(
      chats.items,
      lastRead: lastRead,
      filter: ChatFilter.unread,
    );
    final waitingTotal = chats.unreadConversations ?? waiting.length;
    final shown = waiting.take(todayChatLimit).toList();
    final overdue = reminders.overdue;
    final dueToday = reminders.dueToday;
    final total = waitingTotal + overdue.length + dueToday.length;

    final rows = <Widget>[
      for (final conv in shown) _WaitingRow(conversation: conv),
      for (final r in overdue) _ReminderRow(reminder: r, overdue: true),
      for (final r in dueToday) _ReminderRow(reminder: r, overdue: false),
    ];

    return RefreshIndicator(
      onRefresh: refresh,
      child: ListView(
        padding: const EdgeInsets.fromLTRB(Insets.lg, 0, Insets.lg, Insets.xxl),
        children: [
          // With one source missing the count would be wrong, so say nothing.
          if (total > 0 || !(chatsFailed || remindersFailed))
            Padding(
              padding: const EdgeInsets.only(bottom: Insets.lg),
              child: Text(
                total == 0 ? l10n.todayNothing : l10n.todayCount(total),
                style: context.text.bodyMedium?.copyWith(
                  color: lm.textSecondary,
                ),
              ),
            ),
          if (rows.isNotEmpty) ...[
            LmCard(
              children: [
                for (final (i, row) in rows.indexed)
                  DecoratedBox(
                    decoration: BoxDecoration(
                      border: i == 0
                          ? null
                          : Border(top: BorderSide(color: lm.border)),
                    ),
                    child: row,
                  ),
              ],
            ),
          ],
          if (waitingTotal > shown.length) ...[
            const SizedBox(height: Insets.lg),
            Align(
              alignment: AlignmentDirectional.centerStart,
              child: LmButton(
                label: l10n.todayMoreChats(waitingTotal - shown.length),
                onPressed: () {
                  ref.read(chatFilterProvider.notifier).set(ChatFilter.unread);
                  StatefulNavigationShell.of(context).goBranch(HomeTab.chats);
                },
              ),
            ),
          ],
          if (chatsFailed || remindersFailed) ...[
            if (rows.isNotEmpty) const SizedBox(height: Insets.lg),
            LmAlert(
              icon: LucideIcons.circleAlert,
              tone: LmTone.warning,
              child: Text(
                chatsFailed ? l10n.todayChatsFailed : l10n.todayRemindersFailed,
              ),
            ),
          ],
        ],
      ),
    );
  }
}

/// A Today row: a leading mark, two lines, and the row's actions on a line
/// of their own, aligned with the text.
class _TodayRow extends StatelessWidget {
  const _TodayRow({
    required this.leading,
    required this.title,
    required this.subtitle,
    required this.actions,
  });

  final Widget leading;
  final String title;
  final String subtitle;
  final List<Widget> actions;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: Insets.lg, vertical: 14),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(width: 36, child: Center(child: leading)),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: context.text.titleSmall,
                ),
                Text(
                  subtitle,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  textDirection: Fmt.textDirectionFor(subtitle),
                  style: context.text.bodyMedium?.copyWith(
                    color: context.lm.textSecondary,
                  ),
                ),
                const SizedBox(height: Insets.md),
                Wrap(
                  spacing: Insets.sm,
                  runSpacing: Insets.sm,
                  children: actions,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _WaitingRow extends StatelessWidget {
  const _WaitingRow({required this.conversation});

  final Conversation conversation;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final conv = conversation;
    final when = conv.lastMessageAtDate;
    final preview = messagePreview(
      context,
      conv.lastMessageType,
      conv.lastMessageBody,
      direction: conv.lastMessageDirection,
    );
    return _TodayRow(
      leading: LmAvatar(initials: conv.initials),
      title: l10n.todayWaiting(conv.displayName),
      subtitle: when == null
          ? preview
          : '${Fmt.listTimestamp(context, when)} · $preview',
      actions: [
        LmButton(
          label: l10n.todayReply,
          kind: LmButtonKind.primary,
          onPressed: () => context.push('/chats/${conv.clientId}'),
        ),
      ],
    );
  }
}

class _ReminderRow extends ConsumerWidget {
  const _ReminderRow({required this.reminder, required this.overdue});

  final Reminder reminder;
  final bool overdue;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final locale = Localizations.localeOf(context).toString();
    final due = reminder.dueAtDate;
    final time = DateFormat.jm(locale).format(due);
    final subtitle = overdue
        ? l10n.todayDueOn(Fmt.listTimestamp(context, due))
        : l10n.todayDueAt(time);
    final clientId = reminder.clientId;
    return _TodayRow(
      leading: LmBadge(
        LucideIcons.clock,
        tone: overdue ? LmTone.danger : LmTone.warning,
      ),
      title: reminder.title,
      subtitle: subtitle,
      actions: [
        if (clientId != null)
          LmButton(
            label: l10n.todayOpenChat,
            onPressed: () => context.push(
              reminder.messageId == null
                  ? '/chats/$clientId'
                  : '/chats/$clientId?messageId=${reminder.messageId}',
            ),
          ),
        LmButton(
          label: l10n.todayDone,
          icon: LucideIcons.check,
          kind: clientId == null ? LmButtonKind.normal : LmButtonKind.ghost,
          onPressed: () async {
            final messenger = ScaffoldMessenger.of(context);
            final ok = await ref
                .read(remindersControllerProvider.notifier)
                .complete(reminder.id);
            messenger.showSnackBar(
              SnackBar(
                content: Text(
                  ok ? l10n.reminderCompleted : l10n.reminderActionFailed,
                ),
              ),
            );
          },
        ),
      ],
    );
  }
}
