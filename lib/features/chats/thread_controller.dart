import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/providers.dart';
import '../../data/models/message.dart';
import '../../data/models/template.dart';
import '../templates/template_vars.dart';
import 'chat_providers.dart';
import 'chats_controller.dart';

/// Identifies one thread scope: a client, optionally narrowed to one sender
/// (per-sender thread tabs) or to one non-WhatsApp channel account (channel
/// tabs) — never both. Both null is the full merged thread.
typedef ThreadKey = ({
  String clientId,
  String? senderId,
  String? channelAccountId,
});

@immutable
class ThreadState {
  const ThreadState({
    this.messages = const [],
    this.loading = true,
    this.loadingOlder = false,
    this.error,
    this.page = 0,
    this.hasOlder = true,
  });

  /// Sorted ascending by createdAt (oldest first → newest at the bottom).
  final List<Message> messages;
  final bool loading;
  final bool loadingOlder;
  final Object? error;
  final int page;
  final bool hasOlder;

  ThreadState copyWith({
    List<Message>? messages,
    bool? loading,
    bool? loadingOlder,
    Object? error,
    bool clearError = false,
    int? page,
    bool? hasOlder,
  }) => ThreadState(
    messages: messages ?? this.messages,
    loading: loading ?? this.loading,
    loadingOlder: loadingOlder ?? this.loadingOlder,
    error: clearError ? null : (error ?? this.error),
    page: page ?? this.page,
    hasOlder: hasOlder ?? this.hasOlder,
  );
}

class ThreadController extends Notifier<ThreadState> {
  ThreadController(this.key);

  final ThreadKey key;

  @override
  ThreadState build() {
    // A push for this client merges the newest page in place instead of
    // invalidating the controller — invalidation reset the thread to its
    // loading state, swapping the list for a spinner (flicker) and losing
    // the user's scroll position.
    ref.listen(threadPushSignalProvider, (_, next) {
      if (next != null && next.clientId == clientId) reloadLatest();
    });
    // Deferred: build() must return the initial state before `state` is used.
    Future.microtask(refresh);
    return const ThreadState();
  }

  String get clientId => key.clientId;

  /// Sender carrying this thread; every send is bound to it explicitly so a
  /// reply never silently falls back to the tenant default sender. Null only
  /// in the merged single-sender thread, where the default fallback is right.
  String? get senderId => key.senderId;

  /// Channel account scoping this thread to one non-WhatsApp channel tab;
  /// null on WhatsApp/merged scopes. Sends on this scope go through
  /// [sendChannelText] (bound to the channel thread id), never the WhatsApp
  /// send paths.
  String? get channelAccountId => key.channelAccountId;

  final Map<String, Message> _byId = {};

  /// Reloads from page 1. Already-loaded messages stay on screen until the
  /// fetch lands (the view only shows a spinner when there's nothing yet).
  Future<void> refresh() async {
    state = state.copyWith(loading: true, clearError: true);
    await _loadPage(1, reset: true);
  }

  /// Merges the newest page into the loaded history without touching paging
  /// or the loading flags — for pushes, where the user may be mid-scroll.
  Future<void> reloadLatest() async {
    if (state.loading) return;
    try {
      final result = await ref
          .read(messagesRepoProvider)
          .thread(
            clientId,
            page: 1,
            senderId: senderId,
            channelAccountId: channelAccountId,
          );
      for (final m in result.data) {
        _byId[m.id] = m;
      }
      _resort();
    } catch (_) {
      // Best effort — the next push or a pull-to-refresh catches up.
    }
  }

  Future<void> loadOlder() async {
    if (state.loadingOlder || !state.hasOlder || state.loading) return;
    state = state.copyWith(loadingOlder: true);
    await _loadPage(state.page + 1);
  }

  Future<void> _loadPage(int page, {bool reset = false}) async {
    try {
      final result = await ref
          .read(messagesRepoProvider)
          .thread(
            clientId,
            page: page,
            senderId: senderId,
            channelAccountId: channelAccountId,
          );
      // A refresh replaces what the server sent, never the bubbles that have
      // not reached it: one still sending, or one that failed and is waiting
      // for "Try again".
      if (reset) _byId.removeWhere((id, _) => !id.startsWith('temp_'));
      for (final m in result.data) {
        _byId[m.id] = m;
      }
      final sorted = _byId.values.toList()
        ..sort((a, b) => a.createdAtDate.compareTo(b.createdAtDate));
      state = state.copyWith(
        messages: sorted,
        loading: false,
        loadingOlder: false,
        page: result.page,
        hasOlder: result.hasMore,
        clearError: true,
      );
    } catch (e) {
      state = state.copyWith(loading: false, loadingOlder: false, error: e);
    }
  }

