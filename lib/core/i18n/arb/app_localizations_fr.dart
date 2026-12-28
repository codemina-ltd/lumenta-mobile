// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for French (`fr`).
class AppLocalizationsFr extends AppLocalizations {
  AppLocalizationsFr([String locale = 'fr']) : super(locale);

  @override
  String get appTitle => 'Lumenta';

  @override
  String get loginTitle => 'Connexion';

  @override
  String get loginSubtitle => 'Content de vous revoir sur Lumenta';

  @override
  String get emailLabel => 'E-mail';

  @override
  String get passwordLabel => 'Mot de passe';

  @override
  String get loginButton => 'Se connecter';

  @override
  String get loginError =>
      'Connexion impossible. Vérifiez vos informations et réessayez.';

  @override
  String get tenantPickerTitle => 'Choisir un espace de travail';

  @override
  String get tenantMobileLoginDisabled =>
      'La connexion mobile n\'est pas activée pour cet espace de travail. Contactez votre administrateur.';

  @override
  String get tenantAccessRevoked =>
      'Votre accès à cet espace de travail a été désactivé par un administrateur.';

  @override
  String get tenantPickerEmpty =>
      'Vous n\'appartenez encore à aucun espace de travail.';

  @override
  String get switchTenant => 'Changer d\'espace';

  @override
  String get logout => 'Se déconnecter';

  @override
  String get navClients => 'Clients';

  @override
  String get navChats => 'Discussions';

  @override
  String get navInbox => 'Boîte';

  @override
  String get navNotifications => 'Notifications';

  @override
  String get inboxViewMine => 'Les miennes';

  @override
  String get inboxViewUnassigned => 'Non attribuées';

  @override
  String get inboxViewOpen => 'Ouvertes';

  @override
  String get inboxViewSnoozed => 'Reportées';

  @override
  String get inboxViewAll => 'Toutes';

  @override
  String get inboxEmpty => 'Aucune conversation ne correspond à cette vue';

  @override
  String get inboxAssignToMe => 'M\'attribuer';

  @override
  String get inboxStatusResolved => 'Marquer résolue';

  @override
  String get inboxStatusPending => 'Marquer en attente';

  @override
  String get inboxAddNote => 'Ajouter une note interne';

  @override
  String get inboxNoteHint => 'Note interne — le client ne la voit jamais';

  @override
  String get inboxMentionHint => 'Tapez @ pour mentionner un collègue';

  @override
  String get inboxMentionNotFound => 'Aucun collègue correspondant';

  @override
  String get inboxActionFailed =>
      'Une erreur s\'est produite. Veuillez réessayer.';

  @override
  String get inboxCancel => 'Annuler';

  @override
  String get inboxSave => 'Enregistrer';

  @override
  String get inboxReopen => 'Rouvrir';

  @override
  String get inboxAssignToMember => 'Attribuer à un membre…';

  @override
  String get inboxUnassign => 'Retirer l\'attribution';

  @override
  String get inboxSnoozeUntil => 'Reporter jusqu\'à…';

  @override
  String get inboxPriority => 'Priorité';

  @override
  String get inboxPriorityLow => 'Basse';

  @override
  String get inboxPriorityNormal => 'Normale';

  @override
  String get inboxPriorityHigh => 'Haute';

  @override
  String get inboxLabels => 'Étiquettes';

  @override
  String get inboxNoLabels => 'Aucune étiquette pour l\'instant';

  @override
  String get inboxAssigneeUnassigned => 'Non attribuée';

  @override
  String get contactDetails => 'Détails du contact';

  @override
  String get contactLifecycle => 'Étape du cycle de vie';

  @override
  String get contactNoStage => 'Aucune étape';

  @override
  String get contactOptIn => 'Consentement marketing';

  @override
  String get contactFields => 'Champs personnalisés';

  @override
  String get contactNoFields => 'Aucun champ personnalisé';

  @override
  String get commonYes => 'Oui';

  @override
  String get commonNo => 'Non';

  @override
  String get clientDetailPreviewHint =>
      'Consultation seule — gérez ce client depuis le portail web';

  @override
  String get contactLoadError =>
      'Impossible de charger les détails du contact.';

  @override
  String get contactSaveFailed =>
      'Échec de l\'enregistrement. Veuillez réessayer.';

  @override
  String get contactCameFrom => 'Provient de :';

  @override
  String get ordersTitle => 'Commandes';

  @override
  String get ordersEmpty => 'Aucune commande pour ce contact';

  @override
  String get ordersActionFailed =>
      'Échec de la mise à jour. Veuillez réessayer.';

  @override
  String get clientDetailCallsTitle => 'Appels';

  @override
  String get clientDetailCallsEmpty => 'Aucun appel pour ce contact';

  @override
  String get clientDetailDocumentsTitle => 'Documents';

  @override
  String get clientDetailDocumentsEmpty => 'Aucun document pour ce contact';

  @override
  String get clientDetailDocumentOpenFailed =>
      'Impossible d\'ouvrir le document';

  @override
  String get clientDetailDocumentCategoryEstimation => 'Devis';

  @override
  String get clientDetailDocumentCategoryContract => 'Contrat';

  @override
  String get clientDetailDocumentCategoryOther => 'Autre';

  @override
  String get liveCallInProgress => 'En appel';

  @override
  String liveCallWith(String name) {
    return 'En appel avec $name';
  }

  @override
  String get clientsTitle => 'Clients';

  @override
  String get searchClients => 'Rechercher des clients';

  @override
  String get searchGlobalTitle => 'Recherche';

  @override
  String get searchGlobalHint => 'Rechercher clients, messages, notes…';

  @override
  String get searchMinChars =>
      'Saisissez au moins 2 caractères pour rechercher parmi les clients, messages, notes et plus';

