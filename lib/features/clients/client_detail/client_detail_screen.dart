import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart' show ScrollCacheExtent;
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart' hide TextDirection;
import 'package:lucide_icons_flutter/lucide_icons.dart';

import '../../../core/format.dart';
import '../../../core/i18n/arb/app_localizations.dart';
import '../../../core/theme/app_dimens.dart';
import '../../../core/theme/app_theme.dart';
import '../../../data/models/client.dart';
import '../../chats/chat_providers.dart';
import '../../shared/live_call_badge.dart';
import '../../shared/lm.dart';
import '../../shared/skeletons.dart';
import '../../shared/widgets.dart';
import 'client_calls_card.dart';
import 'client_documents_card.dart';
import 'client_campaigns_card.dart';
import 'client_detail_providers.dart';
import 'client_notes_card.dart';
import 'client_orders_card.dart';
import 'client_phone_numbers_card.dart';
import 'client_profile_card.dart';
import 'client_recent_messages_card.dart';
import 'client_reminders_card.dart';
import 'client_scheduled_messages_card.dart';
import 'client_segments_card.dart';
import 'client_suppression_card.dart';
import 'client_team_card.dart';
import 'edit_client_name_sheet.dart';

/// Full contact profile, reached by tapping the client name in the chat header.
/// A collapsing brand hero carries the contact's identity and a primary
/// "open chat" action; a unified stat strip sits beneath it, and the CRM
/// sections are grouped (profile & team · activity · marketing & commerce) so
/// the long scroll reads as one system. Each section owns its own query and
/// loads independently.
///
/// The whole screen is a read-only preview: chatting is the only action on
/// mobile, and client management happens on the web portal.
class ClientDetailScreen extends ConsumerWidget {
  const ClientDetailScreen({
    super.key,
    required this.clientId,
    this.highlightNoteId,
  });
  final String clientId;

  /// Deep-link target (`/clients/:clientId?noteId=…` from mention/assignment
  /// notifications): once the notes card loads, scroll to and briefly
  /// highlight this note.
  final String? highlightNoteId;

