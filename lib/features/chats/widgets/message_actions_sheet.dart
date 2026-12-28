import 'dart:async';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:share_plus/share_plus.dart';

import '../../../core/format.dart';
import '../../../core/i18n/arb/app_localizations.dart';
import '../../../core/mime.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_dimens.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/providers.dart';
import '../../../data/models/client.dart';
import '../../../data/models/message.dart';
import '../../shared/lm.dart';
import '../../shared/member_permissions.dart';
import '../../shared/widgets.dart';
import '../chat_providers.dart';
import '../chats_controller.dart';
import '../message_preview.dart';
import '../thread_controller.dart';
import 'create_reminder_sheet.dart';
import 'message_note_sheet.dart';

enum _MessageAction {
  copy,
  forward,
  share,
  createReminder,
  addNote,
  deleteForMe,
  deleteForEveryone,
  tryAgain,
  editAgain,
  discard,
  sendTemplate,
}

/// Emoji picked from the quick-reaction row; [emoji] null means "remove the
/// current reaction".
class _ReactionChoice {
  const _ReactionChoice(this.emoji);
  final String? emoji;
}

/// WhatsApp's default quick-reaction palette (mirrors the portal).
const _quickReactions = ['👍', '❤️', '😂', '😮', '😢', '🙏'];

/// What the chat screen tells the sheet about the conversation the pressed
/// message sits in. The defaults describe a chat the sheet knows nothing
/// about: the window counts as open and nothing can be sent from the sheet.
class MessageActionsHost {
  const MessageActionsHost({
    this.windowOpen = true,
    this.retryTo,
    this.clientName,
    this.onEditAgain,
    this.onSendTemplate,
    this.onSent,
  });

  /// WhatsApp's 24-hour reply window. When closed, reactions are not offered
  /// and a client message explains why and offers a template.
  final bool windowOpen;

  /// The WhatsApp number the composer sends to; null when this thread has no
  /// WhatsApp composer (another channel, or a contact with no number), so a
  /// message that was not sent cannot be sent again from here.
  final String? retryTo;

  /// The client's name, for the two explanations. Null or empty leaves it out.
  final String? clientName;

  /// Puts a text back in the composer for editing.
  final void Function(String text)? onEditAgain;

  /// Opens the template picker.
  final VoidCallback? onSendTemplate;

  /// Called after the sheet sent something, so the thread can scroll to it.
  final VoidCallback? onSent;
}

/// Which of the three drawn sheets a message gets.
enum MessageActionsMode { normal, notSent, closed }

/// Everything the sheet offers for one message. Worked out apart from the
/// widgets so the rules can be tested without building a sheet.
class MessageActionSet {
  const MessageActionSet({
    required this.mode,
    required this.text,
    required this.canReact,
    required this.canCopy,
    required this.canForward,
    required this.canShare,
    required this.canCreateReminder,
    required this.canAddNote,
    required this.canDeleteForMe,
    required this.canDeleteForEveryone,
    required this.canTryAgain,
    required this.canEditAgain,
    required this.canDiscard,
    required this.canSendTemplate,
    required this.showDelivery,
  });