  @override
  String searchNoResults(Object query) {
    return 'Aucun résultat pour « $query »';
  }

  @override
  String get searchSourceCustomField => 'Champ personnalisé';

  @override
  String get searchSourceMessage => 'Message';

  @override
  String get searchSourceNote => 'Note';

  @override
  String get searchSourceHeadline => 'Titre de l’annonce';

  @override
  String get clientsEmpty => 'Aucun client pour le moment';

  @override
  String get chatsTitle => 'Discussions';

  @override
  String get chatsEmpty => 'Aucune conversation pour le moment';

  @override
  String get navYou => 'Vous';

  @override
  String get chatsFilterAll => 'Tous';

  @override
  String get chatsFilterUnread => 'Non lus';

  @override
  String chatsFilterUnreadCount(int count) {
    return 'Non lus $count';
  }

  @override
  String get chatsNoUnreadTitle => 'Vous êtes à jour';

  @override
  String get chatsNoUnreadBody => 'Aucune discussion non lue pour le moment';

  @override
  String get chatsPin => 'Épingler la discussion';

  @override
  String get chatsUnpin => 'Désépingler la discussion';

  @override
  String get chatsPinned => 'Épinglée';

  @override
  String get chatsMarkRead => 'Marquer comme lue';

  @override
  String get chatsOpenProfile => 'Voir le profil';

  @override
  String get chatsMoreActions => 'Plus';

  @override
  String get chatsNewChat => 'Nouvelle discussion';

  @override
  String get newChatSearchHint => 'Nom ou numéro';

  @override
  String get newChatRecent => 'Discussions récentes';

  @override
  String get newChatAllClients => 'Tous les clients';

  @override
  String get newChatNoResults => 'Aucun client ne correspond';

  @override
  String get newChatSearchEverything =>
      'Rechercher dans les messages, notes et plus';

  @override
  String get youWorkspace => 'Espace de travail';

  @override
  String get youAccount => 'Compte';

  @override
  String get youProfileSubtitle => 'Nom, photo, langue, mot de passe';

  @override
  String get youClientsSubtitle => 'Parcourir et rechercher vos contacts';

  @override
  String get chatAssign => 'Assigner à un membre de l\'équipe';

  @override
  String chatSentBy(Object name) {
    return 'Envoyé par $name';
  }

  @override
  String get chatSentByHint =>
      'Seule votre équipe peut voir qui a envoyé un message.';

  @override
  String get chatNoteAdded => 'Note interne ajoutée';

  @override
  String get notificationsTitle => 'Notifications';

  @override
  String get notificationsEmpty => 'Vous êtes à jour';

  @override
  String get markAllRead => 'Tout marquer comme lu';

  @override
  String get previewPhoto => 'Photo';

  @override
  String get previewVoice => 'Note vocale';

  @override
  String get previewAudio => 'Audio';

  @override
  String get previewVideo => 'Vidéo';

  @override
  String get previewDocument => 'Document';

  @override
  String get previewLocation => 'Position';

  @override
  String get previewSticker => 'Sticker';

  @override
  String get previewContact => 'Contact';