  Future<void> _copy(BuildContext context, String text, String message) async {
    await Clipboard.setData(ClipboardData(text: text));
    if (!context.mounted) return;
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text(message)));
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final clientAsync = ref.watch(clientProvider(clientId));

    return Scaffold(
      body: clientAsync.when(
        loading: () => _LoadingScaffold(title: l10n.clientDetailTitle),
        error: (_, _) => _ErrorScaffold(
          title: l10n.clientDetailTitle,
          message: l10n.clientDetailLoadError,
          onRetry: () => ref.invalidate(clientProvider(clientId)),
        ),
        data: (client) {
          final groups = <({String title, List<Widget> cards})>[
            (
              title: l10n.clientDetailGroupProfile,
              cards: [
                ClientProfileCard(clientId: clientId),
                // Phone numbers on this unified profile (KAN-28) — primary plus
                // any numbers folded on by merging WhatsApp contacts. Self-hides
                // for phone-less (channel-only) contacts.
                ClientPhoneNumbersCard(clientId: clientId),
                ClientTeamCard(clientId: clientId),
              ],
            ),
            (
              title: l10n.clientDetailGroupActivity,
              cards: [
                ClientRemindersCard(clientId: clientId),
                ClientScheduledMessagesCard(clientId: clientId),
                ClientNotesCard(
                  clientId: clientId,
                  highlightNoteId: highlightNoteId,
                ),
                ClientRecentMessagesCard(clientId: clientId),
                ClientCallsCard(clientId: clientId),
                // KAN-177 — read-only Document Center preview.
                ClientDocumentsCard(clientId: clientId),
              ],
            ),
            (
              title: l10n.clientDetailGroupCommerce,
              cards: [
                ClientOrdersCard(clientId: clientId),
                ClientCampaignsCard(clientId: clientId),
                ClientSegmentsCard(clientId: clientId),
                ClientSuppressionCard(clientId: clientId),
              ],
            ),
          ];

          final children = <Widget>[
            _Hero(
              client: client,
              onCopyPhone: () {
                final phone = client.phoneNumber;
                if (phone != null) {
                  _copy(context, phone, l10n.messageCopied);
                }
              },
            ),
            const SizedBox(height: Insets.lg),
            _PrimaryAction(clientId: clientId),
            const SizedBox(height: Insets.sm),
            const _PreviewHint(),
            const SizedBox(height: Insets.lg),
            _StatCard(clientId: clientId, client: client),
          ];
          for (final g in groups) {
            children
              ..add(const SizedBox(height: Insets.xl))
              ..add(_SectionHeader(g.title))
              ..add(const SizedBox(height: Insets.md));
            for (var i = 0; i < g.cards.length; i++) {
              if (i > 0) children.add(const SizedBox(height: 14));
              children.add(g.cards[i]);
            }
          }

          // KAN-301 — per-workspace name: editable unless the API already
          // refused (field ACL) for this session.
          final canEditName = !ref.watch(clientNameEditForbiddenProvider);

          return Column(
            children: [
              LmPageBar(
                onBack: () =>
                    context.canPop() ? context.pop() : context.go('/clients'),
                actions: [
                  if (canEditName)
                    LmButton(
                      key: const ValueKey('client-edit-name'),
                      icon: LucideIcons.pencil,
                      kind: LmButtonKind.ghost,
                      tooltip: l10n.clientDetailEditName,
                      onPressed: () =>
                          showEditClientNameSheet(context, ref, client: client),
                    ),
                ],
              ),
              Expanded(
                child: CustomScrollView(
                  // A deep-linked note may live many cards below the fold;
                  // force every section to build up front so it exists to
                  // scroll/highlight instead of staying unbuilt beyond the
                  // default cache extent.
                  scrollCacheExtent: highlightNoteId != null
                      ? const ScrollCacheExtent.pixels(10000)
                      : null,
                  slivers: [
                    SliverPadding(
                      padding: const EdgeInsets.fromLTRB(
                        Insets.lg,
                        0,
                        Insets.lg,
                        Insets.xxxl,
                      ),
                      sliver: SliverList.list(children: children),
                    ),
                  ],
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}

// ── Hero ─────────────────────────────────────────────────────────────────────

/// The person at the top of the page, as the canvas draws it: a 56pt avatar,
/// the name, and one line saying where they stand (stage, source). The
/// copyable number sits under it.
class _Hero extends ConsumerWidget {
  const _Hero({required this.client, required this.onCopyPhone});

  final Client client;
  final VoidCallback onCopyPhone;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final lm = context.lm;

    final bundle = ref
        .watch(contactProfileBundleProvider(client.id))
        .asData
        ?.value;
    String? stageLabel;
    final stageId = bundle?.response.profile?.lifecycleStageId;
    if (stageId != null) {
      stageLabel = bundle!.stages
          .where((s) => s.id == stageId)
          .firstOrNull
          ?.label;
    }

    // Click-to-WhatsApp acquisition source ("Came from …").
    final ctwa = ref.watch(clientCtwaProvider(client.id)).asData?.value;
    final source = (ctwa != null && ctwa.isNotEmpty) ? ctwa.first.label : null;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            LmAvatar(initials: client.initials, size: 56),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    client.displayName,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: context.text.titleLarge,
                  ),
                  // KAN-301 — the customer's own WhatsApp name, shown when
                  // the workspace renamed them.
                  if (client.hasDistinctWhatsAppName)
                    Text(
                      l10n.clientDetailWhatsAppName(client.profileName!.trim()),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: context.text.bodyMedium?.copyWith(
                        color: lm.textSecondary,
                      ),
                    ),
                  if (client.phoneNumber != null)
                    _PhoneChip(phone: client.phoneNumber!, onCopy: onCopyPhone),
                  LiveCallBadge(clientId: client.id),
                ],
              ),
            ),
          ],
        ),
        if (stageLabel != null || source != null) ...[
          const SizedBox(height: Insets.md),
          Wrap(
            spacing: Insets.sm,
            runSpacing: Insets.xs,
            children: [
              if (stageLabel != null) LmTag(stageLabel, tone: LmTone.info),
              if (source != null) LmTag('${l10n.contactCameFrom} $source'),
            ],
          ),
        ],
      ],
    );
  }
}

/// Copyable phone line under the name.
class _PhoneChip extends StatelessWidget {
  const _PhoneChip({required this.phone, required this.onCopy});
  final String phone;
  final VoidCallback onCopy;

  @override
  Widget build(BuildContext context) {
    final lm = context.lm;
    return InkWell(
      onTap: onCopy,
      borderRadius: Radii.tag,
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 2),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              '+$phone',
              textDirection: TextDirection.ltr,
              style: AppTheme.monoStyle.copyWith(color: lm.textSecondary),
            ),
            const SizedBox(width: 6),
            Icon(LucideIcons.copy, size: 14, color: lm.textMuted),
          ],
        ),
      ),
    );
  }
}

// ── Primary action ───────────────────────────────────────────────────────────

/// The one clear primary action for a contact: jump into their conversation.
class _PrimaryAction extends StatelessWidget {
  const _PrimaryAction({required this.clientId});
  final String clientId;

  void _openConversation(BuildContext context) {
    // We usually arrive here from the chat, so returning there is a pop; from
    // any other entry point, navigate to the conversation instead.
    if (context.canPop()) {
      context.pop();
    } else {
      context.go('/chats/$clientId');
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return LmButton(
      label: l10n.clientDetailOpenChat,
      icon: LucideIcons.messageSquare,
      kind: LmButtonKind.primary,
      size: LmButtonSize.lg,
      tile: true,
      block: true,
      onPressed: () => _openConversation(context),
    );
  }
}

/// Small muted line telling the operator this screen is a read-only preview
/// and that client management lives on the web portal.
class _PreviewHint extends StatelessWidget {
  const _PreviewHint();

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Icon(
          Icons.visibility_outlined,
          size: 14,
          color: context.scheme.onSurfaceVariant,
        ),
        const SizedBox(width: 6),
        Flexible(
          child: Text(
            l10n.clientDetailPreviewHint,
            textAlign: TextAlign.center,
            style: context.text.labelSmall?.copyWith(
              color: context.scheme.onSurfaceVariant,
            ),
          ),
        ),
      ],
    );
  }
}

