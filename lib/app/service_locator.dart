import 'package:get_it/get_it.dart';
import 'package:legalhub/core/admin/platform_admin_gateway.dart';
import 'package:legalhub/core/auth/auth_gateway.dart';
import 'package:legalhub/core/backend_posture.dart';
import 'package:legalhub/core/observability/error_reporter.dart';
import 'package:legalhub/core/onboarding/onboarding_store.dart';
import 'package:legalhub/core/organizations/membership_repository.dart';
import 'package:legalhub/core/organizations/organization_gateway.dart';
import 'package:legalhub/data/admin/fake_platform_admin_gateway.dart';
import 'package:legalhub/data/admin/supabase_platform_admin_api.dart';
import 'package:legalhub/data/admin/supabase_platform_admin_api_impl.dart';
import 'package:legalhub/data/admin/supabase_platform_admin_gateway.dart';
import 'package:legalhub/data/approvals/supabase_approval_api.dart';
import 'package:legalhub/data/approvals/supabase_approval_api_impl.dart';
import 'package:legalhub/data/auth/auth_callback.dart';
import 'package:legalhub/data/auth/fake_auth_gateway.dart';
import 'package:legalhub/data/auth/supabase_auth_api.dart';
import 'package:legalhub/data/auth/supabase_auth_api_impl.dart';
import 'package:legalhub/data/auth/supabase_auth_gateway.dart';
import 'package:legalhub/data/auth/supabase_env.dart';
import 'package:legalhub/data/auth/supabase_password_api.dart';
import 'package:legalhub/data/auth/supabase_password_api_impl.dart';
import 'package:legalhub/data/billing/supabase_billing_api.dart';
import 'package:legalhub/data/billing/supabase_billing_api_impl.dart';
import 'package:legalhub/data/billing/supabase_billing_gateway.dart';
import 'package:legalhub/data/billing/supabase_payment_api.dart';
import 'package:legalhub/data/billing/supabase_payment_api_impl.dart';
import 'package:legalhub/data/billing/supabase_payment_gateway.dart';
import 'package:legalhub/data/billing/url_launcher_checkout_launcher.dart';
import 'package:legalhub/data/booking/supabase_booking_api.dart';
import 'package:legalhub/data/booking/supabase_booking_api_impl.dart';
import 'package:legalhub/data/compliance/supabase_compliance_api.dart';
import 'package:legalhub/data/compliance/supabase_compliance_api_impl.dart';
import 'package:legalhub/data/conflicts/supabase_conflict_waiver_api.dart';
import 'package:legalhub/data/conflicts/supabase_conflict_waiver_api_impl.dart';
import 'package:legalhub/data/conflicts/supabase_conflict_waiver_gateway.dart';
import 'package:legalhub/data/discovery/supabase_attorney_api.dart';
import 'package:legalhub/data/discovery/supabase_attorney_api_impl.dart';
import 'package:legalhub/data/discussions/supabase_discussion_gateway.dart';
import 'package:legalhub/data/documents/supabase_document_api.dart';
import 'package:legalhub/data/documents/supabase_document_api_impl.dart';
import 'package:legalhub/data/documents/supabase_document_gateway.dart';
import 'package:legalhub/data/files/file_selector_file_picker.dart';
import 'package:legalhub/data/files/url_launcher_uri_opener.dart';
import 'package:legalhub/data/library/supabase_library_api.dart';
import 'package:legalhub/data/library/supabase_library_api_impl.dart';
import 'package:legalhub/data/library/supabase_library_user_data_api.dart';
import 'package:legalhub/data/library/supabase_library_user_data_api_impl.dart';
import 'package:legalhub/data/local/in_memory_locale_store.dart';
import 'package:legalhub/data/local/in_memory_onboarding_store.dart';
import 'package:legalhub/data/local/in_memory_org_selection_store.dart';
import 'package:legalhub/data/local/in_memory_theme_mode_store.dart';
import 'package:legalhub/data/local/locale_store.dart';
import 'package:legalhub/data/local/org_selection_store.dart';
import 'package:legalhub/data/local/shared_preferences_locale_store.dart';
import 'package:legalhub/data/local/shared_preferences_onboarding_store.dart';
import 'package:legalhub/data/local/shared_preferences_org_selection_store.dart';
import 'package:legalhub/data/local/shared_preferences_theme_mode_store.dart';
import 'package:legalhub/data/local/theme_mode_store.dart';
import 'package:legalhub/data/matters/supabase_matter_api.dart';
import 'package:legalhub/data/matters/supabase_matter_api_impl.dart';
import 'package:legalhub/data/matters/supabase_matter_gateway.dart';
import 'package:legalhub/data/matters/supabase_matter_write_api.dart';
import 'package:legalhub/data/matters/supabase_matter_write_api_impl.dart';
import 'package:legalhub/data/matters/supabase_matter_write_gateway.dart';
import 'package:legalhub/data/messaging/supabase_message_api.dart';
import 'package:legalhub/data/messaging/supabase_message_api_impl.dart';
import 'package:legalhub/data/messaging/supabase_message_gateway.dart';
import 'package:legalhub/data/messaging/supabase_message_realtime_api.dart';
import 'package:legalhub/data/messaging/supabase_message_realtime_api_impl.dart';
import 'package:legalhub/data/notifications/remote_push_delivery.dart';
import 'package:legalhub/data/notifications/supabase_notification_api.dart';
import 'package:legalhub/data/notifications/supabase_notification_api_impl.dart';
import 'package:legalhub/data/notifications/supabase_notification_gateway.dart';
import 'package:legalhub/data/orgs/fake_membership_repository.dart';
import 'package:legalhub/data/orgs/fake_organization_gateway.dart';
import 'package:legalhub/data/orgs/supabase_membership_repository.dart';
import 'package:legalhub/data/orgs/supabase_org_api.dart';
import 'package:legalhub/data/orgs/supabase_org_api_impl.dart';
import 'package:legalhub/data/orgs/supabase_organization_gateway.dart';
import 'package:legalhub/data/profile/supabase_account_api.dart';
import 'package:legalhub/data/profile/supabase_account_api_impl.dart';
import 'package:legalhub/data/research/supabase_research_api.dart';
import 'package:legalhub/data/research/supabase_research_api_impl.dart';
import 'package:legalhub/data/storage/supabase_storage_api.dart';
import 'package:legalhub/data/storage/supabase_storage_api_impl.dart';
import 'package:legalhub/data/storage/supabase_storage_gateway.dart';
import 'package:legalhub/data/tasks/supabase_task_api.dart';
import 'package:legalhub/data/tasks/supabase_task_api_impl.dart';
import 'package:legalhub/data/video/supabase_video_api.dart';
import 'package:legalhub/data/video/supabase_video_api_impl.dart';
import 'package:legalhub/features/approvals/data/fake_approvals_gateway.dart';
import 'package:legalhub/features/approvals/data/supabase_approval_gateway.dart';
import 'package:legalhub/features/approvals/domain/approvals_gateway.dart';
import 'package:legalhub/features/auth/data/fake_password_recovery_gateway.dart';
import 'package:legalhub/features/auth/data/fake_sign_up_gateway.dart';
import 'package:legalhub/features/auth/data/supabase_password_recovery_gateway.dart';
import 'package:legalhub/features/auth/data/supabase_sign_up_gateway.dart';
import 'package:legalhub/features/auth/domain/password_recovery_gateway.dart';
import 'package:legalhub/features/auth/domain/sign_up_gateway.dart';
import 'package:legalhub/features/auth/presentation/auth_cubit.dart';
import 'package:legalhub/features/billing/data/fake_billing_gateway.dart';
import 'package:legalhub/features/billing/data/fake_payment_gateway.dart';
import 'package:legalhub/features/billing/domain/billing_gateway.dart';
import 'package:legalhub/features/billing/domain/checkout_launcher.dart';
import 'package:legalhub/features/billing/domain/payment_gateway.dart';
import 'package:legalhub/features/billing/domain/payment_mode.dart';
import 'package:legalhub/features/booking/data/fake_booking_gateway.dart';
import 'package:legalhub/features/booking/data/supabase_booking_gateway.dart';
import 'package:legalhub/features/booking/domain/booking_gateway.dart';
import 'package:legalhub/features/booking/domain/booking_prefill.dart';
import 'package:legalhub/features/compliance/data/fake_compliance_gateway.dart';
import 'package:legalhub/features/compliance/data/supabase_compliance_gateway.dart';
import 'package:legalhub/features/compliance/domain/compliance_gateway.dart';
import 'package:legalhub/features/conflicts/data/fake_advanced_analytics_gateway.dart';
import 'package:legalhub/features/conflicts/data/fake_case_portfolio_gateway.dart';
import 'package:legalhub/features/conflicts/data/fake_citation_manager_gateway.dart';
import 'package:legalhub/features/conflicts/data/fake_compliance_audit_trail_gateway.dart';
import 'package:legalhub/features/conflicts/data/fake_conflict_analytics_gateway.dart';
import 'package:legalhub/features/conflicts/data/fake_conflict_executive_summary_gateway.dart';
import 'package:legalhub/features/conflicts/data/fake_conflict_resolution_gateway.dart';
import 'package:legalhub/features/conflicts/data/fake_conflict_waiver_gateway.dart';
import 'package:legalhub/features/conflicts/data/fake_ethical_wall_audit_gateway.dart';
import 'package:legalhub/features/conflicts/data/fake_filing_workspace_gateway.dart';
import 'package:legalhub/features/conflicts/data/fake_global_compliance_map_gateway.dart';
import 'package:legalhub/features/conflicts/data/fake_legal_draft_gateway.dart';
import 'package:legalhub/features/conflicts/data/fake_partner_notification_settings_gateway.dart';
import 'package:legalhub/features/conflicts/data/fake_regulatory_filings_gateway.dart';
import 'package:legalhub/features/conflicts/data/fake_resolution_dashboard_gateway.dart';
import 'package:legalhub/features/conflicts/data/fake_risk_dashboard_gateway.dart';
import 'package:legalhub/features/conflicts/data/fake_shared_case_gateway.dart';
import 'package:legalhub/features/conflicts/data/fake_statutory_research_gateway.dart';
import 'package:legalhub/features/conflicts/domain/advanced_analytics.dart';
import 'package:legalhub/features/conflicts/domain/case_portfolio.dart';
import 'package:legalhub/features/conflicts/domain/citation_manager.dart';
import 'package:legalhub/features/conflicts/domain/compliance_audit_trail.dart';
import 'package:legalhub/features/conflicts/domain/conflict_analytics.dart';
import 'package:legalhub/features/conflicts/domain/conflict_dashboard.dart';
import 'package:legalhub/features/conflicts/domain/conflict_executive_summary.dart';
import 'package:legalhub/features/conflicts/domain/conflict_resolution.dart';
import 'package:legalhub/features/conflicts/domain/conflict_waiver.dart';
import 'package:legalhub/features/conflicts/domain/ethical_wall_audit.dart';
import 'package:legalhub/features/conflicts/domain/filing_workspace.dart';
import 'package:legalhub/features/conflicts/domain/global_compliance_map.dart';
import 'package:legalhub/features/conflicts/domain/legal_draft.dart';
import 'package:legalhub/features/conflicts/domain/partner_notification_settings.dart';
import 'package:legalhub/features/conflicts/domain/regulatory_filings.dart';
import 'package:legalhub/features/conflicts/domain/risk_dashboard.dart';
import 'package:legalhub/features/conflicts/domain/shared_case.dart';
import 'package:legalhub/features/conflicts/domain/statutory_research.dart';
import 'package:legalhub/features/discovery/data/fake_attorney_admin_gateway.dart';
import 'package:legalhub/features/discovery/data/fake_attorney_gateway.dart';
import 'package:legalhub/features/discovery/data/supabase_attorney_gateway.dart';
import 'package:legalhub/features/discovery/domain/attorney_admin_gateway.dart';
import 'package:legalhub/features/discovery/domain/attorney_gateway.dart';
import 'package:legalhub/features/discussions/data/fake_discussion_gateway.dart';
import 'package:legalhub/features/discussions/domain/discussion_gateway.dart';
import 'package:legalhub/features/documents/data/fake_document_gateway.dart';
import 'package:legalhub/features/documents/domain/document_gateway.dart';
import 'package:legalhub/features/library/data/fake_library_gateway.dart';
import 'package:legalhub/features/library/data/fake_library_user_data_gateway.dart';
import 'package:legalhub/features/library/data/supabase_library_gateway.dart';
import 'package:legalhub/features/library/data/supabase_library_user_data_gateway.dart';
import 'package:legalhub/features/library/domain/library_gateway.dart';
import 'package:legalhub/features/library/domain/library_user_data_gateway.dart';
import 'package:legalhub/features/matters/data/fake_matter_gateway.dart';
import 'package:legalhub/features/matters/data/fake_matter_write_gateway.dart';
import 'package:legalhub/features/matters/domain/matter_gateway.dart';
import 'package:legalhub/features/matters/domain/matter_write_gateway.dart';
import 'package:legalhub/features/messaging/data/fake_message_gateway.dart';
import 'package:legalhub/features/messaging/domain/message_gateway.dart';
import 'package:legalhub/features/notifications/data/fake_notification_gateway.dart';
import 'package:legalhub/features/notifications/data/in_memory_notification_prefs_store.dart';
import 'package:legalhub/features/notifications/data/shared_preferences_notification_prefs_store.dart';
import 'package:legalhub/features/notifications/domain/notification_gateway.dart';
import 'package:legalhub/features/notifications/domain/notification_prefs_store.dart';
import 'package:legalhub/features/notifications/domain/push_delivery.dart';
import 'package:legalhub/features/onboarding/presentation/onboarding_cubit.dart';
import 'package:legalhub/features/profile/data/fake_account_gateway.dart';
import 'package:legalhub/features/profile/data/fake_password_gateway.dart';
import 'package:legalhub/features/profile/data/supabase_account_gateway.dart';
import 'package:legalhub/features/profile/data/supabase_password_gateway.dart';
import 'package:legalhub/features/profile/domain/account_gateway.dart';
import 'package:legalhub/features/profile/domain/password_gateway.dart';
import 'package:legalhub/features/research/data/supabase_research_gateway.dart';
import 'package:legalhub/features/research/data/synthetic_ai_gateway.dart';
import 'package:legalhub/features/research/domain/ai_gateway.dart';
import 'package:legalhub/features/storage/data/fake_storage_gateway.dart';
import 'package:legalhub/features/storage/domain/file_picker.dart';
import 'package:legalhub/features/storage/domain/storage_gateway.dart';
import 'package:legalhub/features/storage/domain/uri_opener.dart';
import 'package:legalhub/features/tasks/data/fake_task_gateway.dart';
import 'package:legalhub/features/tasks/data/supabase_task_gateway.dart';
import 'package:legalhub/features/tasks/domain/task_gateway.dart';
import 'package:legalhub/features/video/data/fake_video_gateway.dart';
import 'package:legalhub/features/video/data/livekit_video_room.dart';
import 'package:legalhub/features/video/data/supabase_video_gateway.dart';
import 'package:legalhub/features/video/domain/video_gateway.dart';
import 'package:legalhub/features/video/domain/video_room_controller.dart';
import 'package:legalhub/features/video/presentation/video_call_cubit.dart';
import 'package:legalhub/features/video/presentation/video_call_screen.dart'
    show VideoCallCubitArgs;