  /// [permissions] is the member's permission map (null while unknown, which
  /// [memberCan] treats as allowed, as everywhere else in the app).
  factory MessageActionSet.of(
    Message message, {
    required Map<String, bool>? permissions,
    MessageActionsHost host = const MessageActionsHost(),
    bool unsentTypedText = false,
  }) {
    final text = messageActionText(message);
    // Optimistic bubbles carry a synthetic `temp_` id the API doesn't know.
    final isPersisted = !message.id.startsWith('temp_');
    // Reactions are WhatsApp-only: the API rejects them on IG/Messenger rows
    // (audit D7); null channelType = legacy WhatsApp row.
    final isWhatsApp =
        message.channelType == null || message.channelType == 'whatsapp';
    final notSent =
        message.isOutbound && message.status == MessageStatus.failed;
    final closed =
        !notSent &&
        !host.windowOpen &&
        !message.isOutbound &&
        !message.isDeleted &&
        isWhatsApp;
    // Sending again needs the words and somewhere to send them: a text the
    // member typed that never reached the server ([unsentTypedText], which
    // the thread controller knows; a template's bubble is a text row too), on
    // a thread with an open WhatsApp composer.
    final canResend =
        notSent &&
        unsentTypedText &&
        !isPersisted &&
        message.messageType == MessageType.text &&
        text != null &&
        host.retryTo != null &&
        host.windowOpen;
    // Reminder/note creation anchors to the message id, so it needs a
    // persisted, not-deleted row. Neither is offered on a message that was
    // never sent.
    final canAnnotate = isPersisted && !message.isDeleted && !notSent;
    return MessageActionSet(
      mode: notSent
          ? MessageActionsMode.notSent
          : closed
          ? MessageActionsMode.closed
          : MessageActionsMode.normal,
      text: text,
      canReact:
          !message.isOutbound &&
          !message.isDeleted &&
          isWhatsApp &&
          host.windowOpen,
      canCopy: text != null,
      canForward: !notSent && (message.hasMedia || text != null),
      canShare: !notSent && (message.hasMedia || text != null),
      // Each of these is a permission the server enforces; an action the
      // member lacks is left out rather than offered and then refused.
      canCreateReminder:
          canAnnotate && memberCan(permissions, PermissionKeys.messageReminder),
      canAddNote:
          canAnnotate && memberCan(permissions, PermissionKeys.messageNote),
      canDeleteForMe:
          isPersisted &&
          memberCan(permissions, PermissionKeys.messageDeleteForMe),
      canDeleteForEveryone:
          isPersisted &&
          message.isOutbound &&
          !message.isDeleted &&
          memberCan(permissions, PermissionKeys.messageDeleteForEveryone),
      canTryAgain: canResend,
      canEditAgain: canResend && host.onEditAgain != null,
      // A bubble that never reached the server is only on this phone.
      canDiscard: notSent && !isPersisted,
      canSendTemplate: closed && host.onSendTemplate != null,
      showDelivery:
          message.isOutbound && isPersisted && !notSent && !message.isDeleted,
    );
  }

  final MessageActionsMode mode;

  /// Text worth copying, sharing or forwarding; null when there is none.
  final String? text;
  final bool canReact;
  final bool canCopy;
  final bool canForward;
  final bool canShare;
  final bool canCreateReminder;
  final bool canAddNote;
  final bool canDeleteForMe;
  final bool canDeleteForEveryone;
  final bool canTryAgain;
  final bool canEditAgain;
  final bool canDiscard;
  final bool canSendTemplate;

  /// The "Delivery" line: how far one of your own messages got.
  final bool showDelivery;

  /// Nothing to do with this message: the sheet does not open.
  bool get isEmpty =>
      !canReact &&
      !canCopy &&
      !canForward &&
      !canShare &&
      !canCreateReminder &&
      !canAddNote &&
      !canDeleteForMe &&
      !canDeleteForEveryone &&
      !canTryAgain &&
      !canEditAgain &&
      !canDiscard &&
      !canSendTemplate;
}