// ── Stat card ────────────────────────────────────────────────────────────────

/// Unified stat strip: joined date, last-message time, order count and the
/// (copyable) contact id, in one cohesive card rather than four loose tiles.
class _StatCard extends ConsumerWidget {
  const _StatCard({required this.clientId, required this.client});
  final String clientId;
  final Client client;

  String _joined(BuildContext context) {
    final raw = client.createdAt;
    final parsed = raw == null ? null : DateTime.tryParse(raw)?.toLocal();
    if (parsed == null) return '—';
    final locale = Localizations.localeOf(context).toString();
    return DateFormat.yMMMd(locale).format(parsed);
  }

  String _shortId(String id) => id.length > 14
      ? '${id.substring(0, 8)}…${id.substring(id.length - 4)}'
      : id;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final messages = ref.watch(clientRecentMessagesProvider(clientId));
    final orders = ref.watch(clientOrdersProvider(clientId));

    // Recent-messages endpoint returns oldest→newest; the last item is newest.
    final newest = messages.asData?.value.isNotEmpty == true
        ? messages.asData!.value.last.createdAtDate
        : null;

    final lineColor = context.scheme.outlineVariant;

    Widget statRow(List<Widget> cells) => IntrinsicHeight(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Expanded(child: cells[0]),
          VerticalDivider(width: 1, thickness: 1, color: lineColor),
          Expanded(child: cells[1]),
        ],
      ),
    );

    return Card(
      margin: EdgeInsets.zero,
      child: Column(
        children: [
          statRow([
            _StatCell(
              icon: Icons.event_available_outlined,
              label: l10n.clientDetailJoined,
              value: _joined(context),
            ),
            _StatCell(
              icon: Icons.chat_bubble_outline_rounded,
              label: l10n.clientDetailLastMessage,
              value: newest != null
                  ? Fmt.listTimestamp(context, newest)
                  : l10n.clientDetailNoMessages,
            ),
          ]),
          Divider(height: 1, thickness: 1, color: lineColor),
          statRow([
            _StatCell(
              icon: Icons.shopping_bag_outlined,
              label: l10n.ordersTitle,
              value: '${orders.asData?.value.length ?? 0}',
            ),
            _StatCell(
              icon: Icons.badge_outlined,
              label: l10n.clientDetailContactId,
              value: _shortId(client.id),
              onTap: () async {
                await Clipboard.setData(ClipboardData(text: client.id));
                if (context.mounted) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text(l10n.clientDetailCopiedId)),
                  );
                }
              },
            ),
          ]),
        ],
      ),
    );
  }
}

class _StatCell extends StatelessWidget {
  const _StatCell({
    required this.icon,
    required this.label,
    required this.value,
    this.onTap,
  });

  final IconData icon;
  final String label;
  final String value;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(
          horizontal: Insets.md,
          vertical: Insets.md,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Row(
              children: [
                Icon(icon, size: 14, color: context.scheme.onSurfaceVariant),
                const SizedBox(width: 6),
                Expanded(
                  child: Text(
                    label,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: context.text.labelSmall?.copyWith(
                      color: context.scheme.onSurfaceVariant,
                    ),
                  ),
                ),
                if (onTap != null)
                  Icon(
                    Icons.copy_rounded,
                    size: 13,
                    color: context.scheme.onSurfaceVariant,
                  ),
              ],
            ),
            const SizedBox(height: 6),
            Text(
              value,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: context.text.titleSmall?.copyWith(
                fontWeight: FontWeight.w700,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ── Section header ───────────────────────────────────────────────────────────

/// Small uppercase label that groups the CRM sections beneath it.
class _SectionHeader extends StatelessWidget {
  const _SectionHeader(this.title);
  final String title;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsetsDirectional.only(start: Insets.xs),
      child: Text(
        title,
        style: context.text.titleSmall?.copyWith(
          color: context.lm.textSecondary,
        ),
      ),
    );
  }
}

// ── Loading / error scaffolds ────────────────────────────────────────────────

class _LoadingScaffold extends StatelessWidget {
  const _LoadingScaffold({required this.title});
  final String title;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        LmPageBar(
          title: title,
          onBack: () =>
              context.canPop() ? context.pop() : context.go('/clients'),
        ),
        const Expanded(child: SkeletonList(count: 4)),
      ],
    );
  }
}

class _ErrorScaffold extends StatelessWidget {
  const _ErrorScaffold({
    required this.title,
    required this.message,
    required this.onRetry,
  });
  final String title;
  final String message;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        LmPageBar(
          title: title,
          onBack: () =>
              context.canPop() ? context.pop() : context.go('/clients'),
        ),
        Expanded(
          child: ErrorRetry(message: message, onRetry: onRetry),
        ),
      ],
    );
  }
}
