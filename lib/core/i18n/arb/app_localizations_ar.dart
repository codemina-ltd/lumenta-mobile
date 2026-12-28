// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Arabic (`ar`).
class AppLocalizationsAr extends AppLocalizations {
  AppLocalizationsAr([String locale = 'ar']) : super(locale);

  @override
  String get appTitle => 'لومينتا';

  @override
  String get loginTitle => 'تسجيل الدخول';

  @override
  String get loginSubtitle => 'مرحبًا بعودتك إلى لومينتا';

  @override
  String get emailLabel => 'البريد الإلكتروني';

  @override
  String get passwordLabel => 'كلمة المرور';

  @override
  String get loginButton => 'تسجيل الدخول';

  @override
  String get loginError =>
      'تعذّر تسجيل الدخول. تحقق من بياناتك وحاول مرة أخرى.';

  @override
  String get tenantPickerTitle => 'اختر مساحة عمل';

  @override
  String get tenantMobileLoginDisabled =>
      'تسجيل الدخول عبر تطبيق الجوال غير مُفعّل لمساحة العمل هذه. يرجى التواصل مع المسؤول.';

  @override
  String get tenantAccessRevoked =>
      'قام مسؤول بتعطيل وصولك إلى مساحة العمل تلك.';

  @override
  String get tenantPickerEmpty => 'لست عضوًا في أي مساحة عمل بعد.';

  @override
  String get switchTenant => 'تبديل مساحة العمل';

  @override
  String get logout => 'تسجيل الخروج';

  @override
  String get navClients => 'العملاء';

  @override
  String get navChats => 'المحادثات';

  @override
  String get navInbox => 'الصندوق';

  @override
  String get navNotifications => 'الإشعارات';

  @override
  String get inboxViewMine => 'الخاصة بي';

  @override
  String get inboxViewUnassigned => 'غير مُسندة';

  @override
  String get inboxViewOpen => 'مفتوحة';

  @override
  String get inboxViewSnoozed => 'مؤجلة';

  @override
  String get inboxViewAll => 'الكل';

  @override
  String get inboxEmpty => 'لا توجد محادثات تطابق هذا العرض';

  @override
  String get inboxAssignToMe => 'أسندها لي';

  @override
  String get inboxStatusResolved => 'وضع تم الحل';

  @override
  String get inboxStatusPending => 'وضع قيد الانتظار';

  @override
  String get inboxAddNote => 'إضافة ملاحظة داخلية';

  @override
  String get inboxNoteHint => 'ملاحظة داخلية — لن يراها العميل';

  @override
  String get inboxMentionHint => 'اكتب @ لذكر زميل';

  @override
  String get inboxMentionNotFound => 'لا يوجد زملاء مطابقون';

  @override
  String get inboxActionFailed => 'حدث خطأ ما. حاول مرة أخرى.';

  @override
  String get inboxCancel => 'إلغاء';

  @override
  String get inboxSave => 'حفظ';

  @override
  String get inboxReopen => 'إعادة فتح';

  @override
  String get inboxAssignToMember => 'إسناد إلى عضو…';

  @override
  String get inboxUnassign => 'إلغاء الإسناد';

  @override
  String get inboxSnoozeUntil => 'تأجيل حتى…';

  @override
  String get inboxPriority => 'الأولوية';

  @override
  String get inboxPriorityLow => 'منخفضة';

  @override
  String get inboxPriorityNormal => 'عادية';

  @override
  String get inboxPriorityHigh => 'مرتفعة';

  @override
  String get inboxLabels => 'الوسوم';

  @override
  String get inboxNoLabels => 'لا توجد وسوم بعد';

  @override
  String get inboxAssigneeUnassigned => 'غير مُسندة';

  @override
  String get contactDetails => 'تفاصيل العميل';

  @override
  String get contactLifecycle => 'مرحلة دورة الحياة';

  @override
  String get contactNoStage => 'بدون مرحلة';

  @override
  String get contactOptIn => 'الموافقة على التسويق';

  @override
  String get contactFields => 'الحقول المخصصة';

  @override
  String get contactNoFields => 'لا توجد حقول مخصصة';

  @override
  String get commonYes => 'نعم';

  @override
  String get commonNo => 'لا';

  @override
  String get clientDetailPreviewHint =>
      'للعرض فقط — تُدار بيانات العميل من بوابة الويب';

  @override
  String get contactLoadError => 'تعذّر تحميل تفاصيل العميل.';

  @override
  String get contactSaveFailed => 'تعذّر الحفظ. حاول مرة أخرى.';

  @override
  String get contactCameFrom => 'أتى من:';

  @override
  String get ordersTitle => 'الطلبات';

  @override
  String get ordersEmpty => 'لا توجد طلبات لهذا العميل';

  @override
  String get ordersActionFailed => 'تعذّر التحديث. حاول مرة أخرى.';

  @override
  String get clientDetailCallsTitle => 'المكالمات';

  @override
  String get clientDetailCallsEmpty => 'لا توجد مكالمات لهذا العميل';

  @override
  String get clientDetailDocumentsTitle => 'المستندات';

  @override
  String get clientDetailDocumentsEmpty => 'لا توجد مستندات لهذا العميل';

  @override
  String get clientDetailDocumentOpenFailed => 'تعذّر فتح المستند';

  @override
  String get clientDetailDocumentCategoryEstimation => 'عرض سعر';

  @override
  String get clientDetailDocumentCategoryContract => 'عقد';

  @override
  String get clientDetailDocumentCategoryOther => 'أخرى';

  @override
  String get liveCallInProgress => 'في مكالمة الآن';

  @override
  String liveCallWith(String name) {
    return 'في مكالمة مع $name';
  }

  @override
  String get clientsTitle => 'العملاء';

  @override
  String get searchClients => 'ابحث عن العملاء';

  @override
  String get searchGlobalTitle => 'البحث';

  @override
  String get searchGlobalHint => 'ابحث عن العملاء والرسائل والملاحظات…';

  @override
  String get searchMinChars =>
      'اكتب حرفين على الأقل للبحث في العملاء والرسائل والملاحظات والمزيد';

  @override
  String searchNoResults(Object query) {
    return 'لا توجد نتائج لـ «$query»';
  }

  @override
  String get searchSourceCustomField => 'حقل مخصص';