  /// Newest message timestamp, for the local last-read cursor.
  DateTime? get newestTimestamp =>
      state.messages.isEmpty ? null : state.messages.last.createdAtDate;

  /// Send a free-form text reply with an optimistic bubble.
  Future<void> sendText(String to, String body) async {
    final temp = _optimistic(body: body, type: MessageType.text);
    _typedTexts.add(temp.id);
    _insert(temp);
    try {
      final sent = await ref
          .read(messagesRepoProvider)
          .sendText(to: to, body: body, senderId: senderId);
      _replace(temp.id, sent);
      _onSendSucceeded();
    } catch (_) {
      _markFailed(temp.id);
    }
  }

  /// Send again a typed text that was not sent ([isUnsentTypedText]): its
  /// bubble is replaced by the new attempt. [body] comes from the caller, so
  /// a bubble that has gone meanwhile does not lose the words.
  Future<void> retryText(String messageId, String to, String body) async {
    discardUnsent(messageId);
    await sendText(to, body);
  }

  /// True for a bubble the member typed as a free-form text that has not
  /// reached the server. A template's bubble is also a text row, and must
  /// never be sent again as plain text; neither must a failed row the server
  /// holds, which may be old, another sender's or already re-sent.
  bool isUnsentTypedText(String messageId) => _typedTexts.contains(messageId);

  /// Drop a bubble that never reached the server (a `temp_` id). Does nothing
  /// to a row the server knows.
  void discardUnsent(String messageId) {
    if (!messageId.startsWith('temp_')) return;
    _typedTexts.remove(messageId);
    if (_byId.remove(messageId) != null) _resort();
  }

  /// Free-form text reply on a non-WhatsApp channel thread (IG/Messenger),
  /// with an optimistic bubble. Returns the failure (if any) so the UI can
  /// distinguish a closed window (422 `MESSAGING_WINDOW_EXPIRED`) from other
  /// errors.
  Future<Object?> sendChannelText({
    required String threadId,
    required String body,
    bool humanAgent = false,
  }) async {
    final temp = _optimistic(body: body, type: MessageType.text);
    _insert(temp);
    try {
      final sent = await ref
          .read(messagesRepoProvider)
          .sendChannelText(
            threadId: threadId,
            body: body,
            humanAgent: humanAgent,
          );
      _replace(temp.id, sent);
      // Refresh the window state (lastOutboundAt moved) for the composer.
      ref.invalidate(clientChannelThreadsProvider(clientId));
      return null;
    } catch (e) {
      _markFailed(temp.id);
      return e;
    }
  }

  /// Send an approved template with an optimistic bubble. Unlike free-text,
  /// this works regardless of the 24h service window. Returns the failure (if
  /// any) so the UI can surface the provider error (e.g. Meta code 131049).
  Future<Object?> sendTemplate({
    required String to,
    required Template template,
    required Map<String, String> variables,
    Map<String, String>? buttonVariables,
  }) async {
    final temp = _optimistic(
      body: renderPreview(template, variables),
      type: MessageType.text,
    );
    _insert(temp);
    try {
      final sent = await ref
          .read(messagesRepoProvider)
          .sendTemplate(
            to: to,
            templateId: template.id,
            templateVariables: variables,
            buttonVariables: buttonVariables,
            senderId: senderId,
          );
      _replace(temp.id, sent);
      _onSendSucceeded();
      // Bump the conversation to the top of the chats list.
      refreshChatsLists(ref);
      return null;
    } catch (e) {
      _markFailed(temp.id);
      return e;
    }
  }

  /// Send a media reply with an optimistic bubble.
  Future<void> sendMedia({
    required String to,
    required String mediaType,
    required String filePath,
    String? caption,
    String? filename,

    /// Recorded voice note (hold-to-record): sent as `voiceNote=true` so the
    /// API transcodes to OGG/Opus and WhatsApp shows the voice bubble.
    bool voiceNote = false,
    DioMediaType? contentType,
  }) async {
    final type = _typeFromMedia(mediaType);
    final temp = _optimistic(body: caption ?? '', type: type);
    _insert(temp);
    try {
      final sent = await ref
          .read(messagesRepoProvider)
          .sendMedia(
            to: to,
            mediaType: mediaType,
            filePath: filePath,
            caption: caption,
            filename: filename,
            senderId: senderId,
            voiceNote: voiceNote,
            contentType: contentType,
          );
      _replace(temp.id, sent);
      _onSendSucceeded();
    } catch (_) {
      _markFailed(temp.id);
    }
  }

