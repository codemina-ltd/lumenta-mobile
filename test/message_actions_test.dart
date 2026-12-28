import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mobile/core/i18n/arb/app_localizations.dart';
import 'package:mobile/core/theme/app_theme.dart';
import 'package:mobile/data/models/message.dart';
import 'package:mobile/features/chats/widgets/message_actions_sheet.dart';

Message _msg({
  String id = 'm1',
  MessageDirection direction = MessageDirection.inbound,
  MessageType type = MessageType.text,
  String body = 'Is the delivery still on for Thursday?',
  MessageStatus status = MessageStatus.sent,
  String? channelType,
  String? reaction,
}) => Message(
  id: id,
  direction: direction,
  messageType: type,
  body: body,
  status: status,
  channelType: channelType,
  reaction: reaction,
  createdAt: '2026-07-16T10:00:00Z',
);

const _all = <String, bool>{
  'message_reminder:create': true,
  'message_note:create': true,
  'message_delete_for_me:delete': true,
  'message_delete_for_everyone:delete': true,
};

MessageActionsHost _waHost({bool windowOpen = true}) => MessageActionsHost(
  windowOpen: windowOpen,
  retryTo: '201000000000',
  clientName: 'Nour Hassan',
  onEditAgain: (_) {},
  onSendTemplate: () {},
);

Widget _sheet(
  Message message,
  MessageActionsHost host, {
  Locale? locale,
  bool unsentTypedText = false,
}) {
  final set = MessageActionSet.of(
    message,
    permissions: _all,
    host: host,
    unsentTypedText: unsentTypedText,
  );
  return MaterialApp(
    theme: AppTheme.light,
    locale: locale,
    localizationsDelegates: AppLocalizations.localizationsDelegates,
    supportedLocales: AppLocalizations.supportedLocales,
    home: Scaffold(
      body: Align(
        alignment: Alignment.bottomCenter,
        child: MessageActionsSheet(message: message, actions: set, host: host),
      ),
    ),
  );
}

