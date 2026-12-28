import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_ar.dart';
import 'app_localizations_en.dart';
import 'app_localizations_fr.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'arb/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegates.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        ...GlobalMaterialLocalizations.delegates,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('ar'),
    Locale('en'),
    Locale('fr'),
  ];

  /// No description provided for @appTitle.
  ///
  /// In en, this message translates to:
  /// **'Lumenta'**
  String get appTitle;

  /// No description provided for @loginTitle.
  ///
  /// In en, this message translates to:
  /// **'Sign in'**
  String get loginTitle;

  /// No description provided for @loginSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Welcome back to Lumenta'**
  String get loginSubtitle;

  /// No description provided for @emailLabel.
  ///
  /// In en, this message translates to:
  /// **'Email'**
  String get emailLabel;

  /// No description provided for @passwordLabel.
  ///
  /// In en, this message translates to:
  /// **'Password'**
  String get passwordLabel;

  /// No description provided for @loginButton.
  ///
  /// In en, this message translates to:
  /// **'Sign in'**
  String get loginButton;

  /// No description provided for @loginError.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t sign in. Check your details and try again.'**
  String get loginError;

  /// No description provided for @tenantPickerTitle.
  ///
  /// In en, this message translates to:
  /// **'Choose a workspace'**
  String get tenantPickerTitle;

  /// No description provided for @tenantMobileLoginDisabled.
  ///
  /// In en, this message translates to:
  /// **'Mobile login is not enabled for this workspace. Contact your administrator.'**
  String get tenantMobileLoginDisabled;

  /// No description provided for @tenantAccessRevoked.
  ///
  /// In en, this message translates to:
  /// **'Your access to that workspace has been disabled by an administrator.'**
  String get tenantAccessRevoked;

  /// No description provided for @tenantPickerEmpty.
  ///
  /// In en, this message translates to:
  /// **'You don\'t belong to any workspace yet.'**
  String get tenantPickerEmpty;

  /// No description provided for @switchTenant.
  ///
  /// In en, this message translates to:
  /// **'Switch workspace'**
  String get switchTenant;

  /// No description provided for @logout.
  ///
  /// In en, this message translates to:
  /// **'Log out'**
  String get logout;

  /// No description provided for @navClients.
  ///
  /// In en, this message translates to:
  /// **'Clients'**
  String get navClients;

  /// No description provided for @navChats.
  ///
  /// In en, this message translates to:
  /// **'Chats'**
  String get navChats;

  /// No description provided for @navInbox.
  ///
  /// In en, this message translates to:
  /// **'Inbox'**
  String get navInbox;

  /// No description provided for @navNotifications.
  ///
  /// In en, this message translates to:
  /// **'Notifications'**
  String get navNotifications;

  /// No description provided for @inboxViewMine.
  ///
  /// In en, this message translates to:
  /// **'Mine'**
  String get inboxViewMine;

  /// No description provided for @inboxViewUnassigned.
  ///
  /// In en, this message translates to:
  /// **'Unassigned'**
  String get inboxViewUnassigned;

  /// No description provided for @inboxViewOpen.
  ///
  /// In en, this message translates to:
  /// **'Open'**
  String get inboxViewOpen;

  /// No description provided for @inboxViewSnoozed.
  ///
  /// In en, this message translates to:
  /// **'Snoozed'**
  String get inboxViewSnoozed;

  /// No description provided for @inboxViewAll.
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get inboxViewAll;

  /// No description provided for @inboxEmpty.
  ///
  /// In en, this message translates to:
  /// **'No conversations match this view'**
  String get inboxEmpty;

  /// No description provided for @inboxAssignToMe.
  ///
  /// In en, this message translates to:
  /// **'Assign to me'**
  String get inboxAssignToMe;

  /// No description provided for @inboxStatusResolved.
  ///
  /// In en, this message translates to:
  /// **'Mark resolved'**
  String get inboxStatusResolved;

  /// No description provided for @inboxStatusPending.
  ///
  /// In en, this message translates to:
  /// **'Mark pending'**
  String get inboxStatusPending;

  /// No description provided for @inboxAddNote.
  ///
  /// In en, this message translates to:
  /// **'Add internal note'**
  String get inboxAddNote;

  /// No description provided for @inboxNoteHint.
  ///
  /// In en, this message translates to:
  /// **'Internal note — the customer never sees it'**
  String get inboxNoteHint;

  /// No description provided for @inboxMentionHint.
  ///
  /// In en, this message translates to:
  /// **'Type @ to mention a teammate'**
  String get inboxMentionHint;

  /// No description provided for @inboxMentionNotFound.
  ///
  /// In en, this message translates to:
  /// **'No teammates match'**
  String get inboxMentionNotFound;

  /// No description provided for @inboxActionFailed.
  ///
  /// In en, this message translates to:
  /// **'Something went wrong. Please try again.'**
  String get inboxActionFailed;

  /// No description provided for @inboxCancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get inboxCancel;

  /// No description provided for @inboxSave.
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get inboxSave;

  /// No description provided for @inboxReopen.
  ///
  /// In en, this message translates to:
  /// **'Reopen'**
  String get inboxReopen;

  /// No description provided for @inboxAssignToMember.
  ///
  /// In en, this message translates to:
  /// **'Assign to member…'**
  String get inboxAssignToMember;

  /// No description provided for @inboxUnassign.
  ///
  /// In en, this message translates to:
  /// **'Unassign'**
  String get inboxUnassign;

  /// No description provided for @inboxSnoozeUntil.
  ///
  /// In en, this message translates to:
  /// **'Snooze until…'**
  String get inboxSnoozeUntil;

  /// No description provided for @inboxPriority.
  ///
  /// In en, this message translates to:
  /// **'Priority'**
  String get inboxPriority;

  /// No description provided for @inboxPriorityLow.
  ///
  /// In en, this message translates to:
  /// **'Low'**
  String get inboxPriorityLow;

  /// No description provided for @inboxPriorityNormal.
  ///
  /// In en, this message translates to:
  /// **'Normal'**
  String get inboxPriorityNormal;

  /// No description provided for @inboxPriorityHigh.
  ///
  /// In en, this message translates to:
  /// **'High'**
  String get inboxPriorityHigh;

  /// No description provided for @inboxLabels.
  ///
  /// In en, this message translates to:
  /// **'Labels'**
  String get inboxLabels;

  /// No description provided for @inboxNoLabels.
  ///
  /// In en, this message translates to:
  /// **'No labels defined yet'**
  String get inboxNoLabels;

  /// No description provided for @inboxAssigneeUnassigned.
  ///
  /// In en, this message translates to:
  /// **'Unassigned'**
  String get inboxAssigneeUnassigned;

  /// No description provided for @contactDetails.
  ///
  /// In en, this message translates to:
  /// **'Contact details'**
  String get contactDetails;

  /// No description provided for @contactLifecycle.
  ///
  /// In en, this message translates to:
  /// **'Lifecycle stage'**
  String get contactLifecycle;

  /// No description provided for @contactNoStage.
  ///
  /// In en, this message translates to:
  /// **'No stage'**
  String get contactNoStage;

  /// No description provided for @contactOptIn.
  ///
  /// In en, this message translates to:
  /// **'Marketing opt-in'**
  String get contactOptIn;

  /// No description provided for @contactFields.
  ///
  /// In en, this message translates to:
  /// **'Custom fields'**
  String get contactFields;

  /// No description provided for @contactNoFields.
  ///
  /// In en, this message translates to:
  /// **'No custom fields'**
  String get contactNoFields;

  /// No description provided for @commonYes.
  ///
  /// In en, this message translates to:
  /// **'Yes'**
  String get commonYes;

  /// No description provided for @commonNo.
  ///
  /// In en, this message translates to:
  /// **'No'**
  String get commonNo;

  /// No description provided for @clientDetailPreviewHint.
  ///
  /// In en, this message translates to:
  /// **'View only — manage this client from the web portal'**
  String get clientDetailPreviewHint;

  /// No description provided for @contactLoadError.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t load contact details.'**
  String get contactLoadError;

  /// No description provided for @contactSaveFailed.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t save. Please try again.'**
  String get contactSaveFailed;

  /// No description provided for @contactCameFrom.
  ///
  /// In en, this message translates to:
  /// **'Came from:'**
  String get contactCameFrom;

  /// No description provided for @ordersTitle.
  ///
  /// In en, this message translates to:
  /// **'Orders'**
  String get ordersTitle;

  /// No description provided for @ordersEmpty.
  ///
  /// In en, this message translates to:
  /// **'No orders for this contact'**
  String get ordersEmpty;

  /// No description provided for @ordersActionFailed.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t update. Please try again.'**
  String get ordersActionFailed;

  /// No description provided for @clientDetailCallsTitle.
  ///
  /// In en, this message translates to:
  /// **'Calls'**
  String get clientDetailCallsTitle;

  /// No description provided for @clientDetailCallsEmpty.
  ///
  /// In en, this message translates to:
  /// **'No calls for this contact'**
  String get clientDetailCallsEmpty;

  /// No description provided for @clientDetailDocumentsTitle.
  ///
  /// In en, this message translates to:
  /// **'Documents'**
  String get clientDetailDocumentsTitle;

  /// No description provided for @clientDetailDocumentsEmpty.
  ///
  /// In en, this message translates to:
  /// **'No documents for this contact'**
  String get clientDetailDocumentsEmpty;

  /// No description provided for @clientDetailDocumentOpenFailed.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t open the document'**
  String get clientDetailDocumentOpenFailed;

  /// No description provided for @clientDetailDocumentCategoryEstimation.
  ///
  /// In en, this message translates to:
  /// **'Estimation'**
  String get clientDetailDocumentCategoryEstimation;

  /// No description provided for @clientDetailDocumentCategoryContract.
  ///
  /// In en, this message translates to:
  /// **'Contract'**
  String get clientDetailDocumentCategoryContract;

  /// No description provided for @clientDetailDocumentCategoryOther.
  ///
  /// In en, this message translates to:
  /// **'Other'**
  String get clientDetailDocumentCategoryOther;

  /// No description provided for @liveCallInProgress.
  ///
  /// In en, this message translates to:
  /// **'On a call'**
  String get liveCallInProgress;

  /// No description provided for @liveCallWith.
  ///
  /// In en, this message translates to:
  /// **'On a call with {name}'**
  String liveCallWith(String name);

  /// No description provided for @clientsTitle.
  ///
  /// In en, this message translates to:
  /// **'Clients'**
  String get clientsTitle;

  /// No description provided for @searchClients.
  ///
  /// In en, this message translates to:
  /// **'Search clients'**
  String get searchClients;

  /// No description provided for @searchGlobalTitle.
  ///
  /// In en, this message translates to:
  /// **'Search'**
  String get searchGlobalTitle;

  /// No description provided for @searchGlobalHint.
  ///
  /// In en, this message translates to:
  /// **'Search clients, messages, notes…'**
  String get searchGlobalHint;

  /// No description provided for @searchMinChars.
  ///
  /// In en, this message translates to:
  /// **'Type at least 2 characters to search across clients, messages, notes and more'**
  String get searchMinChars;

  /// No description provided for @searchNoResults.
  ///
  /// In en, this message translates to:
  /// **'No matches for “{query}”'**
  String searchNoResults(Object query);

  /// No description provided for @searchSourceCustomField.
  ///
  /// In en, this message translates to:
  /// **'Custom field'**
  String get searchSourceCustomField;

  /// No description provided for @searchSourceMessage.
  ///
  /// In en, this message translates to:
  /// **'Message'**
  String get searchSourceMessage;

  /// No description provided for @searchSourceNote.
  ///
  /// In en, this message translates to:
  /// **'Note'**
  String get searchSourceNote;

  /// No description provided for @searchSourceHeadline.
  ///
  /// In en, this message translates to:
  /// **'Ad headline'**
  String get searchSourceHeadline;

  /// No description provided for @clientsEmpty.
  ///
  /// In en, this message translates to:
  /// **'No clients yet'**
  String get clientsEmpty;

  /// No description provided for @chatsTitle.
  ///
  /// In en, this message translates to:
  /// **'Chats'**
  String get chatsTitle;

  /// No description provided for @chatsEmpty.
  ///
  /// In en, this message translates to:
  /// **'No conversations yet'**
  String get chatsEmpty;

  /// No description provided for @navYou.
  ///
  /// In en, this message translates to:
  /// **'You'**
  String get navYou;

  /// No description provided for @chatsFilterAll.
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get chatsFilterAll;

  /// No description provided for @chatsFilterUnread.
  ///
  /// In en, this message translates to:
  /// **'Unread'**
  String get chatsFilterUnread;

  /// No description provided for @chatsFilterUnreadCount.
  ///
  /// In en, this message translates to:
  /// **'Unread {count}'**
  String chatsFilterUnreadCount(int count);

  /// No description provided for @chatsNoUnreadTitle.
  ///
  /// In en, this message translates to:
  /// **'You\'re all caught up'**
  String get chatsNoUnreadTitle;

  /// No description provided for @chatsNoUnreadBody.
  ///
  /// In en, this message translates to:
  /// **'No unread chats right now'**
  String get chatsNoUnreadBody;

  /// No description provided for @chatsPin.
  ///
  /// In en, this message translates to:
  /// **'Pin chat'**
  String get chatsPin;

  /// No description provided for @chatsUnpin.
  ///
  /// In en, this message translates to:
  /// **'Unpin chat'**
  String get chatsUnpin;

  /// No description provided for @chatsPinned.
  ///
  /// In en, this message translates to:
  /// **'Pinned'**
  String get chatsPinned;

  /// No description provided for @chatsMarkRead.
  ///
  /// In en, this message translates to:
  /// **'Mark as read'**
  String get chatsMarkRead;

  /// No description provided for @chatsOpenProfile.
  ///
  /// In en, this message translates to:
  /// **'View profile'**
  String get chatsOpenProfile;

  /// No description provided for @chatsMoreActions.
  ///
  /// In en, this message translates to:
  /// **'More'**
  String get chatsMoreActions;

  /// No description provided for @chatsNewChat.
  ///
  /// In en, this message translates to:
  /// **'New chat'**
  String get chatsNewChat;

  /// No description provided for @newChatSearchHint.
  ///
  /// In en, this message translates to:
  /// **'Name or number'**
  String get newChatSearchHint;

  /// No description provided for @newChatRecent.
  ///
  /// In en, this message translates to:
  /// **'Recent chats'**
  String get newChatRecent;

  /// No description provided for @newChatAllClients.
  ///
  /// In en, this message translates to:
  /// **'All clients'**
  String get newChatAllClients;

  /// No description provided for @newChatNoResults.
  ///
  /// In en, this message translates to:
  /// **'No clients match'**
  String get newChatNoResults;

  /// No description provided for @newChatSearchEverything.
  ///
  /// In en, this message translates to:
  /// **'Search messages, notes and more'**
  String get newChatSearchEverything;

  /// No description provided for @youWorkspace.
  ///
  /// In en, this message translates to:
  /// **'Workspace'**
  String get youWorkspace;

  /// No description provided for @youAccount.
  ///
  /// In en, this message translates to:
  /// **'Account'**
  String get youAccount;

  /// No description provided for @youProfileSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Name, photo, language, password'**
  String get youProfileSubtitle;

  /// No description provided for @youClientsSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Browse and search your contacts'**
  String get youClientsSubtitle;

  /// No description provided for @chatAssign.
  ///
  /// In en, this message translates to:
  /// **'Assign to team member'**
  String get chatAssign;

  /// No description provided for @chatSentBy.
  ///
  /// In en, this message translates to:
  /// **'Sent by {name}'**
  String chatSentBy(Object name);

  /// No description provided for @chatSentByHint.
  ///
  /// In en, this message translates to:
  /// **'Only your team can see who sent a message.'**
  String get chatSentByHint;

  /// No description provided for @chatNoteAdded.
  ///
  /// In en, this message translates to:
  /// **'Internal note added'**
  String get chatNoteAdded;

  /// No description provided for @notificationsTitle.
  ///
  /// In en, this message translates to:
  /// **'Notifications'**
  String get notificationsTitle;

  /// No description provided for @notificationsEmpty.
  ///
  /// In en, this message translates to:
  /// **'You\'re all caught up'**
  String get notificationsEmpty;

  /// No description provided for @markAllRead.
  ///
  /// In en, this message translates to:
  /// **'Mark all as read'**
  String get markAllRead;

  /// No description provided for @previewPhoto.
  ///
  /// In en, this message translates to:
  /// **'Photo'**
  String get previewPhoto;

  /// No description provided for @previewVoice.
  ///
  /// In en, this message translates to:
  /// **'Voice note'**
  String get previewVoice;

  /// No description provided for @previewAudio.
  ///
  /// In en, this message translates to:
  /// **'Audio'**
  String get previewAudio;

  /// No description provided for @previewVideo.
  ///
  /// In en, this message translates to:
  /// **'Video'**
  String get previewVideo;

  /// No description provided for @previewDocument.
  ///
  /// In en, this message translates to:
  /// **'Document'**
  String get previewDocument;

  /// No description provided for @previewLocation.
  ///
  /// In en, this message translates to:
  /// **'Location'**
  String get previewLocation;

  /// No description provided for @previewSticker.
  ///
  /// In en, this message translates to:
  /// **'Sticker'**
  String get previewSticker;

  /// No description provided for @previewContact.
  ///
  /// In en, this message translates to:
  /// **'Contact'**
  String get previewContact;

  /// No description provided for @contactAndOthers.
  ///
  /// In en, this message translates to:
  /// **'{name} and {count, plural, one{# other} other{# others}}'**
  String contactAndOthers(Object name, num count);

  /// No description provided for @contactViewDetails.
  ///
  /// In en, this message translates to:
  /// **'View contact'**
  String get contactViewDetails;

  /// No description provided for @contactsViewAll.
  ///
  /// In en, this message translates to:
  /// **'View all'**
  String get contactsViewAll;

  /// No description provided for @contactDetailsTitle.
  ///
  /// In en, this message translates to:
  /// **'Shared contacts'**
  String get contactDetailsTitle;

  /// No description provided for @contactNumberCopied.
  ///
  /// In en, this message translates to:
  /// **'Number copied'**
  String get contactNumberCopied;

  /// No description provided for @flowResponseTitle.
  ///
  /// In en, this message translates to:
  /// **'Interactive Response'**
  String get flowResponseTitle;

  /// No description provided for @flowResponseReceived.
  ///
  /// In en, this message translates to:
  /// **'Response received'**
  String get flowResponseReceived;

  /// No description provided for @flowResponseDetailsTitle.
  ///
  /// In en, this message translates to:
  /// **'Customer Response'**
  String get flowResponseDetailsTitle;

  /// No description provided for @flowFieldColumn.
  ///
  /// In en, this message translates to:
  /// **'Field'**
  String get flowFieldColumn;

  /// No description provided for @flowValueColumn.
  ///
  /// In en, this message translates to:
  /// **'Value'**
  String get flowValueColumn;

  /// No description provided for @flowValueYes.
  ///
  /// In en, this message translates to:
  /// **'Yes'**
  String get flowValueYes;

  /// No description provided for @flowValueNo.
  ///
  /// In en, this message translates to:
  /// **'No'**
  String get flowValueNo;

  /// No description provided for @close.
  ///
  /// In en, this message translates to:
  /// **'Close'**
  String get close;

  /// No description provided for @chatProductView.
  ///
  /// In en, this message translates to:
  /// **'View'**
  String get chatProductView;

  /// No description provided for @chatOrderItems.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{{count} item} other{{count} items}}'**
  String chatOrderItems(num count);

  /// No description provided for @chatOrderEstimatedTotal.
  ///
  /// In en, this message translates to:
  /// **'{total} (estimated total)'**
  String chatOrderEstimatedTotal(Object total);

  /// No description provided for @chatOrderViewCart.
  ///
  /// In en, this message translates to:
  /// **'View sent cart'**
  String get chatOrderViewCart;

  /// No description provided for @chatOrderDetailsTitle.
  ///
  /// In en, this message translates to:
  /// **'Order details'**
  String get chatOrderDetailsTitle;

  /// No description provided for @chatOrderProductColumn.
  ///
  /// In en, this message translates to:
  /// **'Product'**
  String get chatOrderProductColumn;

  /// No description provided for @chatOrderQuantityColumn.
  ///
  /// In en, this message translates to:
  /// **'Qty'**
  String get chatOrderQuantityColumn;

  /// No description provided for @chatOrderPriceColumn.
  ///
  /// In en, this message translates to:
  /// **'Price'**
  String get chatOrderPriceColumn;

  /// No description provided for @statusSent.
  ///
  /// In en, this message translates to:
  /// **'Sent'**
  String get statusSent;

  /// No description provided for @statusDelivered.
  ///
  /// In en, this message translates to:
  /// **'Delivered'**
  String get statusDelivered;

  /// No description provided for @statusRead.
  ///
  /// In en, this message translates to:
  /// **'Read'**
  String get statusRead;

  /// No description provided for @statusFailed.
  ///
  /// In en, this message translates to:
  /// **'Failed'**
  String get statusFailed;

  /// No description provided for @retry.
  ///
  /// In en, this message translates to:
  /// **'Retry'**
  String get retry;

  /// No description provided for @loadingError.
  ///
  /// In en, this message translates to:
  /// **'Something went wrong'**
  String get loadingError;

  /// No description provided for @today.
  ///
  /// In en, this message translates to:
  /// **'Today'**
  String get today;

  /// No description provided for @yesterday.
  ///
  /// In en, this message translates to:
  /// **'Yesterday'**
  String get yesterday;

  /// No description provided for @transcription.
  ///
  /// In en, this message translates to:
  /// **'Transcription'**
  String get transcription;

  /// No description provided for @transcribedByLume.
  ///
  /// In en, this message translates to:
  /// **'Transcribed by Lume'**
  String get transcribedByLume;

  /// No description provided for @lumeVoiceReply.
  ///
  /// In en, this message translates to:
  /// **'Lume voice reply'**
  String get lumeVoiceReply;

  /// No description provided for @lumeTranscribing.
  ///
  /// In en, this message translates to:
  /// **'Lume is transcribing…'**
  String get lumeTranscribing;

  /// No description provided for @playVoiceNote.
  ///
  /// In en, this message translates to:
  /// **'Play voice note'**
  String get playVoiceNote;

  /// No description provided for @pauseVoiceNote.
  ///
  /// In en, this message translates to:
  /// **'Pause voice note'**
  String get pauseVoiceNote;

  /// No description provided for @playbackSpeed.
  ///
  /// In en, this message translates to:
  /// **'Playback speed {speed}'**
  String playbackSpeed(String speed);

  /// No description provided for @openDocument.
  ///
  /// In en, this message translates to:
  /// **'Open document'**
  String get openDocument;

  /// No description provided for @openVideo.
  ///
  /// In en, this message translates to:
  /// **'Open video'**
  String get openVideo;

  /// No description provided for @documentOpenFailed.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t open the document. Please try again.'**
  String get documentOpenFailed;

  /// No description provided for @videoOpenFailed.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t open the video. Please try again.'**
  String get videoOpenFailed;

  /// No description provided for @documentNoApp.
  ///
  /// In en, this message translates to:
  /// **'No app on this device can open this file type.'**
  String get documentNoApp;

  /// No description provided for @mediaExpired.
  ///
  /// In en, this message translates to:
  /// **'This media has expired and is no longer available.'**
  String get mediaExpired;

  /// No description provided for @loginNoRecaptcha.
  ///
  /// In en, this message translates to:
  /// **'Login is not configured (missing reCAPTCHA key).'**
  String get loginNoRecaptcha;

  /// No description provided for @composerHint.
  ///
  /// In en, this message translates to:
  /// **'Message'**
  String get composerHint;

  /// No description provided for @composerRecordVoice.
  ///
  /// In en, this message translates to:
  /// **'Record a voice note'**
  String get composerRecordVoice;

  /// No description provided for @composerHoldToRecord.
  ///
  /// In en, this message translates to:
  /// **'Hold to record, release to send'**
  String get composerHoldToRecord;

  /// No description provided for @composerSlideToCancel.
  ///
  /// In en, this message translates to:
  /// **'Slide to cancel'**
  String get composerSlideToCancel;

  /// No description provided for @composerDeleteRecording.
  ///
  /// In en, this message translates to:
  /// **'Delete recording'**
  String get composerDeleteRecording;

  /// No description provided for @composerPauseRecording.
  ///
  /// In en, this message translates to:
  /// **'Pause recording'**
  String get composerPauseRecording;

  /// No description provided for @composerResumeRecording.
  ///
  /// In en, this message translates to:
  /// **'Resume recording'**
  String get composerResumeRecording;

  /// No description provided for @composerSendRecording.
  ///
  /// In en, this message translates to:
  /// **'Send voice note'**
  String get composerSendRecording;

  /// No description provided for @composerMicDenied.
  ///
  /// In en, this message translates to:
  /// **'Allow microphone access to record voice notes'**
  String get composerMicDenied;

  /// No description provided for @composerRecordFailed.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t record. Please try again.'**
  String get composerRecordFailed;

  /// No description provided for @controllerHuman.
  ///
  /// In en, this message translates to:
  /// **'Human agent'**
  String get controllerHuman;

  /// No description provided for @controllerHumanNamed.
  ///
  /// In en, this message translates to:
  /// **'Human agent · {name}'**
  String controllerHumanNamed(String name);

  /// No description provided for @controllerChatbot.
  ///
  /// In en, this message translates to:
  /// **'Chatbot'**
  String get controllerChatbot;

  /// No description provided for @controllerChatbotNamed.
  ///
  /// In en, this message translates to:
  /// **'Chatbot · {name}'**
  String controllerChatbotNamed(String name);

  /// No description provided for @controllerJourney.
  ///
  /// In en, this message translates to:
  /// **'Journey'**
  String get controllerJourney;

  /// No description provided for @controllerJourneyNamed.
  ///
  /// In en, this message translates to:
  /// **'Journey · {name}'**
  String controllerJourneyNamed(String name);

  /// No description provided for @controllerLume.
  ///
  /// In en, this message translates to:
  /// **'Lume'**
  String get controllerLume;

  /// No description provided for @controllerLumeNamed.
  ///
  /// In en, this message translates to:
  /// **'Lume · {name}'**
  String controllerLumeNamed(String name);

  /// No description provided for @controllerReleased.
  ///
  /// In en, this message translates to:
  /// **'Released'**
  String get controllerReleased;

  /// No description provided for @controllerHintHuman.
  ///
  /// In en, this message translates to:
  /// **'A team member replied recently — automations stand down until {until}'**
  String controllerHintHuman(String until);

  /// No description provided for @controllerHintChatbot.
  ///
  /// In en, this message translates to:
  /// **'An active chatbot session is answering this conversation'**
  String get controllerHintChatbot;

  /// No description provided for @controllerHintJourney.
  ///
  /// In en, this message translates to:
  /// **'An active journey is guiding this conversation'**
  String get controllerHintJourney;

  /// No description provided for @controllerHintLume.
  ///
  /// In en, this message translates to:
  /// **'Lume will answer the next incoming message'**
  String get controllerHintLume;

  /// No description provided for @controllerHintReleased.
  ///
  /// In en, this message translates to:
  /// **'No automation holds this conversation — it\'s waiting for a human'**
  String get controllerHintReleased;

  /// No description provided for @windowClosed.
  ///
  /// In en, this message translates to:
  /// **'Outside the 24-hour window. Send an approved template to start a new conversation.'**
  String get windowClosed;

  /// No description provided for @attachPhoto.
  ///
  /// In en, this message translates to:
  /// **'Photo'**
  String get attachPhoto;

  /// No description provided for @attachCamera.
  ///
  /// In en, this message translates to:
  /// **'Camera'**
  String get attachCamera;

  /// No description provided for @attachDocument.
  ///
  /// In en, this message translates to:
  /// **'Document'**
  String get attachDocument;

  /// No description provided for @sendFailed.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t send. Tap to retry.'**
  String get sendFailed;

  /// No description provided for @senderStartVia.
  ///
  /// In en, this message translates to:
  /// **'Start conversation via…'**
  String get senderStartVia;

  /// No description provided for @senderDefaultTag.
  ///
  /// In en, this message translates to:
  /// **'Default'**
  String get senderDefaultTag;

  /// No description provided for @senderInactive.
  ///
  /// In en, this message translates to:
  /// **'This number is inactive'**
  String get senderInactive;

  /// No description provided for @senderInactiveComposer.
  ///
  /// In en, this message translates to:
  /// **'This number is inactive — sending is disabled'**
  String get senderInactiveComposer;

  /// No description provided for @senderNoHistory.
  ///
  /// In en, this message translates to:
  /// **'No messages with this number yet. Send one to start the conversation.'**
  String get senderNoHistory;

  /// No description provided for @sendingAs.
  ///
  /// In en, this message translates to:
  /// **'Sending as {name} · {number}'**
  String sendingAs(Object name, Object number);

  /// No description provided for @sendingAsNameOnly.
  ///
  /// In en, this message translates to:
  /// **'Sending as {name}'**
  String sendingAsNameOnly(Object name);

  /// No description provided for @sendTemplate.
  ///
  /// In en, this message translates to:
  /// **'Send a template'**
  String get sendTemplate;

  /// No description provided for @attachTemplate.
  ///
  /// In en, this message translates to:
  /// **'Template'**
  String get attachTemplate;

  /// No description provided for @templatePickerTitle.
  ///
  /// In en, this message translates to:
  /// **'Choose a template'**
  String get templatePickerTitle;

  /// No description provided for @templateSearchHint.
  ///
  /// In en, this message translates to:
  /// **'Search templates'**
  String get templateSearchHint;

  /// No description provided for @noApprovedTemplates.
  ///
  /// In en, this message translates to:
  /// **'No approved templates'**
  String get noApprovedTemplates;

  /// No description provided for @noApprovedTemplatesHint.
  ///
  /// In en, this message translates to:
  /// **'Create templates in the Lumenta web portal.'**
  String get noApprovedTemplatesHint;

  /// No description provided for @templateFillTitle.
  ///
  /// In en, this message translates to:
  /// **'Fill in the template'**
  String get templateFillTitle;

  /// No description provided for @templatePreview.
  ///
  /// In en, this message translates to:
  /// **'Preview'**
  String get templatePreview;

  /// No description provided for @templateVarRequired.
  ///
  /// In en, this message translates to:
  /// **'Please fill in: {names}'**
  String templateVarRequired(Object names);

  /// No description provided for @templateSendFailed.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t send the template. Please try again.'**
  String get templateSendFailed;

  /// No description provided for @templateImageHeader.
  ///
  /// In en, this message translates to:
  /// **'Image'**
  String get templateImageHeader;

  /// No description provided for @templateSeeAllOptions.
  ///
  /// In en, this message translates to:
  /// **'See all options'**
  String get templateSeeAllOptions;

  /// No description provided for @templateAllOptionsTitle.
  ///
  /// In en, this message translates to:
  /// **'All options'**
  String get templateAllOptionsTitle;

  /// No description provided for @templateButtonOpenFailed.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t open that. Please try again.'**
  String get templateButtonOpenFailed;

  /// No description provided for @templateVideoHeader.
  ///
  /// In en, this message translates to:
  /// **'Video'**
  String get templateVideoHeader;

  /// No description provided for @templateDocHeader.
  ///
  /// In en, this message translates to:
  /// **'Document'**
  String get templateDocHeader;

  /// No description provided for @templateMarketingUsWarning.
  ///
  /// In en, this message translates to:
  /// **'Marketing templates to US numbers may be blocked by Meta.'**
  String get templateMarketingUsWarning;

  /// No description provided for @profileTitle.
  ///
  /// In en, this message translates to:
  /// **'Profile'**
  String get profileTitle;

  /// No description provided for @profilePictureTitle.
  ///
  /// In en, this message translates to:
  /// **'Profile picture'**
  String get profilePictureTitle;

  /// No description provided for @profileUploadPicture.
  ///
  /// In en, this message translates to:
  /// **'Upload picture'**
  String get profileUploadPicture;

  /// No description provided for @profileRemovePicture.
  ///
  /// In en, this message translates to:
  /// **'Remove'**
  String get profileRemovePicture;

  /// No description provided for @profileIdentityTitle.
  ///
  /// In en, this message translates to:
  /// **'Identity'**
  String get profileIdentityTitle;

  /// No description provided for @profileFullNameLabel.
  ///
  /// In en, this message translates to:
  /// **'Full name'**
  String get profileFullNameLabel;

  /// No description provided for @profileNameTooShort.
  ///
  /// In en, this message translates to:
  /// **'Enter at least 2 characters'**
  String get profileNameTooShort;

  /// No description provided for @profilePhoneLabel.
  ///
  /// In en, this message translates to:
  /// **'Phone number'**
  String get profilePhoneLabel;

  /// No description provided for @profilePhoneHelper.
  ///
  /// In en, this message translates to:
  /// **'International format, digits only (country code, no + sign).'**
  String get profilePhoneHelper;

  /// No description provided for @profilePhoneInvalid.
  ///
  /// In en, this message translates to:
  /// **'Digits only: country code + number (7–15 digits)'**
  String get profilePhoneInvalid;

  /// No description provided for @profileLanguageLabel.
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get profileLanguageLabel;

  /// No description provided for @profileTimezoneLabel.
  ///
  /// In en, this message translates to:
  /// **'Time zone'**
  String get profileTimezoneLabel;

  /// No description provided for @profileTimezoneSearchHint.
  ///
  /// In en, this message translates to:
  /// **'Search time zones'**
  String get profileTimezoneSearchHint;

  /// No description provided for @profileSaveChanges.
  ///
  /// In en, this message translates to:
  /// **'Save changes'**
  String get profileSaveChanges;

  /// No description provided for @profileSaved.
  ///
  /// In en, this message translates to:
  /// **'Profile updated'**
  String get profileSaved;

  /// No description provided for @profileSaveFailed.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t save. Please try again.'**
  String get profileSaveFailed;

  /// No description provided for @profileAppearanceTitle.
  ///
  /// In en, this message translates to:
  /// **'Appearance'**
  String get profileAppearanceTitle;

  /// No description provided for @profileFontLabel.
  ///
  /// In en, this message translates to:
  /// **'Display font'**
  String get profileFontLabel;

  /// No description provided for @profileFontHelper.
  ///
  /// In en, this message translates to:
  /// **'Used across the portal for English and French.'**
  String get profileFontHelper;

  /// No description provided for @profileSaveFont.
  ///
  /// In en, this message translates to:
  /// **'Save font'**
  String get profileSaveFont;

  /// No description provided for @profileFontSaved.
  ///
  /// In en, this message translates to:
  /// **'Font updated'**
  String get profileFontSaved;

  /// No description provided for @profileEmailTitle.
  ///
  /// In en, this message translates to:
  /// **'Email address'**
  String get profileEmailTitle;

  /// No description provided for @profileCurrentEmail.
  ///
  /// In en, this message translates to:
  /// **'Current email'**
  String get profileCurrentEmail;

  /// No description provided for @profileChangeEmail.
  ///
  /// In en, this message translates to:
  /// **'Change email'**
  String get profileChangeEmail;

  /// No description provided for @profileNewEmailLabel.
  ///
  /// In en, this message translates to:
  /// **'New email'**
  String get profileNewEmailLabel;

  /// No description provided for @profileEmailInvalid.
  ///
  /// In en, this message translates to:
  /// **'Enter a valid email address'**
  String get profileEmailInvalid;

  /// No description provided for @profileEmailPending.
  ///
  /// In en, this message translates to:
  /// **'Waiting for confirmation of {email}'**
  String profileEmailPending(Object email);

  /// No description provided for @profileEmailChangeRequested.
  ///
  /// In en, this message translates to:
  /// **'Confirmation link sent to {email}. It expires in 24 hours.'**
  String profileEmailChangeRequested(Object email);

  /// No description provided for @profileEmailTaken.
  ///
  /// In en, this message translates to:
  /// **'That email is already registered.'**
  String get profileEmailTaken;

  /// No description provided for @profileEmailChangeInvalid.
  ///
  /// In en, this message translates to:
  /// **'The email change request is invalid or has expired.'**
  String get profileEmailChangeInvalid;

  /// No description provided for @profileSendLink.
  ///
  /// In en, this message translates to:
  /// **'Send link'**
  String get profileSendLink;

  /// No description provided for @profilePasswordTitle.
  ///
  /// In en, this message translates to:
  /// **'Password'**
  String get profilePasswordTitle;

  /// No description provided for @profileCurrentPasswordLabel.
  ///
  /// In en, this message translates to:
  /// **'Current password'**
  String get profileCurrentPasswordLabel;

  /// No description provided for @profileNewPasswordLabel.
  ///
  /// In en, this message translates to:
  /// **'New password'**
  String get profileNewPasswordLabel;

  /// No description provided for @profileConfirmPasswordLabel.
  ///
  /// In en, this message translates to:
  /// **'Confirm new password'**
  String get profileConfirmPasswordLabel;

  /// No description provided for @profileUpdatePassword.
  ///
  /// In en, this message translates to:
  /// **'Update password'**
  String get profileUpdatePassword;

  /// No description provided for @profilePasswordUpdated.
  ///
  /// In en, this message translates to:
  /// **'Password updated. Other devices were signed out.'**
  String get profilePasswordUpdated;

  /// No description provided for @profilePasswordMin.
  ///
  /// In en, this message translates to:
  /// **'At least 8 characters'**
  String get profilePasswordMin;

  /// No description provided for @profilePasswordMismatch.
  ///
  /// In en, this message translates to:
  /// **'Passwords don\'t match'**
  String get profilePasswordMismatch;

  /// No description provided for @profilePasswordIncorrect.
  ///
  /// In en, this message translates to:
  /// **'Current password is incorrect.'**
  String get profilePasswordIncorrect;

  /// No description provided for @profileFieldRequired.
  ///
  /// In en, this message translates to:
  /// **'Required'**
  String get profileFieldRequired;

  /// No description provided for @profileAvatarTooLarge.
  ///
  /// In en, this message translates to:
  /// **'Image is too large (max 2 MB).'**
  String get profileAvatarTooLarge;

  /// No description provided for @profileAvatarInvalidType.
  ///
  /// In en, this message translates to:
  /// **'Unsupported image type. Use PNG, JPG, GIF, or WebP.'**
  String get profileAvatarInvalidType;

  /// No description provided for @cancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get cancel;

  /// No description provided for @messageActionCopy.
  ///
  /// In en, this message translates to:
  /// **'Copy'**
  String get messageActionCopy;

  /// No description provided for @messageActionForward.
  ///
  /// In en, this message translates to:
  /// **'Forward'**
  String get messageActionForward;

  /// No description provided for @messageActionShare.
  ///
  /// In en, this message translates to:
  /// **'Share'**
  String get messageActionShare;

  /// No description provided for @messageCopied.
  ///
  /// In en, this message translates to:
  /// **'Copied to clipboard'**
  String get messageCopied;

  /// No description provided for @forwardTitle.
  ///
  /// In en, this message translates to:
  /// **'Forward to…'**
  String get forwardTitle;

  /// No description provided for @forwardSent.
  ///
  /// In en, this message translates to:
  /// **'Forwarded to {name}'**
  String forwardSent(Object name);

  /// No description provided for @forwardFailed.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t forward. Please try again.'**
  String get forwardFailed;

  /// No description provided for @shareFailed.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t share. Please try again.'**
  String get shareFailed;

  /// No description provided for @reactionFailed.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t send the reaction. Please try again.'**
  String get reactionFailed;

  /// No description provided for @messageActionDeleteForMe.
  ///
  /// In en, this message translates to:
  /// **'Delete for me'**
  String get messageActionDeleteForMe;

  /// No description provided for @messageActionDeleteForEveryone.
  ///
  /// In en, this message translates to:
  /// **'Delete for everyone'**
  String get messageActionDeleteForEveryone;

  /// No description provided for @deleteMessageTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete message?'**
  String get deleteMessageTitle;

  /// No description provided for @deleteForMeConfirm.
  ///
  /// In en, this message translates to:
  /// **'This message will be removed from your view only. Other team members will still see it.'**
  String get deleteForMeConfirm;

  /// No description provided for @deleteForEveryoneConfirm.
  ///
  /// In en, this message translates to:
  /// **'This message will be deleted for all team members. The client\'s WhatsApp will keep its copy.'**
  String get deleteForEveryoneConfirm;

  /// No description provided for @deleteConfirmAction.
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get deleteConfirmAction;

  /// No description provided for @deleteMessageFailed.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t delete the message. Please try again.'**
  String get deleteMessageFailed;

  /// No description provided for @messageDeleted.
  ///
  /// In en, this message translates to:
  /// **'This message was deleted'**
  String get messageDeleted;

  /// No description provided for @navReminders.
  ///
  /// In en, this message translates to:
  /// **'Reminders'**
  String get navReminders;

  /// No description provided for @remindersOverdue.
  ///
  /// In en, this message translates to:
  /// **'Overdue'**
  String get remindersOverdue;

  /// No description provided for @remindersToday.
  ///
  /// In en, this message translates to:
  /// **'Due today'**
  String get remindersToday;

  /// No description provided for @remindersUpcoming.
  ///
  /// In en, this message translates to:
  /// **'Upcoming'**
  String get remindersUpcoming;

  /// No description provided for @remindersEmptyTitle.
  ///
  /// In en, this message translates to:
  /// **'All caught up'**
  String get remindersEmptyTitle;

  /// No description provided for @remindersEmptyBody.
  ///
  /// In en, this message translates to:
  /// **'No open reminders assigned to you. Create them from the portal or the conversation view.'**
  String get remindersEmptyBody;

  /// No description provided for @reminderComplete.
  ///
  /// In en, this message translates to:
  /// **'Mark as done'**
  String get reminderComplete;

  /// No description provided for @reminderCompleted.
  ///
  /// In en, this message translates to:
  /// **'Reminder completed'**
  String get reminderCompleted;

  /// No description provided for @reminderSnooze15m.
  ///
  /// In en, this message translates to:
  /// **'Snooze 15 minutes'**
  String get reminderSnooze15m;

  /// No description provided for @reminderSnooze1h.
  ///
  /// In en, this message translates to:
  /// **'Snooze 1 hour'**
  String get reminderSnooze1h;

  /// No description provided for @reminderSnooze3h.
  ///
  /// In en, this message translates to:
  /// **'Snooze 3 hours'**
  String get reminderSnooze3h;

  /// No description provided for @reminderSnoozeTomorrow.
  ///
  /// In en, this message translates to:
  /// **'Snooze until tomorrow 9:00'**
  String get reminderSnoozeTomorrow;

  /// No description provided for @reminderSnoozed.
  ///
  /// In en, this message translates to:
  /// **'Reminder snoozed'**
  String get reminderSnoozed;

  /// No description provided for @reminderActionFailed.
  ///
  /// In en, this message translates to:
  /// **'Something went wrong — please try again'**
  String get reminderActionFailed;

  /// No description provided for @reminderOpenConversation.
  ///
  /// In en, this message translates to:
  /// **'Open conversation'**
  String get reminderOpenConversation;

  /// No description provided for @reminderOverdueLabel.
  ///
  /// In en, this message translates to:
  /// **'Overdue'**
  String get reminderOverdueLabel;

  /// No description provided for @reminderActions.
  ///
  /// In en, this message translates to:
  /// **'Reminder actions'**
  String get reminderActions;

  /// No description provided for @clientDetailTitle.
  ///
  /// In en, this message translates to:
  /// **'Client details'**
  String get clientDetailTitle;

  /// No description provided for @clientDetailGroupProfile.
  ///
  /// In en, this message translates to:
  /// **'Profile & team'**
  String get clientDetailGroupProfile;

  /// No description provided for @clientDetailGroupActivity.
  ///
  /// In en, this message translates to:
  /// **'Activity'**
  String get clientDetailGroupActivity;

  /// No description provided for @clientDetailGroupCommerce.
  ///
  /// In en, this message translates to:
  /// **'Marketing & commerce'**
  String get clientDetailGroupCommerce;

  /// No description provided for @clientDetailLoadError.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t load this contact. Please try again.'**
  String get clientDetailLoadError;

  /// No description provided for @clientDetailOpenChat.
  ///
  /// In en, this message translates to:
  /// **'Open chat'**
  String get clientDetailOpenChat;

  /// No description provided for @clientDetailJoined.
  ///
  /// In en, this message translates to:
  /// **'Joined'**
  String get clientDetailJoined;

  /// No description provided for @clientDetailLastMessage.
  ///
  /// In en, this message translates to:
  /// **'Last message'**
  String get clientDetailLastMessage;

  /// No description provided for @clientDetailNoMessages.
  ///
  /// In en, this message translates to:
  /// **'No messages yet'**
  String get clientDetailNoMessages;

  /// No description provided for @clientDetailContactId.
  ///
  /// In en, this message translates to:
  /// **'Contact ID'**
  String get clientDetailContactId;

  /// No description provided for @clientDetailCopiedId.
  ///
  /// In en, this message translates to:
  /// **'Contact ID copied'**
  String get clientDetailCopiedId;

  /// No description provided for @clientDetailProfile.
  ///
  /// In en, this message translates to:
  /// **'Profile'**
  String get clientDetailProfile;

  /// No description provided for @clientDetailClear.
  ///
  /// In en, this message translates to:
  /// **'Clear'**
  String get clientDetailClear;

  /// No description provided for @clientDetailTeam.
  ///
  /// In en, this message translates to:
  /// **'Team'**
  String get clientDetailTeam;

  /// No description provided for @clientDetailAssignee.
  ///
  /// In en, this message translates to:
  /// **'Assignee'**
  String get clientDetailAssignee;

  /// No description provided for @clientDetailStatus.
  ///
  /// In en, this message translates to:
  /// **'Status'**
  String get clientDetailStatus;

  /// No description provided for @clientDetailNoThread.
  ///
  /// In en, this message translates to:
  /// **'No conversation thread yet — nothing to assign.'**
  String get clientDetailNoThread;

  /// No description provided for @clientDetailNotes.
  ///
  /// In en, this message translates to:
  /// **'Internal notes'**
  String get clientDetailNotes;

  /// No description provided for @clientDetailNoNotes.
  ///
  /// In en, this message translates to:
  /// **'No notes yet'**
  String get clientDetailNoNotes;

  /// No description provided for @clientDetailAddNote.
  ///
  /// In en, this message translates to:
  /// **'Add note'**
  String get clientDetailAddNote;

  /// No description provided for @clientDetailDeleteNote.
  ///
  /// In en, this message translates to:
  /// **'Delete note'**
  String get clientDetailDeleteNote;

  /// No description provided for @clientDetailReminders.
  ///
  /// In en, this message translates to:
  /// **'Reminders'**
  String get clientDetailReminders;

  /// No description provided for @clientDetailNoReminders.
  ///
  /// In en, this message translates to:
  /// **'No open reminders for this contact.'**
  String get clientDetailNoReminders;

  /// No description provided for @clientDetailSegments.
  ///
  /// In en, this message translates to:
  /// **'Segments'**
  String get clientDetailSegments;

  /// No description provided for @clientDetailNoSegments.
  ///
  /// In en, this message translates to:
  /// **'Not in any segment'**
  String get clientDetailNoSegments;

  /// No description provided for @clientDetailCampaigns.
  ///
  /// In en, this message translates to:
  /// **'Campaigns'**
  String get clientDetailCampaigns;

  /// No description provided for @clientDetailNoCampaigns.
  ///
  /// In en, this message translates to:
  /// **'No campaigns yet'**
  String get clientDetailNoCampaigns;

  /// No description provided for @clientDetailUntitledCampaign.
  ///
  /// In en, this message translates to:
  /// **'Untitled campaign'**
  String get clientDetailUntitledCampaign;

  /// No description provided for @clientDetailRecentMessages.
  ///
  /// In en, this message translates to:
  /// **'Recent messages'**
  String get clientDetailRecentMessages;

  /// No description provided for @clientDetailNoRecentMessages.
  ///
  /// In en, this message translates to:
  /// **'No messages yet'**
  String get clientDetailNoRecentMessages;

  /// No description provided for @clientDetailFromClient.
  ///
  /// In en, this message translates to:
  /// **'From client'**
  String get clientDetailFromClient;

  /// No description provided for @clientDetailFromTeam.
  ///
  /// In en, this message translates to:
  /// **'From team'**
  String get clientDetailFromTeam;

  /// No description provided for @clientDetailViewConversation.
  ///
  /// In en, this message translates to:
  /// **'View conversation'**
  String get clientDetailViewConversation;

  /// No description provided for @clientDetailSuppression.
  ///
  /// In en, this message translates to:
  /// **'Suppression'**
  String get clientDetailSuppression;

  /// No description provided for @clientDetailSuppressionNone.
  ///
  /// In en, this message translates to:
  /// **'Targetable — no active blocks'**
  String get clientDetailSuppressionNone;

  /// No description provided for @clientDetailSuppressedAll.
  ///
  /// In en, this message translates to:
  /// **'All messages blocked'**
  String get clientDetailSuppressedAll;

  /// No description provided for @clientDetailLockedAll.
  ///
  /// In en, this message translates to:
  /// **'Editing is disabled while all messages are blocked. Release the suppression to edit.'**
  String get clientDetailLockedAll;

  /// No description provided for @clientDetailSuppressedMarketing.
  ///
  /// In en, this message translates to:
  /// **'Marketing blocked'**
  String get clientDetailSuppressedMarketing;

  /// No description provided for @clientDetailRelease.
  ///
  /// In en, this message translates to:
  /// **'Release'**
  String get clientDetailRelease;

  /// No description provided for @clientDetailReleased.
  ///
  /// In en, this message translates to:
  /// **'Suppression released'**
  String get clientDetailReleased;

  /// No description provided for @clientDetailSuppress.
  ///
  /// In en, this message translates to:
  /// **'Suppress…'**
  String get clientDetailSuppress;

  /// No description provided for @clientDetailSuppressTitle.
  ///
  /// In en, this message translates to:
  /// **'Suppress contact'**
  String get clientDetailSuppressTitle;

  /// No description provided for @clientDetailSuppressScope.
  ///
  /// In en, this message translates to:
  /// **'Scope'**
  String get clientDetailSuppressScope;

  /// No description provided for @clientDetailSuppressReason.
  ///
  /// In en, this message translates to:
  /// **'Reason'**
  String get clientDetailSuppressReason;

  /// No description provided for @clientDetailSuppressed.
  ///
  /// In en, this message translates to:
  /// **'Contact suppressed'**
  String get clientDetailSuppressed;

  /// No description provided for @threadStatusOpen.
  ///
  /// In en, this message translates to:
  /// **'Open'**
  String get threadStatusOpen;

  /// No description provided for @threadStatusPending.
  ///
  /// In en, this message translates to:
  /// **'Pending'**
  String get threadStatusPending;

  /// No description provided for @threadStatusResolved.
  ///
  /// In en, this message translates to:
  /// **'Resolved'**
  String get threadStatusResolved;

  /// No description provided for @threadStatusSnoozed.
  ///
  /// In en, this message translates to:
  /// **'Snoozed'**
  String get threadStatusSnoozed;

  /// No description provided for @statusReceived.
  ///
  /// In en, this message translates to:
  /// **'Received'**
  String get statusReceived;

  /// No description provided for @orderStatusPending.
  ///
  /// In en, this message translates to:
  /// **'Pending'**
  String get orderStatusPending;

  /// No description provided for @orderStatusConfirmed.
  ///
  /// In en, this message translates to:
  /// **'Confirmed'**
  String get orderStatusConfirmed;

  /// No description provided for @orderStatusPaid.
  ///
  /// In en, this message translates to:
  /// **'Paid'**
  String get orderStatusPaid;

  /// No description provided for @orderStatusShipped.
  ///
  /// In en, this message translates to:
  /// **'Shipped'**
  String get orderStatusShipped;

  /// No description provided for @orderStatusCompleted.
  ///
  /// In en, this message translates to:
  /// **'Completed'**
  String get orderStatusCompleted;

  /// No description provided for @orderStatusCancelled.
  ///
  /// In en, this message translates to:
  /// **'Cancelled'**
  String get orderStatusCancelled;

  /// No description provided for @callDirectionIncoming.
  ///
  /// In en, this message translates to:
  /// **'Incoming'**
  String get callDirectionIncoming;

  /// No description provided for @callDirectionOutgoing.
  ///
  /// In en, this message translates to:
  /// **'Outgoing'**
  String get callDirectionOutgoing;

  /// No description provided for @callDirectionMissed.
  ///
  /// In en, this message translates to:
  /// **'Missed'**
  String get callDirectionMissed;

  /// No description provided for @callDirectionRejected.
  ///
  /// In en, this message translates to:
  /// **'Rejected'**
  String get callDirectionRejected;

  /// No description provided for @suppressionScopeMarketing.
  ///
  /// In en, this message translates to:
  /// **'Marketing'**
  String get suppressionScopeMarketing;

  /// No description provided for @suppressionScopeAll.
  ///
  /// In en, this message translates to:
  /// **'All messages'**
  String get suppressionScopeAll;

  /// No description provided for @suppressionReasonUserOptout.
  ///
  /// In en, this message translates to:
  /// **'User opt-out'**
  String get suppressionReasonUserOptout;

  /// No description provided for @suppressionReasonManual.
  ///
  /// In en, this message translates to:
  /// **'Manual'**
  String get suppressionReasonManual;

  /// No description provided for @suppressionReasonHardBounce.
  ///
  /// In en, this message translates to:
  /// **'Hard bounce'**
  String get suppressionReasonHardBounce;

  /// No description provided for @suppressionReasonBlockedByUser.
  ///
  /// In en, this message translates to:
  /// **'Blocked by user'**
  String get suppressionReasonBlockedByUser;

  /// No description provided for @suppressionReasonCompliance.
  ///
  /// In en, this message translates to:
  /// **'Compliance'**
  String get suppressionReasonCompliance;

  /// No description provided for @suppressionByJourney.
  ///
  /// In en, this message translates to:
  /// **'Suppressed by journey {name}'**
  String suppressionByJourney(String name);

  /// No description provided for @messageActionCreateReminder.
  ///
  /// In en, this message translates to:
  /// **'Create reminder'**
  String get messageActionCreateReminder;

  /// No description provided for @reminderTitleLabel.
  ///
  /// In en, this message translates to:
  /// **'Title'**
  String get reminderTitleLabel;

  /// No description provided for @reminderTitleRequired.
  ///
  /// In en, this message translates to:
  /// **'Please enter a title'**
  String get reminderTitleRequired;

  /// No description provided for @createReminderDueLabel.
  ///
  /// In en, this message translates to:
  /// **'Due'**
  String get createReminderDueLabel;

  /// No description provided for @reminderDueIn2h.
  ///
  /// In en, this message translates to:
  /// **'In 2 hours'**
  String get reminderDueIn2h;

  /// No description provided for @reminderDueTomorrow9.
  ///
  /// In en, this message translates to:
  /// **'Tomorrow 9:00'**
  String get reminderDueTomorrow9;

  /// No description provided for @reminderDueCustom.
  ///
  /// In en, this message translates to:
  /// **'Custom…'**
  String get reminderDueCustom;

  /// No description provided for @reminderDueMustBeFuture.
  ///
  /// In en, this message translates to:
  /// **'Pick a time in the future'**
  String get reminderDueMustBeFuture;

  /// No description provided for @reminderAssignToLabel.
  ///
  /// In en, this message translates to:
  /// **'Assign to'**
  String get reminderAssignToLabel;

  /// No description provided for @assigneeMe.
  ///
  /// In en, this message translates to:
  /// **'Me'**
  String get assigneeMe;

  /// No description provided for @reminderNotesLabel.
  ///
  /// In en, this message translates to:
  /// **'Notes (optional)'**
  String get reminderNotesLabel;

  /// No description provided for @createAction.
  ///
  /// In en, this message translates to:
  /// **'Create'**
  String get createAction;

  /// No description provided for @reminderCreated.
  ///
  /// In en, this message translates to:
  /// **'Reminder created'**
  String get reminderCreated;

  /// No description provided for @reminderCreateFailed.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t create the reminder. Please try again.'**
  String get reminderCreateFailed;

  /// No description provided for @messageTooFarBack.
  ///
  /// In en, this message translates to:
  /// **'This message is too far back in the history to jump to.'**
  String get messageTooFarBack;

  /// No description provided for @clientDetailScheduledMessages.
  ///
  /// In en, this message translates to:
  /// **'Scheduled Messages'**
  String get clientDetailScheduledMessages;

  /// No description provided for @clientDetailNoScheduledMessages.
  ///
  /// In en, this message translates to:
  /// **'No scheduled messages for this contact.'**
  String get clientDetailNoScheduledMessages;

  /// No description provided for @scheduledMessageChip.
  ///
  /// In en, this message translates to:
  /// **'Scheduled'**
  String get scheduledMessageChip;

  /// No description provided for @scheduledMessageFor.
  ///
  /// In en, this message translates to:
  /// **'Scheduled for {when}'**
  String scheduledMessageFor(Object when);

  /// No description provided for @scheduledMessageSendNow.
  ///
  /// In en, this message translates to:
  /// **'Send now'**
  String get scheduledMessageSendNow;

  /// No description provided for @scheduledMessageScheduleToggle.
  ///
  /// In en, this message translates to:
  /// **'Schedule'**
  String get scheduledMessageScheduleToggle;

  /// No description provided for @scheduledMessagePickDateTime.
  ///
  /// In en, this message translates to:
  /// **'Pick date & time'**
  String get scheduledMessagePickDateTime;

  /// No description provided for @scheduledMessageMustBeFuture.
  ///
  /// In en, this message translates to:
  /// **'Pick a time in the future'**
  String get scheduledMessageMustBeFuture;

  /// No description provided for @scheduledMessageSendButton.
  ///
  /// In en, this message translates to:
  /// **'Send'**
  String get scheduledMessageSendButton;

  /// No description provided for @scheduledMessageScheduleButton.
  ///
  /// In en, this message translates to:
  /// **'Schedule message'**
  String get scheduledMessageScheduleButton;

  /// No description provided for @scheduledMessageSaveButton.
  ///
  /// In en, this message translates to:
  /// **'Save changes'**
  String get scheduledMessageSaveButton;

  /// No description provided for @scheduledMessageCreated.
  ///
  /// In en, this message translates to:
  /// **'Message scheduled'**
  String get scheduledMessageCreated;

  /// No description provided for @scheduledMessageCreateFailed.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t schedule the message. Please try again.'**
  String get scheduledMessageCreateFailed;

  /// No description provided for @scheduledMessageUpdated.
  ///
  /// In en, this message translates to:
  /// **'Scheduled message updated'**
  String get scheduledMessageUpdated;

  /// No description provided for @scheduledMessageUpdateFailed.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t update the scheduled message. Please try again.'**
  String get scheduledMessageUpdateFailed;

  /// No description provided for @scheduledMessageActionsTitle.
  ///
  /// In en, this message translates to:
  /// **'Scheduled message'**
  String get scheduledMessageActionsTitle;

  /// No description provided for @scheduledMessageView.
  ///
  /// In en, this message translates to:
  /// **'View details'**
  String get scheduledMessageView;

  /// No description provided for @scheduledMessageEdit.
  ///
  /// In en, this message translates to:
  /// **'Edit'**
  String get scheduledMessageEdit;

  /// No description provided for @scheduledMessageCancelAction.
  ///
  /// In en, this message translates to:
  /// **'Cancel message'**
  String get scheduledMessageCancelAction;

  /// No description provided for @scheduledMessageRetryAction.
  ///
  /// In en, this message translates to:
  /// **'Retry now'**
  String get scheduledMessageRetryAction;

  /// No description provided for @scheduledMessageRescheduleAction.
  ///
  /// In en, this message translates to:
  /// **'Reschedule'**
  String get scheduledMessageRescheduleAction;

  /// No description provided for @scheduledMessageCancelTitle.
  ///
  /// In en, this message translates to:
  /// **'Cancel scheduled message?'**
  String get scheduledMessageCancelTitle;

  /// No description provided for @scheduledMessageCancelConfirm.
  ///
  /// In en, this message translates to:
  /// **'This scheduled message won\'t be sent. This can\'t be undone.'**
  String get scheduledMessageCancelConfirm;

  /// No description provided for @scheduledMessageCancelReasonLabel.
  ///
  /// In en, this message translates to:
  /// **'Reason (optional)'**
  String get scheduledMessageCancelReasonLabel;

  /// No description provided for @scheduledMessageCancelledSnack.
  ///
  /// In en, this message translates to:
  /// **'Scheduled message cancelled'**
  String get scheduledMessageCancelledSnack;

  /// No description provided for @scheduledMessageCancelFailed.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t cancel. Please try again.'**
  String get scheduledMessageCancelFailed;

  /// No description provided for @scheduledMessageRetriedSnack.
  ///
  /// In en, this message translates to:
  /// **'Message re-sent'**
  String get scheduledMessageRetriedSnack;

  /// No description provided for @scheduledMessageRetryFailed.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t retry. Please try again.'**
  String get scheduledMessageRetryFailed;

  /// No description provided for @scheduledMessageRescheduledSnack.
  ///
  /// In en, this message translates to:
  /// **'Message rescheduled'**
  String get scheduledMessageRescheduledSnack;

  /// No description provided for @scheduledMessageRescheduleFailed.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t reschedule. Please try again.'**
  String get scheduledMessageRescheduleFailed;

  /// No description provided for @scheduledMessageDetailsTitle.
  ///
  /// In en, this message translates to:
  /// **'Scheduled message'**
  String get scheduledMessageDetailsTitle;

  /// No description provided for @scheduledMessageErrorLabel.
  ///
  /// In en, this message translates to:
  /// **'Error'**
  String get scheduledMessageErrorLabel;

  /// No description provided for @scheduledMessageActivityTitle.
  ///
  /// In en, this message translates to:
  /// **'Activity'**
  String get scheduledMessageActivityTitle;

  /// No description provided for @scheduledMessageStatusPending.
  ///
  /// In en, this message translates to:
  /// **'Pending'**
  String get scheduledMessageStatusPending;

  /// No description provided for @scheduledMessageStatusSent.
  ///
  /// In en, this message translates to:
  /// **'Sent'**
  String get scheduledMessageStatusSent;

  /// No description provided for @scheduledMessageStatusCancelled.
  ///
  /// In en, this message translates to:
  /// **'Cancelled'**
  String get scheduledMessageStatusCancelled;

  /// No description provided for @scheduledMessageStatusFailed.
  ///
  /// In en, this message translates to:
  /// **'Failed'**
  String get scheduledMessageStatusFailed;

  /// No description provided for @scheduledMessageEventScheduled.
  ///
  /// In en, this message translates to:
  /// **'Scheduled'**
  String get scheduledMessageEventScheduled;

  /// No description provided for @scheduledMessageEventEdited.
  ///
  /// In en, this message translates to:
  /// **'Edited'**
  String get scheduledMessageEventEdited;

  /// No description provided for @scheduledMessageEventCancelled.
  ///
  /// In en, this message translates to:
  /// **'Cancelled'**
  String get scheduledMessageEventCancelled;

  /// No description provided for @scheduledMessageEventSent.
  ///
  /// In en, this message translates to:
  /// **'Sent'**
  String get scheduledMessageEventSent;

  /// No description provided for @scheduledMessageEventFailed.
  ///
  /// In en, this message translates to:
  /// **'Failed'**
  String get scheduledMessageEventFailed;

  /// No description provided for @scheduledMessageTemplateUnavailable.
  ///
  /// In en, this message translates to:
  /// **'This template is no longer available, so its content can\'t be edited — you can still reschedule it.'**
  String get scheduledMessageTemplateUnavailable;

  /// No description provided for @scheduledMessageLoadFailed.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t load this scheduled message.'**
  String get scheduledMessageLoadFailed;

  /// No description provided for @noPhoneChannelContact.
  ///
  /// In en, this message translates to:
  /// **'This contact has no phone number — reply from their channel conversation in the web portal.'**
  String get noPhoneChannelContact;

  /// No description provided for @channelWhatsapp.
  ///
  /// In en, this message translates to:
  /// **'WhatsApp'**
  String get channelWhatsapp;

  /// No description provided for @channelInstagram.
  ///
  /// In en, this message translates to:
  /// **'Instagram'**
  String get channelInstagram;

  /// No description provided for @channelMessenger.
  ///
  /// In en, this message translates to:
  /// **'Messenger'**
  String get channelMessenger;

  /// No description provided for @channelSms.
  ///
  /// In en, this message translates to:
  /// **'SMS'**
  String get channelSms;

  /// No description provided for @channelEmail.
  ///
  /// In en, this message translates to:
  /// **'Email'**
  String get channelEmail;

  /// No description provided for @channelTelegram.
  ///
  /// In en, this message translates to:
  /// **'Telegram'**
  String get channelTelegram;

  /// No description provided for @telegramBotBlocked.
  ///
  /// In en, this message translates to:
  /// **'The contact blocked this bot. Messages cannot be delivered until they unblock it.'**
  String get telegramBotBlocked;

  /// No description provided for @telegramBotUnblocked.
  ///
  /// In en, this message translates to:
  /// **'The contact unblocked this bot.'**
  String get telegramBotUnblocked;

  /// No description provided for @channelHumanAgentLabel.
  ///
  /// In en, this message translates to:
  /// **'Send as human agent (7-day window)'**
  String get channelHumanAgentLabel;

  /// No description provided for @channelWindowClosed.
  ///
  /// In en, this message translates to:
  /// **'The messaging window has closed. You can reply after the customer messages you again.'**
  String get channelWindowClosed;

  /// No description provided for @channelSendFailed.
  ///
  /// In en, this message translates to:
  /// **'Sending failed. Please try again.'**
  String get channelSendFailed;

  /// No description provided for @storyReply.
  ///
  /// In en, this message translates to:
  /// **'Replied to your story'**
  String get storyReply;

  /// No description provided for @storyMention.
  ///
  /// In en, this message translates to:
  /// **'Mentioned you in a story'**
  String get storyMention;

  /// No description provided for @unsupportedMessage.
  ///
  /// In en, this message translates to:
  /// **'Unsupported message'**
  String get unsupportedMessage;

  /// No description provided for @clientPhoneNumbersTitle.
  ///
  /// In en, this message translates to:
  /// **'Phone numbers'**
  String get clientPhoneNumbersTitle;

  /// No description provided for @clientPhoneNumberPrimary.
  ///
  /// In en, this message translates to:
  /// **'Primary'**
  String get clientPhoneNumberPrimary;

  /// No description provided for @clientPhoneNumberAdd.
  ///
  /// In en, this message translates to:
  /// **'Add number'**
  String get clientPhoneNumberAdd;

  /// No description provided for @clientPhoneNumberAddTitle.
  ///
  /// In en, this message translates to:
  /// **'Add phone number'**
  String get clientPhoneNumberAddTitle;

  /// No description provided for @clientPhoneNumberHint.
  ///
  /// In en, this message translates to:
  /// **'Phone number (country code first)'**
  String get clientPhoneNumberHint;

  /// No description provided for @clientPhoneNumberLabelHint.
  ///
  /// In en, this message translates to:
  /// **'Label (optional)'**
  String get clientPhoneNumberLabelHint;

  /// No description provided for @clientPhoneNumberMakePrimary.
  ///
  /// In en, this message translates to:
  /// **'Make primary'**
  String get clientPhoneNumberMakePrimary;

  /// No description provided for @clientPhoneNumberRemove.
  ///
  /// In en, this message translates to:
  /// **'Remove'**
  String get clientPhoneNumberRemove;

  /// No description provided for @clientPhoneNumberRemoveConfirm.
  ///
  /// In en, this message translates to:
  /// **'Remove {phone} from this profile? Messages to this number will no longer reach this contact.'**
  String clientPhoneNumberRemoveConfirm(String phone);

  /// No description provided for @clientPhoneNumberAdded.
  ///
  /// In en, this message translates to:
  /// **'Number added'**
  String get clientPhoneNumberAdded;

  /// No description provided for @clientPhoneNumberRemoved.
  ///
  /// In en, this message translates to:
  /// **'Number removed'**
  String get clientPhoneNumberRemoved;

  /// No description provided for @clientPhoneNumberPrimarySet.
  ///
  /// In en, this message translates to:
  /// **'Primary number updated'**
  String get clientPhoneNumberPrimarySet;

  /// No description provided for @clientPhoneNumberActionFailed.
  ///
  /// In en, this message translates to:
  /// **'Something went wrong'**
  String get clientPhoneNumberActionFailed;

  /// No description provided for @clientPhoneNumberSave.
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get clientPhoneNumberSave;

  /// No description provided for @mergeContactAction.
  ///
  /// In en, this message translates to:
  /// **'Merge another contact'**
  String get mergeContactAction;

  /// No description provided for @mergeContactTitle.
  ///
  /// In en, this message translates to:
  /// **'Merge contact'**
  String get mergeContactTitle;

  /// No description provided for @mergeContactExplainer.
  ///
  /// In en, this message translates to:
  /// **'The other contact\'s conversations and numbers move onto this profile. You can undo a merge later.'**
  String get mergeContactExplainer;

  /// No description provided for @mergeContactSearchHint.
  ///
  /// In en, this message translates to:
  /// **'Search a contact to merge in…'**
  String get mergeContactSearchHint;

  /// No description provided for @mergeContactConfirm.
  ///
  /// In en, this message translates to:
  /// **'Merge'**
  String get mergeContactConfirm;

  /// No description provided for @mergeContactDone.
  ///
  /// In en, this message translates to:
  /// **'Contacts merged'**
  String get mergeContactDone;

  /// No description provided for @mergeContactFailed.
  ///
  /// In en, this message translates to:
  /// **'Merge failed'**
  String get mergeContactFailed;

  /// No description provided for @chatSendTo.
  ///
  /// In en, this message translates to:
  /// **'Send to'**
  String get chatSendTo;

  /// No description provided for @clientDetailEditName.
  ///
  /// In en, this message translates to:
  /// **'Edit name'**
  String get clientDetailEditName;

  /// No description provided for @clientDetailEditNameHint.
  ///
  /// In en, this message translates to:
  /// **'The name your workspace sees for this client. Other workspaces and the customer\'s WhatsApp profile are not affected.'**
  String get clientDetailEditNameHint;

  /// No description provided for @clientDetailNameLabel.
  ///
  /// In en, this message translates to:
  /// **'Name in this workspace'**
  String get clientDetailNameLabel;

  /// No description provided for @clientDetailWhatsAppName.
  ///
  /// In en, this message translates to:
  /// **'WhatsApp name: {name}'**
  String clientDetailWhatsAppName(String name);

  /// No description provided for @clientDetailUseWhatsAppName.
  ///
  /// In en, this message translates to:
  /// **'Use WhatsApp name'**
  String get clientDetailUseWhatsAppName;

  /// No description provided for @clientDetailNameSaved.
  ///
  /// In en, this message translates to:
  /// **'Name updated'**
  String get clientDetailNameSaved;

  /// No description provided for @clientDetailNameReset.
  ///
  /// In en, this message translates to:
  /// **'Showing the WhatsApp name again'**
  String get clientDetailNameReset;

  /// No description provided for @clientDetailNameForbidden.
  ///
  /// In en, this message translates to:
  /// **'You don\'t have permission to edit this client\'s name'**
  String get clientDetailNameForbidden;

  /// No description provided for @clientDetailNameSaveFailed.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t update the name. Please try again.'**
  String get clientDetailNameSaveFailed;

  /// No description provided for @clientDetailNameSave.
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get clientDetailNameSave;

  /// No description provided for @clientDetailNameCancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get clientDetailNameCancel;

  /// No description provided for @navToday.
  ///
  /// In en, this message translates to:
  /// **'Today'**
  String get navToday;

  /// No description provided for @navMore.
  ///
  /// In en, this message translates to:
  /// **'More'**
  String get navMore;

  /// No description provided for @teamsTitle.
  ///
  /// In en, this message translates to:
  /// **'Teams'**
  String get teamsTitle;

  /// No description provided for @teamsNew.
  ///
  /// In en, this message translates to:
  /// **'New team'**
  String get teamsNew;

  /// No description provided for @teamsBack.
  ///
  /// In en, this message translates to:
  /// **'Back to teams'**
  String get teamsBack;

  /// No description provided for @teamsMembers.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{1 member} other{{count} members}}'**
  String teamsMembers(int count);

  /// No description provided for @teamsMembersOpen.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{1 member} other{{count} members}}, {open} open'**
  String teamsMembersOpen(int count, int open);

  /// No description provided for @teamsNoMembers.
  ///
  /// In en, this message translates to:
  /// **'No members yet'**
  String get teamsNoMembers;

  /// No description provided for @teamsEmptyBody.
  ///
  /// In en, this message translates to:
  /// **'Add the people who work on this team.'**
  String get teamsEmptyBody;

  /// No description provided for @teamsEmptyTag.
  ///
  /// In en, this message translates to:
  /// **'Empty'**
  String get teamsEmptyTag;

  /// No description provided for @teamsNoTeamTitle.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{1 person is in no team} other{{count} people are in no team}}'**
  String teamsNoTeamTitle(int count);

  /// No description provided for @teamsAddToTeam.
  ///
  /// In en, this message translates to:
  /// **'Add to a team'**
  String get teamsAddToTeam;

  /// No description provided for @teamsNoneTitle.
  ///
  /// In en, this message translates to:
  /// **'No teams yet'**
  String get teamsNoneTitle;

  /// No description provided for @teamsNoneBody.
  ///
  /// In en, this message translates to:
  /// **'Group people under a lead and see how each group is doing.'**
  String get teamsNoneBody;

  /// No description provided for @teamsGone.
  ///
  /// In en, this message translates to:
  /// **'This team no longer exists.'**
  String get teamsGone;

  /// No description provided for @teamsLedBy.
  ///
  /// In en, this message translates to:
  /// **'Led by {names}.'**
  String teamsLedBy(String names);

  /// No description provided for @teamsNoLead.
  ///
  /// In en, this message translates to:
  /// **'No lead yet.'**
  String get teamsNoLead;

  /// No description provided for @teamsOpenChats.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{1 open chat.} other{{count} open chats.}}'**
  String teamsOpenChats(int count);

  /// No description provided for @teamsLead.
  ///
  /// In en, this message translates to:
  /// **'Lead'**
  String get teamsLead;

  /// No description provided for @teamsOpen.
  ///
  /// In en, this message translates to:
  /// **'{count} open'**
  String teamsOpen(int count);

  /// No description provided for @teamsAddMembers.
  ///
  /// In en, this message translates to:
  /// **'Add members'**
  String get teamsAddMembers;

  /// No description provided for @teamsMenu.
  ///
  /// In en, this message translates to:
  /// **'Rename or delete'**
  String get teamsMenu;

  /// No description provided for @teamsRename.
  ///
  /// In en, this message translates to:
  /// **'Rename'**
  String get teamsRename;

  /// No description provided for @teamsDelete.
  ///
  /// In en, this message translates to:
  /// **'Delete team'**
  String get teamsDelete;

  /// No description provided for @teamsMemberMore.
  ///
  /// In en, this message translates to:
  /// **'More for {name}'**
  String teamsMemberMore(String name);

  /// No description provided for @teamsMakeLead.
  ///
  /// In en, this message translates to:
  /// **'Make lead'**
  String get teamsMakeLead;

  /// No description provided for @teamsRemoveLead.
  ///
  /// In en, this message translates to:
  /// **'Remove as lead'**
  String get teamsRemoveLead;

  /// No description provided for @teamsMove.
  ///
  /// In en, this message translates to:
  /// **'Move to another team'**
  String get teamsMove;

  /// No description provided for @teamsRemove.
  ///
  /// In en, this message translates to:
  /// **'Remove from team'**
  String get teamsRemove;

  /// No description provided for @teamsNowWorking.
  ///
  /// In en, this message translates to:
  /// **'Working'**
  String get teamsNowWorking;

  /// No description provided for @teamsNowAway.
  ///
  /// In en, this message translates to:
  /// **'Away'**
  String get teamsNowAway;

  /// No description provided for @teamsNowBreak.
  ///
  /// In en, this message translates to:
  /// **'On a break'**
  String get teamsNowBreak;

  /// No description provided for @teamsNowMeeting.
  ///
  /// In en, this message translates to:
  /// **'In a meeting'**
  String get teamsNowMeeting;

  /// No description provided for @teamsNowCoaching.
  ///
  /// In en, this message translates to:
  /// **'Coaching'**
  String get teamsNowCoaching;

  /// No description provided for @teamsNowOffline.
  ///
  /// In en, this message translates to:
  /// **'Offline'**
  String get teamsNowOffline;

  /// No description provided for @teamsNameLabel.
  ///
  /// In en, this message translates to:
  /// **'Team name'**
  String get teamsNameLabel;

  /// No description provided for @teamsLeadLabel.
  ///
  /// In en, this message translates to:
  /// **'Lead'**
  String get teamsLeadLabel;

  /// No description provided for @teamsLeadNone.
  ///
  /// In en, this message translates to:
  /// **'No lead yet'**
  String get teamsLeadNone;

  /// No description provided for @teamsCreate.
  ///
  /// In en, this message translates to:
  /// **'Create team'**
  String get teamsCreate;

  /// No description provided for @teamsCreated.
  ///
  /// In en, this message translates to:
  /// **'Team created'**
  String get teamsCreated;

  /// No description provided for @teamsCreatedNoLead.
  ///
  /// In en, this message translates to:
  /// **'Team created, but the lead could not be added. Add them from the team.'**
  String get teamsCreatedNoLead;

  /// No description provided for @teamsRenameTitle.
  ///
  /// In en, this message translates to:
  /// **'Rename team'**
  String get teamsRenameTitle;

  /// No description provided for @teamsSave.
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get teamsSave;

  /// No description provided for @teamsDeleteTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete {team}?'**
  String teamsDeleteTitle(String team);

  /// No description provided for @teamsDeleteBody.
  ///
  /// In en, this message translates to:
  /// **'Its members keep their accounts and their open chats. They are in no team until you add them to one.'**
  String get teamsDeleteBody;

  /// No description provided for @teamsRemoveTitle.
  ///
  /// In en, this message translates to:
  /// **'Remove {name} from {team}?'**
  String teamsRemoveTitle(String name, String team);

  /// No description provided for @teamsRemoveBody.
  ///
  /// In en, this message translates to:
  /// **'They keep their account and their open chats.'**
  String get teamsRemoveBody;

  /// No description provided for @teamsRemoveConfirm.
  ///
  /// In en, this message translates to:
  /// **'Remove'**
  String get teamsRemoveConfirm;

  /// No description provided for @teamsAddTitle.
  ///
  /// In en, this message translates to:
  /// **'Add members to {team}'**
  String teamsAddTitle(String team);

  /// No description provided for @teamsAddSearch.
  ///
  /// In en, this message translates to:
  /// **'Search by name'**
  String get teamsAddSearch;

  /// No description provided for @teamsAddNone.
  ///
  /// In en, this message translates to:
  /// **'Everyone is already in this team.'**
  String get teamsAddNone;

  /// No description provided for @teamsNoResults.
  ///
  /// In en, this message translates to:
  /// **'No one matches.'**
  String get teamsNoResults;

  /// No description provided for @teamsAddCount.
  ///
  /// In en, this message translates to:
  /// **'Add {count}'**
  String teamsAddCount(int count);

  /// No description provided for @teamsAdded.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{1 person added to {team}} other{{count} people added to {team}}}'**
  String teamsAdded(int count, String team);

  /// No description provided for @teamsAddedSome.
  ///
  /// In en, this message translates to:
  /// **'Added {done} of {total}. Try the rest again.'**
  String teamsAddedSome(int done, int total);

  /// No description provided for @teamsPickTeam.
  ///
  /// In en, this message translates to:
  /// **'Team'**
  String get teamsPickTeam;

  /// No description provided for @teamsMoveTitle.
  ///
  /// In en, this message translates to:
  /// **'Move {name} to'**
  String teamsMoveTitle(String name);

  /// No description provided for @teamsMoved.
  ///
  /// In en, this message translates to:
  /// **'{name} moved to {team}'**
  String teamsMoved(String name, String team);

  /// No description provided for @teamsMovedHalf.
  ///
  /// In en, this message translates to:
  /// **'{name} was added to {team} but is still in {from}. Remove them there.'**
  String teamsMovedHalf(String name, String team, String from);

  /// No description provided for @teamsActionFailed.
  ///
  /// In en, this message translates to:
  /// **'That didn\'t work. Try again.'**
  String get teamsActionFailed;

  /// No description provided for @todayCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{1 thing needs you.} other{{count} things need you.}}'**
  String todayCount(int count);

  /// No description provided for @todayNothing.
  ///
  /// In en, this message translates to:
  /// **'Nothing needs you right now.'**
  String get todayNothing;

  /// No description provided for @todayWaiting.
  ///
  /// In en, this message translates to:
  /// **'{name} is waiting'**
  String todayWaiting(String name);

  /// No description provided for @todayReply.
  ///
  /// In en, this message translates to:
  /// **'Reply'**
  String get todayReply;

  /// No description provided for @todayOpenChat.
  ///
  /// In en, this message translates to:
  /// **'Open chat'**
  String get todayOpenChat;

  /// No description provided for @todayDone.
  ///
  /// In en, this message translates to:
  /// **'Done'**
  String get todayDone;

  /// No description provided for @todayDueOn.
  ///
  /// In en, this message translates to:
  /// **'Due {when}'**
  String todayDueOn(String when);

  /// No description provided for @todayDueAt.
  ///
  /// In en, this message translates to:
  /// **'Due today at {time}'**
  String todayDueAt(String time);

  /// No description provided for @todayMoreChats.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{1 more unread chat} other{{count} more unread chats}}'**
  String todayMoreChats(int count);

  /// No description provided for @todayChatsFailed.
  ///
  /// In en, this message translates to:
  /// **'Unread chats could not be loaded. Pull down to try again.'**
  String get todayChatsFailed;

  /// No description provided for @todayRemindersFailed.
  ///
  /// In en, this message translates to:
  /// **'Reminders could not be loaded. Pull down to try again.'**
  String get todayRemindersFailed;

  /// No description provided for @remindersMarkDone.
  ///
  /// In en, this message translates to:
  /// **'Mark done: {title}'**
  String remindersMarkDone(String title);

  /// No description provided for @remindersNoClient.
  ///
  /// In en, this message translates to:
  /// **'No client'**
  String get remindersNoClient;

  /// No description provided for @moreNotificationsSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Alerts and mentions'**
  String get moreNotificationsSubtitle;

  /// No description provided for @moreTeamsSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Who is in each team and what they hold'**
  String get moreTeamsSubtitle;

  /// No description provided for @moreUnread.
  ///
  /// In en, this message translates to:
  /// **'{count} new'**
  String moreUnread(int count);

  /// No description provided for @composerTemplateOnly.
  ///
  /// In en, this message translates to:
  /// **'Only a template can be sent now'**
  String get composerTemplateOnly;

  /// No description provided for @teamsUnknownMember.
  ///
  /// In en, this message translates to:
  /// **'Member'**
  String get teamsUnknownMember;

  /// No description provided for @reminderPriorityHigh.
  ///
  /// In en, this message translates to:
  /// **'High priority'**
  String get reminderPriorityHigh;

  /// No description provided for @messageActionsTitle.
  ///
  /// In en, this message translates to:
  /// **'Message actions'**
  String get messageActionsTitle;

  /// No description provided for @messageActionsClose.
  ///
  /// In en, this message translates to:
  /// **'Close'**
  String get messageActionsClose;

  /// No description provided for @messageActionsReact.
  ///
  /// In en, this message translates to:
  /// **'React'**
  String get messageActionsReact;

  /// No description provided for @messageActionRemind.
  ///
  /// In en, this message translates to:
  /// **'Remind me about this'**
  String get messageActionRemind;

  /// No description provided for @messageActionTeamNote.
  ///
  /// In en, this message translates to:
  /// **'Save as a team note'**
  String get messageActionTeamNote;

  /// No description provided for @messageActionCopyCaption.
  ///
  /// In en, this message translates to:
  /// **'Copy caption'**
  String get messageActionCopyCaption;

  /// No description provided for @messageActionDelivery.
  ///
  /// In en, this message translates to:
  /// **'Delivery'**
  String get messageActionDelivery;

  /// No description provided for @messageActionTryAgain.
  ///
  /// In en, this message translates to:
  /// **'Try again'**
  String get messageActionTryAgain;

  /// No description provided for @messageActionEditAgain.
  ///
  /// In en, this message translates to:
  /// **'Edit and send again'**
  String get messageActionEditAgain;

  /// No description provided for @messageActionDelete.
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get messageActionDelete;

  /// No description provided for @messageNotSentAt.
  ///
  /// In en, this message translates to:
  /// **'Not sent, {time}'**
  String messageNotSentAt(String time);

  /// No description provided for @messageNotSentWhy.
  ///
  /// In en, this message translates to:
  /// **'This message was not sent.'**
  String get messageNotSentWhy;

  /// No description provided for @messageNotSentWhyName.
  ///
  /// In en, this message translates to:
  /// **'This message was not sent. {name} has not seen it.'**
  String messageNotSentWhyName(String name);

  /// No description provided for @messageClosedTitle.
  ///
  /// In en, this message translates to:
  /// **'Replies and reactions are closed'**
  String get messageClosedTitle;

  /// No description provided for @messageClosedBody.
  ///
  /// In en, this message translates to:
  /// **'The last message from this client is more than 24 hours old. They open again when the client writes.'**
  String get messageClosedBody;

  /// No description provided for @messageClosedBodyName.
  ///
  /// In en, this message translates to:
  /// **'{name} last wrote more than 24 hours ago. They open again when {name} writes.'**
  String messageClosedBodyName(String name);
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['ar', 'en', 'fr'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'ar':
      return AppLocalizationsAr();
    case 'en':
      return AppLocalizationsEn();
    case 'fr':
      return AppLocalizationsFr();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
