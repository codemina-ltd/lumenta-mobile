import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../data/http/dio_client.dart';
import '../data/repos/auth_repo.dart';
import '../data/repos/calls_repo.dart';
import '../data/repos/campaigns_repo.dart';
import '../data/repos/client_phone_numbers_repo.dart';
import '../data/repos/clients_repo.dart';
import '../data/repos/commerce_repo.dart';
import '../data/repos/contacts_repo.dart';
import '../data/repos/device_repo.dart';
import '../data/repos/features_repo.dart';
import '../data/repos/flows_repo.dart';
import '../data/repos/inbox_repo.dart';
import '../data/repos/messages_repo.dart';
import '../data/repos/notifications_repo.dart';
import '../data/repos/permissions_repo.dart';
import '../data/repos/reminders_repo.dart';
import '../data/repos/scheduled_messages_repo.dart';
import '../data/repos/search_repo.dart';
import '../data/repos/segments_repo.dart';
import '../data/repos/senders_repo.dart';
import '../data/repos/suppression_repo.dart';
import '../data/repos/teams_repo.dart';
import '../data/repos/templates_repo.dart';
import '../data/repos/tenant_repo.dart';
import '../data/session/auth_session.dart';
import '../data/storage/install_id_store.dart';
import '../data/storage/token_storage.dart';

final tokenStorageProvider = Provider<TokenStorage>((ref) => TokenStorage());

final installIdStoreProvider = Provider<InstallIdStore>(
  (ref) => InstallIdStore(),
);

final authSessionProvider = Provider<AuthSession>((ref) {
  final session = AuthSession(ref.watch(tokenStorageProvider));
  ref.onDispose(session.dispose);
  return session;
});

final dioProvider = Provider<Dio>((ref) {
  return buildDio(ref.watch(authSessionProvider));
});

final authRepoProvider = Provider<AuthRepo>(
  (ref) => AuthRepo(ref.watch(dioProvider)),
);
final tenantRepoProvider = Provider<TenantRepo>(
  (ref) => TenantRepo(ref.watch(dioProvider)),
);
final clientsRepoProvider = Provider<ClientsRepo>(
  (ref) => ClientsRepo(ref.watch(dioProvider)),
);
final clientPhoneNumbersRepoProvider = Provider<ClientPhoneNumbersRepo>(
  (ref) => ClientPhoneNumbersRepo(ref.watch(dioProvider)),
);
final messagesRepoProvider = Provider<MessagesRepo>(
  (ref) => MessagesRepo(ref.watch(dioProvider)),
);
final inboxRepoProvider = Provider<InboxRepo>(
  (ref) => InboxRepo(ref.watch(dioProvider)),
);
final contactsRepoProvider = Provider<ContactsRepo>(
  (ref) => ContactsRepo(ref.watch(dioProvider)),
);
final commerceRepoProvider = Provider<CommerceRepo>(
  (ref) => CommerceRepo(ref.watch(dioProvider)),
);
final callsRepoProvider = Provider<CallsRepo>(
  (ref) => CallsRepo(ref.watch(dioProvider)),
);
final segmentsRepoProvider = Provider<SegmentsRepo>(
  (ref) => SegmentsRepo(ref.watch(dioProvider)),
);
final campaignsRepoProvider = Provider<CampaignsRepo>(
  (ref) => CampaignsRepo(ref.watch(dioProvider)),
);
final suppressionRepoProvider = Provider<SuppressionRepo>(
  (ref) => SuppressionRepo(ref.watch(dioProvider)),
);
final notificationsRepoProvider = Provider<NotificationsRepo>(
  (ref) => NotificationsRepo(ref.watch(dioProvider)),
);
final remindersRepoProvider = Provider<RemindersRepo>(
  (ref) => RemindersRepo(ref.watch(dioProvider)),
);
final scheduledMessagesRepoProvider = Provider<ScheduledMessagesRepo>(
  (ref) => ScheduledMessagesRepo(ref.watch(dioProvider)),
);
final searchRepoProvider = Provider<SearchRepo>(
  (ref) => SearchRepo(ref.watch(dioProvider)),
);
final templatesRepoProvider = Provider<TemplatesRepo>(
  (ref) => TemplatesRepo(ref.watch(dioProvider)),
);
final sendersRepoProvider = Provider<SendersRepo>(
  (ref) => SendersRepo(ref.watch(dioProvider)),
);
final deviceRepoProvider = Provider<DeviceRepo>(
  (ref) => DeviceRepo(ref.watch(dioProvider)),
);
final featuresRepoProvider = Provider<FeaturesRepo>(
  (ref) => FeaturesRepo(ref.watch(dioProvider)),
);
final permissionsRepoProvider = Provider<PermissionsRepo>(
  (ref) => PermissionsRepo(ref.watch(dioProvider)),
);
final flowsRepoProvider = Provider<FlowsRepo>(
  (ref) => FlowsRepo(ref.watch(dioProvider)),
);

final teamsRepoProvider = Provider<TeamsRepo>(
  (ref) => TeamsRepo(ref.watch(dioProvider)),
);