  @override
  String get searchSourceMessage => 'رسالة';

  @override
  String get searchSourceNote => 'ملاحظة';

  @override
  String get searchSourceHeadline => 'عنوان الإعلان';

  @override
  String get clientsEmpty => 'لا يوجد عملاء بعد';

  @override
  String get chatsTitle => 'المحادثات';

  @override
  String get chatsEmpty => 'لا توجد محادثات بعد';

  @override
  String get navYou => 'أنت';

  @override
  String get chatsFilterAll => 'الكل';

  @override
  String get chatsFilterUnread => 'غير مقروءة';

  @override
  String chatsFilterUnreadCount(int count) {
    return 'غير مقروءة $count';
  }

  @override
  String get chatsNoUnreadTitle => 'أنت على اطلاع بكل شيء';

  @override
  String get chatsNoUnreadBody => 'لا توجد محادثات غير مقروءة الآن';

  @override
  String get chatsPin => 'تثبيت المحادثة';

  @override
  String get chatsUnpin => 'إلغاء تثبيت المحادثة';

  @override
  String get chatsPinned => 'مثبتة';

  @override
  String get chatsMarkRead => 'تحديد كمقروءة';

  @override
  String get chatsOpenProfile => 'عرض الملف';

  @override
  String get chatsMoreActions => 'المزيد';

  @override
  String get chatsNewChat => 'محادثة جديدة';

  @override
  String get newChatSearchHint => 'الاسم أو الرقم';

  @override
  String get newChatRecent => 'المحادثات الأخيرة';

  @override
  String get newChatAllClients => 'كل العملاء';

  @override
  String get newChatNoResults => 'لا يوجد عملاء مطابقون';

  @override
  String get newChatSearchEverything => 'البحث في الرسائل والملاحظات والمزيد';

  @override
  String get youWorkspace => 'مساحة العمل';

  @override
  String get youAccount => 'الحساب';

  @override
  String get youProfileSubtitle => 'الاسم والصورة واللغة وكلمة المرور';

  @override
  String get youClientsSubtitle => 'تصفح جهات الاتصال وابحث فيها';

  @override
  String get chatAssign => 'إسناد إلى عضو في الفريق';

  @override
  String chatSentBy(Object name) {
    return 'أُرسلت بواسطة $name';
  }

  @override
  String get chatSentByHint => 'أعضاء فريقك فقط يمكنهم رؤية من أرسل الرسالة.';

  @override
  String get chatNoteAdded => 'تمت إضافة الملاحظة الداخلية';

  @override
  String get notificationsTitle => 'الإشعارات';

  @override
  String get notificationsEmpty => 'لقد اطّلعت على كل شيء';

  @override
  String get markAllRead => 'تعليم الكل كمقروء';

  @override
  String get previewPhoto => 'صورة';

  @override
  String get previewVoice => 'رسالة صوتية';

  @override
  String get previewAudio => 'صوت';

  @override
  String get previewVideo => 'فيديو';

  @override
  String get previewDocument => 'مستند';

  @override
  String get previewLocation => 'موقع';

  @override
  String get previewSticker => 'ملصق';

  @override
  String get previewContact => 'جهة اتصال';

