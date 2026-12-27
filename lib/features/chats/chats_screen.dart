import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

import '../../core/format.dart';
import '../../core/i18n/arb/app_localizations.dart';
import '../../core/theme/app_dimens.dart';
import '../../core/theme/app_theme.dart';
import '../../data/models/conversation.dart';
import '../../data/models/message.dart';
import '../../data/storage/last_read_store.dart';
import '../shared/lm.dart';
import '../shared/skeletons.dart';
import '../shared/widgets.dart';
import 'chat_list_logic.dart';
import 'chats_controller.dart';
import 'message_preview.dart';
import 'widgets/channel_indicator.dart';

/// The active top filter on the chats tab. Lives outside the screen so the
/// shell (and tests) can read it; the screen owns the chips that set it.
class ChatFilterNotifier extends Notifier<ChatFilter> {
  @override
  ChatFilter build() => ChatFilter.all;

  void set(ChatFilter filter) => state = filter;
}

final chatFilterProvider = NotifierProvider<ChatFilterNotifier, ChatFilter>(
  ChatFilterNotifier.new,
);

/// WhatsApp-style chats tab: All / Unread filter (server-side), pinned chats
/// on top, unread counts, delivery ticks; swipe or long-press a row to pin /
/// mark read. Pins and read cursors are per member and follow them across
/// devices.
class ChatsScreen extends ConsumerStatefulWidget {
  const ChatsScreen({super.key});

  @override
  ConsumerState<ChatsScreen> createState() => _ChatsScreenState();
}

class _ChatsScreenState extends ConsumerState<ChatsScreen> {
  final _scroll = ScrollController();

  @override
  void initState() {
    super.initState();
    _scroll.addListener(() {
      if (_scroll.position.pixels >= _scroll.position.maxScrollExtent - 320) {
        ref
            .read(
              chatsControllerProvider(ref.read(chatFilterProvider)).notifier,
            )
            .loadMore();
      }
    });
  }

  @override
  void dispose() {
    _scroll.dispose();
    super.dispose();
  }

  ChatsController get _active =>
      ref.read(chatsControllerProvider(ref.read(chatFilterProvider)).notifier);

  Future<void> _togglePin(Conversation conv) async {
    HapticFeedback.mediumImpact();
    final ok = await _active.togglePin(conv.clientId);
    if (!ok && mounted) {
      ScaffoldMessenger.of(context)
        ..hideCurrentSnackBar()
        ..showSnackBar(
          SnackBar(
            content: Text(AppLocalizations.of(context).inboxActionFailed),
          ),
        );
    }
  }

  Future<void> _markRead(Conversation conv) =>
      _active.markRead([conv.clientId]);