/// Long-press actions for a chat bubble, as the canvas draws them: the
/// pressed message stays lit above a sheet holding the reactions, a row of
/// large tiles for the common actions, and a list of the rest.
///
/// A message that was not sent gets the reason, "Try again" and a shorter
/// list; a client message outside the 24-hour window gets the reason and
/// "Send a template" in place of the reactions. A message that offers
/// nothing does not open the sheet.
Future<void> showMessageActions(
  BuildContext context,
  WidgetRef ref, {
  required Message message,
  required ThreadKey threadKey,
  MessageActionsHost host = const MessageActionsHost(),
}) async {
  final permissions = ref.read(memberPermissionsProvider).asData?.value;
  final set = MessageActionSet.of(
    message,
    permissions: permissions,
    host: host,
    unsentTypedText: ref
        .read(threadControllerProvider(threadKey).notifier)
        .isUnsentTypedText(message.id),
  );
  if (set.isEmpty) return;
  final text = set.text;

  HapticFeedback.mediumImpact();
  final l10n = AppLocalizations.of(context);
  final messenger = ScaffoldMessenger.of(context);

  final action = await showModalBottomSheet<Object>(
    context: context,
    // The sheet draws its own surface so the pressed message can sit above
    // it, on the scrim.
    isScrollControlled: true,
    showDragHandle: false,
    backgroundColor: Colors.transparent,
    elevation: 0,
    shape: const RoundedRectangleBorder(),
    builder: (_) =>
        MessageActionsSheet(message: message, actions: set, host: host),
  );
  if (action == null || !context.mounted) return;

  if (action is _ReactionChoice) {
    final ok = await ref
        .read(threadControllerProvider(threadKey).notifier)
        .sendReaction(message.id, action.emoji);
    if (!ok) {
      messenger.showSnackBar(SnackBar(content: Text(l10n.reactionFailed)));
    }
    return;
  }

  switch (action as _MessageAction) {
    case _MessageAction.copy:
      await Clipboard.setData(ClipboardData(text: text!));
      messenger.showSnackBar(SnackBar(content: Text(l10n.messageCopied)));
    case _MessageAction.share:
      await _share(ref, messenger, l10n, message, text);
    case _MessageAction.forward:
      final client = await showModalBottomSheet<Client>(
        context: context,
        isScrollControlled: true,
        builder: (_) =>
            _ForwardClientSheet(excludeClientId: threadKey.clientId),
      );
      if (client == null) return;
      await _forward(ref, messenger, l10n, message, text, threadKey, client);
    case _MessageAction.createReminder:
      await showCreateReminderSheet(
        context,
        ref,
        message: message,
        clientId: threadKey.clientId,
      );
    case _MessageAction.addNote:
      await showMessageNoteSheet(context, ref, message: message);
    case _MessageAction.tryAgain:
      // Not awaited: the new bubble shows at once and reports its own result.
      unawaited(
        ref
            .read(threadControllerProvider(threadKey).notifier)
            .retryText(message.id, host.retryTo!, text!),
      );
      host.onSent?.call();
    case _MessageAction.editAgain:
      // The composer takes the words first; only then does the bubble go.
      host.onEditAgain!(text!);
      ref
          .read(threadControllerProvider(threadKey).notifier)
          .discardUnsent(message.id);
    case _MessageAction.discard:
      ref
          .read(threadControllerProvider(threadKey).notifier)
          .discardUnsent(message.id);
    case _MessageAction.sendTemplate:
      host.onSendTemplate!();
    case _MessageAction.deleteForMe:
    case _MessageAction.deleteForEveryone:
      final forEveryone = action == _MessageAction.deleteForEveryone;
      final confirmed = await showDialog<bool>(
        context: context,
        builder: (dialogCtx) => AlertDialog(
          title: Text(l10n.deleteMessageTitle),
          content: Text(
            forEveryone
                ? l10n.deleteForEveryoneConfirm
                : l10n.deleteForMeConfirm,
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(dialogCtx, false),
              child: Text(l10n.cancel),
            ),
            TextButton(
              onPressed: () => Navigator.pop(dialogCtx, true),
              style: TextButton.styleFrom(foregroundColor: AppColors.ember),
              child: Text(l10n.deleteConfirmAction),
            ),
          ],
        ),
      );
      if (confirmed != true) return;
      final controller = ref.read(threadControllerProvider(threadKey).notifier);
      final ok = forEveryone
          ? await controller.deleteForEveryone(message.id)
          : await controller.deleteForMe(message.id);
      if (!ok) {
        messenger.showSnackBar(
          SnackBar(content: Text(l10n.deleteMessageFailed)),
        );
      }
  }
}

/// The sheet itself: the pressed message, then the surface with the actions.
/// Pops with the reaction or action picked; [showMessageActions] carries it
/// out.
class MessageActionsSheet extends StatelessWidget {
  const MessageActionsSheet({
    super.key,
    required this.message,
    required this.actions,
    this.host = const MessageActionsHost(),
  });

  final Message message;
  final MessageActionSet actions;
  final MessageActionsHost host;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final lm = context.lm;
    final a = actions;
    void pick(Object choice) => Navigator.pop(context, choice);
    final name = (host.clientName ?? '').trim();
    final media = message.hasMedia;

    final tiles = <Widget>[
      if (a.canCopy && !media)
        _QuickTile(
          icon: LucideIcons.copy,
          label: l10n.messageActionCopy,
          onTap: () => pick(_MessageAction.copy),
        ),
      if (a.canForward)
        _QuickTile(
          icon: LucideIcons.forward,
          label: l10n.messageActionForward,
          onTap: () => pick(_MessageAction.forward),
        ),
      if (a.canShare)
        _QuickTile(
          icon: LucideIcons.share,
          label: l10n.messageActionShare,
          onTap: () => pick(_MessageAction.share),
        ),
    ];
    final notSent = a.mode == MessageActionsMode.notSent;