  @override
  String contactAndOthers(Object name, num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '# جهة اتصال أخرى',
      many: '# جهة اتصال أخرى',
      few: '# جهات اتصال أخرى',
      two: 'جهتا اتصال أخريان',
      one: 'جهة اتصال أخرى',
      zero: '# آخرين',
    );
    return '$name و$_temp0';
  }

  @override
  String get contactViewDetails => 'عرض جهة الاتصال';

  @override
  String get contactsViewAll => 'عرض الكل';

  @override
  String get contactDetailsTitle => 'جهات اتصال مُشارَكة';

  @override
  String get contactNumberCopied => 'تم نسخ الرقم';

  @override
  String get flowResponseTitle => 'رد تفاعلي';

  @override
  String get flowResponseReceived => 'تم استلام الرد';

  @override
  String get flowResponseDetailsTitle => 'رد العميل';

  @override
  String get flowFieldColumn => 'الحقل';

  @override
  String get flowValueColumn => 'القيمة';

  @override
  String get flowValueYes => 'نعم';

  @override
  String get flowValueNo => 'لا';

  @override
  String get close => 'إغلاق';

  @override
  String get chatProductView => 'عرض';

  @override
  String chatOrderItems(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count عنصر',
      many: '$count عنصرًا',
      few: '$count عناصر',
      two: 'عنصران',
      one: 'عنصر واحد',
      zero: '$count عنصر',
    );
    return '$_temp0';
  }

  @override
  String chatOrderEstimatedTotal(Object total) {
    return '$total (الإجمالي التقديري)';
  }

  @override
  String get chatOrderViewCart => 'عرض السلة المُرسَلة';

  @override
  String get chatOrderDetailsTitle => 'تفاصيل الطلب';

  @override
  String get chatOrderProductColumn => 'المنتج';

  @override
  String get chatOrderQuantityColumn => 'الكمية';

  @override
  String get chatOrderPriceColumn => 'السعر';

  @override
  String get statusSent => 'تم الإرسال';

  @override
  String get statusDelivered => 'تم التسليم';

  @override
  String get statusRead => 'تمت القراءة';

  @override
  String get statusFailed => 'فشل';

  @override
  String get retry => 'إعادة المحاولة';

  @override
  String get loadingError => 'حدث خطأ ما';

  @override
  String get today => 'اليوم';

  @override
  String get yesterday => 'أمس';

  @override
  String get transcription => 'النص المكتوب';

  @override
  String get transcribedByLume => 'تم التفريغ بواسطة Lume';

  @override
  String get lumeVoiceReply => 'رد صوتي من Lume';

  @override
  String get lumeTranscribing => 'Lume يقوم بالتفريغ…';

  @override
  String get playVoiceNote => 'تشغيل الرسالة الصوتية';

  @override
  String get pauseVoiceNote => 'إيقاف الرسالة الصوتية مؤقتاً';

  @override
  String playbackSpeed(String speed) {
    return 'سرعة التشغيل $speed';
  }

  @override
  String get openDocument => 'فتح المستند';

  @override
  String get openVideo => 'فتح الفيديو';

  @override
  String get documentOpenFailed => 'تعذّر فتح المستند. يرجى المحاولة مرة أخرى.';

  @override
  String get videoOpenFailed => 'تعذّر فتح الفيديو. يرجى المحاولة مرة أخرى.';

  @override
  String get documentNoApp =>
      'لا يوجد تطبيق على هذا الجهاز يمكنه فتح هذا النوع من الملفات.';

  @override
  String get mediaExpired => 'انتهت صلاحية هذه الوسائط ولم تعد متاحة.';

  @override
  String get loginNoRecaptcha =>
      'تسجيل الدخول غير مهيأ (مفتاح reCAPTCHA مفقود).';

  @override
  String get composerHint => 'رسالة';

  @override
  String get composerRecordVoice => 'تسجيل رسالة صوتية';

  @override
  String get composerHoldToRecord => 'اضغط مطولاً للتسجيل، وارفع إصبعك للإرسال';

  @override
  String get composerSlideToCancel => 'اسحب للإلغاء';

  @override
  String get composerDeleteRecording => 'حذف التسجيل';

  @override
  String get composerPauseRecording => 'إيقاف التسجيل مؤقتاً';

  @override
  String get composerResumeRecording => 'استئناف التسجيل';

  @override
  String get composerSendRecording => 'إرسال الرسالة الصوتية';

  @override
  String get composerMicDenied =>
      'اسمح بالوصول إلى الميكروفون لتسجيل الرسائل الصوتية';

  @override
  String get composerRecordFailed => 'تعذر التسجيل. حاول مرة أخرى.';

  @override
  String get controllerHuman => 'موظف بشري';

  @override
  String controllerHumanNamed(String name) {
    return 'موظف بشري · $name';
  }

  @override
  String get controllerChatbot => 'روبوت المحادثة';

  @override
  String controllerChatbotNamed(String name) {
    return 'روبوت المحادثة · $name';
  }

  @override
  String get controllerJourney => 'رحلة';

  @override
  String controllerJourneyNamed(String name) {
    return 'رحلة · $name';
  }

  @override
  String get controllerLume => 'Lume';

  @override
  String controllerLumeNamed(String name) {
    return 'Lume · $name';
  }

  @override
  String get controllerReleased => 'متاحة';

  @override
  String controllerHintHuman(String until) {
    return 'ردّ أحد أعضاء الفريق مؤخرًا — تتوقف الأتمتة حتى $until';
  }

  @override
  String get controllerHintChatbot =>
      'جلسة روبوت محادثة نشطة تتولى الرد على هذه المحادثة';

  @override
  String get controllerHintJourney => 'رحلة نشطة توجّه هذه المحادثة';

  @override
  String get controllerHintLume => 'سيرد Lume على الرسالة الواردة التالية';

  @override
  String get controllerHintReleased =>
      'لا توجد أتمتة تتحكم بهذه المحادثة — بانتظار موظف بشري';

  @override
  String get windowClosed =>
      'خارج نافذة الـ 24 ساعة. أرسِل قالبًا معتمدًا لبدء محادثة جديدة.';

  @override
  String get attachPhoto => 'صورة';

  @override
  String get attachCamera => 'الكاميرا';

  @override
  String get attachDocument => 'مستند';

  @override
  String get sendFailed => 'تعذّر الإرسال. اضغط لإعادة المحاولة.';

  @override
  String get senderStartVia => 'بدء محادثة عبر…';

  @override
  String get senderDefaultTag => 'افتراضي';

  @override
  String get senderInactive => 'هذا الرقم غير نشط';

  @override
  String get senderInactiveComposer => 'هذا الرقم غير نشط — الإرسال معطّل';

  @override
  String get senderNoHistory =>
      'لا توجد رسائل عبر هذا الرقم بعد. أرسل رسالة لبدء المحادثة.';

  @override
  String sendingAs(Object name, Object number) {
    return 'الإرسال باسم $name · $number';
  }

  @override
  String sendingAsNameOnly(Object name) {
    return 'الإرسال باسم $name';
  }

  @override
  String get sendTemplate => 'إرسال قالب';

  @override
  String get attachTemplate => 'قالب';

  @override
  String get templatePickerTitle => 'اختر قالبًا';

  @override
  String get templateSearchHint => 'ابحث عن القوالب';

  @override
  String get noApprovedTemplates => 'لا توجد قوالب معتمدة';

  @override
  String get noApprovedTemplatesHint =>
      'أنشئ القوالب من بوابة لومينتا على الويب.';

  @override
  String get templateFillTitle => 'املأ بيانات القالب';

  @override
  String get templatePreview => 'معاينة';

  @override
  String templateVarRequired(Object names) {
    return 'يرجى ملء: $names';
  }

  @override
  String get templateSendFailed => 'تعذّر إرسال القالب. حاول مرة أخرى.';

  @override
  String get templateImageHeader => 'صورة';

  @override
  String get templateSeeAllOptions => 'عرض كل الخيارات';

  @override
  String get templateAllOptionsTitle => 'كل الخيارات';

  @override
  String get templateButtonOpenFailed =>
      'تعذّر فتح هذا الرابط. يرجى المحاولة مرة أخرى.';

  @override
  String get templateVideoHeader => 'فيديو';

  @override
  String get templateDocHeader => 'مستند';

  @override
  String get templateMarketingUsWarning =>
      'قد تحظر Meta القوالب التسويقية المرسلة إلى أرقام أمريكية.';

  @override
  String get profileTitle => 'الملف الشخصي';

  @override
  String get profilePictureTitle => 'الصورة الشخصية';

  @override
  String get profileUploadPicture => 'رفع صورة';

  @override
  String get profileRemovePicture => 'إزالة';

  @override
  String get profileIdentityTitle => 'الهوية';

  @override
  String get profileFullNameLabel => 'الاسم الكامل';

  @override
  String get profileNameTooShort => 'أدخل حرفين على الأقل';

  @override
  String get profilePhoneLabel => 'رقم الهاتف';

  @override
  String get profilePhoneHelper =>
      'بالتنسيق الدولي، أرقام فقط (رمز الدولة، بدون علامة +).';

  @override
  String get profilePhoneInvalid =>
      'أرقام فقط: رمز الدولة + الرقم (7–15 رقمًا)';

  @override
  String get profileLanguageLabel => 'اللغة';

  @override
  String get profileTimezoneLabel => 'المنطقة الزمنية';

  @override
  String get profileTimezoneSearchHint => 'ابحث عن منطقة زمنية';

  @override
  String get profileSaveChanges => 'حفظ التغييرات';

  @override
  String get profileSaved => 'تم تحديث الملف الشخصي';

  @override
  String get profileSaveFailed => 'تعذّر الحفظ. حاول مرة أخرى.';

  @override
  String get profileAppearanceTitle => 'المظهر';

  @override
  String get profileFontLabel => 'خط العرض';

  @override
  String get profileFontHelper => 'يُستخدم في البوابة للإنجليزية والفرنسية.';

  @override
  String get profileSaveFont => 'حفظ الخط';

  @override
  String get profileFontSaved => 'تم تحديث الخط';

  @override
  String get profileEmailTitle => 'البريد الإلكتروني';

  @override
  String get profileCurrentEmail => 'البريد الحالي';

  @override
  String get profileChangeEmail => 'تغيير البريد الإلكتروني';

  @override
  String get profileNewEmailLabel => 'البريد الإلكتروني الجديد';

  @override
  String get profileEmailInvalid => 'أدخل بريدًا إلكترونيًا صالحًا';

  @override
  String profileEmailPending(Object email) {
    return 'بانتظار تأكيد $email';
  }

  @override
  String profileEmailChangeRequested(Object email) {
    return 'أُرسل رابط التأكيد إلى $email. تنتهي صلاحيته خلال 24 ساعة.';
  }

  @override
  String get profileEmailTaken => 'هذا البريد الإلكتروني مسجّل بالفعل.';

  @override
  String get profileEmailChangeInvalid =>
      'طلب تغيير البريد غير صالح أو انتهت صلاحيته.';

  @override
  String get profileSendLink => 'إرسال الرابط';

  @override
  String get profilePasswordTitle => 'كلمة المرور';

  @override
  String get profileCurrentPasswordLabel => 'كلمة المرور الحالية';

  @override
  String get profileNewPasswordLabel => 'كلمة المرور الجديدة';

  @override
  String get profileConfirmPasswordLabel => 'تأكيد كلمة المرور الجديدة';

  @override
  String get profileUpdatePassword => 'تحديث كلمة المرور';

  @override
  String get profilePasswordUpdated =>
      'تم تحديث كلمة المرور. تم تسجيل الخروج من الأجهزة الأخرى.';

  @override
  String get profilePasswordMin => '8 أحرف على الأقل';

  @override
  String get profilePasswordMismatch => 'كلمتا المرور غير متطابقتين';

  @override
  String get profilePasswordIncorrect => 'كلمة المرور الحالية غير صحيحة.';

  @override
  String get profileFieldRequired => 'مطلوب';

  @override
  String get profileAvatarTooLarge =>
      'الصورة كبيرة جدًا (الحد الأقصى 2 ميغابايت).';

  @override
  String get profileAvatarInvalidType =>
      'نوع الصورة غير مدعوم. استخدم PNG أو JPG أو GIF أو WebP.';

  @override
  String get cancel => 'إلغاء';

  @override
  String get messageActionCopy => 'نسخ';

  @override
  String get messageActionForward => 'إعادة توجيه';

  @override
  String get messageActionShare => 'مشاركة';

  @override
  String get messageCopied => 'تم النسخ إلى الحافظة';

  @override
  String get forwardTitle => 'إعادة التوجيه إلى…';

  @override
  String forwardSent(Object name) {
    return 'تمت إعادة التوجيه إلى $name';
  }

  @override
  String get forwardFailed => 'تعذّرت إعادة التوجيه. حاول مرة أخرى.';

  @override
  String get shareFailed => 'تعذّرت المشاركة. حاول مرة أخرى.';

  @override
  String get reactionFailed => 'تعذّر إرسال التفاعل. حاول مرة أخرى.';

  @override
  String get messageActionDeleteForMe => 'حذف لديّ';

  @override
  String get messageActionDeleteForEveryone => 'حذف لدى الجميع';

  @override
  String get deleteMessageTitle => 'حذف الرسالة؟';

  @override
  String get deleteForMeConfirm =>
      'ستتم إزالة هذه الرسالة من عرضك فقط، وسيظل بإمكان بقية أعضاء الفريق رؤيتها.';

  @override
  String get deleteForEveryoneConfirm =>
      'سيتم حذف هذه الرسالة لجميع أعضاء الفريق، وستبقى نسخة العميل في واتساب كما هي.';

  @override
  String get deleteConfirmAction => 'حذف';

  @override
  String get deleteMessageFailed => 'تعذّر حذف الرسالة. حاول مرة أخرى.';

  @override
  String get messageDeleted => 'تم حذف هذه الرسالة';

  @override
  String get navReminders => 'التذكيرات';

  @override
  String get remindersOverdue => 'متأخرة';

  @override
  String get remindersToday => 'مستحقة اليوم';

  @override
  String get remindersUpcoming => 'قادمة';

  @override
  String get remindersEmptyTitle => 'كل شيء تحت السيطرة';

  @override
  String get remindersEmptyBody =>
      'لا توجد تذكيرات مفتوحة مسندة إليك. يمكنك إنشاؤها من البوابة أو من شاشة المحادثة.';

  @override
  String get reminderComplete => 'وضع علامة تم';

  @override
  String get reminderCompleted => 'اكتمل التذكير';

  @override
  String get reminderSnooze15m => 'تأجيل 15 دقيقة';

  @override
  String get reminderSnooze1h => 'تأجيل ساعة';

  @override
  String get reminderSnooze3h => 'تأجيل 3 ساعات';

  @override
  String get reminderSnoozeTomorrow => 'تأجيل حتى الغد 9:00';

  @override
  String get reminderSnoozed => 'تم تأجيل التذكير';

  @override
  String get reminderActionFailed => 'حدث خطأ ما — حاول مرة أخرى';

  @override
  String get reminderOpenConversation => 'فتح المحادثة';

  @override
  String get reminderOverdueLabel => 'متأخر';

  @override
  String get reminderActions => 'إجراءات التذكير';

  @override
  String get clientDetailTitle => 'تفاصيل العميل';

  @override
  String get clientDetailGroupProfile => 'الملف والفريق';

  @override
  String get clientDetailGroupActivity => 'النشاط';

  @override
  String get clientDetailGroupCommerce => 'التسويق والمبيعات';

  @override
  String get clientDetailLoadError => 'تعذّر تحميل جهة الاتصال. حاول مرة أخرى.';

  @override
  String get clientDetailOpenChat => 'فتح المحادثة';

  @override
  String get clientDetailJoined => 'انضمّ';

  @override
  String get clientDetailLastMessage => 'آخر رسالة';

  @override
  String get clientDetailNoMessages => 'لا توجد رسائل بعد';

  @override
  String get clientDetailContactId => 'معرّف جهة الاتصال';

  @override
  String get clientDetailCopiedId => 'تم نسخ معرّف جهة الاتصال';

  @override
  String get clientDetailProfile => 'الملف التعريفي';

  @override
  String get clientDetailClear => 'مسح';

  @override
  String get clientDetailTeam => 'الفريق';

  @override
  String get clientDetailAssignee => 'المسؤول';

  @override
  String get clientDetailStatus => 'الحالة';

  @override
  String get clientDetailNoThread => 'لا توجد محادثة بعد — لا شيء لإسناده.';

  @override
  String get clientDetailNotes => 'الملاحظات الداخلية';

  @override
  String get clientDetailNoNotes => 'لا توجد ملاحظات بعد';

  @override
  String get clientDetailAddNote => 'إضافة ملاحظة';

  @override
  String get clientDetailDeleteNote => 'حذف الملاحظة';

  @override
  String get clientDetailReminders => 'التذكيرات';

  @override
  String get clientDetailNoReminders =>
      'لا توجد تذكيرات مفتوحة لجهة الاتصال هذه.';

  @override
  String get clientDetailSegments => 'الشرائح';

  @override
  String get clientDetailNoSegments => 'ليس ضمن أي شريحة';

  @override
  String get clientDetailCampaigns => 'الحملات';

  @override
  String get clientDetailNoCampaigns => 'لا توجد حملات بعد';

  @override
  String get clientDetailUntitledCampaign => 'حملة بدون عنوان';

  @override
  String get clientDetailRecentMessages => 'أحدث الرسائل';

  @override
  String get clientDetailNoRecentMessages => 'لا توجد رسائل بعد';

  @override
  String get clientDetailFromClient => 'من العميل';

  @override
  String get clientDetailFromTeam => 'من الفريق';

  @override
  String get clientDetailViewConversation => 'عرض المحادثة';

  @override
  String get clientDetailSuppression => 'الحظر';

  @override
  String get clientDetailSuppressionNone =>
      'قابل للاستهداف — لا توجد قيود نشطة';

  @override
  String get clientDetailSuppressedAll => 'جميع الرسائل محظورة';

  @override
  String get clientDetailLockedAll =>
      'التعديل معطّل أثناء حظر جميع الرسائل. قم بإلغاء التقييد للتعديل.';

  @override
  String get clientDetailSuppressedMarketing => 'الرسائل التسويقية محظورة';

  @override
  String get clientDetailRelease => 'إلغاء الحظر';

  @override
  String get clientDetailReleased => 'تم إلغاء الحظر';

  @override
  String get clientDetailSuppress => 'حظر…';

  @override
  String get clientDetailSuppressTitle => 'حظر جهة الاتصال';

  @override
  String get clientDetailSuppressScope => 'النطاق';

  @override
  String get clientDetailSuppressReason => 'السبب';

  @override
  String get clientDetailSuppressed => 'تم حظر جهة الاتصال';

  @override
  String get threadStatusOpen => 'مفتوحة';

  @override
  String get threadStatusPending => 'قيد الانتظار';

  @override
  String get threadStatusResolved => 'تم الحل';

  @override
  String get threadStatusSnoozed => 'مؤجلة';

  @override
  String get statusReceived => 'مستلمة';

  @override
  String get orderStatusPending => 'قيد الانتظار';

  @override
  String get orderStatusConfirmed => 'مؤكد';

  @override
  String get orderStatusPaid => 'مدفوع';

  @override
  String get orderStatusShipped => 'تم الشحن';

  @override
  String get orderStatusCompleted => 'مكتمل';

  @override
  String get orderStatusCancelled => 'ملغى';

  @override
  String get callDirectionIncoming => 'واردة';

  @override
  String get callDirectionOutgoing => 'صادرة';

  @override
  String get callDirectionMissed => 'فائتة';

  @override
  String get callDirectionRejected => 'مرفوضة';

  @override
  String get suppressionScopeMarketing => 'تسويقي';

  @override
  String get suppressionScopeAll => 'جميع الرسائل';

  @override
  String get suppressionReasonUserOptout => 'إلغاء اشتراك المستخدم';

  @override
  String get suppressionReasonManual => 'يدوي';

  @override
  String get suppressionReasonHardBounce => 'ارتداد دائم';

  @override
  String get suppressionReasonBlockedByUser => 'حظره المستخدم';

  @override
  String get suppressionReasonCompliance => 'الامتثال';

  @override
  String suppressionByJourney(String name) {
    return 'تم الإيقاف بواسطة الرحلة $name';
  }

  @override
  String get messageActionCreateReminder => 'إنشاء تذكير';

  @override
  String get reminderTitleLabel => 'العنوان';

  @override
  String get reminderTitleRequired => 'يرجى إدخال عنوان';

  @override
  String get createReminderDueLabel => 'موعد الاستحقاق';

  @override
  String get reminderDueIn2h => 'خلال ساعتين';

  @override
  String get reminderDueTomorrow9 => 'غدًا 9:00';

  @override
  String get reminderDueCustom => 'مخصص…';

  @override
  String get reminderDueMustBeFuture => 'اختر وقتًا في المستقبل';

  @override
  String get reminderAssignToLabel => 'إسناد إلى';

  @override
  String get assigneeMe => 'أنا';

  @override
  String get reminderNotesLabel => 'ملاحظات (اختياري)';

  @override
  String get createAction => 'إنشاء';

  @override
  String get reminderCreated => 'تم إنشاء التذكير';

  @override
  String get reminderCreateFailed =>
      'تعذّر إنشاء التذكير. يرجى المحاولة مرة أخرى.';

  @override
  String get messageTooFarBack =>
      'هذه الرسالة قديمة جدًا في المحادثة ولا يمكن الانتقال إليها.';

  @override
  String get clientDetailScheduledMessages => 'الرسائل المجدولة';

  @override
  String get clientDetailNoScheduledMessages =>
      'لا توجد رسائل مجدولة لهذا العميل.';

  @override
  String get scheduledMessageChip => 'مجدولة';

  @override
  String scheduledMessageFor(Object when) {
    return 'مجدولة في $when';
  }

  @override
  String get scheduledMessageSendNow => 'إرسال الآن';

  @override
  String get scheduledMessageScheduleToggle => 'جدولة';

  @override
  String get scheduledMessagePickDateTime => 'اختر التاريخ والوقت';

  @override
  String get scheduledMessageMustBeFuture => 'اختر وقتًا في المستقبل';

  @override
  String get scheduledMessageSendButton => 'إرسال';

  @override
  String get scheduledMessageScheduleButton => 'جدولة الرسالة';

  @override
  String get scheduledMessageSaveButton => 'حفظ التغييرات';

  @override
  String get scheduledMessageCreated => 'تمت جدولة الرسالة';

  @override
  String get scheduledMessageCreateFailed =>
      'تعذّرت جدولة الرسالة. يرجى المحاولة مرة أخرى.';

  @override
  String get scheduledMessageUpdated => 'تم تحديث الرسالة المجدولة';

  @override
  String get scheduledMessageUpdateFailed =>
      'تعذّر تحديث الرسالة المجدولة. يرجى المحاولة مرة أخرى.';

  @override
  String get scheduledMessageActionsTitle => 'الرسالة المجدولة';

  @override
  String get scheduledMessageView => 'عرض التفاصيل';

  @override
  String get scheduledMessageEdit => 'تعديل';

  @override
  String get scheduledMessageCancelAction => 'إلغاء الرسالة';

  @override
  String get scheduledMessageRetryAction => 'إعادة المحاولة الآن';

  @override
  String get scheduledMessageRescheduleAction => 'إعادة الجدولة';

  @override
  String get scheduledMessageCancelTitle => 'إلغاء الرسالة المجدولة؟';

  @override
  String get scheduledMessageCancelConfirm =>
      'لن يتم إرسال هذه الرسالة المجدولة. لا يمكن التراجع عن هذا الإجراء.';

  @override
  String get scheduledMessageCancelReasonLabel => 'السبب (اختياري)';

  @override
  String get scheduledMessageCancelledSnack => 'تم إلغاء الرسالة المجدولة';

  @override
  String get scheduledMessageCancelFailed =>
      'تعذّر الإلغاء. يرجى المحاولة مرة أخرى.';

  @override
  String get scheduledMessageRetriedSnack => 'تمت إعادة إرسال الرسالة';

  @override
  String get scheduledMessageRetryFailed =>
      'تعذّرت إعادة المحاولة. يرجى المحاولة مرة أخرى.';

  @override
  String get scheduledMessageRescheduledSnack => 'تمت إعادة جدولة الرسالة';

  @override
  String get scheduledMessageRescheduleFailed =>
      'تعذّرت إعادة الجدولة. يرجى المحاولة مرة أخرى.';

  @override
  String get scheduledMessageDetailsTitle => 'الرسالة المجدولة';

  @override
  String get scheduledMessageErrorLabel => 'الخطأ';

  @override
  String get scheduledMessageActivityTitle => 'النشاط';

  @override
  String get scheduledMessageStatusPending => 'قيد الانتظار';

  @override
  String get scheduledMessageStatusSent => 'تم الإرسال';

  @override
  String get scheduledMessageStatusCancelled => 'ملغاة';

  @override
  String get scheduledMessageStatusFailed => 'فشلت';

  @override
  String get scheduledMessageEventScheduled => 'تمت الجدولة';

  @override
  String get scheduledMessageEventEdited => 'تم التعديل';

  @override
  String get scheduledMessageEventCancelled => 'تم الإلغاء';

  @override
  String get scheduledMessageEventSent => 'تم الإرسال';

  @override
  String get scheduledMessageEventFailed => 'فشلت';

  @override
  String get scheduledMessageTemplateUnavailable =>
      'لم يعد هذا القالب متاحًا، لذا لا يمكن تعديل محتواه — لا يزال بإمكانك إعادة جدولته.';

  @override
  String get scheduledMessageLoadFailed => 'تعذّر تحميل هذه الرسالة المجدولة.';

  @override
  String get noPhoneChannelContact =>
      'لا يوجد رقم هاتف لجهة الاتصال هذه — قم بالرد من محادثة قناتها في البوابة الإلكترونية.';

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
  String get channelTelegram => 'تيليجرام';

  @override
  String get telegramBotBlocked =>
      'حظرت جهة الاتصال هذا البوت. لا يمكن تسليم الرسائل حتى تلغي الحظر.';

  @override
  String get telegramBotUnblocked => 'ألغت جهة الاتصال حظر هذا البوت.';

  @override
  String get channelHumanAgentLabel => 'إرسال كوكيل بشري (نافذة 7 أيام)';

  @override
  String get channelWindowClosed =>
      'أُغلقت نافذة المراسلة. يمكنك الرد بعد أن يراسلك العميل مرة أخرى.';

  @override
  String get channelSendFailed => 'فشل الإرسال. يرجى المحاولة مرة أخرى.';

  @override
  String get storyReply => 'ردّ على قصتك';

  @override
  String get storyMention => 'أشار إليك في قصة';

  @override
  String get unsupportedMessage => 'رسالة غير مدعومة';

  @override
  String get clientPhoneNumbersTitle => 'أرقام الهاتف';

  @override
  String get clientPhoneNumberPrimary => 'أساسي';

  @override
  String get clientPhoneNumberAdd => 'إضافة رقم';

  @override
  String get clientPhoneNumberAddTitle => 'إضافة رقم هاتف';

  @override
  String get clientPhoneNumberHint => 'رقم الهاتف (رمز الدولة أولاً)';

  @override
  String get clientPhoneNumberLabelHint => 'تسمية (اختياري)';

  @override
  String get clientPhoneNumberMakePrimary => 'تعيين كأساسي';

  @override
  String get clientPhoneNumberRemove => 'إزالة';

  @override
  String clientPhoneNumberRemoveConfirm(String phone) {
    return 'إزالة $phone من هذا الملف؟ لن تصل الرسائل إلى هذا الرقم إلى جهة الاتصال هذه بعد الآن.';
  }

  @override
  String get clientPhoneNumberAdded => 'تمت إضافة الرقم';

  @override
  String get clientPhoneNumberRemoved => 'تمت إزالة الرقم';

  @override
  String get clientPhoneNumberPrimarySet => 'تم تحديث الرقم الأساسي';

  @override
  String get clientPhoneNumberActionFailed => 'حدث خطأ ما';

  @override
  String get clientPhoneNumberSave => 'حفظ';

  @override
  String get mergeContactAction => 'دمج جهة اتصال أخرى';

  @override
  String get mergeContactTitle => 'دمج جهة الاتصال';

  @override
  String get mergeContactExplainer =>
      'تنتقل محادثات وأرقام جهة الاتصال الأخرى إلى هذا الملف. يمكنك التراجع عن الدمج لاحقًا.';

  @override
  String get mergeContactSearchHint => 'ابحث عن جهة اتصال لدمجها…';

  @override
  String get mergeContactConfirm => 'دمج';

  @override
  String get mergeContactDone => 'تم دمج جهات الاتصال';

  @override
  String get mergeContactFailed => 'فشل الدمج';

  @override
  String get chatSendTo => 'إرسال إلى';

  @override
  String get clientDetailEditName => 'تعديل الاسم';

  @override
  String get clientDetailEditNameHint =>
      'الاسم الذي تراه مساحة عملك لهذا العميل. لا يتأثر به باقي مساحات العمل ولا اسم ملف واتساب الخاص بالعميل.';

  @override
  String get clientDetailNameLabel => 'الاسم في مساحة العمل هذه';

  @override
  String clientDetailWhatsAppName(String name) {
    return 'اسم واتساب: $name';
  }

  @override
  String get clientDetailUseWhatsAppName => 'استخدام اسم واتساب';

  @override
  String get clientDetailNameSaved => 'تم تحديث الاسم';

  @override
  String get clientDetailNameReset => 'تم العودة إلى اسم واتساب';

  @override
  String get clientDetailNameForbidden =>
      'ليست لديك صلاحية تعديل اسم هذا العميل';

  @override
  String get clientDetailNameSaveFailed => 'تعذّر تحديث الاسم. حاول مرة أخرى.';

  @override
  String get clientDetailNameSave => 'حفظ';

  @override
  String get clientDetailNameCancel => 'إلغاء';

  @override
  String get navToday => 'اليوم';

  @override
  String get navMore => 'المزيد';

  @override
  String get teamsTitle => 'الفرق';

  @override
  String get teamsNew => 'فريق جديد';

  @override
  String get teamsBack => 'العودة إلى الفرق';

  @override
  String teamsMembers(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count عضو',
      many: '$count عضوًا',
      few: '$count أعضاء',
      two: 'عضوان',
      one: 'عضو واحد',
      zero: 'لا أعضاء',
    );
    return '$_temp0';
  }

  @override
  String teamsMembersOpen(int count, int open) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count عضو',
      many: '$count عضوًا',
      few: '$count أعضاء',
      two: 'عضوان',
      one: 'عضو واحد',
      zero: 'لا أعضاء',
    );
    return '$_temp0، $open مفتوحة';
  }

  @override
  String get teamsNoMembers => 'لا أعضاء بعد';

  @override
  String get teamsEmptyBody => 'أضف من يعملون في هذا الفريق.';

  @override
  String get teamsEmptyTag => 'فارغ';

  @override
  String teamsNoTeamTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count شخص بلا فريق',
      many: '$count شخصًا بلا فريق',
      few: '$count أشخاص بلا فريق',
      two: 'شخصان بلا فريق',
      one: 'شخص واحد بلا فريق',
      zero: 'لا أحد بلا فريق',
    );
    return '$_temp0';
  }

  @override
  String get teamsAddToTeam => 'إضافة إلى فريق';

  @override
  String get teamsNoneTitle => 'لا فرق بعد';

  @override
  String get teamsNoneBody => 'اجمع الأشخاص تحت قائد وتابع أداء كل مجموعة.';

  @override
  String get teamsGone => 'هذا الفريق لم يعد موجودًا.';

  @override
  String teamsLedBy(String names) {
    return 'بقيادة $names.';
  }

  @override
  String get teamsNoLead => 'لا قائد بعد.';

  @override
  String teamsOpenChats(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count محادثة مفتوحة.',
      many: '$count محادثة مفتوحة.',
      few: '$count محادثات مفتوحة.',
      two: 'محادثتان مفتوحتان.',
      one: 'محادثة مفتوحة واحدة.',
      zero: 'لا محادثات مفتوحة.',
    );
    return '$_temp0';
  }

  @override
  String get teamsLead => 'قائد';

  @override
  String teamsOpen(int count) {
    return '$count مفتوحة';
  }

  @override
  String get teamsAddMembers => 'إضافة أعضاء';

  @override
  String get teamsMenu => 'إعادة تسمية أو حذف';

  @override
  String get teamsRename => 'إعادة تسمية';

  @override
  String get teamsDelete => 'حذف الفريق';

  @override
  String teamsMemberMore(String name) {
    return 'المزيد لـ $name';
  }

  @override
  String get teamsMakeLead => 'تعيين قائدًا';

  @override
  String get teamsRemoveLead => 'إزالة من القيادة';

  @override
  String get teamsMove => 'نقل إلى فريق آخر';

  @override
  String get teamsRemove => 'إزالة من الفريق';

  @override
  String get teamsNowWorking => 'يعمل';

  @override
  String get teamsNowAway => 'بعيد';

  @override
  String get teamsNowBreak => 'في استراحة';

  @override
  String get teamsNowMeeting => 'في اجتماع';

  @override
  String get teamsNowCoaching => 'في تدريب';

  @override
  String get teamsNowOffline => 'غير متصل';

  @override
  String get teamsNameLabel => 'اسم الفريق';

  @override
  String get teamsLeadLabel => 'القائد';

  @override
  String get teamsLeadNone => 'لا قائد بعد';

  @override
  String get teamsCreate => 'إنشاء الفريق';

  @override
  String get teamsCreated => 'تم إنشاء الفريق';

  @override
  String get teamsCreatedNoLead =>
      'تم إنشاء الفريق، لكن تعذّرت إضافة القائد. أضفه من صفحة الفريق.';

  @override
  String get teamsRenameTitle => 'إعادة تسمية الفريق';

  @override
  String get teamsSave => 'حفظ';

  @override
  String teamsDeleteTitle(String team) {
    return 'حذف $team؟';
  }

  @override
  String get teamsDeleteBody =>
      'يحتفظ أعضاؤه بحساباتهم ومحادثاتهم المفتوحة، ويبقون بلا فريق حتى تضيفهم إلى فريق.';

  @override
  String teamsRemoveTitle(String name, String team) {
    return 'إزالة $name من $team؟';
  }

  @override
  String get teamsRemoveBody => 'يحتفظ بحسابه ومحادثاته المفتوحة.';

  @override
  String get teamsRemoveConfirm => 'إزالة';

  @override
  String teamsAddTitle(String team) {
    return 'إضافة أعضاء إلى $team';
  }

  @override
  String get teamsAddSearch => 'ابحث بالاسم';

  @override
  String get teamsAddNone => 'الجميع في هذا الفريق بالفعل.';

  @override
  String get teamsNoResults => 'لا أحد يطابق البحث.';

  @override
  String teamsAddCount(int count) {
    return 'إضافة $count';
  }

  @override
  String teamsAdded(int count, String team) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'أُضيف $count شخص إلى $team',
      many: 'أُضيف $count شخصًا إلى $team',
      few: 'أُضيف $count أشخاص إلى $team',
      two: 'أُضيف شخصان إلى $team',
      one: 'أُضيف شخص واحد إلى $team',
      zero: 'لم يُضف أحد إلى $team',
    );
    return '$_temp0';
  }

  @override
  String teamsAddedSome(int done, int total) {
    return 'أُضيف $done من $total. أعد المحاولة للباقين.';
  }

  @override
  String get teamsPickTeam => 'الفريق';

  @override
  String teamsMoveTitle(String name) {
    return 'نقل $name إلى';
  }

  @override
  String teamsMoved(String name, String team) {
    return 'تم نقل $name إلى $team';
  }

  @override
  String teamsMovedHalf(String name, String team, String from) {
    return 'أُضيف $name إلى $team لكنه ما زال في $from. أزله من هناك.';
  }

  @override
  String get teamsActionFailed => 'تعذّر تنفيذ ذلك. حاول مرة أخرى.';

  @override
  String todayCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count شيء يحتاجك.',
      many: '$count شيئًا يحتاجك.',
      few: '$count أشياء تحتاجك.',
      two: 'شيئان يحتاجانك.',
      one: 'شيء واحد يحتاجك.',
      zero: 'لا شيء يحتاجك.',
    );
    return '$_temp0';
  }

  @override
  String get todayNothing => 'لا شيء يحتاجك الآن.';

  @override
  String todayWaiting(String name) {
    return '$name ينتظر';
  }

  @override
  String get todayReply => 'رد';

  @override
  String get todayOpenChat => 'فتح المحادثة';

  @override
  String get todayDone => 'تم';

  @override
  String todayDueOn(String when) {
    return 'مستحق $when';
  }

  @override
  String todayDueAt(String time) {
    return 'مستحق اليوم $time';
  }

  @override
  String todayMoreChats(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count محادثة أخرى غير مقروءة',
      many: '$count محادثة أخرى غير مقروءة',
      few: '$count محادثات أخرى غير مقروءة',
      two: 'محادثتان أخريان غير مقروءتين',
      one: 'محادثة أخرى غير مقروءة',
      zero: 'لا محادثات أخرى',
    );
    return '$_temp0';
  }

  @override
  String get todayChatsFailed =>
      'تعذّر تحميل المحادثات غير المقروءة. اسحب للأسفل للمحاولة مجددًا.';

  @override
  String get todayRemindersFailed =>
      'تعذّر تحميل التذكيرات. اسحب للأسفل للمحاولة مجددًا.';

  @override
  String remindersMarkDone(String title) {
    return 'تم: $title';
  }

  @override
  String get remindersNoClient => 'بلا عميل';

  @override
  String get moreNotificationsSubtitle => 'التنبيهات والإشارات';

  @override
  String get moreTeamsSubtitle => 'أعضاء كل فريق وما لديهم';

  @override
  String moreUnread(int count) {
    return '$count جديد';
  }

  @override
  String get composerTemplateOnly => 'يمكن إرسال قالب فقط الآن';

  @override
  String get teamsUnknownMember => 'عضو';

  @override
  String get reminderPriorityHigh => 'أولوية عالية';

  @override
  String get messageActionsTitle => 'إجراءات الرسالة';

  @override
  String get messageActionsClose => 'إغلاق';

  @override
  String get messageActionsReact => 'تفاعل';

  @override
  String get messageActionRemind => 'ذكّرني بهذه الرسالة';

  @override
  String get messageActionTeamNote => 'حفظ كملاحظة للفريق';

  @override
  String get messageActionCopyCaption => 'نسخ التعليق';

  @override
  String get messageActionDelivery => 'حالة الإرسال';

  @override
  String get messageActionTryAgain => 'حاول مرة أخرى';

  @override
  String get messageActionEditAgain => 'عدّل وأرسل من جديد';

  @override
  String get messageActionDelete => 'حذف';

  @override
  String messageNotSentAt(String time) {
    return 'لم تُرسل، $time';
  }

  @override
  String get messageNotSentWhy => 'لم تُرسل هذه الرسالة.';

  @override
  String messageNotSentWhyName(String name) {
    return 'لم تُرسل هذه الرسالة. لم تصل إلى $name.';
  }

  @override
  String get messageClosedTitle => 'الردود والتفاعلات مغلقة';

  @override
  String get messageClosedBody =>
      'مرّ أكثر من 24 ساعة على آخر رسالة من هذا العميل. تُفتح من جديد عندما يكتب العميل.';

  @override
  String messageClosedBodyName(String name) {
    return 'مرّ أكثر من 24 ساعة على آخر رسالة من $name. تُفتح من جديد عند وصول رسالة من $name.';
  }
}
