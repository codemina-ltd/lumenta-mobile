# KAN-713: message actions redesigned to the canvas

Ticket: https://codemina-ltd.atlassian.net/browse/KAN-713 (follows KAN-712)

Source: the six "Message actions on a phone" frames of the "Lumenta Portal
screens" canvas (`PhoneActions*.dc.html`: client message, your message, photo
or file, not sent, after 24 hours, Arabic; light and dark).

## What shipped

Long-pressing a chat bubble opens the sheet as drawn:

- The pressed message is repeated above the sheet, on the scrim, on the side
  it has in the thread, with its time and (for your messages) how far it got.
- Grab handle (tap closes), then the six reactions in a row; the reaction
  already sent on the message is outlined.
- A row of large tiles: Copy, Forward, Share.
- A list of the rest: Remind me about this, Save as a team note, Delivery
  (Sent / Delivered / Read), Delete for me, Delete for everyone.
- Photo or file: tiles are Forward and Share; "Copy caption" is in the list.
- Not sent: the reason, a primary "Try again", then Edit and send again, Copy,
  Delete. Try again sends the text again; Edit puts it back in the composer
  (after anything already typed there); Delete drops a bubble that never
  reached the server (a row the server holds is deleted with "Delete for me").
- After 24 hours, on a client's WhatsApp message: a notice that replies and
  reactions are closed, a primary "Send a template" (opens the template
  picker), no reactions; the tiles and list stay.

The rules (which actions a message gets) are in `MessageActionSet.of`, apart
from the widgets.

## Canvas parts not built

No API or app capability behind them:

- **Reply** (quoting a message): the send endpoints take no quoted message.
- **More reactions** ("+"): the app has no emoji picker; the six stay.
- **Draft a reply with Lume**, **Translate**.
- **Save as a quick reply**, **Add to the client's files**, **Save** (to the
  phone; Share covers it).
- **Delivery time** ("Read at 9:21"): the message carries a status, not the
  times. The line shows the status only.
- **The reason a message was not sent** ("Your phone was offline"): the
  message carries no reason. The notice says only that it was not sent and
  that the client has not seen it.
- **When the client last wrote** ("on Tuesday") in the closed notice: it says
  "more than 24 hours ago".

## Other differences from the canvas

- Because Reply is not built, the tiles are Copy / Forward / Share in every
  state (the canvas draws that set for the closed state), and "Share outside
  Lumenta" is not repeated in the list.
- Delete for me / Delete for everyone are kept at the end of the list; the
  canvas draws no delete on a sent message.
- Reactions are offered on client WhatsApp messages only, as before (the API
  rejects the rest); the canvas draws them on your own message too.
- **Behaviour change:** reactions are no longer offered once the 24-hour
  window has closed, as the canvas draws. Before, the sheet offered them at
  any time.
- **Behaviour change:** a message that was not sent no longer offers Forward,
  Share, Create reminder or Add note, as the canvas draws.
- "Try again" and "Edit and send again" exist only for a text the member typed
  that never reached the server, on a thread whose WhatsApp composer can send
  (open window, sender switched on). A failed template, photo, voice note or
  file, a failed Instagram / Messenger message, and a failed row the server
  holds (which may be old, another sender's or already re-sent) get Copy and
  Delete only.
- A bubble that has not reached the server now survives a pull-to-refresh; it
  is still lost when the chat is left.
- The lifted message shows text; a photo shows "Photo" and its caption, not
  the picture.

## Files

- `lib/features/chats/widgets/message_actions_sheet.dart`: `MessageActionsHost`,
  `MessageActionSet`, `MessageActionsSheet`, `showMessageActions`.
- `lib/features/chats/thread_controller.dart`: `retryText`, `discardUnsent`,
  `isUnsentTypedText`; a refresh keeps unsent bubbles.
- `lib/features/chats/widgets/chat_composer.dart`: `draftRequest` (takes a text
  back for editing).
- `lib/features/chats/chat_detail_screen.dart`: builds the host and passes it
  to each bubble.
- `lib/core/i18n/arb/app_{en,ar,fr}.arb` (+ generated): 16 strings.
- `test/message_actions_test.dart`: 18 tests.

## Verification

- `flutter analyze`: no errors or warnings (95 infos, all deprecation notices; 94 before, the new one is the `material.dart` notice on the new test file).
- `flutter test`: 147 pass (129 + 18 new: the action rules, and the sheet in
  each state, including Arabic on a 320pt phone at 1.6x text and a long
  message in landscape at 2x text).
- iOS simulator (iPhone 17), through a temporary entry point that opened the
  real `showMessageActions` on invented messages (deleted before the commit):
  client message, your message, photo, not sent, after 24 hours in light;
  Arabic; client message and not sent in dark. All eight were looked at.

Not exercised: the sheet inside the real chat screen (no login in dev); any
action after the tap (reaction, copy, forward, share, reminder, note, delete,
Try again, Edit and send again, Send a template); French; Android.

## Independent review

A separate agent reviewed `0bcba28`. Fixed in the follow-up commit:

- "Try again" / "Edit and send again" could re-send a failed **template** as
  plain text (a template's bubble is a text row). They are now offered only
  for a text the member typed, which the thread controller tracks.
- They were offered on any failed row the server holds, for anyone, for ever,
  and sent through the active sender and number, not the row's. Now offered
  only for a bubble that never reached the server.
- "Edit and send again" removed the bubble before the composer had the words,
  overwrote a draft being typed, and was offered when the sender was switched
  off. The composer now takes the words first and keeps the draft; the action
  is not offered when the composer cannot send.
- A retry that overlapped a refresh could lose the message: a refresh now
  keeps bubbles that have not reached the server, and the retry carries its
  own text.
- A long message in landscape or at large text sizes could squeeze the sheet
  out: the lifted message is cut to 1 or 3 lines there.
- Delivery no longer shows on a deleted message; a voice note's transcription
  is copied with "Copy", not "Copy caption"; the grab handle's tap area is
  larger (96x32, still under 48pt high).

The review fixes were checked by `flutter analyze` and `flutter test` only:
the simulator was not run again, and `retryText` / the refresh change in the
thread controller have no test of their own.

## Follow-ups

- API: quoted replies, delivery times and the failure reason on a message
  would unlock Reply, "Read at 9:21" and the specific not-sent notice.
