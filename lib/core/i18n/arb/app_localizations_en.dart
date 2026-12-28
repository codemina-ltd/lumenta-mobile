// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appTitle => 'Lumenta';

  @override
  String get loginTitle => 'Sign in';

  @override
  String get loginSubtitle => 'Welcome back to Lumenta';

  @override
  String get emailLabel => 'Email';

  @override
  String get passwordLabel => 'Password';

  @override
  String get loginButton => 'Sign in';

  @override
  String get loginError =>
      'Couldn\'t sign in. Check your details and try again.';

  @override
  String get tenantPickerTitle => 'Choose a workspace';

  @override
  String get tenantMobileLoginDisabled =>
      'Mobile login is not enabled for this workspace. Contact your administrator.';

  @override
  String get tenantAccessRevoked =>
      'Your access to that workspace has been disabled by an administrator.';

  @override
  String get tenantPickerEmpty => 'You don\'t belong to any workspace yet.';

  @override
  String get switchTenant => 'Switch workspace';

  @override
  String get logout => 'Log out';

  @override
  String get navClients => 'Clients';

  @override
  String get navChats => 'Chats';

  @override
  String get navInbox => 'Inbox';

  @override
  String get navNotifications => 'Notifications';

  @override
  String get inboxViewMine => 'Mine';

  @override
  String get inboxViewUnassigned => 'Unassigned';

  @override
  String get inboxViewOpen => 'Open';

  @override
  String get inboxViewSnoozed => 'Snoozed';

  @override
  String get inboxViewAll => 'All';

  @override
  String get inboxEmpty => 'No conversations match this view';

  @override
  String get inboxAssignToMe => 'Assign to me';

  @override
  String get inboxStatusResolved => 'Mark resolved';

  @override
  String get inboxStatusPending => 'Mark pending';

  @override
  String get inboxAddNote => 'Add internal note';

  @override
  String get inboxNoteHint => 'Internal note — the customer never sees it';

  @override
  String get inboxMentionHint => 'Type @ to mention a teammate';

  @override
  String get inboxMentionNotFound => 'No teammates match';

  @override
  String get inboxActionFailed => 'Something went wrong. Please try again.';

  @override
  String get inboxCancel => 'Cancel';

  @override
  String get inboxSave => 'Save';

  @override
  String get inboxReopen => 'Reopen';

  @override
  String get inboxAssignToMember => 'Assign to member…';

  @override
  String get inboxUnassign => 'Unassign';

  @override
  String get inboxSnoozeUntil => 'Snooze until…';

  @override
  String get inboxPriority => 'Priority';

  @override
  String get inboxPriorityLow => 'Low';

  @override
  String get inboxPriorityNormal => 'Normal';

  @override
  String get inboxPriorityHigh => 'High';

  @override
  String get inboxLabels => 'Labels';

  @override
  String get inboxNoLabels => 'No labels defined yet';

  @override
  String get inboxAssigneeUnassigned => 'Unassigned';

  @override
  String get contactDetails => 'Contact details';

  @override
  String get contactLifecycle => 'Lifecycle stage';

  @override
  String get contactNoStage => 'No stage';

  @override
  String get contactOptIn => 'Marketing opt-in';

  @override
  String get contactFields => 'Custom fields';

  @override
  String get contactNoFields => 'No custom fields';

  @override
  String get commonYes => 'Yes';

  @override
  String get commonNo => 'No';

  @override
  String get clientDetailPreviewHint =>
      'View only — manage this client from the web portal';

  @override
  String get contactLoadError => 'Couldn\'t load contact details.';

  @override
  String get contactSaveFailed => 'Couldn\'t save. Please try again.';

  @override
  String get contactCameFrom => 'Came from:';

  @override
  String get ordersTitle => 'Orders';

  @override
  String get ordersEmpty => 'No orders for this contact';

  @override
  String get ordersActionFailed => 'Couldn\'t update. Please try again.';

  @override
  String get clientDetailCallsTitle => 'Calls';

  @override
  String get clientDetailCallsEmpty => 'No calls for this contact';

  @override
  String get clientDetailDocumentsTitle => 'Documents';

  @override
  String get clientDetailDocumentsEmpty => 'No documents for this contact';

  @override
  String get clientDetailDocumentOpenFailed => 'Couldn\'t open the document';

  @override
  String get clientDetailDocumentCategoryEstimation => 'Estimation';

  @override
  String get clientDetailDocumentCategoryContract => 'Contract';

  @override
  String get clientDetailDocumentCategoryOther => 'Other';

  @override
  String get liveCallInProgress => 'On a call';

  @override
  String liveCallWith(String name) {
    return 'On a call with $name';
  }

  @override
  String get clientsTitle => 'Clients';

  @override
  String get searchClients => 'Search clients';

  @override
  String get searchGlobalTitle => 'Search';

  @override
  String get searchGlobalHint => 'Search clients, messages, notes…';

  @override
  String get searchMinChars =>
      'Type at least 2 characters to search across clients, messages, notes and more';

  @override
  String searchNoResults(Object query) {
    return 'No matches for “$query”';
  }

  @override
  String get searchSourceCustomField => 'Custom field';

  @override
  String get searchSourceMessage => 'Message';

  @override
  String get searchSourceNote => 'Note';

  @override
  String get searchSourceHeadline => 'Ad headline';

  @override
  String get clientsEmpty => 'No clients yet';

  @override
  String get chatsTitle => 'Chats';

  @override
  String get chatsEmpty => 'No conversations yet';

  @override
  String get navYou => 'You';

  @override
  String get chatsFilterAll => 'All';

  @override
  String get chatsFilterUnread => 'Unread';

  @override
  String chatsFilterUnreadCount(int count) {
    return 'Unread $count';
  }

  @override
  String get chatsNoUnreadTitle => 'You\'re all caught up';

  @override
  String get chatsNoUnreadBody => 'No unread chats right now';

  @override
  String get chatsPin => 'Pin chat';

  @override
  String get chatsUnpin => 'Unpin chat';

  @override
  String get chatsPinned => 'Pinned';

  @override
  String get chatsMarkRead => 'Mark as read';

  @override
  String get chatsOpenProfile => 'View profile';

  @override
  String get chatsMoreActions => 'More';

  @override
  String get chatsNewChat => 'New chat';

  @override
  String get newChatSearchHint => 'Name or number';

  @override
  String get newChatRecent => 'Recent chats';

  @override
  String get newChatAllClients => 'All clients';

  @override
  String get newChatNoResults => 'No clients match';

  @override
  String get newChatSearchEverything => 'Search messages, notes and more';

  @override
  String get youWorkspace => 'Workspace';

  @override
  String get youAccount => 'Account';

  @override
  String get youProfileSubtitle => 'Name, photo, language, password';

  @override
  String get youClientsSubtitle => 'Browse and search your contacts';

  @override
  String get chatAssign => 'Assign to team member';

  @override
  String chatSentBy(Object name) {
    return 'Sent by $name';
  }

  @override
  String get chatSentByHint => 'Only your team can see who sent a message.';

  @override
  String get chatNoteAdded => 'Internal note added';

  @override
  String get notificationsTitle => 'Notifications';

  @override
  String get notificationsEmpty => 'You\'re all caught up';

  @override
  String get markAllRead => 'Mark all as read';

  @override
  String get previewPhoto => 'Photo';

  @override
  String get previewVoice => 'Voice note';

  @override
  String get previewAudio => 'Audio';

  @override
  String get previewVideo => 'Video';

  @override
  String get previewDocument => 'Document';

  @override
  String get previewLocation => 'Location';

  @override
  String get previewSticker => 'Sticker';

  @override
  String get previewContact => 'Contact';

  @override
  String contactAndOthers(Object name, num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '# others',
      one: '# other',
    );
    return '$name and $_temp0';
  }

  @override
  String get contactViewDetails => 'View contact';

  @override
  String get contactsViewAll => 'View all';

  @override
  String get contactDetailsTitle => 'Shared contacts';

  @override
  String get contactNumberCopied => 'Number copied';

  @override
  String get flowResponseTitle => 'Interactive Response';

  @override
  String get flowResponseReceived => 'Response received';

  @override
  String get flowResponseDetailsTitle => 'Customer Response';

  @override
  String get flowFieldColumn => 'Field';

  @override
  String get flowValueColumn => 'Value';

  @override
  String get flowValueYes => 'Yes';

  @override
  String get flowValueNo => 'No';

  @override
  String get close => 'Close';

  @override
  String get chatProductView => 'View';

  @override
  String chatOrderItems(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count items',
      one: '$count item',
    );
    return '$_temp0';
  }

  @override
  String chatOrderEstimatedTotal(Object total) {
    return '$total (estimated total)';
  }

  @override
  String get chatOrderViewCart => 'View sent cart';

  @override
  String get chatOrderDetailsTitle => 'Order details';

  @override
  String get chatOrderProductColumn => 'Product';

  @override
  String get chatOrderQuantityColumn => 'Qty';

  @override
  String get chatOrderPriceColumn => 'Price';

  @override
  String get statusSent => 'Sent';

  @override
  String get statusDelivered => 'Delivered';

  @override
  String get statusRead => 'Read';

  @override
  String get statusFailed => 'Failed';

  @override
  String get retry => 'Retry';

  @override
  String get loadingError => 'Something went wrong';

  @override
  String get today => 'Today';

  @override
  String get yesterday => 'Yesterday';

  @override
  String get transcription => 'Transcription';

  @override
  String get transcribedByLume => 'Transcribed by Lume';

  @override
  String get lumeVoiceReply => 'Lume voice reply';

  @override
  String get lumeTranscribing => 'Lume is transcribing…';

  @override
  String get playVoiceNote => 'Play voice note';

  @override
  String get pauseVoiceNote => 'Pause voice note';

  @override
  String playbackSpeed(String speed) {
    return 'Playback speed $speed';
  }

  @override
  String get openDocument => 'Open document';

  @override
  String get openVideo => 'Open video';

  @override
  String get documentOpenFailed =>
      'Couldn\'t open the document. Please try again.';

  @override
  String get videoOpenFailed => 'Couldn\'t open the video. Please try again.';

  @override
  String get documentNoApp => 'No app on this device can open this file type.';

  @override
  String get mediaExpired =>
      'This media has expired and is no longer available.';

  @override
  String get loginNoRecaptcha =>
      'Login is not configured (missing reCAPTCHA key).';

  @override
  String get composerHint => 'Message';

  @override
  String get composerRecordVoice => 'Record a voice note';

  @override
  String get composerHoldToRecord => 'Hold to record, release to send';

  @override
  String get composerSlideToCancel => 'Slide to cancel';

  @override
  String get composerDeleteRecording => 'Delete recording';

  @override
  String get composerPauseRecording => 'Pause recording';

  @override
  String get composerResumeRecording => 'Resume recording';

  @override
  String get composerSendRecording => 'Send voice note';

  @override
  String get composerMicDenied =>
      'Allow microphone access to record voice notes';

  @override
  String get composerRecordFailed => 'Couldn\'t record. Please try again.';

  @override
  String get controllerHuman => 'Human agent';

  @override
  String controllerHumanNamed(String name) {
    return 'Human agent · $name';
  }

  @override
  String get controllerChatbot => 'Chatbot';

  @override
  String controllerChatbotNamed(String name) {
    return 'Chatbot · $name';
  }

  @override
  String get controllerJourney => 'Journey';

  @override
  String controllerJourneyNamed(String name) {
    return 'Journey · $name';
  }

  @override
  String get controllerLume => 'Lume';

  @override
  String controllerLumeNamed(String name) {
    return 'Lume · $name';
  }

  @override
  String get controllerReleased => 'Released';

  @override
  String controllerHintHuman(String until) {
    return 'A team member replied recently — automations stand down until $until';
  }

  @override
  String get controllerHintChatbot =>
      'An active chatbot session is answering this conversation';

  @override
  String get controllerHintJourney =>
      'An active journey is guiding this conversation';

  @override
  String get controllerHintLume => 'Lume will answer the next incoming message';

  @override
  String get controllerHintReleased =>
      'No automation holds this conversation — it\'s waiting for a human';

  @override
  String get windowClosed =>
      'Outside the 24-hour window. Send an approved template to start a new conversation.';

  @override
  String get attachPhoto => 'Photo';

  @override
  String get attachCamera => 'Camera';

  @override
  String get attachDocument => 'Document';

  @override
  String get sendFailed => 'Couldn\'t send. Tap to retry.';

  @override
  String get senderStartVia => 'Start conversation via…';

  @override
  String get senderDefaultTag => 'Default';

  @override
  String get senderInactive => 'This number is inactive';

  @override
  String get senderInactiveComposer =>
      'This number is inactive — sending is disabled';

  @override
  String get senderNoHistory =>
      'No messages with this number yet. Send one to start the conversation.';

  @override
  String sendingAs(Object name, Object number) {
    return 'Sending as $name · $number';
  }

  @override
  String sendingAsNameOnly(Object name) {
    return 'Sending as $name';
  }

  @override
  String get sendTemplate => 'Send a template';

  @override
  String get attachTemplate => 'Template';

  @override
  String get templatePickerTitle => 'Choose a template';

  @override
  String get templateSearchHint => 'Search templates';

  @override
  String get noApprovedTemplates => 'No approved templates';

  @override
  String get noApprovedTemplatesHint =>
      'Create templates in the Lumenta web portal.';

  @override
  String get templateFillTitle => 'Fill in the template';

  @override
  String get templatePreview => 'Preview';

  @override
  String templateVarRequired(Object names) {
    return 'Please fill in: $names';
  }

  @override
  String get templateSendFailed =>
      'Couldn\'t send the template. Please try again.';

  @override
  String get templateImageHeader => 'Image';

  @override
  String get templateSeeAllOptions => 'See all options';

  @override
  String get templateAllOptionsTitle => 'All options';

  @override
  String get templateButtonOpenFailed =>
      'Couldn\'t open that. Please try again.';

  @override
  String get templateVideoHeader => 'Video';

  @override
  String get templateDocHeader => 'Document';

  @override
  String get templateMarketingUsWarning =>
      'Marketing templates to US numbers may be blocked by Meta.';

  @override
  String get profileTitle => 'Profile';

  @override
  String get profilePictureTitle => 'Profile picture';

  @override
  String get profileUploadPicture => 'Upload picture';

  @override
  String get profileRemovePicture => 'Remove';

  @override
  String get profileIdentityTitle => 'Identity';

  @override
  String get profileFullNameLabel => 'Full name';

  @override
  String get profileNameTooShort => 'Enter at least 2 characters';

  @override
  String get profilePhoneLabel => 'Phone number';

  @override
  String get profilePhoneHelper =>
      'International format, digits only (country code, no + sign).';

  @override
  String get profilePhoneInvalid =>
      'Digits only: country code + number (7–15 digits)';

  @override
  String get profileLanguageLabel => 'Language';

  @override
  String get profileTimezoneLabel => 'Time zone';

  @override
  String get profileTimezoneSearchHint => 'Search time zones';

  @override
  String get profileSaveChanges => 'Save changes';

  @override
  String get profileSaved => 'Profile updated';

  @override
  String get profileSaveFailed => 'Couldn\'t save. Please try again.';

  @override
  String get profileAppearanceTitle => 'Appearance';

  @override
  String get profileFontLabel => 'Display font';

  @override
  String get profileFontHelper =>
      'Used across the portal for English and French.';

  @override
  String get profileSaveFont => 'Save font';

  @override
  String get profileFontSaved => 'Font updated';

  @override
  String get profileEmailTitle => 'Email address';

  @override
  String get profileCurrentEmail => 'Current email';

  @override
  String get profileChangeEmail => 'Change email';

  @override
  String get profileNewEmailLabel => 'New email';

  @override
  String get profileEmailInvalid => 'Enter a valid email address';

  @override
  String profileEmailPending(Object email) {
    return 'Waiting for confirmation of $email';
  }

  @override
  String profileEmailChangeRequested(Object email) {
    return 'Confirmation link sent to $email. It expires in 24 hours.';
  }

  @override
  String get profileEmailTaken => 'That email is already registered.';

  @override
  String get profileEmailChangeInvalid =>
      'The email change request is invalid or has expired.';

  @override
  String get profileSendLink => 'Send link';

  @override
  String get profilePasswordTitle => 'Password';

  @override
  String get profileCurrentPasswordLabel => 'Current password';

  @override
  String get profileNewPasswordLabel => 'New password';

  @override
  String get profileConfirmPasswordLabel => 'Confirm new password';

  @override
  String get profileUpdatePassword => 'Update password';

  @override
  String get profilePasswordUpdated =>
      'Password updated. Other devices were signed out.';

  @override
  String get profilePasswordMin => 'At least 8 characters';

  @override
  String get profilePasswordMismatch => 'Passwords don\'t match';

  @override
  String get profilePasswordIncorrect => 'Current password is incorrect.';

  @override
  String get profileFieldRequired => 'Required';

  @override
  String get profileAvatarTooLarge => 'Image is too large (max 2 MB).';

  @override
  String get profileAvatarInvalidType =>
      'Unsupported image type. Use PNG, JPG, GIF, or WebP.';

  @override
  String get cancel => 'Cancel';

  @override
  String get messageActionCopy => 'Copy';

  @override
  String get messageActionForward => 'Forward';

  @override
  String get messageActionShare => 'Share';

  @override
  String get messageCopied => 'Copied to clipboard';

  @override
  String get forwardTitle => 'Forward to…';

  @override
  String forwardSent(Object name) {
    return 'Forwarded to $name';
  }

  @override
  String get forwardFailed => 'Couldn\'t forward. Please try again.';

  @override
  String get shareFailed => 'Couldn\'t share. Please try again.';

  @override
  String get reactionFailed => 'Couldn\'t send the reaction. Please try again.';

  @override
  String get messageActionDeleteForMe => 'Delete for me';

  @override
  String get messageActionDeleteForEveryone => 'Delete for everyone';

  @override
  String get deleteMessageTitle => 'Delete message?';

  @override
  String get deleteForMeConfirm =>
      'This message will be removed from your view only. Other team members will still see it.';

  @override
  String get deleteForEveryoneConfirm =>
      'This message will be deleted for all team members. The client\'s WhatsApp will keep its copy.';

  @override
  String get deleteConfirmAction => 'Delete';

  @override
  String get deleteMessageFailed =>
      'Couldn\'t delete the message. Please try again.';

  @override
  String get messageDeleted => 'This message was deleted';

  @override
  String get navReminders => 'Reminders';

  @override
  String get remindersOverdue => 'Overdue';

  @override
  String get remindersToday => 'Due today';

  @override
  String get remindersUpcoming => 'Upcoming';

  @override
  String get remindersEmptyTitle => 'All caught up';

  @override
  String get remindersEmptyBody =>
      'No open reminders assigned to you. Create them from the portal or the conversation view.';

  @override
  String get reminderComplete => 'Mark as done';

  @override
  String get reminderCompleted => 'Reminder completed';

  @override
  String get reminderSnooze15m => 'Snooze 15 minutes';

  @override
  String get reminderSnooze1h => 'Snooze 1 hour';

  @override
  String get reminderSnooze3h => 'Snooze 3 hours';

  @override
  String get reminderSnoozeTomorrow => 'Snooze until tomorrow 9:00';

  @override
  String get reminderSnoozed => 'Reminder snoozed';

  @override
  String get reminderActionFailed => 'Something went wrong — please try again';

  @override
  String get reminderOpenConversation => 'Open conversation';

  @override
  String get reminderOverdueLabel => 'Overdue';

  @override
  String get reminderActions => 'Reminder actions';

  @override
  String get clientDetailTitle => 'Client details';

  @override
  String get clientDetailGroupProfile => 'Profile & team';

  @override
  String get clientDetailGroupActivity => 'Activity';

  @override
  String get clientDetailGroupCommerce => 'Marketing & commerce';

  @override
  String get clientDetailLoadError =>
      'Couldn\'t load this contact. Please try again.';

  @override
  String get clientDetailOpenChat => 'Open chat';

  @override
  String get clientDetailJoined => 'Joined';

  @override
  String get clientDetailLastMessage => 'Last message';

  @override
  String get clientDetailNoMessages => 'No messages yet';

  @override
  String get clientDetailContactId => 'Contact ID';

  @override
  String get clientDetailCopiedId => 'Contact ID copied';

  @override
  String get clientDetailProfile => 'Profile';

  @override
  String get clientDetailClear => 'Clear';

  @override
  String get clientDetailTeam => 'Team';

  @override
  String get clientDetailAssignee => 'Assignee';

  @override
  String get clientDetailStatus => 'Status';

  @override
  String get clientDetailNoThread =>
      'No conversation thread yet — nothing to assign.';

  @override
  String get clientDetailNotes => 'Internal notes';

  @override
  String get clientDetailNoNotes => 'No notes yet';

  @override
  String get clientDetailAddNote => 'Add note';

  @override
  String get clientDetailDeleteNote => 'Delete note';

  @override
  String get clientDetailReminders => 'Reminders';

  @override
  String get clientDetailNoReminders => 'No open reminders for this contact.';

  @override
  String get clientDetailSegments => 'Segments';

  @override
  String get clientDetailNoSegments => 'Not in any segment';

  @override
  String get clientDetailCampaigns => 'Campaigns';

  @override
  String get clientDetailNoCampaigns => 'No campaigns yet';

  @override
  String get clientDetailUntitledCampaign => 'Untitled campaign';

  @override
  String get clientDetailRecentMessages => 'Recent messages';

  @override
  String get clientDetailNoRecentMessages => 'No messages yet';

  @override
  String get clientDetailFromClient => 'From client';

  @override
  String get clientDetailFromTeam => 'From team';

  @override
  String get clientDetailViewConversation => 'View conversation';

  @override
  String get clientDetailSuppression => 'Suppression';

  @override
  String get clientDetailSuppressionNone => 'Targetable — no active blocks';

  @override
  String get clientDetailSuppressedAll => 'All messages blocked';

  @override
  String get clientDetailLockedAll =>
      'Editing is disabled while all messages are blocked. Release the suppression to edit.';

  @override
  String get clientDetailSuppressedMarketing => 'Marketing blocked';

  @override
  String get clientDetailRelease => 'Release';

  @override
  String get clientDetailReleased => 'Suppression released';

  @override
  String get clientDetailSuppress => 'Suppress…';

  @override
  String get clientDetailSuppressTitle => 'Suppress contact';

  @override
  String get clientDetailSuppressScope => 'Scope';

  @override
  String get clientDetailSuppressReason => 'Reason';

  @override
  String get clientDetailSuppressed => 'Contact suppressed';

  @override
  String get threadStatusOpen => 'Open';

  @override
  String get threadStatusPending => 'Pending';

  @override
  String get threadStatusResolved => 'Resolved';

  @override
  String get threadStatusSnoozed => 'Snoozed';

  @override
  String get statusReceived => 'Received';

  @override
  String get orderStatusPending => 'Pending';

  @override
  String get orderStatusConfirmed => 'Confirmed';

  @override
  String get orderStatusPaid => 'Paid';

  @override
  String get orderStatusShipped => 'Shipped';

  @override
  String get orderStatusCompleted => 'Completed';

  @override
  String get orderStatusCancelled => 'Cancelled';

  @override
  String get callDirectionIncoming => 'Incoming';

  @override
  String get callDirectionOutgoing => 'Outgoing';

  @override
  String get callDirectionMissed => 'Missed';

  @override
  String get callDirectionRejected => 'Rejected';

  @override
  String get suppressionScopeMarketing => 'Marketing';

  @override
  String get suppressionScopeAll => 'All messages';

  @override
  String get suppressionReasonUserOptout => 'User opt-out';

  @override
  String get suppressionReasonManual => 'Manual';

  @override
  String get suppressionReasonHardBounce => 'Hard bounce';

  @override
  String get suppressionReasonBlockedByUser => 'Blocked by user';

  @override
  String get suppressionReasonCompliance => 'Compliance';

  @override
  String suppressionByJourney(String name) {
    return 'Suppressed by journey $name';
  }

  @override
  String get messageActionCreateReminder => 'Create reminder';

  @override
  String get reminderTitleLabel => 'Title';

  @override
  String get reminderTitleRequired => 'Please enter a title';

  @override
  String get createReminderDueLabel => 'Due';

  @override
  String get reminderDueIn2h => 'In 2 hours';

  @override
  String get reminderDueTomorrow9 => 'Tomorrow 9:00';

  @override
  String get reminderDueCustom => 'Custom…';

  @override
  String get reminderDueMustBeFuture => 'Pick a time in the future';

  @override
  String get reminderAssignToLabel => 'Assign to';

  @override
  String get assigneeMe => 'Me';

  @override
  String get reminderNotesLabel => 'Notes (optional)';

  @override
  String get createAction => 'Create';

  @override
  String get reminderCreated => 'Reminder created';

  @override
  String get reminderCreateFailed =>
      'Couldn\'t create the reminder. Please try again.';

  @override
  String get messageTooFarBack =>
      'This message is too far back in the history to jump to.';

  @override
  String get clientDetailScheduledMessages => 'Scheduled Messages';

  @override
  String get clientDetailNoScheduledMessages =>
      'No scheduled messages for this contact.';

  @override
  String get scheduledMessageChip => 'Scheduled';

  @override
  String scheduledMessageFor(Object when) {
    return 'Scheduled for $when';
  }

  @override
  String get scheduledMessageSendNow => 'Send now';

  @override
  String get scheduledMessageScheduleToggle => 'Schedule';

  @override
  String get scheduledMessagePickDateTime => 'Pick date & time';

  @override
  String get scheduledMessageMustBeFuture => 'Pick a time in the future';

  @override
  String get scheduledMessageSendButton => 'Send';

  @override
  String get scheduledMessageScheduleButton => 'Schedule message';

  @override
  String get scheduledMessageSaveButton => 'Save changes';

  @override
  String get scheduledMessageCreated => 'Message scheduled';

  @override
  String get scheduledMessageCreateFailed =>
      'Couldn\'t schedule the message. Please try again.';

  @override
  String get scheduledMessageUpdated => 'Scheduled message updated';

  @override
  String get scheduledMessageUpdateFailed =>
      'Couldn\'t update the scheduled message. Please try again.';

  @override
  String get scheduledMessageActionsTitle => 'Scheduled message';

  @override
  String get scheduledMessageView => 'View details';

  @override
  String get scheduledMessageEdit => 'Edit';

  @override
  String get scheduledMessageCancelAction => 'Cancel message';

  @override
  String get scheduledMessageRetryAction => 'Retry now';

  @override
  String get scheduledMessageRescheduleAction => 'Reschedule';

  @override
  String get scheduledMessageCancelTitle => 'Cancel scheduled message?';

  @override
  String get scheduledMessageCancelConfirm =>
      'This scheduled message won\'t be sent. This can\'t be undone.';

  @override
  String get scheduledMessageCancelReasonLabel => 'Reason (optional)';

  @override
  String get scheduledMessageCancelledSnack => 'Scheduled message cancelled';

  @override
  String get scheduledMessageCancelFailed =>
      'Couldn\'t cancel. Please try again.';

  @override
  String get scheduledMessageRetriedSnack => 'Message re-sent';

  @override
  String get scheduledMessageRetryFailed =>
      'Couldn\'t retry. Please try again.';

  @override
  String get scheduledMessageRescheduledSnack => 'Message rescheduled';

  @override
  String get scheduledMessageRescheduleFailed =>
      'Couldn\'t reschedule. Please try again.';

  @override
  String get scheduledMessageDetailsTitle => 'Scheduled message';

  @override
  String get scheduledMessageErrorLabel => 'Error';

  @override
  String get scheduledMessageActivityTitle => 'Activity';

  @override
  String get scheduledMessageStatusPending => 'Pending';

  @override
  String get scheduledMessageStatusSent => 'Sent';

  @override
  String get scheduledMessageStatusCancelled => 'Cancelled';

  @override
  String get scheduledMessageStatusFailed => 'Failed';

  @override
  String get scheduledMessageEventScheduled => 'Scheduled';

  @override
  String get scheduledMessageEventEdited => 'Edited';

  @override
  String get scheduledMessageEventCancelled => 'Cancelled';

  @override
  String get scheduledMessageEventSent => 'Sent';

  @override
  String get scheduledMessageEventFailed => 'Failed';

  @override
  String get scheduledMessageTemplateUnavailable =>
      'This template is no longer available, so its content can\'t be edited — you can still reschedule it.';

  @override
  String get scheduledMessageLoadFailed =>
      'Couldn\'t load this scheduled message.';

  @override
  String get noPhoneChannelContact =>
      'This contact has no phone number — reply from their channel conversation in the web portal.';

  @override
  String get channelWhatsapp => 'WhatsApp';

  @override
  String get channelInstagram => 'Instagram';

  @override
  String get channelMessenger => 'Messenger';

  @override
  String get channelSms => 'SMS';

  @override
  String get channelEmail => 'Email';

  @override
  String get channelTelegram => 'Telegram';

  @override
  String get telegramBotBlocked =>
      'The contact blocked this bot. Messages cannot be delivered until they unblock it.';

  @override
  String get telegramBotUnblocked => 'The contact unblocked this bot.';

  @override
  String get channelHumanAgentLabel => 'Send as human agent (7-day window)';

  @override
  String get channelWindowClosed =>
      'The messaging window has closed. You can reply after the customer messages you again.';

  @override
  String get channelSendFailed => 'Sending failed. Please try again.';

  @override
  String get storyReply => 'Replied to your story';

  @override
  String get storyMention => 'Mentioned you in a story';

  @override
  String get unsupportedMessage => 'Unsupported message';

  @override
  String get clientPhoneNumbersTitle => 'Phone numbers';

  @override
  String get clientPhoneNumberPrimary => 'Primary';

  @override
  String get clientPhoneNumberAdd => 'Add number';

  @override
  String get clientPhoneNumberAddTitle => 'Add phone number';

  @override
  String get clientPhoneNumberHint => 'Phone number (country code first)';

  @override
  String get clientPhoneNumberLabelHint => 'Label (optional)';

  @override
  String get clientPhoneNumberMakePrimary => 'Make primary';

  @override
  String get clientPhoneNumberRemove => 'Remove';

  @override
  String clientPhoneNumberRemoveConfirm(String phone) {
    return 'Remove $phone from this profile? Messages to this number will no longer reach this contact.';
  }

  @override
  String get clientPhoneNumberAdded => 'Number added';

  @override
  String get clientPhoneNumberRemoved => 'Number removed';

  @override
  String get clientPhoneNumberPrimarySet => 'Primary number updated';

  @override
  String get clientPhoneNumberActionFailed => 'Something went wrong';

  @override
  String get clientPhoneNumberSave => 'Save';

  @override
  String get mergeContactAction => 'Merge another contact';

  @override
  String get mergeContactTitle => 'Merge contact';

  @override
  String get mergeContactExplainer =>
      'The other contact\'s conversations and numbers move onto this profile. You can undo a merge later.';

  @override
  String get mergeContactSearchHint => 'Search a contact to merge in…';

  @override
  String get mergeContactConfirm => 'Merge';

  @override
  String get mergeContactDone => 'Contacts merged';

  @override
  String get mergeContactFailed => 'Merge failed';

  @override
  String get chatSendTo => 'Send to';

  @override
  String get clientDetailEditName => 'Edit name';

  @override
  String get clientDetailEditNameHint =>
      'The name your workspace sees for this client. Other workspaces and the customer\'s WhatsApp profile are not affected.';

  @override
  String get clientDetailNameLabel => 'Name in this workspace';

  @override
  String clientDetailWhatsAppName(String name) {
    return 'WhatsApp name: $name';
  }

  @override
  String get clientDetailUseWhatsAppName => 'Use WhatsApp name';

  @override
  String get clientDetailNameSaved => 'Name updated';

  @override
  String get clientDetailNameReset => 'Showing the WhatsApp name again';

  @override
  String get clientDetailNameForbidden =>
      'You don\'t have permission to edit this client\'s name';

  @override
  String get clientDetailNameSaveFailed =>
      'Couldn\'t update the name. Please try again.';

  @override
  String get clientDetailNameSave => 'Save';

  @override
  String get clientDetailNameCancel => 'Cancel';

  @override
  String get navToday => 'Today';

  @override
  String get navMore => 'More';

  @override
  String get teamsTitle => 'Teams';

  @override
  String get teamsNew => 'New team';

  @override
  String get teamsBack => 'Back to teams';

  @override
  String teamsMembers(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count members',
      one: '1 member',
    );
    return '$_temp0';
  }

  @override
  String teamsMembersOpen(int count, int open) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count members',
      one: '1 member',
    );
    return '$_temp0, $open open';
  }

  @override
  String get teamsNoMembers => 'No members yet';

  @override
  String get teamsEmptyBody => 'Add the people who work on this team.';

  @override
  String get teamsEmptyTag => 'Empty';

  @override
  String teamsNoTeamTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count people are in no team',
      one: '1 person is in no team',
    );
    return '$_temp0';
  }

  @override
  String get teamsAddToTeam => 'Add to a team';

  @override
  String get teamsNoneTitle => 'No teams yet';

  @override
  String get teamsNoneBody =>
      'Group people under a lead and see how each group is doing.';

  @override
  String get teamsGone => 'This team no longer exists.';

  @override
  String teamsLedBy(String names) {
    return 'Led by $names.';
  }

  @override
  String get teamsNoLead => 'No lead yet.';

  @override
  String teamsOpenChats(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count open chats.',
      one: '1 open chat.',
    );
    return '$_temp0';
  }

  @override
  String get teamsLead => 'Lead';

  @override
  String teamsOpen(int count) {
    return '$count open';
  }

  @override
  String get teamsAddMembers => 'Add members';

  @override
  String get teamsMenu => 'Rename or delete';

  @override
  String get teamsRename => 'Rename';

  @override
  String get teamsDelete => 'Delete team';

  @override
  String teamsMemberMore(String name) {
    return 'More for $name';
  }

  @override
  String get teamsMakeLead => 'Make lead';

  @override
  String get teamsRemoveLead => 'Remove as lead';

  @override
  String get teamsMove => 'Move to another team';

  @override
  String get teamsRemove => 'Remove from team';

  @override
  String get teamsNowWorking => 'Working';

  @override
  String get teamsNowAway => 'Away';

  @override
  String get teamsNowBreak => 'On a break';

  @override
  String get teamsNowMeeting => 'In a meeting';

  @override
  String get teamsNowCoaching => 'Coaching';

  @override
  String get teamsNowOffline => 'Offline';

  @override
  String get teamsNameLabel => 'Team name';

  @override
  String get teamsLeadLabel => 'Lead';

  @override
  String get teamsLeadNone => 'No lead yet';

  @override
  String get teamsCreate => 'Create team';

  @override
  String get teamsCreated => 'Team created';

  @override
  String get teamsCreatedNoLead =>
      'Team created, but the lead could not be added. Add them from the team.';

  @override
  String get teamsRenameTitle => 'Rename team';

  @override
  String get teamsSave => 'Save';

  @override
  String teamsDeleteTitle(String team) {
    return 'Delete $team?';
  }

  @override
  String get teamsDeleteBody =>
      'Its members keep their accounts and their open chats. They are in no team until you add them to one.';

  @override
  String teamsRemoveTitle(String name, String team) {
    return 'Remove $name from $team?';
  }

  @override
  String get teamsRemoveBody => 'They keep their account and their open chats.';

  @override
  String get teamsRemoveConfirm => 'Remove';

  @override
  String teamsAddTitle(String team) {
    return 'Add members to $team';
  }

  @override
  String get teamsAddSearch => 'Search by name';

  @override
  String get teamsAddNone => 'Everyone is already in this team.';

  @override
  String get teamsNoResults => 'No one matches.';

  @override
  String teamsAddCount(int count) {
    return 'Add $count';
  }

  @override
  String teamsAdded(int count, String team) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count people added to $team',
      one: '1 person added to $team',
    );
    return '$_temp0';
  }

  @override
  String teamsAddedSome(int done, int total) {
    return 'Added $done of $total. Try the rest again.';
  }

  @override
  String get teamsPickTeam => 'Team';

  @override
  String teamsMoveTitle(String name) {
    return 'Move $name to';
  }

  @override
  String teamsMoved(String name, String team) {
    return '$name moved to $team';
  }

  @override
  String teamsMovedHalf(String name, String team, String from) {
    return '$name was added to $team but is still in $from. Remove them there.';
  }

  @override
  String get teamsActionFailed => 'That didn\'t work. Try again.';

  @override
  String todayCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count things need you.',
      one: '1 thing needs you.',
    );
    return '$_temp0';
  }

  @override
  String get todayNothing => 'Nothing needs you right now.';

  @override
  String todayWaiting(String name) {
    return '$name is waiting';
  }

  @override
  String get todayReply => 'Reply';

  @override
  String get todayOpenChat => 'Open chat';

  @override
  String get todayDone => 'Done';

  @override
  String todayDueOn(String when) {
    return 'Due $when';
  }

  @override
  String todayDueAt(String time) {
    return 'Due today at $time';
  }

  @override
  String todayMoreChats(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count more unread chats',
      one: '1 more unread chat',
    );
    return '$_temp0';
  }

  @override
  String get todayChatsFailed =>
      'Unread chats could not be loaded. Pull down to try again.';

  @override
  String get todayRemindersFailed =>
      'Reminders could not be loaded. Pull down to try again.';

  @override
  String remindersMarkDone(String title) {
    return 'Mark done: $title';
  }

  @override
  String get remindersNoClient => 'No client';

  @override
  String get moreNotificationsSubtitle => 'Alerts and mentions';

  @override
  String get moreTeamsSubtitle => 'Who is in each team and what they hold';

  @override
  String moreUnread(int count) {
    return '$count new';
  }

  @override
  String get composerTemplateOnly => 'Only a template can be sent now';

  @override
  String get teamsUnknownMember => 'Member';

  @override
  String get reminderPriorityHigh => 'High priority';

  @override
  String get messageActionsTitle => 'Message actions';

  @override
  String get messageActionsClose => 'Close';

  @override
  String get messageActionsReact => 'React';

  @override
  String get messageActionRemind => 'Remind me about this';

  @override
  String get messageActionTeamNote => 'Save as a team note';

  @override
  String get messageActionCopyCaption => 'Copy caption';

  @override
  String get messageActionDelivery => 'Delivery';

  @override
  String get messageActionTryAgain => 'Try again';

  @override
  String get messageActionEditAgain => 'Edit and send again';

  @override
  String get messageActionDelete => 'Delete';

  @override
  String messageNotSentAt(String time) {
    return 'Not sent, $time';
  }

  @override
  String get messageNotSentWhy => 'This message was not sent.';

  @override
  String messageNotSentWhyName(String name) {
    return 'This message was not sent. $name has not seen it.';
  }

  @override
  String get messageClosedTitle => 'Replies and reactions are closed';

  @override
  String get messageClosedBody =>
      'The last message from this client is more than 24 hours old. They open again when the client writes.';

  @override
  String messageClosedBodyName(String name) {
    return '$name last wrote more than 24 hours ago. They open again when $name writes.';
  }
}