import 'package:legalhub/features/video/presentation/video_participants_view.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'active_org_store.dart';
import 'deep_link/pending_accept_invite_store.dart';
import 'dependency_factories.dart';
import 'flavor.dart';
import 'localization/locale_cubit.dart';
import 'theme/theme_cubit.dart';

part 'service_locator_app.dart';
part 'service_locator_auth.dart';
part 'service_locator_core.dart';
part 'service_locator_features.dart';
part 'service_locator_orgs.dart';

/// The application's single GetIt service-locator instance.
///
/// Bootstrap spec §4.5 authorizes GetIt as the dependency-injection mechanism.
/// Device-local seams and app-scoped state (locales, onboarding, notification
/// prefs, org selection, theme, error reporting) are always registered; the
/// network-backed gateways are env-gated and only replace their credential-free
/// fakes when the build injects a Supabase environment.
final GetIt serviceLocator = GetIt.instance;

/// Registers all application dependencies.
///
/// Must be called once during application bootstrap (see `main.dart`) before
/// any dependency is resolved. Safe to call again only in tests after
/// [resetServiceLocator] has cleared prior registrations.
///
/// [supabaseEnv] and the [DependencyFactories] overrides are test seams: when the build
/// injects a configured URL + anon key (Batch 3.3, `--dart-define-from-file`),
/// the real [SupabaseAuthGateway] is registered; otherwise the credential-free
/// [FakeAuthGateway] stays, so tests and env-less local runs keep working.
void configureDependencies({
  SharedPreferences? preferences,
  SupabaseEnv? supabaseEnv,
  DependencyFactories factories = const DependencyFactories(),
  PaymentMode? paymentMode,
}) {
  // Lazy singleton: stateless service, created on first resolution.
  // Per §4.5, stateless services/repositories register as lazy singletons.
  // App-scoped Cubits below are also lazy singletons because the router and
  // root MaterialApp must observe the same session and locale instances.
  final SupabaseEnv env = supabaseEnv ?? SupabaseEnv.fromEnvironment();
  final PaymentMode paymentsMode = paymentMode ?? PaymentMode.fromEnvironment();

  if (!serviceLocator.isRegistered<BackendPosture>()) {
    serviceLocator.registerSingleton<BackendPosture>(
      BackendPosture(isLocalOnly: !env.isConfigured),
    );
  }

  _registerCoreServices(preferences: preferences);
  _registerAuthSeams(env, supabaseAuthApiFactory: factories.auth);
  _registerOrgSeams(
    env,
    supabaseOrgApiFactory: factories.org,
    supabasePlatformAdminApiFactory: factories.platformAdmin,
  );
  _registerBookingSeams(env, supabaseBookingApiFactory: factories.booking);
  _registerDiscoverySeams(env, supabaseAttorneyApiFactory: factories.attorney);
  _registerApprovalSeams(env, supabaseApprovalApiFactory: factories.approval);
  _registerComplianceSeams(
    env,
    supabaseComplianceApiFactory: factories.compliance,
  );
  _registerResearchSeams(env, supabaseResearchApiFactory: factories.research);
  _registerConflictWaiverSeams(
    env,
    supabaseConflictWaiverApiFactory: factories.conflictWaiver,
  );
  _registerVideoSeams(env, supabaseVideoApiFactory: factories.video);
  _registerLibrarySeams(env, supabaseLibraryApiFactory: factories.library);
  _registerLibraryUserDataSeams(
    env,
    supabaseLibraryUserDataApiFactory: factories.libraryUserData,
  );
  _registerAccountSeams(
    env,
    supabaseAccountApiFactory: factories.account,
    supabasePasswordApiFactory: factories.password,
  );
  _registerMatterSeams(
    env,
    supabaseMatterApiFactory: factories.matter,
    supabaseMatterWriteApiFactory: factories.matterWrite,
  );
  _registerContentSeams(
    env,
    supabaseDocumentApiFactory: factories.document,
    supabaseMessageApiFactory: factories.message,
    supabaseMessageRealtimeApiFactory: factories.messageRealtime,
    supabaseStorageApiFactory: factories.storage,
    supabaseBillingApiFactory: factories.billing,
    supabaseNotificationApiFactory: factories.notification,
    supabaseTaskApiFactory: factories.task,
  );
  _registerPaymentSeams(
    env,
    mode: paymentsMode,
    supabasePaymentApiFactory: factories.payment,
  );
  _registerAppCubits();
  _registerDemoGateways();
}

/// Clears all registrations. Intended for tests that need a clean locator.
Future<void> resetServiceLocator() async {
  await serviceLocator.reset();
}

/// Presentation-level posture: true when the app is on the credential-free
/// fakes. A screen pumped without [configureDependencies] keeps the historical
/// local-only copy rather than throwing on a missing registration.
bool get backendIsLocalOnly => serviceLocator.isRegistered<BackendPosture>()
    ? serviceLocator<BackendPosture>().isLocalOnly
    : true;
