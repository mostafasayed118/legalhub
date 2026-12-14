import 'package:legalhub/data/admin/supabase_platform_admin_api.dart';
import 'package:legalhub/data/approvals/supabase_approval_api.dart';
import 'package:legalhub/data/auth/supabase_auth_api.dart';
import 'package:legalhub/data/auth/supabase_password_api.dart';
import 'package:legalhub/data/billing/supabase_billing_api.dart';
import 'package:legalhub/data/billing/supabase_payment_api.dart';
import 'package:legalhub/data/booking/supabase_booking_api.dart';
import 'package:legalhub/data/compliance/supabase_compliance_api.dart';
import 'package:legalhub/data/conflicts/supabase_conflict_waiver_api.dart';
import 'package:legalhub/data/discovery/supabase_attorney_api.dart';
import 'package:legalhub/data/documents/supabase_document_api.dart';
import 'package:legalhub/data/library/supabase_library_api.dart';
import 'package:legalhub/data/library/supabase_library_user_data_api.dart';
import 'package:legalhub/data/matters/supabase_matter_api.dart';
import 'package:legalhub/data/matters/supabase_matter_write_api.dart';
import 'package:legalhub/data/messaging/supabase_message_api.dart';
import 'package:legalhub/data/messaging/supabase_message_realtime_api.dart';
import 'package:legalhub/data/notifications/supabase_notification_api.dart';
import 'package:legalhub/data/orgs/supabase_org_api.dart';
import 'package:legalhub/data/profile/supabase_account_api.dart';
import 'package:legalhub/data/research/supabase_research_api.dart';
import 'package:legalhub/data/storage/supabase_storage_api.dart';
import 'package:legalhub/data/tasks/supabase_task_api.dart';
import 'package:legalhub/data/video/supabase_video_api.dart';

/// The per-feature provider-API factory overrides injected by tests.
///
/// Groups the 24 factory parameters that used to sit directly on
/// [configureDependencies] (audit Fix 1, 26-parameter lockpoint). Adding a new
/// provider seam now adds one field here plus its registration, instead of
/// widening the entry-point signature every caller must compile against.
class DependencyFactories {
  const DependencyFactories({
    this.auth,
    this.org,
    this.platformAdmin,
    this.matter,
    this.matterWrite,
    this.document,
    this.message,
    this.messageRealtime,
    this.storage,
    this.billing,
    this.payment,
    this.notification,
    this.task,
    this.booking,
    this.attorney,
    this.approval,
    this.compliance,
    this.research,
    this.video,
    this.library,
    this.libraryUserData,
    this.account,
    this.password,
    this.conflictWaiver,
  });

  final SupabaseAuthApi Function()? auth;
  final SupabaseOrgApi Function()? org;
  final SupabasePlatformAdminApi Function()? platformAdmin;
  final SupabaseMatterApi Function()? matter;
  final SupabaseMatterWriteApi Function()? matterWrite;
  final SupabaseDocumentApi Function()? document;
  final SupabaseMessageApi Function()? message;
  final SupabaseMessageRealtimeApi Function()? messageRealtime;
  final SupabaseStorageApi Function()? storage;
  final SupabaseBillingApi Function()? billing;
  final SupabasePaymentApi Function()? payment;
  final SupabaseNotificationApi Function()? notification;
  final SupabaseTaskApi Function()? task;
  final SupabaseBookingApi Function()? booking;
  final SupabaseAttorneyApi Function()? attorney;
  final SupabaseApprovalApi Function()? approval;
  final SupabaseComplianceApi Function()? compliance;
  final SupabaseResearchApi Function()? research;
  final SupabaseVideoApi Function()? video;
  final SupabaseLibraryApi Function()? library;
  final SupabaseLibraryUserDataApi Function()? libraryUserData;
  final AccountApi Function()? account;
  final PasswordApi Function()? password;
  final SupabaseConflictWaiverApi Function()? conflictWaiver;
}