    final rows = <Widget>[
      if (a.canEditAgain)
        _ActionRow(
          icon: LucideIcons.pencil,
          label: l10n.messageActionEditAgain,
          onTap: () => pick(_MessageAction.editAgain),
        ),
      // A caption, or the words of a message that was not sent: both are
      // copied from the list, where the canvas puts them.
      if (a.canCopy && (media || notSent))
        _ActionRow(
          icon: LucideIcons.copy,
          // A voice note's words are its transcription, not a caption.
          label: message.mediaCaption != null
              ? l10n.messageActionCopyCaption
              : l10n.messageActionCopy,
          onTap: () => pick(_MessageAction.copy),
        ),
      if (a.canCreateReminder)
        _ActionRow(
          icon: LucideIcons.clock,
          label: l10n.messageActionRemind,
          onTap: () => pick(_MessageAction.createReminder),
        ),
      if (a.canAddNote)
        _ActionRow(
          icon: LucideIcons.stickyNote,
          label: l10n.messageActionTeamNote,
          onTap: () => pick(_MessageAction.addNote),
        ),
      if (a.showDelivery)
        _ActionRow(
          icon: LucideIcons.checkCheck,
          label: l10n.messageActionDelivery,
          end: _statusLabel(l10n, message.status),
        ),
      if (a.canDiscard)
        _ActionRow(
          icon: LucideIcons.trash2,
          label: l10n.messageActionDelete,
          danger: true,
          onTap: () => pick(_MessageAction.discard),
        ),
      if (a.canDeleteForMe)
        _ActionRow(
          icon: LucideIcons.trash2,
          label: l10n.messageActionDeleteForMe,
          danger: true,
          onTap: () => pick(_MessageAction.deleteForMe),
        ),
      if (a.canDeleteForEveryone)
        _ActionRow(
          icon: LucideIcons.trash2,
          label: l10n.messageActionDeleteForEveryone,
          danger: true,
          onTap: () => pick(_MessageAction.deleteForEveryone),
        ),
    ];