void main() {
  group('MessageActionSet', () {
    test('a client message in an open window gets reactions and the list', () {
      final set = MessageActionSet.of(
        _msg(),
        permissions: _all,
        host: _waHost(),
      );
      expect(set.mode, MessageActionsMode.normal);
      expect(set.canReact, isTrue);
      expect(set.canCopy, isTrue);
      expect(set.canForward, isTrue);
      expect(set.canShare, isTrue);
      expect(set.canCreateReminder, isTrue);
      expect(set.canAddNote, isTrue);
      expect(set.canDeleteForEveryone, isFalse);
      expect(set.showDelivery, isFalse);
      expect(set.canTryAgain, isFalse);
      expect(set.canSendTemplate, isFalse);
    });

    test('your own message shows delivery and is not reacted to', () {
      final set = MessageActionSet.of(
        _msg(direction: MessageDirection.outbound, status: MessageStatus.read),
        permissions: _all,
        host: _waHost(),
      );
      expect(set.mode, MessageActionsMode.normal);
      expect(set.canReact, isFalse);
      expect(set.showDelivery, isTrue);
      expect(set.canDeleteForEveryone, isTrue);
    });

    test('after 24 hours a client message is closed: no reactions', () {
      final set = MessageActionSet.of(
        _msg(),
        permissions: _all,
        host: _waHost(windowOpen: false),
      );
      expect(set.mode, MessageActionsMode.closed);
      expect(set.canReact, isFalse);
      expect(set.canSendTemplate, isTrue);
      // Copying, forwarding and the notes still work.
      expect(set.canCopy, isTrue);
      expect(set.canForward, isTrue);
      expect(set.canCreateReminder, isTrue);
    });

    test('a closed window does not change your own or channel messages', () {
      final mine = MessageActionSet.of(
        _msg(direction: MessageDirection.outbound),
        permissions: _all,
        host: _waHost(windowOpen: false),
      );
      expect(mine.mode, MessageActionsMode.normal);
      final instagram = MessageActionSet.of(
        _msg(channelType: 'instagram'),
        permissions: _all,
        host: const MessageActionsHost(windowOpen: false),
      );
      expect(instagram.mode, MessageActionsMode.normal);
      expect(instagram.canReact, isFalse);
    });

    test(
      'a text that never left the phone can be retried, edited, dropped',
      () {
        final set = MessageActionSet.of(
          _msg(
            id: 'temp_1',
            direction: MessageDirection.outbound,
            status: MessageStatus.failed,
          ),
          permissions: _all,
          host: _waHost(),
          unsentTypedText: true,
        );
        expect(set.mode, MessageActionsMode.notSent);
        expect(set.canTryAgain, isTrue);
        expect(set.canEditAgain, isTrue);
        expect(set.canDiscard, isTrue);
        expect(set.canCopy, isTrue);
        expect(set.canDeleteForMe, isFalse);
        expect(set.canForward, isFalse);
        expect(set.canShare, isFalse);
        expect(set.canCreateReminder, isFalse);
        expect(set.canAddNote, isFalse);
        expect(set.showDelivery, isFalse);
      },
    );

    test('a failed row the server holds is never sent again from here', () {
      // It may be old, another sender's, or already re-sent.
      final set = MessageActionSet.of(
        _msg(
          direction: MessageDirection.outbound,
          status: MessageStatus.failed,
        ),
        permissions: _all,
        host: _waHost(),
        unsentTypedText: true,
      );
      expect(set.mode, MessageActionsMode.notSent);
      expect(set.canTryAgain, isFalse);
      expect(set.canEditAgain, isFalse);
      expect(set.canDiscard, isFalse);
      expect(set.canDeleteForMe, isTrue);
      expect(set.canCopy, isTrue);
    });

    test('a failed template bubble is never sent again as plain text', () {
      // A template's optimistic bubble is a text row the member did not type.
      final set = MessageActionSet.of(
        _msg(
          id: 'temp_9',
          direction: MessageDirection.outbound,
          status: MessageStatus.failed,
          body: 'Your invoice A-2041 is ready.',
        ),
        permissions: _all,
        host: _waHost(),
      );
      expect(set.canTryAgain, isFalse);
      expect(set.canEditAgain, isFalse);
      expect(set.canDiscard, isTrue);
    });

    test('a deleted message of yours shows no delivery line', () {
      final set = MessageActionSet.of(
        _msg(
          direction: MessageDirection.outbound,
        ).copyWith(deletedForEveryoneAt: '2026-07-16T11:00:00Z'),
        permissions: _all,
        host: _waHost(),
      );
      expect(set.showDelivery, isFalse);
    });

    test('nothing is sent again without a WhatsApp composer, an open window '
        'or a plain text', () {
      final failed = _msg(
        id: 'temp_1',
        direction: MessageDirection.outbound,
        status: MessageStatus.failed,
      );
      final noComposer = MessageActionSet.of(
        failed,
        permissions: _all,
        unsentTypedText: true,
      );
      expect(noComposer.canTryAgain, isFalse);
      expect(noComposer.canEditAgain, isFalse);
      expect(noComposer.canDiscard, isTrue);

      final closed = MessageActionSet.of(
        failed,
        permissions: _all,
        host: _waHost(windowOpen: false),
        unsentTypedText: true,
      );
      expect(closed.canTryAgain, isFalse);

      final photo = MessageActionSet.of(
        _msg(
          id: 'temp_2',
          direction: MessageDirection.outbound,
          status: MessageStatus.failed,
          type: MessageType.image,
          body: '[Image]',
        ),
        permissions: _all,
        host: _waHost(),
        unsentTypedText: true,
      );
      expect(photo.canTryAgain, isFalse);
      expect(photo.canDiscard, isTrue);
    });

    test('permissions the member lacks leave their actions out', () {
      final set = MessageActionSet.of(
        _msg(direction: MessageDirection.outbound),
        permissions: const {
          'message_reminder:create': false,
          'message_note:create': false,
          'message_delete_for_me:delete': false,
          'message_delete_for_everyone:delete': false,
        },
        host: _waHost(),
      );
      expect(set.canCreateReminder, isFalse);
      expect(set.canAddNote, isFalse);
      expect(set.canDeleteForMe, isFalse);
      expect(set.canDeleteForEveryone, isFalse);
      expect(set.isEmpty, isFalse);
    });
  });

  group('MessageActionsSheet', () {
    testWidgets('client message: lifted text, reactions, tiles and the list', (
      tester,
    ) async {
      await tester.pumpWidget(_sheet(_msg(reaction: '👍'), _waHost()));
      await tester.pumpAndSettle();

      expect(
        find.text('Is the delivery still on for Thursday?'),
        findsOneWidget,
      );
      for (final emoji in ['👍', '❤️', '😂', '😮', '😢', '🙏']) {
        expect(find.text(emoji), findsOneWidget);
      }
      expect(find.text('Copy'), findsOneWidget);
      expect(find.text('Forward'), findsOneWidget);
      expect(find.text('Share'), findsOneWidget);
      expect(find.text('Remind me about this'), findsOneWidget);
      expect(find.text('Save as a team note'), findsOneWidget);
      expect(find.text('Delete for me'), findsOneWidget);
      expect(find.text('Delete for everyone'), findsNothing);
      expect(find.text('Delivery'), findsNothing);
      expect(tester.takeException(), isNull);
    });

    testWidgets('your message: delivery line with how far it got', (
      tester,
    ) async {
      await tester.pumpWidget(
        _sheet(
          _msg(
            direction: MessageDirection.outbound,
            status: MessageStatus.delivered,
            body: 'Yes, it is booked for Thursday.',
          ),
          _waHost(),
        ),
      );
      await tester.pumpAndSettle();

      expect(find.text('Delivery'), findsOneWidget);
      // Once under the lifted message, once at the end of the Delivery line.
      expect(find.text('Delivered'), findsNWidgets(2));
      expect(find.text('👍'), findsNothing);
      expect(find.text('Delete for everyone'), findsOneWidget);
    });

    testWidgets('photo with a caption: copy moves to the list', (tester) async {
      await tester.pumpWidget(
        _sheet(
          _msg(type: MessageType.image, body: 'Gate 3, on the left'),
          _waHost(),
        ),
      );
      await tester.pumpAndSettle();

      expect(find.text('Copy'), findsNothing);
      expect(find.text('Copy caption'), findsOneWidget);
      expect(find.text('Forward'), findsOneWidget);
      expect(find.text('Share'), findsOneWidget);
      expect(find.textContaining('Gate 3, on the left'), findsOneWidget);
    });

    testWidgets('not sent: the reason, Try again and the short list', (
      tester,
    ) async {
      await tester.pumpWidget(
        _sheet(
          _msg(
            id: 'temp_1',
            direction: MessageDirection.outbound,
            status: MessageStatus.failed,
            body: 'Yes, Thursday between 9:00 and 11:00.',
          ),
          _waHost(),
          unsentTypedText: true,
        ),
      );
      await tester.pumpAndSettle();

      expect(
        find.text('This message was not sent. Nour Hassan has not seen it.'),
        findsOneWidget,
      );
      expect(find.textContaining('Not sent, '), findsOneWidget);
      expect(find.text('Try again'), findsOneWidget);
      expect(find.text('Edit and send again'), findsOneWidget);
      expect(find.text('Copy'), findsOneWidget);
      expect(find.text('Delete'), findsOneWidget);
      expect(find.text('Forward'), findsNothing);
      expect(find.text('Remind me about this'), findsNothing);
      expect(find.text('👍'), findsNothing);
    });

    testWidgets('after 24 hours: the reason and Send a template', (
      tester,
    ) async {
      await tester.pumpWidget(_sheet(_msg(), _waHost(windowOpen: false)));
      await tester.pumpAndSettle();

      expect(find.text('Replies and reactions are closed'), findsOneWidget);
      expect(find.text('Send a template'), findsOneWidget);
      expect(find.text('👍'), findsNothing);
      expect(find.text('Copy'), findsOneWidget);
      expect(find.text('Forward'), findsOneWidget);
      expect(find.text('Share'), findsOneWidget);
      expect(find.text('Remind me about this'), findsOneWidget);
    });

    testWidgets(
      'Arabic, narrow phone and large text lay out without overflow',
      (tester) async {
        tester.view.physicalSize = const Size(320, 568);
        tester.view.devicePixelRatio = 1;
        addTearDown(tester.view.reset);
        await tester.pumpWidget(
          MediaQuery(
            data: const MediaQueryData(
              size: Size(320, 568),
              textScaler: TextScaler.linear(1.6),
            ),
            child: _sheet(
              _msg(body: 'وابعتلي الفاتورة كمان لو سمحت'),
              _waHost(),
              locale: const Locale('ar'),
            ),
          ),
        );
        await tester.pumpAndSettle();

        expect(find.text('ذكّرني بهذه الرسالة'), findsOneWidget);
        expect(find.text('حفظ كملاحظة للفريق'), findsOneWidget);
        expect(tester.takeException(), isNull);
      },
    );

    testWidgets(
      'a long message in landscape at 2x text leaves the sheet usable',
      (tester) async {
        tester.view.physicalSize = const Size(844, 390);
        tester.view.devicePixelRatio = 1;
        addTearDown(tester.view.reset);
        await tester.pumpWidget(
          MediaQuery(
            data: const MediaQueryData(
              size: Size(844, 390),
              textScaler: TextScaler.linear(2),
            ),
            child: _sheet(_msg(body: 'Long line of text. ' * 60), _waHost()),
          ),
        );
        await tester.pumpAndSettle();

        expect(tester.takeException(), isNull);
        expect(find.text('👍'), findsOneWidget);
      },
    );

    testWidgets(
      'a voice note with a transcription offers Copy, not a caption',
      (tester) async {
        await tester.pumpWidget(
          _sheet(
            _msg(type: MessageType.audio, body: '[Audio]').copyWith(
              transcription: 'Call me after five.',
              transcriptionStatus: 'completed',
            ),
            _waHost(),
          ),
        );
        await tester.pumpAndSettle();

        expect(find.text('Copy caption'), findsNothing);
      },
    );
  });
}