  Future<void> _showActions(Conversation conv, bool unread) async {
    final l10n = AppLocalizations.of(context);
    final pinned = conv.isPinned;
    HapticFeedback.selectionClick();
    final action = await showModalBottomSheet<_RowAction>(
      context: context,
      builder: (sheetContext) => SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ListTile(
              leading: InitialsAvatar(initials: conv.initials, radius: 20),
              title: Text(
                conv.displayName,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
              subtitle: conv.phoneNumber == null
                  ? null
                  : Text('+${conv.phoneNumber}'),
            ),
            const Divider(),
            ListTile(
              leading: Icon(pinned ? LucideIcons.pinOff : LucideIcons.pin),
              title: Text(pinned ? l10n.chatsUnpin : l10n.chatsPin),
              onTap: () => Navigator.pop(sheetContext, _RowAction.pin),
            ),
            if (unread)
              ListTile(
                leading: const Icon(LucideIcons.checkCheck),
                title: Text(l10n.chatsMarkRead),
                onTap: () => Navigator.pop(sheetContext, _RowAction.markRead),
              ),
            ListTile(
              leading: const Icon(LucideIcons.user),
              title: Text(l10n.chatsOpenProfile),
              onTap: () => Navigator.pop(sheetContext, _RowAction.profile),
            ),
            const SizedBox(height: Insets.sm),
          ],
        ),
      ),
    );
    if (!mounted || action == null) return;
    switch (action) {
      case _RowAction.pin:
        await _togglePin(conv);
      case _RowAction.markRead:
        await _markRead(conv);
      case _RowAction.profile:
        context.push('/clients/${conv.clientId}');
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final filter = ref.watch(chatFilterProvider);
    final state = ref.watch(chatsControllerProvider(filter));
    final controller = ref.read(chatsControllerProvider(filter).notifier);
    // The All list stays warm for its server-wide unread total (the chip).
    final allState = ref.watch(chatsControllerProvider(ChatFilter.all));
    final lastRead = ref.watch(lastReadStoreProvider);

    final unreadTotal =
        allState.unreadConversations ??
        state.unreadConversations ??
        countUnread(allState.items, lastRead);
    final rows = arrangeConversations(
      state.items,
      lastRead: lastRead,
      filter: filter,
    );

    return Column(
      children: [
        _FilterChips(
          filter: filter,
          unreadCount: unreadTotal,
          onChanged: (f) {
            HapticFeedback.selectionClick();
            ref.read(chatFilterProvider.notifier).set(f);
          },
        ),
        Expanded(
          child: _body(
            context,
            l10n,
            state,
            controller,
            rows,
            filter,
            lastRead,
          ),
        ),
      ],
    );
  }

  Widget _body(
    BuildContext context,
    AppLocalizations l10n,
    ChatsState state,
    ChatsController controller,
    List<Conversation> rows,
    ChatFilter filter,
    LastReadState lastRead,
  ) {
    if (state.loading) {
      return const SkeletonList(count: 8);
    }
    if (state.endpointMissing) {
      return ErrorRetry(
        onRetry: controller.refresh,
        message:
            'Chats are not available yet — the conversations endpoint is not deployed.',
      );
    }
    if (state.error != null && state.items.isEmpty) {
      return ErrorRetry(onRetry: controller.refresh);
    }
    if (rows.isEmpty) {
      final allCaughtUp = filter == ChatFilter.unread;
      return RefreshIndicator(
        onRefresh: controller.refresh,
        child: LayoutBuilder(
          builder: (context, constraints) => SingleChildScrollView(
            physics: const AlwaysScrollableScrollPhysics(),
            child: ConstrainedBox(
              constraints: BoxConstraints(minHeight: constraints.maxHeight),
              child: allCaughtUp
                  ? EmptyState(
                      title: l10n.chatsNoUnreadTitle,
                      message: l10n.chatsNoUnreadBody,
                      icon: LucideIcons.checkCheck,
                    )
                  : EmptyState(
                      title: l10n.chatsEmpty,
                      message: l10n.searchClients,
                      icon: LucideIcons.inbox,
                    ),
            ),
          ),
        ),
      );
    }

    return RefreshIndicator(
      onRefresh: controller.refresh,
      child: ListView.separated(
        controller: _scroll,
        padding: EdgeInsets.only(
          bottom: Insets.lg + MediaQuery.paddingOf(context).bottom,
        ),
        itemCount: rows.length + (state.hasMore ? 1 : 0),
        separatorBuilder: (_, _) =>
            Divider(height: 1, color: context.lm.border),
        itemBuilder: (context, i) {
          if (i >= rows.length) {
            return const Padding(
              padding: EdgeInsets.all(Insets.lg),
              child: Center(
                child: SizedBox(
                  width: 22,
                  height: 22,
                  child: CircularProgressIndicator(strokeWidth: 2.4),
                ),
              ),
            );
          }
          final conv = rows[i];
          final unread = conversationIsUnread(conv, lastRead);
          return _SwipeActions(
            key: ValueKey(conv.clientId),
            pinned: conv.isPinned,
            onPin: () => _togglePin(conv),
            onMore: () => _showActions(conv, unread),
            child: ColoredBox(
              color: context.lm.surface,
              child: ChatRow(
                conversation: conv,
                unreadCount: unreadBadgeCount(conv, lastRead),
                onTap: () => context.push('/chats/${conv.clientId}'),
                onLongPress: () => _showActions(conv, unread),
              ),
            ),
          );
        },
      ),
    );
  }
}

enum _RowAction { pin, markRead, profile }