    final sheet = Material(
      color: lm.surfaceRaised,
      shape: const RoundedRectangleBorder(borderRadius: Radii.sheet),
      clipBehavior: Clip.antiAlias,
      child: SingleChildScrollView(
        // The surface runs to the bottom edge, under the home indicator.
        padding: EdgeInsets.only(
          bottom: MediaQuery.paddingOf(context).bottom + Insets.lg,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Center(
              child: Semantics(
                button: true,
                label: l10n.messageActionsClose,
                child: InkWell(
                  key: const Key('message-actions-close'),
                  onTap: () => Navigator.pop(context),
                  customBorder: const StadiumBorder(),
                  child: SizedBox(
                    width: 96,
                    height: 32,
                    child: Center(
                      child: Container(
                        width: 36,
                        height: 4,
                        decoration: BoxDecoration(
                          color: lm.borderStrong,
                          borderRadius: BorderRadius.circular(Radii.pill),
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ),
            if (notSent)
              _Section(
                child: _Why(
                  tone: LmTone.danger,
                  icon: LucideIcons.circleAlert,
                  body: name.isEmpty
                      ? l10n.messageNotSentWhy
                      : l10n.messageNotSentWhyName(name),
                ),
              ),
            if (a.mode == MessageActionsMode.closed)
              _Section(
                child: _Why(
                  tone: LmTone.warning,
                  icon: LucideIcons.clock,
                  title: l10n.messageClosedTitle,
                  body: name.isEmpty
                      ? l10n.messageClosedBody
                      : l10n.messageClosedBodyName(name),
                ),
              ),
            if (a.canTryAgain)
              _Section(
                child: LmButton(
                  label: l10n.messageActionTryAgain,
                  icon: LucideIcons.rotateCw,
                  kind: LmButtonKind.primary,
                  tile: true,
                  block: true,
                  onPressed: () => pick(_MessageAction.tryAgain),
                ),
              ),
            if (a.canSendTemplate)
              _Section(
                child: LmButton(
                  label: l10n.sendTemplate,
                  icon: LucideIcons.layoutTemplate,
                  kind: LmButtonKind.primary,
                  tile: true,
                  block: true,
                  onPressed: () => pick(_MessageAction.sendTemplate),
                ),
              ),
            if (a.canReact)
              _Section(
                child: Semantics(
                  container: true,
                  label: l10n.messageActionsReact,
                  child: Row(
                    children: [
                      for (final emoji in _quickReactions)
                        Expanded(
                          child: _ReactionButton(
                            emoji: emoji,
                            selected: message.reaction == emoji,
                            // Re-picking the current emoji removes it, like
                            // WhatsApp.
                            onTap: () => pick(
                              _ReactionChoice(
                                message.reaction == emoji ? null : emoji,
                              ),
                            ),
                          ),
                        ),
                    ],
                  ),
                ),
              ),
            if (tiles.isNotEmpty && !notSent)
              _Section(
                child: Row(
                  children: [
                    for (final (i, tile) in tiles.indexed) ...[
                      if (i > 0) const SizedBox(width: Insets.sm),
                      Expanded(child: tile),
                    ],
                  ],
                ),
              ),
            ...rows,
          ],
        ),
      ),
    );

    return SafeArea(
      bottom: false,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // Tapping beside the pressed message closes the sheet, as tapping
          // the scrim does.
          GestureDetector(
            behavior: HitTestBehavior.opaque,
            onTap: () => Navigator.pop(context),
            child: ExcludeSemantics(
              child: _LiftedMessage(message: message, text: a.text),
            ),
          ),
          Flexible(
            child: Semantics(
              container: true,
              explicitChildNodes: true,
              label: l10n.messageActionsTitle,
              child: sheet,
            ),
          ),
        ],
      ),
    );
  }
}

String _statusLabel(AppLocalizations l10n, MessageStatus status) =>
    switch (status) {
      MessageStatus.read => l10n.statusRead,
      MessageStatus.delivered => l10n.statusDelivered,
      MessageStatus.failed => l10n.statusFailed,
      _ => l10n.statusSent,
    };

/// `.lm-lift`. The pressed message, repeated above the sheet on the side it
/// has in the thread.
class _LiftedMessage extends StatelessWidget {
  const _LiftedMessage({required this.message, required this.text});

  final Message message;
  final String? text;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final lm = context.lm;
    final out = message.isOutbound;
    final bad = out && message.status == MessageStatus.failed;
    // The words when there are any; otherwise what kind of message it is.
    final preview = messagePreview(
      context,
      message.messageType,
      message.body,
      direction: message.direction,
    );
    final shown = message.isDeleted
        ? l10n.messageDeleted
        : message.hasMedia
        ? (text == null ? preview : '$preview\n$text')
        : (text ?? (preview.isEmpty ? '…' : preview));
    final time = Fmt.timeOfDay(context, message.createdAtDate);
    final metaColor = bad ? lm.dangerText : lm.textSecondary;
    // The sheet below must stay usable: on a short screen (landscape) or at
    // large text sizes the message is cut shorter.
    final media = MediaQuery.of(context);
    final maxLines = media.size.height < 500
        ? 1
        : media.textScaler.scale(10) > 13
        ? 3
        : 6;

    return Padding(
      padding: const EdgeInsets.fromLTRB(Insets.lg, 0, Insets.lg, Insets.md),
      child: Align(
        // The thread puts your messages on the right in every language.
        alignment: out ? Alignment.centerRight : Alignment.centerLeft,
        child: FractionallySizedBox(
          widthFactor: 0.82,
          alignment: out ? Alignment.centerRight : Alignment.centerLeft,
          child: Align(
            alignment: out ? Alignment.centerRight : Alignment.centerLeft,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
              decoration: BoxDecoration(
                color: bad
                    ? lm.dangerSurface
                    : out
                    ? lm.surfaceSelected
                    : lm.surfaceRaised,
                borderRadius: Radii.field,
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    shown,
                    maxLines: maxLines,
                    overflow: TextOverflow.ellipsis,
                    textDirection: Fmt.textDirectionFor(shown),
                    style: context.text.bodyLarge?.copyWith(color: lm.text),
                  ),
                  const SizedBox(height: Insets.xs),
                  Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      if (bad) ...[
                        Icon(
                          LucideIcons.circleAlert,
                          size: 14,
                          color: metaColor,
                        ),
                        const SizedBox(width: 6),
                      ],
                      Flexible(
                        child: Text(
                          bad ? l10n.messageNotSentAt(time) : time,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: context.text.bodySmall?.copyWith(
                            color: metaColor,
                          ),
                        ),
                      ),
                      if (out && !bad) ...[
                        const SizedBox(width: 6),
                        Icon(
                          message.status == MessageStatus.sent
                              ? LucideIcons.check
                              : LucideIcons.checkCheck,
                          size: 14,
                          color: message.status == MessageStatus.read
                              ? lm.brandText
                              : lm.textSecondary,
                        ),
                        const SizedBox(width: 6),
                        Text(
                          _statusLabel(l10n, message.status),
                          style: context.text.bodySmall?.copyWith(
                            color: lm.textSecondary,
                          ),
                        ),
                      ],
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// Text worth copying/sharing/forwarding, or null when the message has none.
///
/// For media messages this is the user-authored caption (or the voice-note
/// transcription) — never the server's `[Image]`/`[Document: …]` placeholder
/// body, which is a UI marker rather than content.
String? messageActionText(Message m) {
  if (m.isDeleted || m.isFlowResponse) return null;
  if (m.messageType == MessageType.location) {
    final coords = (m.locationLatitude != null && m.locationLongitude != null)
        ? '${m.locationLatitude}, ${m.locationLongitude}'
        : null;
    final parts = [
      m.locationName,
      m.locationAddress,
      coords,
    ].whereType<String>().where((p) => p.trim().isNotEmpty).toList();
    return parts.isEmpty ? null : parts.join('\n');
  }
  if (m.hasMedia) {
    final caption = m.mediaCaption;
    if (caption != null) return caption;
    if (m.transcriptionReady && (m.transcription?.trim().isNotEmpty ?? false)) {
      return m.transcription;
    }
    return null;
  }
  if (m.body.trim().isNotEmpty) return m.body;
  return null;
}

Future<void> _share(
  WidgetRef ref,
  ScaffoldMessengerState messenger,
  AppLocalizations l10n,
  Message message,
  String? text,
) async {
  try {
    if (message.hasMedia) {
      final bytes = await _downloadMedia(ref, message);
      await SharePlus.instance.share(
        ShareParams(
          files: [
            XFile.fromData(
              bytes,
              mimeType: message.mediaMimeType ?? 'application/octet-stream',
              name: _mediaFilename(message),
            ),
          ],
          // Caption only — never the '[Document: …]' placeholder body.
          text: text,
        ),
      );
    } else {
      await SharePlus.instance.share(ShareParams(text: text!));
    }
  } catch (_) {
    messenger.showSnackBar(SnackBar(content: Text(l10n.shareFailed)));
  }
}

Future<void> _forward(
  WidgetRef ref,
  ScaffoldMessengerState messenger,
  AppLocalizations l10n,
  Message message,
  String? text,
  ThreadKey threadKey,
  Client client,
) async {
  final repo = ref.read(messagesRepoProvider);
  // Channel-only contacts (no phone number) can't receive WhatsApp sends;
  // the picker filters them out, but keep the guard for safety.
  final to = client.phoneNumber;
  if (to == null) {
    messenger.showSnackBar(SnackBar(content: Text(l10n.forwardFailed)));
    return;
  }
  try {
    if (message.hasMedia) {
      final bytes = await _downloadMedia(ref, message);
      final dir = await Directory.systemTemp.createTemp('forward');
      // Keep the original document filename — the recipient sees it. The
      // caption is the authored one only; forwarding the '[Video]' /
      // '[Document: …]' placeholder body would send it as literal text.
      final filename = _mediaFilename(message);
      final file = File('${dir.path}/$filename');
      try {
        await file.writeAsBytes(bytes);
        await repo.sendMedia(
          to: to,
          mediaType: _mediaTypeOf(message.messageType),
          filePath: file.path,
          caption: message.mediaCaption,
          filename: filename,
          senderId: threadKey.senderId,
        );
      } finally {
        await dir.delete(recursive: true).catchError((_) => dir);
      }
    } else {
      await repo.sendText(to: to, body: text!, senderId: threadKey.senderId);
    }
    // Bump the target conversation to the top of the chats list.
    refreshChatsListsFromWidget(ref);
    messenger.showSnackBar(
      SnackBar(content: Text(l10n.forwardSent(client.displayName))),
    );
  } catch (_) {
    messenger.showSnackBar(SnackBar(content: Text(l10n.forwardFailed)));
  }
}

Future<Uint8List> _downloadMedia(WidgetRef ref, Message message) async {
  final url = ref.read(messagesRepoProvider).mediaUrl(message.id);
  final bytes = await ref.read(mediaBytesLoaderProvider)(url);
  if (bytes == null) throw Exception('media download failed');
  return bytes;
}

/// Filename to share/forward the media under. Documents keep their original
/// name when the row carries one (`[Document: name.pdf]` body); everything
/// else gets a type-named file with an extension derived from the MIME type.
String _mediaFilename(Message m) {
  final docName = m.documentFilename;
  if (docName != null && docName.isNotEmpty) {
    // Strip path separators so the name stays a plain filename.
    return docName.replaceAll(RegExp(r'[/\\]'), '_');
  }
  return '${_mediaTypeOf(m.messageType)}.${extensionForMime(m.mediaMimeType)}';
}

/// `mediaType` accepted by `POST /messages/send-media`.
String _mediaTypeOf(MessageType type) {
  switch (type) {
    case MessageType.image:
    case MessageType.sticker:
      return 'image';
    case MessageType.audio:
      return 'audio';
    case MessageType.video:
      return 'video';
    default:
      return 'document';
  }
}

/// One block of the sheet, with the sheet's side padding and the gap below.
class _Section extends StatelessWidget {
  const _Section({required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.fromLTRB(Insets.lg, 0, Insets.lg, Insets.md),
    child: child,
  );
}

/// `.lm-sheet .why`. Why the usual actions are missing.
class _Why extends StatelessWidget {
  const _Why({
    required this.tone,
    required this.icon,
    required this.body,
    this.title,
  });

  final LmTone tone;
  final IconData icon;
  final String? title;
  final String body;

  @override
  Widget build(BuildContext context) {
    final lm = context.lm;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: Insets.md),
      decoration: BoxDecoration(
        color: tone.surface(lm),
        borderRadius: Radii.field,
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.only(top: 1),
            child: Icon(icon, size: 20, color: tone.text(lm)),
          ),
          const SizedBox(width: Insets.md),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                if (title != null)
                  Text(
                    title!,
                    style: context.text.bodyLarge?.copyWith(
                      color: lm.text,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                Text(
                  body,
                  style: context.text.bodyLarge?.copyWith(
                    color: title == null ? lm.text : lm.textSecondary,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

/// `.lm-react button`.
class _ReactionButton extends StatelessWidget {
  const _ReactionButton({
    required this.emoji,
    required this.selected,
    required this.onTap,
  });

  final String emoji;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final lm = context.lm;
    return Semantics(
      button: true,
      selected: selected,
      child: InkWell(
        onTap: onTap,
        borderRadius: Radii.field,
        child: Container(
          height: Controls.lg,
          alignment: Alignment.center,
          decoration: selected
              ? BoxDecoration(
                  color: lm.surfaceSelected,
                  borderRadius: Radii.field,
                  border: Border.all(color: lm.brandText, width: 2),
                )
              : null,
          child: Text(emoji, style: AppTheme.emojiStyle(fontSize: 26)),
        ),
      ),
    );
  }
}

/// `.lm-quick button`. A large tile for one of the common actions.
class _QuickTile extends StatelessWidget {
  const _QuickTile({
    required this.icon,
    required this.label,
    required this.onTap,
  });

  final IconData icon;
  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final lm = context.lm;
    return Material(
      color: lm.control,
      borderRadius: Radii.field,
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: ConstrainedBox(
          constraints: const BoxConstraints(minHeight: 64),
          child: Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: Insets.xs,
              vertical: Insets.sm,
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(icon, size: 20, color: lm.text),
                const SizedBox(height: Insets.xs),
                Text(
                  label,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: context.text.labelLarge?.copyWith(
                    color: lm.text,
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// `.lm-acts button`. One line of the list; with no [onTap] it only states
/// something ([end] holds the value).
class _ActionRow extends StatelessWidget {
  const _ActionRow({
    required this.icon,
    required this.label,
    this.onTap,
    this.end,
    this.danger = false,
  });

  final IconData icon;
  final String label;
  final VoidCallback? onTap;
  final String? end;
  final bool danger;

  @override
  Widget build(BuildContext context) {
    final lm = context.lm;
    final row = ConstrainedBox(
      constraints: const BoxConstraints(minHeight: Controls.lg),
      child: Padding(
        padding: const EdgeInsets.symmetric(
          horizontal: Insets.xl,
          vertical: Insets.xs,
        ),
        child: Row(
          children: [
            Icon(
              icon,
              size: 20,
              color: danger ? lm.dangerText : lm.textSecondary,
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Text(
                label,
                style: context.text.bodyLarge?.copyWith(
                  color: danger ? lm.dangerText : lm.text,
                ),
              ),
            ),
            if (end != null) ...[
              const SizedBox(width: Insets.md),
              Text(
                end!,
                style: context.text.bodyMedium?.copyWith(
                  color: lm.textSecondary,
                ),
              ),
            ],
          ],
        ),
      ),
    );
    if (onTap == null) return MergeSemantics(child: row);
    return InkWell(onTap: onTap, child: row);
  }
}

/// Searchable client picker for forwarding; pops with the chosen [Client].
class _ForwardClientSheet extends ConsumerStatefulWidget {
  const _ForwardClientSheet({required this.excludeClientId});

  final String excludeClientId;

  @override
  ConsumerState<_ForwardClientSheet> createState() =>
      _ForwardClientSheetState();
}

class _ForwardClientSheetState extends ConsumerState<_ForwardClientSheet> {
  List<Client> _clients = const [];
  bool _loading = true;
  Timer? _debounce;

  @override
  void initState() {
    super.initState();
    _load('');
  }

  @override
  void dispose() {
    _debounce?.cancel();
    super.dispose();
  }

  void _onSearchChanged(String query) {
    _debounce?.cancel();
    _debounce = Timer(const Duration(milliseconds: 300), () => _load(query));
  }

  Future<void> _load(String query) async {
    setState(() => _loading = true);
    try {
      final page = await ref
          .read(clientsRepoProvider)
          .list(search: query, limit: 50);
      if (!mounted) return;
      setState(() {
        // Channel-only contacts (no phone number) can't receive WhatsApp
        // forwards — leave them out of the picker.
        _clients = page.data
            .where(
              (c) => c.id != widget.excludeClientId && c.phoneNumber != null,
            )
            .toList();
        _loading = false;
      });
    } catch (_) {
      if (!mounted) return;
      setState(() {
        _clients = const [];
        _loading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return SafeArea(
      child: Padding(
        padding: EdgeInsets.only(
          bottom: MediaQuery.of(context).viewInsets.bottom,
        ),
        child: SizedBox(
          height: MediaQuery.of(context).size.height * 0.6,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(
                  Insets.lg,
                  Insets.lg,
                  Insets.lg,
                  Insets.sm,
                ),
                child: Text(l10n.forwardTitle, style: context.text.titleMedium),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: Insets.lg),
                child: TextField(
                  autofocus: false,
                  onChanged: _onSearchChanged,
                  decoration: InputDecoration(
                    hintText: l10n.searchClients,
                    prefixIcon: const Icon(LucideIcons.search, size: 16),
                    isDense: true,
                  ),
                ),
              ),
              const SizedBox(height: Insets.sm),
              Expanded(
                child: _loading
                    ? const Center(child: CircularProgressIndicator())
                    : _clients.isEmpty
                    ? EmptyState(
                        message: l10n.clientsEmpty,
                        icon: LucideIcons.userSearch,
                      )
                    : ListView.builder(
                        itemCount: _clients.length,
                        itemBuilder: (context, i) {
                          final c = _clients[i];
                          return ListTile(
                            onTap: () => Navigator.pop(context, c),
                            leading: InitialsAvatar(
                              initials: c.initials,
                              radius: 20,
                            ),
                            title: Text(c.displayName),
                            subtitle: c.phoneNumber == null
                                ? null
                                : Text('+${c.phoneNumber}'),
                          );
                        },
                      ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