  @override
  String contactAndOthers(Object name, num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '# autres',
      one: '# autre',
    );
    return '$name et $_temp0';
  }

  @override
  String get contactViewDetails => 'Voir le contact';

  @override
  String get contactsViewAll => 'Tout afficher';

  @override
  String get contactDetailsTitle => 'Contacts partagés';

  @override
  String get contactNumberCopied => 'Numéro copié';

  @override
  String get flowResponseTitle => 'Réponse interactive';

  @override
  String get flowResponseReceived => 'Réponse reçue';

  @override
  String get flowResponseDetailsTitle => 'Détails de la réponse du client';

  @override
  String get flowFieldColumn => 'Champ';

  @override
  String get flowValueColumn => 'Valeur';

  @override
  String get flowValueYes => 'Oui';

  @override
  String get flowValueNo => 'Non';

  @override
  String get close => 'Fermer';

  @override
  String get chatProductView => 'Voir';

  @override
  String chatOrderItems(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count articles',
      one: '$count article',
    );
    return '$_temp0';
  }

  @override
  String chatOrderEstimatedTotal(Object total) {
    return '$total (total estimé)';
  }

  @override
  String get chatOrderViewCart => 'Voir le panier envoyé';

  @override
  String get chatOrderDetailsTitle => 'Détails de la commande';

  @override
  String get chatOrderProductColumn => 'Produit';

  @override
  String get chatOrderQuantityColumn => 'Qté';

  @override
  String get chatOrderPriceColumn => 'Prix';

  @override
  String get statusSent => 'Envoyé';

  @override
  String get statusDelivered => 'Distribué';

  @override
  String get statusRead => 'Lu';

  @override
  String get statusFailed => 'Échec';

  @override
  String get retry => 'Réessayer';

  @override
  String get loadingError => 'Une erreur est survenue';

  @override
  String get today => 'Aujourd\'hui';

  @override
  String get yesterday => 'Hier';

  @override
  String get transcription => 'Transcription';

  @override
  String get transcribedByLume => 'Transcrit par Lume';

  @override
  String get lumeVoiceReply => 'Réponse vocale de Lume';

  @override
  String get lumeTranscribing => 'Lume transcrit…';

  @override
  String get playVoiceNote => 'Lire la note vocale';

  @override
  String get pauseVoiceNote => 'Mettre la note vocale en pause';

  @override
  String playbackSpeed(String speed) {
    return 'Vitesse de lecture $speed';
  }

  @override
  String get openDocument => 'Ouvrir le document';

  @override
  String get openVideo => 'Ouvrir la vidéo';

  @override
  String get documentOpenFailed =>
      'Impossible d\'ouvrir le document. Veuillez réessayer.';

  @override
  String get videoOpenFailed =>
      'Impossible d\'ouvrir la vidéo. Veuillez réessayer.';

  @override
  String get documentNoApp =>
      'Aucune application sur cet appareil ne peut ouvrir ce type de fichier.';

  @override
  String get mediaExpired => 'Ce média a expiré et n\'est plus disponible.';

  @override
  String get loginNoRecaptcha =>
      'La connexion n\'est pas configurée (clé reCAPTCHA manquante).';

  @override
  String get composerHint => 'Message';

  @override
  String get composerRecordVoice => 'Enregistrer une note vocale';

  @override
  String get composerHoldToRecord =>
      'Maintenez pour enregistrer, relâchez pour envoyer';

  @override
  String get composerSlideToCancel => 'Glisser pour annuler';

  @override
  String get composerDeleteRecording => 'Supprimer l\'enregistrement';

  @override
  String get composerPauseRecording => 'Mettre l\'enregistrement en pause';

  @override
  String get composerResumeRecording => 'Reprendre l\'enregistrement';

  @override
  String get composerSendRecording => 'Envoyer la note vocale';

  @override
  String get composerMicDenied =>
      'Autorisez l\'accès au micro pour enregistrer des notes vocales';

  @override
  String get composerRecordFailed => 'Impossible d\'enregistrer. Réessayez.';

  @override
  String get controllerHuman => 'Agent humain';

  @override
  String controllerHumanNamed(String name) {
    return 'Agent humain · $name';
  }

  @override
  String get controllerChatbot => 'Chatbot';

  @override
  String controllerChatbotNamed(String name) {
    return 'Chatbot · $name';
  }

  @override
  String get controllerJourney => 'Parcours';

  @override
  String controllerJourneyNamed(String name) {
    return 'Parcours · $name';
  }

  @override
  String get controllerLume => 'Lume';

  @override
  String controllerLumeNamed(String name) {
    return 'Lume · $name';
  }

  @override
  String get controllerReleased => 'Libérée';

  @override
  String controllerHintHuman(String until) {
    return 'Un membre de l\'équipe a répondu récemment — les automatisations sont en pause jusqu\'à $until';
  }

  @override
  String get controllerHintChatbot =>
      'Une session de chatbot active répond à cette conversation';

  @override
  String get controllerHintJourney =>
      'Un parcours actif guide cette conversation';

  @override
  String get controllerHintLume => 'Lume répondra au prochain message entrant';

  @override
  String get controllerHintReleased =>
      'Aucune automatisation ne contrôle cette conversation — en attente d\'un humain';

  @override
  String get windowClosed =>
      'Hors de la fenêtre de 24 heures. Envoyez un modèle approuvé pour démarrer une nouvelle conversation.';

  @override
  String get attachPhoto => 'Photo';

  @override
  String get attachCamera => 'Appareil photo';

  @override
  String get attachDocument => 'Document';

  @override
  String get sendFailed => 'Échec de l\'envoi. Appuyez pour réessayer.';

  @override
  String get senderStartVia => 'Démarrer une conversation via…';

  @override
  String get senderDefaultTag => 'Par défaut';

  @override
  String get senderInactive => 'Ce numéro est inactif';

  @override
  String get senderInactiveComposer =>
      'Ce numéro est inactif — l\'envoi est désactivé';

  @override
  String get senderNoHistory =>
      'Aucun message via ce numéro pour le moment. Envoyez-en un pour démarrer la conversation.';

  @override
  String sendingAs(Object name, Object number) {
    return 'Envoi en tant que $name · $number';
  }

  @override
  String sendingAsNameOnly(Object name) {
    return 'Envoi en tant que $name';
  }

  @override
  String get sendTemplate => 'Envoyer un modèle';

  @override
  String get attachTemplate => 'Modèle';

  @override
  String get templatePickerTitle => 'Choisir un modèle';

  @override
  String get templateSearchHint => 'Rechercher des modèles';

  @override
  String get noApprovedTemplates => 'Aucun modèle approuvé';

  @override
  String get noApprovedTemplatesHint =>
      'Créez des modèles dans le portail web Lumenta.';

  @override
  String get templateFillTitle => 'Remplir le modèle';

  @override
  String get templatePreview => 'Aperçu';

  @override
  String templateVarRequired(Object names) {
    return 'Veuillez remplir : $names';
  }

  @override
  String get templateSendFailed =>
      'Échec de l\'envoi du modèle. Veuillez réessayer.';

  @override
  String get templateImageHeader => 'Image';

  @override
  String get templateSeeAllOptions => 'Voir toutes les options';

  @override
  String get templateAllOptionsTitle => 'Toutes les options';

  @override
  String get templateButtonOpenFailed =>
      'Impossible d\'ouvrir ce lien. Veuillez réessayer.';

  @override
  String get templateVideoHeader => 'Vidéo';

  @override
  String get templateDocHeader => 'Document';

  @override
  String get templateMarketingUsWarning =>
      'Les modèles marketing vers des numéros américains peuvent être bloqués par Meta.';

  @override
  String get profileTitle => 'Profil';

  @override
  String get profilePictureTitle => 'Photo de profil';

  @override
  String get profileUploadPicture => 'Importer une photo';

  @override
  String get profileRemovePicture => 'Supprimer';

  @override
  String get profileIdentityTitle => 'Identité';

  @override
  String get profileFullNameLabel => 'Nom complet';

  @override
  String get profileNameTooShort => 'Saisissez au moins 2 caractères';

  @override
  String get profilePhoneLabel => 'Numéro de téléphone';

  @override
  String get profilePhoneHelper =>
      'Format international, chiffres uniquement (indicatif pays, sans signe +).';

  @override
  String get profilePhoneInvalid =>
      'Chiffres uniquement : indicatif + numéro (7 à 15 chiffres)';

  @override
  String get profileLanguageLabel => 'Langue';

  @override
  String get profileTimezoneLabel => 'Fuseau horaire';

  @override
  String get profileTimezoneSearchHint => 'Rechercher un fuseau horaire';

  @override
  String get profileSaveChanges => 'Enregistrer les modifications';

  @override
  String get profileSaved => 'Profil mis à jour';

  @override
  String get profileSaveFailed =>
      'Enregistrement impossible. Veuillez réessayer.';

  @override
  String get profileAppearanceTitle => 'Apparence';

  @override
  String get profileFontLabel => 'Police d\'affichage';

  @override
  String get profileFontHelper =>
      'Utilisée dans le portail pour l\'anglais et le français.';

  @override
  String get profileSaveFont => 'Enregistrer la police';

  @override
  String get profileFontSaved => 'Police mise à jour';

  @override
  String get profileEmailTitle => 'Adresse e-mail';

  @override
  String get profileCurrentEmail => 'E-mail actuel';

  @override
  String get profileChangeEmail => 'Changer d\'e-mail';

  @override
  String get profileNewEmailLabel => 'Nouvel e-mail';

  @override
  String get profileEmailInvalid => 'Saisissez une adresse e-mail valide';

  @override
  String profileEmailPending(Object email) {
    return 'En attente de confirmation de $email';
  }

  @override
  String profileEmailChangeRequested(Object email) {
    return 'Lien de confirmation envoyé à $email. Il expire dans 24 heures.';
  }

  @override
  String get profileEmailTaken => 'Cette adresse e-mail est déjà enregistrée.';

  @override
  String get profileEmailChangeInvalid =>
      'La demande de changement d\'e-mail est invalide ou a expiré.';

  @override
  String get profileSendLink => 'Envoyer le lien';

  @override
  String get profilePasswordTitle => 'Mot de passe';

  @override
  String get profileCurrentPasswordLabel => 'Mot de passe actuel';

  @override
  String get profileNewPasswordLabel => 'Nouveau mot de passe';

  @override
  String get profileConfirmPasswordLabel => 'Confirmer le nouveau mot de passe';

  @override
  String get profileUpdatePassword => 'Mettre à jour le mot de passe';

  @override
  String get profilePasswordUpdated =>
      'Mot de passe mis à jour. Les autres appareils ont été déconnectés.';

  @override
  String get profilePasswordMin => 'Au moins 8 caractères';

  @override
  String get profilePasswordMismatch =>
      'Les mots de passe ne correspondent pas';

  @override
  String get profilePasswordIncorrect =>
      'Le mot de passe actuel est incorrect.';

  @override
  String get profileFieldRequired => 'Obligatoire';

  @override
  String get profileAvatarTooLarge =>
      'L\'image est trop volumineuse (2 Mo max).';

  @override
  String get profileAvatarInvalidType =>
      'Type d\'image non pris en charge. Utilisez PNG, JPG, GIF ou WebP.';

  @override
  String get cancel => 'Annuler';

  @override
  String get messageActionCopy => 'Copier';

  @override
  String get messageActionForward => 'Transférer';

  @override
  String get messageActionShare => 'Partager';

  @override
  String get messageCopied => 'Copié dans le presse-papiers';

  @override
  String get forwardTitle => 'Transférer à…';

  @override
  String forwardSent(Object name) {
    return 'Transféré à $name';
  }

  @override
  String get forwardFailed => 'Impossible de transférer. Veuillez réessayer.';

  @override
  String get shareFailed => 'Impossible de partager. Veuillez réessayer.';

  @override
  String get reactionFailed =>
      'Impossible d\'envoyer la réaction. Veuillez réessayer.';

  @override
  String get messageActionDeleteForMe => 'Supprimer pour moi';

  @override
  String get messageActionDeleteForEveryone => 'Supprimer pour tout le monde';

  @override
  String get deleteMessageTitle => 'Supprimer le message ?';

  @override
  String get deleteForMeConfirm =>
      'Ce message sera retiré de votre vue uniquement. Les autres membres de l\'équipe le verront toujours.';

  @override
  String get deleteForEveryoneConfirm =>
      'Ce message sera supprimé pour tous les membres de l\'équipe. Le client conservera sa copie sur WhatsApp.';

  @override
  String get deleteConfirmAction => 'Supprimer';

  @override
  String get deleteMessageFailed =>
      'Impossible de supprimer le message. Veuillez réessayer.';

  @override
  String get messageDeleted => 'Ce message a été supprimé';

  @override
  String get navReminders => 'Rappels';

  @override
  String get remindersOverdue => 'En retard';

  @override
  String get remindersToday => 'Aujourd\'hui';

  @override
  String get remindersUpcoming => 'À venir';

  @override
  String get remindersEmptyTitle => 'Tout est à jour';

  @override
  String get remindersEmptyBody =>
      'Aucun rappel ouvert ne vous est assigné. Créez-les depuis le portail ou la conversation.';

  @override
  String get reminderComplete => 'Marquer comme fait';

  @override
  String get reminderCompleted => 'Rappel terminé';

  @override
  String get reminderSnooze15m => 'Reporter de 15 minutes';

  @override
  String get reminderSnooze1h => 'Reporter d\'1 heure';

  @override
  String get reminderSnooze3h => 'Reporter de 3 heures';

  @override
  String get reminderSnoozeTomorrow => 'Reporter à demain 9h00';

  @override
  String get reminderSnoozed => 'Rappel reporté';

  @override
  String get reminderActionFailed =>
      'Une erreur est survenue — veuillez réessayer';

  @override
  String get reminderOpenConversation => 'Ouvrir la conversation';

  @override
  String get reminderOverdueLabel => 'En retard';

  @override
  String get reminderActions => 'Actions du rappel';

  @override
  String get clientDetailTitle => 'Détails du client';

  @override
  String get clientDetailGroupProfile => 'Profil & équipe';

  @override
  String get clientDetailGroupActivity => 'Activité';

  @override
  String get clientDetailGroupCommerce => 'Marketing & commerce';

  @override
  String get clientDetailLoadError =>
      'Impossible de charger ce contact. Veuillez réessayer.';

  @override
  String get clientDetailOpenChat => 'Ouvrir la discussion';

  @override
  String get clientDetailJoined => 'Inscrit le';

  @override
  String get clientDetailLastMessage => 'Dernier message';

  @override
  String get clientDetailNoMessages => 'Aucun message pour l\'instant';

  @override
  String get clientDetailContactId => 'ID du contact';

  @override
  String get clientDetailCopiedId => 'ID du contact copié';

  @override
  String get clientDetailProfile => 'Profil';

  @override
  String get clientDetailClear => 'Effacer';

  @override
  String get clientDetailTeam => 'Équipe';

  @override
  String get clientDetailAssignee => 'Responsable';

  @override
  String get clientDetailStatus => 'Statut';

  @override
  String get clientDetailNoThread =>
      'Aucune conversation pour l\'instant — rien à attribuer.';

  @override
  String get clientDetailNotes => 'Notes internes';

  @override
  String get clientDetailNoNotes => 'Aucune note pour l\'instant';

  @override
  String get clientDetailAddNote => 'Ajouter une note';

  @override
  String get clientDetailDeleteNote => 'Supprimer la note';

  @override
  String get clientDetailReminders => 'Rappels';

  @override
  String get clientDetailNoReminders => 'Aucun rappel ouvert pour ce contact.';

  @override
  String get clientDetailSegments => 'Segments';

  @override
  String get clientDetailNoSegments => 'Dans aucun segment';

  @override
  String get clientDetailCampaigns => 'Campagnes';

  @override
  String get clientDetailNoCampaigns => 'Aucune campagne pour l\'instant';

  @override
  String get clientDetailUntitledCampaign => 'Campagne sans titre';

  @override
  String get clientDetailRecentMessages => 'Messages récents';

  @override
  String get clientDetailNoRecentMessages => 'Aucun message pour l\'instant';

  @override
  String get clientDetailFromClient => 'Du client';

  @override
  String get clientDetailFromTeam => 'De l\'équipe';

  @override
  String get clientDetailViewConversation => 'Voir la conversation';

  @override
  String get clientDetailSuppression => 'Suppression';

  @override
  String get clientDetailSuppressionNone => 'Ciblable — aucun blocage actif';

  @override
  String get clientDetailSuppressedAll => 'Tous les messages bloqués';

  @override
  String get clientDetailLockedAll =>
      'La modification est désactivée tant que tous les messages sont bloqués. Levez la suppression pour modifier.';

  @override
  String get clientDetailSuppressedMarketing => 'Marketing bloqué';

  @override
  String get clientDetailRelease => 'Débloquer';

  @override
  String get clientDetailReleased => 'Blocage levé';

  @override
  String get clientDetailSuppress => 'Bloquer…';

  @override
  String get clientDetailSuppressTitle => 'Bloquer le contact';

  @override
  String get clientDetailSuppressScope => 'Portée';

  @override
  String get clientDetailSuppressReason => 'Motif';

  @override
  String get clientDetailSuppressed => 'Contact bloqué';

  @override
  String get threadStatusOpen => 'Ouverte';

  @override
  String get threadStatusPending => 'En attente';

  @override
  String get threadStatusResolved => 'Résolue';

  @override
  String get threadStatusSnoozed => 'En veille';

  @override
  String get statusReceived => 'Reçu';

  @override
  String get orderStatusPending => 'En attente';

  @override
  String get orderStatusConfirmed => 'Confirmée';

  @override
  String get orderStatusPaid => 'Payée';

  @override
  String get orderStatusShipped => 'Expédiée';

  @override
  String get orderStatusCompleted => 'Terminée';

  @override
  String get orderStatusCancelled => 'Annulée';

  @override
  String get callDirectionIncoming => 'Entrant';

  @override
  String get callDirectionOutgoing => 'Sortant';

  @override
  String get callDirectionMissed => 'Manqué';

  @override
  String get callDirectionRejected => 'Rejeté';

  @override
  String get suppressionScopeMarketing => 'Marketing';

  @override
  String get suppressionScopeAll => 'Tous les messages';

  @override
  String get suppressionReasonUserOptout => 'Désinscription de l\'utilisateur';

  @override
  String get suppressionReasonManual => 'Manuel';

  @override
  String get suppressionReasonHardBounce => 'Rebond définitif';

  @override
  String get suppressionReasonBlockedByUser => 'Bloqué par l\'utilisateur';

  @override
  String get suppressionReasonCompliance => 'Conformité';

  @override
  String suppressionByJourney(String name) {
    return 'Suspendu par le parcours $name';
  }

  @override
  String get messageActionCreateReminder => 'Créer un rappel';

  @override
  String get reminderTitleLabel => 'Titre';

  @override
  String get reminderTitleRequired => 'Veuillez saisir un titre';

  @override
  String get createReminderDueLabel => 'Échéance';

  @override
  String get reminderDueIn2h => 'Dans 2 heures';

  @override
  String get reminderDueTomorrow9 => 'Demain 9:00';

  @override
  String get reminderDueCustom => 'Personnalisé…';

  @override
  String get reminderDueMustBeFuture => 'Choisissez une heure dans le futur';

  @override
  String get reminderAssignToLabel => 'Assigner à';

  @override
  String get assigneeMe => 'Moi';

  @override
  String get reminderNotesLabel => 'Notes (facultatif)';

  @override
  String get createAction => 'Créer';

  @override
  String get reminderCreated => 'Rappel créé';

  @override
  String get reminderCreateFailed =>
      'Impossible de créer le rappel. Veuillez réessayer.';

  @override
  String get messageTooFarBack =>
      'Ce message est trop ancien dans l\'historique pour y accéder.';

  @override
  String get clientDetailScheduledMessages => 'Messages programmés';

  @override
  String get clientDetailNoScheduledMessages =>
      'Aucun message programmé pour ce contact.';

  @override
  String get scheduledMessageChip => 'Programmé';

  @override
  String scheduledMessageFor(Object when) {
    return 'Programmé pour $when';
  }

  @override
  String get scheduledMessageSendNow => 'Envoyer maintenant';

  @override
  String get scheduledMessageScheduleToggle => 'Programmer';

  @override
  String get scheduledMessagePickDateTime => 'Choisir la date et l\'heure';

  @override
  String get scheduledMessageMustBeFuture =>
      'Choisissez une heure dans le futur';

  @override
  String get scheduledMessageSendButton => 'Envoyer';

  @override
  String get scheduledMessageScheduleButton => 'Programmer le message';

  @override
  String get scheduledMessageSaveButton => 'Enregistrer les modifications';

  @override
  String get scheduledMessageCreated => 'Message programmé';

  @override
  String get scheduledMessageCreateFailed =>
      'Impossible de programmer le message. Veuillez réessayer.';

  @override
  String get scheduledMessageUpdated => 'Message programmé mis à jour';

  @override
  String get scheduledMessageUpdateFailed =>
      'Impossible de mettre à jour le message programmé. Veuillez réessayer.';

  @override
  String get scheduledMessageActionsTitle => 'Message programmé';

  @override
  String get scheduledMessageView => 'Voir les détails';

  @override
  String get scheduledMessageEdit => 'Modifier';

  @override
  String get scheduledMessageCancelAction => 'Annuler le message';

  @override
  String get scheduledMessageRetryAction => 'Réessayer maintenant';

  @override
  String get scheduledMessageRescheduleAction => 'Reprogrammer';

  @override
  String get scheduledMessageCancelTitle => 'Annuler le message programmé ?';

  @override
  String get scheduledMessageCancelConfirm =>
      'Ce message programmé ne sera pas envoyé. Cette action est irréversible.';

  @override
  String get scheduledMessageCancelReasonLabel => 'Motif (facultatif)';

  @override
  String get scheduledMessageCancelledSnack => 'Message programmé annulé';

  @override
  String get scheduledMessageCancelFailed =>
      'Impossible d\'annuler. Veuillez réessayer.';

  @override
  String get scheduledMessageRetriedSnack => 'Message renvoyé';

  @override
  String get scheduledMessageRetryFailed =>
      'Impossible de réessayer. Veuillez réessayer.';

  @override
  String get scheduledMessageRescheduledSnack => 'Message reprogrammé';

  @override
  String get scheduledMessageRescheduleFailed =>
      'Impossible de reprogrammer. Veuillez réessayer.';

  @override
  String get scheduledMessageDetailsTitle => 'Message programmé';

  @override
  String get scheduledMessageErrorLabel => 'Erreur';

  @override
  String get scheduledMessageActivityTitle => 'Activité';

  @override
  String get scheduledMessageStatusPending => 'En attente';

  @override
  String get scheduledMessageStatusSent => 'Envoyé';

  @override
  String get scheduledMessageStatusCancelled => 'Annulé';

  @override
  String get scheduledMessageStatusFailed => 'Échoué';

  @override
  String get scheduledMessageEventScheduled => 'Programmé';

  @override
  String get scheduledMessageEventEdited => 'Modifié';

  @override
  String get scheduledMessageEventCancelled => 'Annulé';

  @override
  String get scheduledMessageEventSent => 'Envoyé';

  @override
  String get scheduledMessageEventFailed => 'Échoué';

  @override
  String get scheduledMessageTemplateUnavailable =>
      'Ce modèle n\'est plus disponible, son contenu ne peut donc pas être modifié ici — vous pouvez toujours le reprogrammer.';

  @override
  String get scheduledMessageLoadFailed =>
      'Impossible de charger ce message programmé.';

  @override
  String get noPhoneChannelContact =>
      'Ce contact n\'a pas de numéro de téléphone — répondez depuis sa conversation de canal dans le portail web.';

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
      'Le contact a bloqué ce bot. Les messages ne peuvent pas être remis tant qu’il ne l’a pas débloqué.';

  @override
  String get telegramBotUnblocked => 'Le contact a débloqué ce bot.';

  @override
  String get channelHumanAgentLabel =>
      'Envoyer en tant qu\'agent humain (fenêtre de 7 jours)';

  @override
  String get channelWindowClosed =>
      'La fenêtre de messagerie est fermée. Vous pourrez répondre lorsque le client vous écrira à nouveau.';

  @override
  String get channelSendFailed => 'Échec de l\'envoi. Veuillez réessayer.';

  @override
  String get storyReply => 'A répondu à votre story';

  @override
  String get storyMention => 'Vous a mentionné dans une story';

  @override
  String get unsupportedMessage => 'Message non pris en charge';

  @override
  String get clientPhoneNumbersTitle => 'Numéros de téléphone';

  @override
  String get clientPhoneNumberPrimary => 'Principal';

  @override
  String get clientPhoneNumberAdd => 'Ajouter un numéro';

  @override
  String get clientPhoneNumberAddTitle => 'Ajouter un numéro';

  @override
  String get clientPhoneNumberHint =>
      'Numéro de téléphone (indicatif pays en premier)';

  @override
  String get clientPhoneNumberLabelHint => 'Libellé (facultatif)';

  @override
  String get clientPhoneNumberMakePrimary => 'Définir comme principal';

  @override
  String get clientPhoneNumberRemove => 'Supprimer';

  @override
  String clientPhoneNumberRemoveConfirm(String phone) {
    return 'Supprimer $phone de ce profil ? Les messages vers ce numéro n’atteindront plus ce contact.';
  }

  @override
  String get clientPhoneNumberAdded => 'Numéro ajouté';

  @override
  String get clientPhoneNumberRemoved => 'Numéro supprimé';

  @override
  String get clientPhoneNumberPrimarySet => 'Numéro principal mis à jour';

  @override
  String get clientPhoneNumberActionFailed => 'Une erreur s’est produite';

  @override
  String get clientPhoneNumberSave => 'Enregistrer';

  @override
  String get mergeContactAction => 'Fusionner un autre contact';

  @override
  String get mergeContactTitle => 'Fusionner le contact';

  @override
  String get mergeContactExplainer =>
      'Les conversations et numéros de l’autre contact sont déplacés vers ce profil. Vous pourrez annuler la fusion plus tard.';

  @override
  String get mergeContactSearchHint => 'Rechercher un contact à fusionner…';

  @override
  String get mergeContactConfirm => 'Fusionner';

  @override
  String get mergeContactDone => 'Contacts fusionnés';

  @override
  String get mergeContactFailed => 'Échec de la fusion';

  @override
  String get chatSendTo => 'Envoyer à';

  @override
  String get clientDetailEditName => 'Modifier le nom';

  @override
  String get clientDetailEditNameHint =>
      'Le nom que votre espace de travail affiche pour ce client. Les autres espaces et le profil WhatsApp du client ne sont pas modifiés.';

  @override
  String get clientDetailNameLabel => 'Nom dans cet espace de travail';

  @override
  String clientDetailWhatsAppName(String name) {
    return 'Nom WhatsApp : $name';
  }

  @override
  String get clientDetailUseWhatsAppName => 'Utiliser le nom WhatsApp';

  @override
  String get clientDetailNameSaved => 'Nom mis à jour';

  @override
  String get clientDetailNameReset => 'Le nom WhatsApp est de nouveau affiché';

  @override
  String get clientDetailNameForbidden =>
      'Vous n\'avez pas la permission de modifier le nom de ce client';

  @override
  String get clientDetailNameSaveFailed =>
      'Impossible de mettre à jour le nom. Réessayez.';

  @override
  String get clientDetailNameSave => 'Enregistrer';

  @override
  String get clientDetailNameCancel => 'Annuler';

  @override
  String get navToday => 'Aujourd\'hui';

  @override
  String get navMore => 'Plus';

  @override
  String get teamsTitle => 'Équipes';

  @override
  String get teamsNew => 'Nouvelle équipe';

  @override
  String get teamsBack => 'Retour aux équipes';

  @override
  String teamsMembers(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count membres',
      one: '1 membre',
    );
    return '$_temp0';
  }

  @override
  String teamsMembersOpen(int count, int open) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count membres',
      one: '1 membre',
    );
    return '$_temp0, $open en cours';
  }

  @override
  String get teamsNoMembers => 'Aucun membre pour l\'instant';

  @override
  String get teamsEmptyBody =>
      'Ajoutez les personnes qui travaillent dans cette équipe.';

  @override
  String get teamsEmptyTag => 'Vide';

  @override
  String teamsNoTeamTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count personnes ne sont dans aucune équipe',
      one: '1 personne n\'est dans aucune équipe',
    );
    return '$_temp0';
  }

  @override
  String get teamsAddToTeam => 'Ajouter à une équipe';

  @override
  String get teamsNoneTitle => 'Aucune équipe pour l\'instant';

  @override
  String get teamsNoneBody =>
      'Regroupez des personnes sous un responsable et suivez chaque groupe.';

  @override
  String get teamsGone => 'Cette équipe n\'existe plus.';

  @override
  String teamsLedBy(String names) {
    return 'Dirigée par $names.';
  }

  @override
  String get teamsNoLead => 'Pas encore de responsable.';

  @override
  String teamsOpenChats(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count conversations en cours.',
      one: '1 conversation en cours.',
      zero: 'Aucune conversation en cours.',
    );
    return '$_temp0';
  }

  @override
  String get teamsLead => 'Responsable';

  @override
  String teamsOpen(int count) {
    return '$count en cours';
  }

  @override
  String get teamsAddMembers => 'Ajouter des membres';

  @override
  String get teamsMenu => 'Renommer ou supprimer';

  @override
  String get teamsRename => 'Renommer';

  @override
  String get teamsDelete => 'Supprimer l\'équipe';

  @override
  String teamsMemberMore(String name) {
    return 'Plus pour $name';
  }

  @override
  String get teamsMakeLead => 'Nommer responsable';

  @override
  String get teamsRemoveLead => 'Retirer le rôle de responsable';

  @override
  String get teamsMove => 'Déplacer vers une autre équipe';

  @override
  String get teamsRemove => 'Retirer de l\'équipe';

  @override
  String get teamsNowWorking => 'Au travail';

  @override
  String get teamsNowAway => 'Absent';

  @override
  String get teamsNowBreak => 'En pause';

  @override
  String get teamsNowMeeting => 'En réunion';

  @override
  String get teamsNowCoaching => 'En coaching';

  @override
  String get teamsNowOffline => 'Hors ligne';

  @override
  String get teamsNameLabel => 'Nom de l\'équipe';

  @override
  String get teamsLeadLabel => 'Responsable';

  @override
  String get teamsLeadNone => 'Pas encore de responsable';

  @override
  String get teamsCreate => 'Créer l\'équipe';

  @override
  String get teamsCreated => 'Équipe créée';

  @override
  String get teamsCreatedNoLead =>
      'Équipe créée, mais le responsable n\'a pas pu être ajouté. Ajoutez-le depuis l\'équipe.';

  @override
  String get teamsRenameTitle => 'Renommer l\'équipe';

  @override
  String get teamsSave => 'Enregistrer';

  @override
  String teamsDeleteTitle(String team) {
    return 'Supprimer $team ?';
  }

  @override
  String get teamsDeleteBody =>
      'Ses membres gardent leur compte et leurs conversations en cours. Ils ne sont dans aucune équipe tant que vous ne les ajoutez pas à une autre.';

  @override
  String teamsRemoveTitle(String name, String team) {
    return 'Retirer $name de $team ?';
  }

  @override
  String get teamsRemoveBody =>
      'Cette personne garde son compte et ses conversations en cours.';

  @override
  String get teamsRemoveConfirm => 'Retirer';

  @override
  String teamsAddTitle(String team) {
    return 'Ajouter des membres à $team';
  }

  @override
  String get teamsAddSearch => 'Rechercher par nom';

  @override
  String get teamsAddNone => 'Tout le monde est déjà dans cette équipe.';

  @override
  String get teamsNoResults => 'Aucun résultat.';

  @override
  String teamsAddCount(int count) {
    return 'Ajouter $count';
  }

  @override
  String teamsAdded(int count, String team) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count personnes ajoutées à $team',
      one: '1 personne ajoutée à $team',
    );
    return '$_temp0';
  }

  @override
  String teamsAddedSome(int done, int total) {
    return '$done sur $total ajoutés. Réessayez pour les autres.';
  }

  @override
  String get teamsPickTeam => 'Équipe';

  @override
  String teamsMoveTitle(String name) {
    return 'Déplacer $name vers';
  }

  @override
  String teamsMoved(String name, String team) {
    return '$name déplacé vers $team';
  }

  @override
  String teamsMovedHalf(String name, String team, String from) {
    return '$name a été ajouté à $team mais est toujours dans $from. Retirez-le de là.';
  }

  @override
  String get teamsActionFailed => 'Cela n\'a pas fonctionné. Réessayez.';

  @override
  String todayCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count choses vous attendent.',
      one: '1 chose vous attend.',
    );
    return '$_temp0';
  }

  @override
  String get todayNothing => 'Rien ne vous attend pour l\'instant.';

  @override
  String todayWaiting(String name) {
    return '$name attend';
  }

  @override
  String get todayReply => 'Répondre';

  @override
  String get todayOpenChat => 'Ouvrir la conversation';

  @override
  String get todayDone => 'Terminé';

  @override
  String todayDueOn(String when) {
    return 'Échéance : $when';
  }

  @override
  String todayDueAt(String time) {
    return 'Échéance aujourd\'hui à $time';
  }

  @override
  String todayMoreChats(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count autres conversations non lues',
      one: '1 autre conversation non lue',
    );
    return '$_temp0';
  }

  @override
  String get todayChatsFailed =>
      'Les conversations non lues n\'ont pas pu être chargées. Tirez vers le bas pour réessayer.';

  @override
  String get todayRemindersFailed =>
      'Les rappels n\'ont pas pu être chargés. Tirez vers le bas pour réessayer.';

  @override
  String remindersMarkDone(String title) {
    return 'Marquer comme fait : $title';
  }

  @override
  String get remindersNoClient => 'Sans client';

  @override
  String get moreNotificationsSubtitle => 'Alertes et mentions';

  @override
  String get moreTeamsSubtitle =>
      'Qui est dans chaque équipe et ce qu\'ils traitent';

  @override
  String moreUnread(int count) {
    return '$count nouvelles';
  }

  @override
  String get composerTemplateOnly =>
      'Seul un modèle peut être envoyé pour l\'instant';

  @override
  String get teamsUnknownMember => 'Membre';

  @override
  String get reminderPriorityHigh => 'Priorité haute';

  @override
  String get messageActionsTitle => 'Actions du message';

  @override
  String get messageActionsClose => 'Fermer';

  @override
  String get messageActionsReact => 'Réagir';

  @override
  String get messageActionRemind => 'Me le rappeler';

  @override
  String get messageActionTeamNote => 'Enregistrer comme note d\'équipe';

  @override
  String get messageActionCopyCaption => 'Copier la légende';

  @override
  String get messageActionDelivery => 'Remise';

  @override
  String get messageActionTryAgain => 'Réessayer';

  @override
  String get messageActionEditAgain => 'Modifier et renvoyer';

  @override
  String get messageActionDelete => 'Supprimer';

  @override
  String messageNotSentAt(String time) {
    return 'Non envoyé, $time';
  }

  @override
  String get messageNotSentWhy => 'Ce message n\'a pas été envoyé.';

  @override
  String messageNotSentWhyName(String name) {
    return 'Ce message n\'a pas été envoyé. $name ne l\'a pas vu.';
  }

  @override
  String get messageClosedTitle => 'Les réponses et réactions sont fermées';

  @override
  String get messageClosedBody =>
      'Le dernier message de ce client date de plus de 24 heures. Elles rouvrent quand le client écrit.';

  @override
  String messageClosedBodyName(String name) {
    return 'Le dernier message de $name date de plus de 24 heures. Elles rouvrent quand $name écrit.';
  }
}