/// Horizontal swipe affordances, WhatsApp-style: start→end reveals Pin /
/// Unpin, end→start reveals More. The row never actually dismisses —
/// `confirmDismiss` runs the action and returns false so the row springs
/// back in place.
class _SwipeActions extends StatelessWidget {
  const _SwipeActions({
    super.key,
    required this.pinned,
    required this.onPin,
    required this.onMore,
    required this.child,
  });

  final bool pinned;
  final VoidCallback onPin;
  final VoidCallback onMore;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Dismissible(
      key: key!,
      dismissThresholds: const {
        DismissDirection.startToEnd: 0.3,
        DismissDirection.endToStart: 0.3,
      },
      confirmDismiss: (direction) async {
        if (direction == DismissDirection.startToEnd) {
          onPin();
        } else {
          onMore();
        }
        return false;
      },
      background: _SwipeBackground(
        alignment: AlignmentDirectional.centerStart,
        color: context.lm.inverse,
        icon: pinned ? LucideIcons.pinOff : LucideIcons.pin,
        label: pinned ? l10n.chatsUnpin : l10n.chatsPin,
      ),
      secondaryBackground: _SwipeBackground(
        alignment: AlignmentDirectional.centerEnd,
        color: context.lm.inverse,
        icon: LucideIcons.ellipsis,
        label: l10n.chatsMoreActions,
      ),
      child: child,
    );
  }
}

class _SwipeBackground extends StatelessWidget {
  const _SwipeBackground({
    required this.alignment,
    required this.color,
    required this.icon,
    required this.label,
  });

  final AlignmentGeometry alignment;
  final Color color;
  final IconData icon;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Container(
      color: color,
      alignment: alignment,
      padding: const EdgeInsets.symmetric(horizontal: Insets.xxl),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, color: context.lm.onInverse, size: 20),
          const SizedBox(height: Insets.xs),
          Text(
            label,
            style: context.text.labelSmall?.copyWith(
              color: context.lm.onInverse,
            ),
          ),
        ],
      ),
    );
  }
}

/// "All / Unread N" pills under the Chats title.
class _FilterChips extends StatelessWidget {
  const _FilterChips({
    required this.filter,
    required this.unreadCount,
    required this.onChanged,
  });

  final ChatFilter filter;
  final int unreadCount;
  final ValueChanged<ChatFilter> onChanged;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Padding(
      padding: const EdgeInsets.fromLTRB(Insets.lg, 0, Insets.lg, Insets.md),
      child: Row(
        children: [
          FilterPill(
            label: l10n.chatsFilterAll,
            selected: filter == ChatFilter.all,
            onTap: () => onChanged(ChatFilter.all),
          ),
          const SizedBox(width: Insets.sm),
          FilterPill(
            label: l10n.chatsFilterUnread,
            count: unreadCount > 0 ? unreadCount : null,
            selected: filter == ChatFilter.unread,
            onTap: () => onChanged(ChatFilter.unread),
          ),
        ],
      ),
    );
  }
}