  /// React (or un-react, [emoji] null) to an inbound message. The pill flips
  /// optimistically and reverts on failure. Returns true on success.
  Future<bool> sendReaction(String messageId, String? emoji) async {
    final current = _byId[messageId];
    if (current == null) return false;
    _byId[messageId] = current.copyWith(reaction: emoji);
    _resort();
    try {
      final updated = await ref
          .read(messagesRepoProvider)
          .sendReaction(messageId: messageId, emoji: emoji);
      _byId[messageId] = updated;
      _resort();
      return true;
    } catch (_) {
      _byId[messageId] = current;
      _resort();
      return false;
    }
  }

  /// Hide a message from this user's view ("delete for me"). The bubble
  /// disappears optimistically and comes back on failure. Returns true on
  /// success.
  Future<bool> deleteForMe(String messageId) async {
    final current = _byId.remove(messageId);
    if (current == null) return false;
    _resort();
    try {
      await ref
          .read(messagesRepoProvider)
          .deleteMessage(messageId: messageId, scope: 'me');
      return true;
    } catch (_) {
      _byId[messageId] = current;
      _resort();
      return false;
    }
  }

  /// Tombstone a message for every workspace member ("delete for everyone",
  /// outbound only — mirrors the API rule). The bubble flips to a "message
  /// deleted" placeholder optimistically and reverts on failure. Returns true
  /// on success.
  Future<bool> deleteForEveryone(String messageId) async {
    final current = _byId[messageId];
    if (current == null) return false;
    _byId[messageId] = current.copyWith(
      deletedForEveryoneAt: DateTime.now().toUtc().toIso8601String(),
      body: '',
      messageType: MessageType.text,
      mediaUrl: null,
      mediaMimeType: null,
      reaction: null,
    );
    _resort();
    try {
      final updated = await ref
          .read(messagesRepoProvider)
          .deleteMessage(messageId: messageId, scope: 'everyone');
      _byId[messageId] = updated;
      _resort();
      return true;
    } catch (_) {
      _byId[messageId] = current;
      _resort();
      return false;
    }
  }

  /// A confirmed send may be the first message via this sender — refetch the
  /// tab list so a thread started via "Start conversation via…" materialises.
  void _onSendSucceeded() {
    ref.invalidate(conversationSendersProvider(clientId));
    // A human reply pauses automations (takeover) — refresh the header chip
    // now instead of waiting out its poll interval.
    ref.invalidate(conversationControllerProvider);
  }

  /// Ids of the optimistic bubbles made by [sendText] that are still unsent.
  final _typedTexts = <String>{};

  Message _optimistic({required String body, required MessageType type}) {
    final id = 'temp_${DateTime.now().microsecondsSinceEpoch}';
    return Message(
      id: id,
      direction: MessageDirection.outbound,
      body: body,
      status: MessageStatus.sent,
      messageType: type,
      senderId: senderId,
      createdAt: DateTime.now().toUtc().toIso8601String(),
    );
  }

  MessageType _typeFromMedia(String mediaType) {
    switch (mediaType) {
      case 'image':
        return MessageType.image;
      case 'audio':
        return MessageType.audio;
      case 'video':
        return MessageType.video;
      default:
        return MessageType.document;
    }
  }

  void _insert(Message m) {
    _byId[m.id] = m;
    _resort();
  }

  void _replace(String tempId, Message real) {
    _typedTexts.remove(tempId);
    _byId.remove(tempId);
    _byId[real.id] = real;
    _resort();
  }

  void _markFailed(String tempId) {
    final m = _byId[tempId];
    if (m != null) {
      _byId[tempId] = m.copyWith(status: MessageStatus.failed);
      _resort();
    }
  }

  void _resort() {
    final sorted = _byId.values.toList()
      ..sort((a, b) => a.createdAtDate.compareTo(b.createdAtDate));
    state = state.copyWith(messages: sorted);
  }
}

/// Bumped by the push service when a push concerns [clientId]; live thread
/// controllers for that client merge the newest page in place.
class ThreadPushSignal extends Notifier<({String clientId, int seq})?> {
  @override
  ({String clientId, int seq})? build() => null;

  void ping(String clientId) =>
      state = (clientId: clientId, seq: (state?.seq ?? 0) + 1);
}

final threadPushSignalProvider =
    NotifierProvider<ThreadPushSignal, ({String clientId, int seq})?>(
      ThreadPushSignal.new,
    );

/// One controller per thread scope — switching sender tabs switches to a
/// separate controller (and message cache) keyed by `(clientId, senderId)`.
final threadControllerProvider = NotifierProvider.autoDispose
    .family<ThreadController, ThreadState, ThreadKey>(ThreadController.new);