/// A filter chip of the Inbox (`.lm-chip`), with an optional count.
class FilterPill extends StatelessWidget {
  const FilterPill({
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
  Widget build(BuildContext context) =>
      LmChip(label: label, selected: selected, onTap: onTap, count: count);
}

/// One conversation row: large avatar, bold name, two-line preview, time on
/// the end side, a green unread-count badge and/or a pin glyph under it, and
/// WhatsApp-style delivery ticks for outbound last messages.
class ChatRow extends StatelessWidget {
  const ChatRow({
    super.key,
    required this.conversation,
    required this.unreadCount,
    required this.onTap,
    this.onLongPress,
  });

  static const double avatarRadius = 27;

  final Conversation conversation;

  /// 0 = read; otherwise printed in the green badge.
  final int unreadCount;
  final VoidCallback onTap;
  final VoidCallback? onLongPress;

  bool get unread => unreadCount > 0;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final conv = conversation;
    final preview = messagePreview(
      context,
      conv.lastMessageType,
      conv.lastMessageBody,
      direction: conv.lastMessageDirection,
    );
    final when = conv.lastMessageAtDate;
    final outbound = conv.lastMessageDirection == MessageDirection.outbound;
    final channel = conv.lastMessageChannelType;
    final lm = context.lm;
    final muted = lm.textSecondary;

    return InkWell(
      onTap: onTap,
      onLongPress: onLongPress,
      child: Padding(
        padding: const EdgeInsets.symmetric(
          horizontal: Insets.lg,
          vertical: 14,
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            _Face(initials: conv.initials, channel: channel ?? 'whatsapp'),
            const SizedBox(width: 18),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          conv.displayName,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          // Script-driven bidi order, but keep the name on
                          // the row's start edge (an RTL name would otherwise
                          // hug the time column).
                          textDirection: Fmt.textDirectionFor(conv.displayName),
                          textAlign:
                              Directionality.of(context) == TextDirection.rtl
                              ? TextAlign.right
                              : TextAlign.left,
                          style: context.text.bodyMedium?.copyWith(
                            fontWeight: unread
                                ? FontWeight.w600
                                : FontWeight.w500,
                          ),
                        ),
                      ),
                      if (when != null) ...[
                        const SizedBox(width: Insets.sm),
                        Text(
                          Fmt.listTimestamp(context, when),
                          style: context.text.bodySmall?.copyWith(
                            color: lm.textMuted,
                          ),
                        ),
                      ],
                    ],
                  ),
                  Row(
                    children: [
                      if (outbound) ...[
                        DeliveryTicks(
                          status: conv.lastMessageStatus,
                          color: lm.textMuted,
                        ),
                        const SizedBox(width: 6),
                      ],
                      Expanded(
                        child: Text(
                          preview,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          textDirection: Fmt.textDirectionFor(preview),
                          style: context.text.bodyMedium?.copyWith(
                            color: unread ? lm.text : muted,
                            fontWeight: unread
                                ? FontWeight.w500
                                : FontWeight.w400,
                          ),
                        ),
                      ),
                      if (unread) ...[
                        const SizedBox(width: Insets.sm),
                        UnreadBadge(count: unreadCount),
                      ],
                      if (conv.isPinned) ...[
                        const SizedBox(width: Insets.xs),
                        Icon(
                          LucideIcons.pin,
                          size: 14,
                          color: lm.textMuted,
                          semanticLabel: l10n.chatsPinned,
                        ),
                      ],
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// `.lm-face`: the avatar with the channel of the last message on its
/// bottom corner.
class _Face extends StatelessWidget {
  const _Face({required this.initials, required this.channel});

  final String initials;
  final String channel;

  @override
  Widget build(BuildContext context) {
    final lm = context.lm;
    return SizedBox(
      width: 36,
      height: 36,
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          LmAvatar(initials: initials, size: 36),
          PositionedDirectional(
            bottom: -4,
            end: -8,
            child: Container(
              width: 20,
              height: 20,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: lm.surface,
                shape: BoxShape.circle,
                border: Border.all(color: lm.border),
              ),
              child: Icon(
                channelIcon(channel),
                size: 11,
                color: lm.textSecondary,
                semanticLabel: channelLabel(
                  AppLocalizations.of(context),
                  channel,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// WhatsApp-style green count pill ("3", "99+").
class UnreadBadge extends StatelessWidget {
  const UnreadBadge({super.key, required this.count});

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
        color: lm.brand,
        borderRadius: BorderRadius.circular(Radii.pill),
      ),
      child: Text(
        count > 99 ? '99+' : '$count',
        style: context.text.labelSmall?.copyWith(
          height: 1,
          fontWeight: FontWeight.w600,
          color: lm.onBrand,
        ),
      ),
    );
  }
}

/// Delivery state of the last outbound message, for the list preview.
class DeliveryTicks extends StatelessWidget {
  const DeliveryTicks({super.key, required this.status, required this.color});

  final MessageStatus? status;
  final Color color;

  @override
  Widget build(BuildContext context) {
    final lm = context.lm;
    switch (status) {
      case MessageStatus.read:
        return Icon(LucideIcons.checkCheck, size: 14, color: lm.brandText);
      case MessageStatus.delivered:
        return Icon(LucideIcons.checkCheck, size: 14, color: color);
      case MessageStatus.failed:
        return Icon(LucideIcons.circleAlert, size: 14, color: lm.dangerText);
      case MessageStatus.sent:
      case MessageStatus.received:
      case null:
        return Icon(LucideIcons.check, size: 14, color: color);
    }
  }
}
