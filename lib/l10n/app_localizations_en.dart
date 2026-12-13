// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appTitle => 'LegalHub';

  @override
  String get continueAsDemo => 'Continue with demo session';

  @override
  String get demoSessionNotice => 'Development-only demo session';

  @override
  String get sessionNoticeConfigured =>
      'Live session — data comes from the server.';

  @override
  String get settingsTitle => 'Settings';

  @override
  String get languageLabel => 'Language';

  @override
  String get themeLabel => 'Theme';

  @override
  String get themeModeSystem => 'System default';

  @override
  String get themeModeLight => 'Light';

  @override
  String get themeModeDark => 'Dark';

  @override
  String get roleLabel => 'Placeholder role';

  @override
  String get roleClient => 'Client';

  @override
  String get roleAttorney => 'Attorney';

  @override
  String get rolePartner => 'Partner';

  @override
  String get roleComplianceOfficer => 'Compliance officer';

  @override
  String get roleResearchAnalyst => 'Research analyst';

  @override
  String get roleAdmin => 'Admin';

  @override
  String get homeNavigation => 'Home';

  @override
  String get settingsNavigation => 'Settings';

  @override
  String get stateSuccess => 'Ready';

  @override
  String get stateEmpty => 'Nothing to show';

  @override
  String get stateError => 'Something went wrong. Please try again.';

  @override
  String get stateOffline => 'Offline';

  @override
  String get stateUnauthorized => 'Access not available';

  @override
  String get stateLoading => 'Loading';

  @override
  String get retry => 'Retry';

  @override
  String get signOut => 'End demo session';

  @override
  String get signOutConfigured => 'Sign out';

  @override
  String get back => 'Back';

  @override
  String get signInWelcome => 'Welcome Back';

  @override
  String get signInSubtitle =>
      'Sign in to access your secure legal workstation.';

  @override
  String get emailLabel => 'Email Address';

  @override
  String get emailPlaceholder => 'e.g. counsel@firm.com';

  @override
  String get passwordLabel => 'Password';

  @override
  String get passwordPlaceholder => '••••••••';

  @override
  String get forgotPassword => 'Forgot Password?';

  @override
  String get signInButton => 'Sign In';

  @override
  String get orContinueWith => 'OR CONTINUE WITH';

  @override
  String get continueWithGoogle => 'Google';

  @override
  String get continueWithApple => 'Apple';

  @override
  String get socialSignInUnavailable =>
      'Apple sign-in is not available yet. Use Google, email, or the demo session.';

  @override
  String get newToLegalHub => 'New to LegalHub?';

  @override
  String get createAccount => 'Create an account';

  @override
  String get signUpErrorEmailInUse =>
      'An account with this email already exists.';

  @override
  String get signUpErrorRateLimited =>
      'Too many attempts. Please try again later.';

  @override
  String get signUpErrorServiceUnavailable =>
      'Sign-up is temporarily unavailable. Please try again.';

  @override
  String get signUpErrorGeneric => 'Sign up failed. Please try again.';

  @override
  String get signUpTitle => 'Create Account';

  @override
  String get signUpSubtitle => 'Enter your details to register your practice.';

  @override
  String get fullNameLabel => 'Full Name';

  @override
  String get fullNamePlaceholder => 'Jane Doe';

  @override
  String get phoneLabel => 'Phone Number';

  @override
  String get phonePlaceholder => '+1 (555) 000-0000';

  @override
  String get passwordHint =>
      'At least 12 characters with 3 of 4: uppercase, lowercase, digit, symbol.';

  @override
  String get agreeToTerms =>
      'I agree to the Terms & Conditions and Privacy Policy.';

  @override
  String get signUpButton => 'Create Account';

  @override
  String get alreadyHaveAccount => 'Already have an account?';

  @override
  String get signInLink => 'Sign In';

  @override
  String get recoverPasswordTitle => 'Recover Password';

  @override
  String get recoverPasswordBody =>
      'Enter your registered email address to receive a verification code.';

  @override
  String get recoveryErrorNotice =>
      'We couldn\'t complete that request. Please try again.';

  @override
  String get sendCodeButton => 'Send Code';

  @override
  String get backToSignIn => 'Back to Sign In';

  @override
  String get codeSentNotice => 'Verification code sent to your inbox.';

  @override
  String get verifyEmailTitle => 'Verify Email';

  @override
  String get verifyEmailBody =>
      'We\'ve sent a 6-digit code to your email address.';

  @override
  String get verifyAndContinueButton => 'Verify & Continue';

  @override
  String get otpIncompleteHint => 'Enter the 6-digit code to continue.';

  @override
  String get notifTypeInvoiceStatus => 'Invoice issued';

  @override
  String get notifTypeMatterUpdated => 'Matter updated';

  @override
  String get notifTypeAppointmentReminder => 'Appointment reminder';

  @override
  String get notifTypeMessageReceived => 'Message received';

  @override
  String get notifTypeSystemMaintenance => 'System maintenance';

  @override
  String get notifSummaryInvoiceStatus => 'Demo notification — invoice issued';

  @override
  String get notifSummaryMatterUpdated =>
      'Demo notification — matter status update';

  @override
  String get notifSummaryAppointmentReminder =>
      'Demo notification — consultation reminder';

  @override
  String get notifSummaryMessageReceived =>
      'Demo notification — new message in thread';

  @override
  String get notifSummarySystemMaintenance =>
      'Demo notification — scheduled maintenance';

  @override
  String get demoMatterTitle1 => 'Demo acquisition review';

  @override
  String get demoMatterTitle2 => 'Commercial lease consultation';

  @override
  String get demoMatterTitle3 => 'Procedural review matter';

  @override
  String get demoMatterTitle4 => 'Family status consultation';

  @override
  String get demoMatterTitle5 => 'Startup formation advisory';

  @override
  String get demoAttorneyBio1 =>
      'Corporate transactions and governance counsel.';

  @override
  String get demoAttorneyBio2 => 'Civil litigation and contracts.';

  @override
  String get demoAttorneyBio3 => 'Criminal defense and procedure.';

  @override
  String get demoAttorneyBio4 => 'Family law and personal status matters.';

  @override
  String get demoAttorneyBio5 => 'Startup formation and advisory work.';

  @override
  String get demoThreadTitle1 => 'Demo matter updates';

  @override
  String get demoThreadTitle2 => 'Consultation follow-up — demo';

  @override
  String get demoThreadTitle3 => 'Demo procedural notes';

  @override
  String get demoThreadTitle4 => 'Family matter thread — demo';

  @override
  String get demoThreadTitle5 => 'Startup advisory — demo';

  @override
  String demoMessageBody(int count) {
    return 'Demo message $count — generic demo content, no real client or legal data.';
  }

  @override
  String get demoAuthorAttorney => 'Demo attorney';

  @override
  String get demoAuthorClient => 'Demo client';

  @override
  String get demoDocumentTitle1 => 'Demo engagement letter';

  @override
  String get demoDocumentTitle2 => 'Sample matter brief — demo';

  @override
  String get demoDocumentTitle3 => 'Demo evidence index';

  @override
  String get demoDocumentTitle4 => 'Correspondence log — demo';

  @override
  String get demoDocumentTitle5 => 'Demo settlement draft';

  @override
  String get demoFileName1 => 'Demo retainer scan';

  @override
  String get demoFileName2 => 'Demo lease annex';

  @override
  String get demoFileName3 => 'Demo evidence register';

  @override
  String get demoFileName4 => 'Demo correspondence copy';

  @override
  String get demoFileName5 => 'Demo formation checklist';

  @override
  String get demoAlertTitle1 => 'Demo: review pending invitations';

  @override
  String get demoAlertTitle2 => 'Demo: data-access review due';

  @override
  String get demoAlertTitle3 => 'Demo: sample alert — high traffic';

  @override
  String get demoAlertTitle4 => 'Demo: retention window expiring';

  @override
  String get demoAlertTitle5 => 'Demo: review completed';

  @override
  String get demoTaskTitle1 => 'Demo: draft response checklist';

  @override
  String get demoTaskTitle2 => 'Demo: gather documents';

  @override
  String get demoTaskTitle3 => 'Demo: review client notes';

  @override
  String get demoTaskTitle4 => 'Demo: schedule follow-up';

  @override
  String get demoTaskTitle5 => 'Demo: update matter timeline';

  @override
  String researchHeadline(String title) {
    return 'Research note — $title';
  }

  @override
  String researchSummaryDoc(String title, String ref) {
    return 'Demo research note compiled from the synthetic corpus row \"$title\" ($ref). This is static demo copy generated for the demo corpus — not legal analysis.';
  }

  @override
  String researchSummaryMatter(String title, String area) {
    return 'Demo research note compiled from the synthetic corpus row \"$title\" ($area). This is static demo copy generated for the demo corpus — not legal analysis.';
  }

  @override
  String researchExcerptDoc(String type, String ref) {
    return 'Corpus excerpt: $type metadata row, matter ref \"$ref\".';
  }

  @override
  String researchExcerptMatter(String area) {
    return 'Corpus excerpt: matter row, practice area \"$area\".';
  }

  @override
  String get researchRelatedMatter => 'related demo matter';

  @override
  String get resendCode => 'Resend Code';

  @override
  String get resendHelp =>
      'Didn\'t receive the email? Check your spam folder or contact support.';

  @override
  String get resetPasswordTitle => 'Reset Password';

  @override
  String get newPasswordLabel => 'New Password';

  @override
  String get confirmPasswordLabel => 'Confirm Password';

  @override
  String get resetPasswordButton => 'Reset Password';

  @override
  String get resetSuccessNotice =>
      'Your password has been reset. You can sign in now.';

  @override
  String get onboardingTitle1 => 'Expert Legal Advice';

  @override
  String get onboardingDesc1 =>
      'Connect seamlessly with top-tier legal professionals. Unparalleled expertise tailored for your most critical and complex matters.';

  @override
  String get onboardingTitle2 => 'Case Tracking';

  @override
  String get onboardingDesc2 =>
      'Monitor your legal matters in real-time with precise updates. Stay informed at every procedural step with our structured timeline view.';

  @override
  String get onboardingTitle3 => 'Secure Communication';

  @override
  String get onboardingDesc3 =>
      'Confidential messaging utilizing state-of-the-art encryption protocols. Your attorney-client privilege, protected in the digital realm.';

  @override
  String get onboardingContinue => 'Continue';

  @override
  String get onboardingGetStarted => 'Get Started';

  @override
  String get skip => 'SKIP';

  @override
  String get onboardingSuccessTitle => 'You\'re All Set';

  @override
  String get onboardingSuccessBody =>
      'Your secure legal workstation is ready. Sign in to begin.';

  @override
  String get onboardingSuccessAction => 'Continue to Sign In';

  @override
  String homeGreeting(String name) {
    return 'Hello, $name';
  }

  @override
  String get homeFallbackName => 'Guest';

  @override
  String get homeSubtitle =>
      'How can we assist you with your legal needs today?';

  @override
  String get searchPlaceholder => 'Find a lawyer or legal topic...';

  @override
  String get practiceAreas => 'Practice Areas';

  @override
  String get viewAll => 'VIEW ALL';

  @override
  String get recentActivity => 'Recent Activity';

  @override
  String get areaCriminal => 'Criminal';

  @override
  String get areaCivil => 'Civil';

  @override
  String get areaCorporate => 'Corporate';

  @override
  String get areaFamily => 'Family';

  @override
  String get activeCaseChip => 'ACTIVE CASE';

  @override
  String get activeCaseTime => 'Today, 10:00 AM';

  @override
  String get activeCaseTitle => 'Estate of H. Vance vs. City';

  @override
  String get activeCaseBody =>
      'Hearing scheduled for preliminary injunction regarding property line dispute in district court.';

  @override
  String get activeCaseAttorney => 'Atty. R. Sterling';

  @override
  String get actionRequiredTitle => 'Action Required';

  @override
  String get actionRequiredBody => 'Signature needed for retainer agreement.';

  @override
  String get consultationTitle => 'Consultation';

  @override
  String get consultationBody => 'Tomorrow at 2:00 PM via Video Call.';

  @override
  String get signInErrorNotice =>
      'Unable to sign in. Please check your credentials and try again.';

  @override
  String get validatorRequired => 'This field is required.';

  @override
  String get validatorEmailInvalid => 'Enter a valid email address.';

  @override
  String validatorMinLength(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Must be at least $count characters.',
      one: 'Must be at least 1 character.',
    );
    return '$_temp0';
  }

  @override
  String get validatorMismatch => 'Passwords do not match.';

  @override
  String validatorPasswordLength(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Must be at least $count characters.',
      one: 'Must be at least 1 character.',
    );
    return '$_temp0';
  }

  @override
  String get validatorPasswordClasses =>
      'Include at least 3 of 4: uppercase, lowercase, digit, symbol.';

  @override
  String get validatorPasswordEmail =>
      'Don\'t include your email address in the password.';

  @override
  String get passwordStrengthWeak => 'Weak';

  @override
  String get passwordStrengthFair => 'Fair';

  @override
  String get passwordStrengthStrong => 'Strong';

  @override
  String get profileNavigation => 'Profile';

  @override
  String get profileNameLabel => 'Name';

  @override
  String get profileAccountIdLabel => 'Account ID';

  @override
  String get profileRoleLabel => 'Role';

  @override
  String get profileExpiresLabel => 'Session expires';

  @override
  String get deleteAccountAction => 'Delete account';

  @override
  String get deleteAccountConfirmTitle => 'Delete your account?';

  @override
  String get deleteAccountConfirmBody =>
      'This permanently deletes your account and removes you from every organization. It cannot be undone.';

  @override
  String get deleteAccountAuditNote =>
      'Your data is deleted; audit records of your activity are retained.';

  @override
  String get deleteAccountConfirmAction => 'Delete';

  @override
  String get profileSessionExpired => 'Session expired. Please sign in again.';

  @override
  String get notificationsTitle => 'Notifications';

  @override
  String get notificationsNote =>
      'Preferences are stored on this device. Notification delivery is planned for a later release.';

  @override
  String get notifAppointmentReminders => 'Appointment reminders';

  @override
  String get notifActivityUpdates => 'Activity updates';

  @override
  String get notifSystemAlerts => 'System alerts';

  @override
  String get cancel => 'Cancel';

  @override
  String get orgTitle => 'Organization';

  @override
  String get createOrgTitle => 'Create Organization';

  @override
  String get createOrgSubtitle =>
      'Give your firm a name. You will become its first partner.';

  @override
  String get orgNameLabel => 'Organization name';

  @override
  String get orgNamePlaceholder => 'e.g. Sterling & Associates';

  @override
  String get createOrgButton => 'Create Organization';

  @override
  String get rosterTitle => 'Members';

  @override
  String get rosterEmpty => 'No members yet.';

  @override
  String get orgSwitcherLabel => 'Organization';

  @override
  String get acceptInvitationTitle => 'Accept invitation';

  @override
  String get acceptInvitationBody =>
      'Paste the one-time token your partner shared with you.';

  @override
  String get acceptInvitationAction => 'Accept';

  @override
  String get invitationAccepted => 'Invitation accepted.';

  @override
  String get invitationAcceptedBody => 'You joined the organization.';

  @override
  String get done => 'Done';

  @override
  String get inviteMember => 'Invite Member';

  @override
  String get inviteEmailLabel => 'Invite by email';

  @override
  String get inviteRoleLabel => 'Assign role';

  @override
  String get inviteTokenLabel => 'One-time token';

  @override
  String get inviteSendButton => 'Send Invitation';

  @override
  String inviteTokenBody(String email) {
    return 'Share this one-time token with $email. It cannot be shown again.';
  }

  @override
  String get inviteTokenCopy => 'Copy token';

  @override
  String get inviteTokenCopied => 'Token copied to clipboard.';

  @override
  String get inviteShareLink => 'Copy invite link';

  @override
  String get inviteShareLinkCopied => 'Invite link copied to clipboard.';

  @override
  String get actionResendInvitation => 'Resend invitation';

  @override
  String get actionRevokeInvitation => 'Revoke invitation';

  @override
  String get invitationRevoked => 'Invitation revoked.';

  @override
  String inviteTokenResentBody(String email) {
    return 'A fresh one-time token for $email. It cannot be shown again.';
  }

  @override
  String get memberStatusInvited => 'INVITED';

  @override
  String get memberStatusActive => 'ACTIVE';

  @override
  String get memberStatusSuspended => 'SUSPENDED';

  @override
  String get memberStatusRemoved => 'REMOVED';

  @override
  String get actionSuspend => 'Suspend';

  @override
  String get actionReactivate => 'Reactivate';

  @override
  String get actionRemove => 'Remove';

  @override
  String get removeMemberConfirmTitle => 'Remove member?';

  @override
  String removeMemberConfirmBody(String name) {
    return 'Remove $name from this organization?';
  }

  @override
  String get removeMemberConfirmAction => 'Remove';

  @override
  String get platformAdminTitle => 'Platform admin';

  @override
  String get platformAdminOrganizations => 'Organizations';

  @override
  String get platformAdminMembers => 'Members';

  @override
  String get platformAdminDeleteDemo => 'Delete demo account';

  @override
  String get platformAdminDeleteConfirmTitle => 'Delete demo account?';

  @override
  String platformAdminDeleteConfirmBody(String name) {
    return 'Delete the demo account for $name? This cannot be undone.';
  }

  @override
  String get platformAdminDeleteConfirmAction => 'Delete';

  @override
  String get platformAdminAudit => 'Audit log';

  @override
  String get platformAdminAuditPlatform => 'Platform activity';

  @override
  String get orgErrorDenied =>
      'You don\'t have permission to perform this action.';

  @override
  String get orgErrorDuplicateMember =>
      'This person is already a member of the organization.';

  @override
  String get orgErrorLastPartner =>
      'The organization must keep at least one active partner.';

  @override
  String get orgErrorInvalidRole => 'This role cannot be assigned.';

  @override
  String get orgErrorInvalidName => 'The organization name cannot be empty.';

  @override
  String get orgErrorInvalidInvitation =>
      'The invitation is invalid or expired.';

  @override
  String get orgErrorProviderUnavailable =>
      'The service is unavailable right now. Please try again.';

  @override
  String get orgErrorUnknown => 'Something went wrong. Please try again.';

  @override
  String get actionInProgress => 'An action is already in progress.';

  @override
  String get signUpCheckInboxTitle => 'Check Your Inbox';

  @override
  String get signUpCheckInboxBody =>
      'We\'ve sent a verification link to your email. Open it to activate your account, then sign in.';

  @override
  String get signUpCheckInboxAction => 'Continue to Sign In';

  @override
  String get bookingTitle => 'Book a Consultation';

  @override
  String get bookingLocalOnlyNote =>
      'Demo mode — no consultation is actually booked or sent.';

  @override
  String get bookingNoPaymentNote => 'No payment is taken at this step.';

  @override
  String get bookingCategoryStepTitle => 'Consultation type';

  @override
  String get bookingCategoryGeneral => 'General';

  @override
  String get bookingCategoryFollowUp => 'Follow-up';

  @override
  String get bookingCategoryUrgent => 'Urgent';

  @override
  String get bookingTopicLabel => 'Topic (optional)';

  @override
  String get bookingTopicPlaceholder => 'Briefly describe your question';

  @override
  String get bookingContinue => 'Continue';

  @override
  String get bookingSelectDateTimeStep => 'Select date & time';

  @override
  String get bookingSlotsEmpty => 'No times available.';

  @override
  String get bookingSlotsError => 'Unable to load available times.';

  @override
  String bookingDurationMinutes(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes min',
      one: '1 min',
    );
    return '$_temp0';
  }

  @override
  String get bookingReviewStep => 'Review your booking';

  @override
  String get bookingSummaryType => 'Type';

  @override
  String get bookingSummaryTopic => 'Topic';

  @override
  String get bookingSummaryTime => 'Time';

  @override
  String get bookingSummaryNotSet => 'Not specified';

  @override
  String get bookingEditCategory => 'Edit category';

  @override
  String get bookingConfirm => 'Confirm booking';

  @override
  String get bookingConfirmFailed => 'Unable to confirm. Please try again.';

  @override
  String get bookingSlotUnavailable =>
      'That time is no longer available. Choose another time.';

  @override
  String get bookingChooseAnotherTime => 'Choose another time';

  @override
  String get bookingSuccessTitle => 'Booking confirmed';

  @override
  String bookingSuccessBody(String referenceId) {
    return 'Reference: $referenceId';
  }

  @override
  String get bookingDone => 'Done';

  @override
  String get bookingEntryTitle => 'Book a consultation';

  @override
  String get bookingEntrySubtitle =>
      'Schedule a consultation — development demo.';

  @override
  String get bookingEntrySubtitleConfigured =>
      'Schedule a consultation with an available attorney.';

  @override
  String get discoveryTitle => 'Find an Attorney';

  @override
  String get discoverySearchHint => 'Search by name or practice area';

  @override
  String get discoveryFilterAll => 'All';

  @override
  String get discoveryEmpty => 'No attorneys match your search.';

  @override
  String get discoveryError => 'Unable to load attorneys.';

  @override
  String get discoveryLocalOnlyNote =>
      'Demo mode — synthetic profiles only. No real attorneys are listed or contacted.';

  @override
  String get discoveryEntryTitle => 'Find an attorney';

  @override
  String get discoveryEntrySubtitle =>
      'Browse demo attorney profiles — development demo.';

  @override
  String get bookingSummaryAttorney => 'Attorney';

  @override
  String bookingAttorneyPrefill(String name) {
    return 'Booking with $name';
  }

  @override
  String get discoveryProfileTitle => 'Attorney profile';

  @override
  String get discoveryProfileNotFound => 'Attorney not found.';

  @override
  String get discoveryProfileBio => 'About';

  @override
  String get discoveryProfileBook => 'Book with this attorney';

  @override
  String get discoveryDirectoryNote =>
      'Directory profiles are maintained by the platform administrator. No credential verification is performed.';

  @override
  String get discoveryProfileSpecialties => 'Specialties';

  @override
  String get discoveryProfileLanguages => 'Languages';

  @override
  String discoveryProfileYears(int years) {
    return '$years years of experience';
  }

  @override
  String get attorneyStatusActive => 'Active';

  @override
  String get attorneyStatusInactive => 'Inactive';

  @override
  String get attorneyAdminTitle => 'Attorney directory';

  @override
  String get attorneyAdminEntryTitle => 'Attorney directory';

  @override
  String get attorneyAdminEntrySubtitle =>
      'Review and manage directory profiles.';

  @override
  String get attorneyAdminCreate => 'Add attorney';

  @override
  String get attorneyAdminEditTitle => 'Edit attorney';

  @override
  String get attorneyAdminSave => 'Save';

  @override
  String get attorneyAdminDeactivate => 'Deactivate';

  @override
  String get attorneyAdminDeactivateTitle => 'Deactivate attorney?';

  @override
  String attorneyAdminDeactivateBody(String name) {
    return 'Deactivate $name? The profile stays in the admin list but leaves the public directory.';
  }

  @override
  String get attorneyAdminDeactivateFailed =>
      'Unable to deactivate the profile. Please try again.';

  @override
  String get attorneyAdminEmpty => 'No attorney profiles yet.';

  @override
  String get attorneyAdminError => 'Unable to load attorney profiles.';

  @override
  String get attorneyAdminNote =>
      'Profiles are maintained by the platform administrator. No credential verification is performed.';

  @override
  String get attorneyAdminNameLabel => 'Display name';

  @override
  String get attorneyAdminHeadlineLabel => 'Headline (optional)';

  @override
  String get attorneyAdminBioLabel => 'Bio (optional)';

  @override
  String get attorneyAdminSpecialtiesLabel => 'Specialties';

  @override
  String get attorneyAdminLanguagesLabel => 'Languages (optional)';

  @override
  String get attorneyAdminLanguagesHint => 'Comma separated, e.g. EN, AR';

  @override
  String get attorneyAdminCityLabel => 'City (optional)';

  @override
  String get attorneyAdminYearsLabel => 'Years of experience (optional)';

  @override
  String get attorneyAdminNameRequired => 'Enter a display name.';

  @override
  String get attorneyAdminNameTooShort => 'Enter at least 2 characters.';

  @override
  String get attorneyAdminYearsInvalid => 'Enter a whole number from 0 to 80.';

  @override
  String get attorneyAdminSpecialtyRequired => 'Select at least one specialty.';

  @override
  String get attorneyAdminSaveFailed =>
      'Unable to save the profile. Please try again.';

  @override
  String get matterTitle => 'Matters';

  @override
  String get matterFilterAll => 'All';

  @override
  String get matterStatusOpen => 'Open';

  @override
  String get matterStatusActive => 'Active';

  @override
  String get matterStatusClosed => 'Closed';

  @override
  String get matterEmpty => 'No matters match the filter.';

  @override
  String get matterError => 'Unable to load matters.';

  @override
  String get matterLocalOnlyNote =>
      'Demo mode — synthetic matters only. No real cases are listed.';

  @override
  String get matterEntryTitle => 'My matters';

  @override
  String get matterEntrySubtitle =>
      'Browse demo matter files — development demo.';

  @override
  String get matterEntrySubtitleConfigured =>
      'Browse your matters and their case files.';

  @override
  String get matterDetailsTitle => 'Matter details';

  @override
  String get matterDetailsNotFound => 'Matter not found.';

  @override
  String get matterDetailsPracticeArea => 'Practice area';

  @override
  String get matterDetailsAssignedAttorney => 'Assigned attorney';

  @override
  String get matterDetailsCreated => 'Created';

  @override
  String get matterCreateFab => 'New matter';

  @override
  String get matterCreateTitle => 'Create matter';

  @override
  String get matterCreateTitleLabel => 'Title';

  @override
  String get matterCreateTitleHint =>
      'Generic demo wording — never a real client or case name';

  @override
  String get matterCreatePracticeAreaLabel => 'Practice area';

  @override
  String get matterCreateAssignedClientLabel => 'Assigned client (optional)';

  @override
  String get matterCreateAssignedAttorneyLabel =>
      'Assigned attorney (optional)';

  @override
  String get matterCreateAssigneeNone => 'None';

  @override
  String get matterCreateNoOrg =>
      'No active organization is selected. Choose an organization from the org hub, then return here to create a matter.';

  @override
  String get matterCreateSubmit => 'Create matter';

  @override
  String get matterCreateSuccessTitle => 'Matter created';

  @override
  String matterCreateSuccessBody(String id) {
    return 'Matter $id was created.';
  }

  @override
  String get matterCreateSuccessNote =>
      'You see it now because you created it. Others see it once it is assigned to them.';

  @override
  String get matterCreateDone => 'Done';

  @override
  String get matterCreateErrorDenied =>
      'You do not have permission to create matters in this organization.';

  @override
  String get matterCreateErrorOwnerForbidden =>
      'The platform owner cannot be assigned to a matter.';

  @override
  String get matterCreateErrorAssigneeInvalid =>
      'The assigned member is not an active member of this organization.';

  @override
  String get matterCreateErrorValidation => 'A matter title is required.';

  @override
  String get matterCreateErrorUnavailable =>
      'Matter creation is temporarily unavailable. Please try again.';

  @override
  String get matterCreateErrorFailed =>
      'Unable to create the matter. Please try again.';

  @override
  String get vaultTitle => 'Documents';

  @override
  String get vaultEmpty => 'No documents are available.';

  @override
  String get vaultError => 'Unable to load documents.';

  @override
  String get vaultLocalOnlyNote =>
      'Demo mode — synthetic document metadata only. No real files are listed.';

  @override
  String get documentDetailsTitle => 'Document details';

  @override
  String get documentDetailsType => 'Type';

  @override
  String get documentDetailsMatter => 'Matter';

  @override
  String get documentDetailsCreated => 'Created';

  @override
  String get documentDetailsNotFound => 'Document not found.';

  @override
  String get viewMatter => 'View matter';

  @override
  String get vaultEntryTitle => 'Document vault';

  @override
  String get vaultEntrySubtitle =>
      'Browse demo document metadata — development demo.';

  @override
  String get vaultEntrySubtitleConfigured =>
      'Browse the documents filed in your matters.';

  @override
  String get documentTypeContract => 'Contract';

  @override
  String get documentTypeBrief => 'Brief';

  @override
  String get documentTypeEvidence => 'Evidence';

  @override
  String get documentTypeCorrespondence => 'Correspondence';

  @override
  String get messagesTitle => 'Messages';

  @override
  String get messagesEmpty => 'No message threads are available.';

  @override
  String get messagesError => 'Unable to load message threads.';

  @override
  String get messagesLocalOnlyNote =>
      'Demo mode — synthetic thread metadata only. No real messages are listed.';

  @override
  String get messagesEntryTitle => 'Messages';

  @override
  String get messagesEntrySubtitle =>
      'Browse demo message threads — development demo.';

  @override
  String get messagesEntrySubtitleConfigured => 'Browse your message threads.';

  @override
  String messagesMessageCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count messages',
      one: '1 message',
      zero: 'No messages',
    );
    return '$_temp0';
  }

  @override
  String get messageThreadDetailTitle => 'Thread messages';

  @override
  String get messagesDetailEmpty => 'No messages are available in this thread.';

  @override
  String get messagesDetailError => 'Unable to load messages.';

  @override
  String get messageComposerHint => 'Type a message';

  @override
  String get messageSend => 'Send';

  @override
  String messageErrorTooLong(int max) {
    return 'Message is too long. The maximum is $max characters.';
  }

  @override
  String get messageErrorDenied =>
      'You do not have permission to send messages on this thread.';

  @override
  String get messageErrorUnavailable =>
      'Sending is temporarily unavailable. Please try again.';

  @override
  String get messageErrorFailed =>
      'Unable to send the message. Please try again.';

  @override
  String get searchTitle => 'Search';

  @override
  String get searchNoQuery =>
      'Type a search term to find demo matters, documents, messages, or attorneys.';

  @override
  String get searchEmpty => 'No results match your search.';

  @override
  String get searchError => 'Unable to run the search.';

  @override
  String get searchPartialUnavailable =>
      'Some sources were unavailable — results may be incomplete.';

  @override
  String get searchLocalOnlyNote =>
      'Demo mode — results come from synthetic lists only. No real data is searched.';

  @override
  String get matterWorkspaceDocumentsTitle => 'Documents';

  @override
  String get matterWorkspaceDocumentsEmpty =>
      'No documents are available for this matter.';

  @override
  String get matterWorkspaceMessagesTitle => 'Messages';

  @override
  String get matterWorkspaceMessagesEmpty =>
      'No message threads are available for this matter.';

  @override
  String get matterWorkspaceFilesTitle => 'Files';

  @override
  String get matterWorkspaceFilesEmpty =>
      'No files are available for this matter.';

  @override
  String get filesError => 'Unable to load files.';

  @override
  String get fileUploadAction => 'Upload file';

  @override
  String fileUploading(String fileName) {
    return 'Uploading $fileName…';
  }

  @override
  String get fileUploadSuccess => 'File uploaded.';

  @override
  String get fileUploadFailed => 'Unable to upload the file. Please try again.';

  @override
  String get fileUploadTooLarge =>
      'This file is too large. The maximum size is 25 MB.';

  @override
  String get fileUploadUnsupportedType => 'This file type is not supported.';

  @override
  String get fileUploadDenied =>
      'You do not have permission to upload files to this matter.';

  @override
  String get fileOpenAction => 'Open';

  @override
  String get fileOpenFailed => 'Unable to open the file. Please try again.';

  @override
  String fileSizeMb(String value) {
    return '$value MB';
  }

  @override
  String fileSizeKb(String value) {
    return '$value KB';
  }

  @override
  String fileSizeBytes(String value) {
    return '$value B';
  }

  @override
  String get matterWorkspaceInvoicesTitle => 'Invoices';

  @override
  String get matterWorkspaceInvoicesEmpty =>
      'No invoices are available for this matter.';

  @override
  String get invoicesTitle => 'Invoices';

  @override
  String get invoicesEmpty => 'No invoices are available.';

  @override
  String get invoicesError => 'Unable to load invoices.';

  @override
  String get invoicesLocalOnlyNote =>
      'Demo mode — synthetic invoice metadata only. No real payments are shown.';

  @override
  String get invoiceDetailsTitle => 'Invoice details';

  @override
  String get invoiceDetailsStatus => 'Status';

  @override
  String get invoiceDetailsMatter => 'Matter';

  @override
  String get invoiceDetailsIssued => 'Issued';

  @override
  String get invoiceDetailsDue => 'Due';

  @override
  String get invoiceDetailsAmount => 'Amount';

  @override
  String get invoiceDetailsNotFound => 'Invoice not found.';

  @override
  String get invoicesEntryTitle => 'Billing';

  @override
  String get invoicesEntrySubtitle =>
      'Browse demo invoice metadata — development demo.';

  @override
  String get invoicesEntrySubtitleConfigured =>
      'Browse invoices and their payment status.';

  @override
  String get invoiceStatusIssued => 'Issued';

  @override
  String get invoiceStatusPaid => 'Paid';

  @override
  String get invoicePayAction => 'Pay';

  @override
  String get paymentSheetTitle => 'Invoice payment';

  @override
  String get paymentPreparing => 'Preparing secure checkout…';

  @override
  String get paymentWaiting => 'Waiting for payment confirmation…';

  @override
  String get paymentSuccessTitle => 'Payment successful';

  @override
  String get paymentSuccessBody =>
      'Your payment was confirmed. The invoice will be marked as paid.';

  @override
  String get paymentDemoSuccessBody =>
      'Demo payment simulated — no charge was made and the invoice is unchanged.';

  @override
  String get paymentFailedTitle => 'Payment failed';

  @override
  String get paymentFailedBody =>
      'The payment did not go through. You can try again.';

  @override
  String get paymentCancelledTitle => 'Payment cancelled';

  @override
  String get paymentCancelledBody =>
      'The payment was cancelled. You can try again.';

  @override
  String get paymentExpiredTitle => 'Payment expired';

  @override
  String get paymentExpiredBody =>
      'The checkout session expired. You can start a new payment.';

  @override
  String get paymentCheckStatus => 'Check status';

  @override
  String get paymentRetry => 'Try again';

  @override
  String get paymentClose => 'Close';

  @override
  String get paymentOpenCheckout => 'Open checkout';

  @override
  String get paymentUnavailable =>
      'Payments are unavailable right now. Please try again.';

  @override
  String get paymentDemoNote => 'Demo only — no real charge.';

  @override
  String get paymentHostedCheckoutNote =>
      'Complete the payment in the secure hosted checkout, then come back to this screen.';

  @override
  String get paymentDemoSuccess => 'Simulate success';

  @override
  String get paymentDemoFailure => 'Simulate failure';

  @override
  String get paymentDemoCancel => 'Simulate cancel';

  @override
  String get orgAuditTitle => 'Audit trail';

  @override
  String get orgAuditEmpty => 'No audit events recorded yet.';

  @override
  String get orgAuditNoOrganization => 'No organization selected.';

  @override
  String get orgAuditDenied =>
      'You do not have permission to view this organization\'s audit trail.';

  @override
  String get orgAuditError => 'Unable to load the audit trail.';

  @override
  String get orgAuditRetry => 'Try again';

  @override
  String get orgAuditHubEntry => 'View audit trail';

  @override
  String get orgAuditOutcomeAllowed => 'Allowed';

  @override
  String get orgAuditOutcomeDenied => 'Denied';

  @override
  String get auditEventMemberRoleChange => 'Member role changed';

  @override
  String get auditEventMemberInvite => 'Member invited';

  @override
  String get auditEventMemberSuspend => 'Member suspended';

  @override
  String get alertsTitle => 'Compliance alerts';

  @override
  String get alertsError => 'Unable to load compliance alerts.';

  @override
  String get alertsLocalOnlyNote =>
      'Demo mode — synthetic alerts only. No real compliance event is shown.';

  @override
  String get alertsEntryTitle => 'Compliance alerts';

  @override
  String get alertsEntrySubtitle => 'Browse demo alerts — development demo.';

  @override
  String get alertsEntrySubtitleConfigured =>
      'Review organization compliance alerts.';

  @override
  String get alertsStoredNote =>
      'Alerts are recorded for this organization. No automated legal verification is performed.';

  @override
  String get alertsEmptyFiltered => 'No alerts match this filter.';

  @override
  String get alertsFilterAll => 'All';

  @override
  String get alertsCreateFab => 'New alert';

  @override
  String get alertStatusOpen => 'Open';

  @override
  String get alertStatusAcknowledged => 'Acknowledged';

  @override
  String get alertStatusResolved => 'Resolved';

  @override
  String get alertKindDeadline => 'Deadline';

  @override
  String get alertKindConflict => 'Conflict check';

  @override
  String get alertKindRetention => 'Retention';

  @override
  String get alertKindFiling => 'Filing';

  @override
  String get alertKindOther => 'Other';

  @override
  String get alertSeverityLow => 'Low';

  @override
  String get alertSeverityMedium => 'Medium';

  @override
  String get alertSeverityHigh => 'High';

  @override
  String get alertSeverityCritical => 'Critical';

  @override
  String get alertCreateTitle => 'New compliance alert';

  @override
  String get alertCreateTitleLabel => 'Title';

  @override
  String get alertCreateTitleHint => 'e.g. Filing deadline review';

  @override
  String get alertCreateTitleTooShort => 'Title must be at least 2 characters.';

  @override
  String get alertCreateTitleTooLong =>
      'Title must be 160 characters or fewer.';

  @override
  String get alertCreateKindLabel => 'Kind';

  @override
  String get alertCreateSeverityLabel => 'Severity';

  @override
  String get alertCreateDescriptionLabel => 'Description (optional)';

  @override
  String get alertCreateDescriptionTooLong =>
      'Description must be 4000 characters or fewer.';

  @override
  String get alertCreateSubmit => 'Create alert';

  @override
  String get alertCreateSuccess => 'Alert created.';

  @override
  String get alertCreateNoOrg =>
      'Select an organization before creating an alert.';

  @override
  String get alertDetailKind => 'Kind';

  @override
  String get alertDetailSeverity => 'Severity';

  @override
  String get alertDetailCreated => 'Created';

  @override
  String get alertDetailDue => 'Due';

  @override
  String get alertDetailDescription => 'Description';

  @override
  String get alertDetailAcknowledged => 'Acknowledged';

  @override
  String get alertDetailResolved => 'Resolved';

  @override
  String get alertAcknowledgeAction => 'Acknowledge alert';

  @override
  String get alertResolveAction => 'Resolve alert';

  @override
  String get alertResolveNoteLabel => 'Note (optional)';

  @override
  String get alertAcknowledgedSuccess => 'Alert acknowledged.';

  @override
  String get alertResolvedSuccess => 'Alert resolved.';

  @override
  String get alertErrorDenied => 'You do not have permission to do that.';

  @override
  String get alertErrorUnavailable =>
      'The service is temporarily unavailable. Please try again.';

  @override
  String get alertErrorInvalid =>
      'The alert can no longer be updated. Refresh and try again.';

  @override
  String get alertErrorFailed => 'Something went wrong. Please try again.';

  @override
  String get tasksTitle => 'Task board';

  @override
  String get tasksEmpty => 'No tasks are available.';

  @override
  String get tasksError => 'Unable to load tasks.';

  @override
  String get tasksLocalOnlyNote =>
      'Demo mode — synthetic tasks only. No real case work is listed.';

  @override
  String get tasksEntryTitle => 'Task board';

  @override
  String get tasksEntrySubtitle => 'Browse demo tasks — development demo.';

  @override
  String get tasksEntrySubtitleConfigured =>
      'Browse the tasks assigned to you.';

  @override
  String get taskStatusTodo => 'To do';

  @override
  String get taskStatusInProgress => 'In progress';

  @override
  String get taskStatusBlocked => 'Blocked';

  @override
  String get taskStatusDone => 'Done';

  @override
  String get taskAcknowledge => 'Acknowledge';

  @override
  String get taskAcknowledged => 'Acknowledged';

  @override
  String get taskCreateAction => 'New task';

  @override
  String get taskCreateTitle => 'New task';

  @override
  String get taskCreateTitleLabel => 'Task title';

  @override
  String get taskCreateTitleHint => 'e.g. Draft response checklist';

  @override
  String get taskCreateMatterLabel => 'Matter';

  @override
  String get taskCreateMatterHint => 'Select a matter';

  @override
  String get taskCreateSubmit => 'Create task';

  @override
  String get taskCreateNoMatters =>
      'No matters are available to create a task on.';

  @override
  String get taskCreateMattersError =>
      'Unable to load matters. Please try again.';

  @override
  String get taskAssignAction => 'Assign';

  @override
  String get taskAssignTitle => 'Assign task';

  @override
  String get taskAssignMemberLabel => 'Assignee';

  @override
  String get taskAssignUnassigned => 'Unassigned';

  @override
  String get taskAssignSubmit => 'Save assignment';

  @override
  String get taskAssignMembersError =>
      'Unable to load members. Please try again.';

  @override
  String get taskAssigneeUnavailable => 'Current assignee unavailable';

  @override
  String get taskErrorDenied => 'You do not have permission to do that.';

  @override
  String get taskErrorUnavailable =>
      'This is temporarily unavailable. Please try again.';

  @override
  String get taskErrorInvalid =>
      'That change is not valid. Check the details and try again.';

  @override
  String get taskErrorFailed => 'Something went wrong. Please try again.';

  @override
  String get approvalsTitle => 'Pending approvals';

  @override
  String get approvalsError => 'Unable to load approvals.';

  @override
  String get approvalsLocalOnlyNote =>
      'Demo mode — synthetic redacted rows only. No real approval is pending.';

  @override
  String get approvalsEntryTitle => 'Pending approvals';

  @override
  String get approvalsEntrySubtitle =>
      'Browse demo approvals — development demo.';

  @override
  String get approvalsEntrySubtitleConfigured =>
      'Review organization approval requests.';

  @override
  String get approvalStatusPending => 'Pending';

  @override
  String get approvalStatusApproved => 'Approved';

  @override
  String get approvalStatusDenied => 'Denied';

  @override
  String get approvalStatusCancelled => 'Cancelled';

  @override
  String get approvalsScreenTitle => 'Approvals';

  @override
  String get approvalsStoredNote =>
      'Requests are stored for this organization.';

  @override
  String get approvalsEmptyFiltered => 'No approvals match this filter.';

  @override
  String get approvalsFilterAll => 'All';

  @override
  String get approvalsCreateFab => 'New request';

  @override
  String get approvalKindConflict => 'Conflict check';

  @override
  String get approvalKindWaiver => 'Waiver';

  @override
  String get approvalKindFiling => 'Filing';

  @override
  String get approvalKindExpense => 'Expense';

  @override
  String get approvalKindOther => 'Other';

  @override
  String get approvalCreateTitle => 'New approval request';

  @override
  String get approvalCreateTitleLabel => 'Title';

  @override
  String get approvalCreateTitleHint => 'e.g. Conflict waiver for a new matter';

  @override
  String get approvalCreateTitleTooShort =>
      'Title must be at least 2 characters.';

  @override
  String get approvalCreateTitleTooLong =>
      'Title must be 160 characters or fewer.';

  @override
  String get approvalCreateKindLabel => 'Kind';

  @override
  String get approvalCreateMatterLabel => 'Matter (optional)';

  @override
  String get approvalCreateMatterNone => 'No matter';

  @override
  String get approvalCreateMattersError =>
      'Unable to load matters. You can still submit without a matter.';

  @override
  String get approvalCreateDescriptionLabel => 'Description (optional)';

  @override
  String get approvalCreateDescriptionTooLong =>
      'Description must be 4000 characters or fewer.';

  @override
  String get approvalCreateSubmit => 'Submit request';

  @override
  String get approvalCreateSuccess => 'Request submitted.';

  @override
  String get approvalCreateNoOrg =>
      'Select an organization before creating a request.';

  @override
  String get approvalDetailKind => 'Kind';

  @override
  String get approvalDetailCreated => 'Created';

  @override
  String get approvalDetailDescription => 'Description';

  @override
  String get approvalDetailDecided => 'Decided';

  @override
  String get approvalDetailDecisionNote => 'Decision note';

  @override
  String get approvalApprove => 'Approve';

  @override
  String get approvalReject => 'Reject';

  @override
  String get approvalDecideNoteLabel => 'Note (required to reject)';

  @override
  String get approvalRejectNoteRequired =>
      'Add a note of at least 2 characters to reject.';

  @override
  String get approvalCancelAction => 'Cancel request';

  @override
  String get approvalCancelConfirmTitle => 'Cancel this request?';

  @override
  String get approvalCancelConfirmBody =>
      'The request will be marked as cancelled. This cannot be undone.';

  @override
  String get approvalDecidedApproved => 'Request approved.';

  @override
  String get approvalDecidedRejected => 'Request rejected.';

  @override
  String get approvalCancelled => 'Request cancelled.';

  @override
  String get approvalErrorDenied => 'You do not have permission to do that.';

  @override
  String get approvalErrorUnavailable =>
      'The service is temporarily unavailable. Please try again.';

  @override
  String get approvalErrorInvalid =>
      'The request can no longer be updated. Refresh and try again.';

  @override
  String get approvalErrorFailed => 'Something went wrong. Please try again.';

  @override
  String get notificationsFeedTitle => 'Notification feed';

  @override
  String get notificationsFeedEmpty => 'No notifications are available.';

  @override
  String get notificationsFeedError => 'Unable to load notifications.';

  @override
  String get notificationsFeedLocalOnlyNote =>
      'Demo mode — synthetic notification metadata only. No push or delivery is shown.';

  @override
  String get notificationsFeedEntryTitle => 'Notification feed';

  @override
  String get notificationsFeedEntrySubtitle =>
      'View org activity alerts — read-only demo feed.';

  @override
  String get notificationsFeedEntrySubtitleConfigured =>
      'View your organization\'s activity alerts.';

  @override
  String get notificationCategoryAppointment => 'Appointment';

  @override
  String get notificationCategoryActivity => 'Activity';

  @override
  String get notificationCategorySystem => 'System';

  @override
  String get aiResearchTitle => 'AI research';

  @override
  String get aiResearchAdvisoryBanner =>
      'AI-suggested — not legal advice. Demo research over synthetic demo data only.';

  @override
  String get aiResearchFieldHint => 'Ask a research question…';

  @override
  String get aiResearchIdlePrompt =>
      'Ask a question to search the demo research corpus.';

  @override
  String get aiResearchNoMatches =>
      'No matches in the demo corpus. Try different words.';

  @override
  String get aiResearchError => 'Unable to run the research query.';

  @override
  String get aiResearchLocalOnlyNote =>
      'Demo mode — synthetic findings with citations only. Nothing is stored or sent.';

  @override
  String get aiResearchCitationsLabel => 'Sources';

  @override
  String get aiResearchEntryTitle => 'AI research';

  @override
  String get aiResearchEntrySubtitle =>
      'Ask the demo research assistant — advisory only.';

  @override
  String get notificationsFeedUnreadSemantics =>
      'Unread notification. Tap to mark as read.';

  @override
  String get notificationsFeedMutedEmpty =>
      'Notifications are muted in your notification settings.';

  @override
  String get videoTitle => 'Video consultations';

  @override
  String get videoEmpty => 'No video consultations yet.';

  @override
  String get videoError => 'Unable to load video consultations.';

  @override
  String get videoLocalOnlyNote =>
      'Demo mode — sample sessions only. Video calls require a configured deployment.';

  @override
  String get videoEntryTitle => 'Video consultation';

  @override
  String get videoEntrySubtitle => 'Schedule or join a video consultation.';

  @override
  String get videoEntrySubtitleConfigured =>
      'Schedule or join a video consultation with your legal team.';

  @override
  String get videoJoin => 'Join call';

  @override
  String videoCallElapsed(String duration) {
    return 'Elapsed $duration';
  }

  @override
  String get videoCallYou => 'You';

  @override
  String get videoMicOn => 'Mute microphone';

  @override
  String get videoMicMuted => 'Unmute microphone';

  @override
  String get videoCameraOn => 'Turn camera off';

  @override
  String get videoCameraOff => 'Turn camera on';

  @override
  String get videoLeave => 'Leave call';

  @override
  String get videoStoredNote =>
      'Video consultations are stored with your organization. Calls use LiveKit; nothing is recorded.';

  @override
  String get videoCreateFab => 'Schedule';

  @override
  String get videoCreateTitle => 'Schedule a video consultation';

  @override
  String get videoCreateMatterLabel => 'Matter (optional)';

  @override
  String get videoCreateMatterNone => 'No matter';

  @override
  String get videoCreateMattersError => 'Unable to load matters.';

  @override
  String get videoCreateDateLabel => 'Date and time';

  @override
  String get videoCreateDateRequired =>
      'Choose a date and time for the session.';

  @override
  String get videoCreateDateFuture => 'Choose a date and time in the future.';

  @override
  String get videoCreateNoOrg =>
      'Select an organization before scheduling a session.';

  @override
  String get videoCreateSubmit => 'Schedule session';

  @override
  String get videoCreateSuccess => 'Video consultation scheduled.';

  @override
  String get videoEnd => 'End';

  @override
  String get videoEndConfirmTitle => 'End this consultation?';

  @override
  String get videoEndConfirmBody =>
      'Everyone will be disconnected and the session will be marked ended.';

  @override
  String get videoEndConfirm => 'End session';

  @override
  String get videoEndSuccess => 'Video consultation ended.';

  @override
  String get videoStatusScheduled => 'Scheduled';

  @override
  String get videoStatusLive => 'Live';

  @override
  String get videoStatusEnded => 'Ended';

  @override
  String get videoStatusCancelled => 'Cancelled';

  @override
  String get videoSessionTitle => 'Video consultation';

  @override
  String get videoProviderNotConfigured =>
      'Video calls are not configured for this deployment. No call was started.';

  @override
  String get videoJoinUnavailableTitle => 'Call unavailable';

  @override
  String get videoErrorUnauthorized =>
      'Sign in again to use video consultations.';

  @override
  String get videoErrorForbidden => 'You do not have permission to do that.';

  @override
  String get videoErrorNotFound => 'This video consultation was not found.';

  @override
  String get videoErrorEnded => 'This video consultation has already ended.';

  @override
  String get videoErrorInvalid => 'Check the session details and try again.';

  @override
  String get videoErrorUnavailable =>
      'Video calls are temporarily unavailable. Please try again.';

  @override
  String get videoErrorFailed =>
      'Unable to complete that action. Please try again.';

  @override
  String get videoNoOrg =>
      'Select an organization to view video consultations.';

  @override
  String get videoCallConnecting => 'Connecting…';

  @override
  String get videoCallFailed => 'Unable to connect to the call.';

  @override
  String get videoCallMediaWarning =>
      'Connected, but the camera or microphone could not be enabled.';

  @override
  String get unmatchedRouteTitle => 'This link could not be opened.';

  @override
  String get aiResearchQuestionLabel => 'Research question';

  @override
  String get aiResearchQuestionTooShort => 'Enter at least 2 characters.';

  @override
  String get aiResearchQuestionTooLong =>
      'Keep the question at 500 characters or fewer.';

  @override
  String get aiResearchMatterLabel => 'Matter (optional)';

  @override
  String get aiResearchMatterNone => 'No matter';

  @override
  String get aiResearchMattersError => 'Unable to load matters.';

  @override
  String get aiResearchDocumentsLabel => 'Documents (optional)';

  @override
  String get aiResearchDocumentsError => 'Unable to load documents.';

  @override
  String get aiResearchDocumentsNone => 'No documents available.';

  @override
  String get aiResearchReload => 'Reload';

  @override
  String get aiResearchGenerate => 'Generate findings';

  @override
  String get aiResearchRunsTitle => 'Recent research runs';

  @override
  String get aiResearchRunsEmpty => 'No research runs yet.';

  @override
  String get aiResearchRunsError => 'Unable to load run history.';

  @override
  String get aiResearchRunStatusRunning => 'Running';

  @override
  String get aiResearchRunStatusCompleted => 'Completed';

  @override
  String get aiResearchRunStatusFailed => 'Failed';

  @override
  String get aiResearchProviderNotConfigured =>
      'AI research is not configured for this deployment. No analysis was run.';

  @override
  String get aiResearchGeneratedNotice =>
      'AI-generated — review before relying on it. Not legal advice.';

  @override
  String get aiResearchStoredNote =>
      'AI-generated findings are stored with your organization.';

  @override
  String get aiResearchIdlePromptReal =>
      'Ask a question across the selected matter and documents.';

  @override
  String get aiResearchErrorUnauthorized => 'Sign in again to use AI research.';

  @override
  String get aiResearchErrorForbidden => 'Your role cannot run AI research.';

  @override
  String get aiResearchErrorInvalidRequest =>
      'Check the question and selected items, then try again.';

  @override
  String get aiResearchErrorContextTooLarge =>
      'The selected context is too large. Remove documents and try again.';

  @override
  String get aiResearchErrorProviderUnavailable =>
      'The AI provider is temporarily unavailable. Please try again.';

  @override
  String get aiResearchErrorInvalidResponse =>
      'The AI provider returned an unexpected response. Please try again.';

  @override
  String get aiResearchErrorNoOrg => 'Select an organization to run research.';

  @override
  String get aiResearchNoSourceCited => 'No source cited.';

  @override
  String get aiResearchSourceDocument => 'Document';

  @override
  String get aiResearchSourceMatter => 'Matter';

  @override
  String get demoApprovalTitleConflictNew => 'Demo conflict check — new intake';

  @override
  String get demoApprovalTitleEngagementWaiver => 'Demo engagement waiver';

  @override
  String get demoApprovalTitleCourtFiling => 'Demo court filing approval';

  @override
  String get demoApprovalTitleExpense => 'Demo expense approval';

  @override
  String get demoApprovalTitleConflictOpposing =>
      'Demo conflict check — opposing counsel';

  @override
  String get demoApprovalDescriptionWaiver =>
      'Synthetic demo request — no real client or case data.';

  @override
  String get demoApprovalDecisionApproved => 'Demo decision — approved.';

  @override
  String get demoApprovalDecisionRejected => 'Demo decision — rejected.';

  @override
  String get demoAlertDescriptionReview =>
      'Synthetic demo alert — no real compliance event is shown.';

  @override
  String get demoAttorneyHeadlineCorporate =>
      'Corporate and governance counsel';

  @override
  String get demoAttorneyHeadlineCivil => 'Civil litigation and contracts';

  @override
  String get demoAttorneyHeadlineCriminal => 'Criminal defense and procedure';

  @override
  String get demoAttorneyHeadlineFamily => 'Family law and personal status';

  @override
  String get demoAttorneyHeadlineStartup => 'Startup formation and advisory';

  @override
  String get demoAuditOrganizationCreated =>
      'Organization created (metadata only)';

  @override
  String get demoAuditMemberInvited => 'Member invited (metadata only)';

  @override
  String get demoAuditMemberRoleChanged =>
      'Member role changed (metadata only)';

  @override
  String get demoAuditMembershipSuspended =>
      'Membership suspended (metadata only)';

  @override
  String get demoAuditDemoAccountDeleted =>
      'Demo account deleted (metadata only)';

  @override
  String get demoAuditRoleChange => 'role change';

  @override
  String get demoAuditInvitationSent => 'invitation sent';

  @override
  String get demoAuditSuspensionDenied => 'suspension denied';

  @override
  String get homeActivityEmpty => 'No recent activity yet.';

  @override
  String get discoveryEntrySubtitleConfigured =>
      'Browse attorney profiles and practice areas.';

  @override
  String get searchNoQueryConfigured =>
      'Type a search term to search matters, documents, messages, and attorneys.';

  @override
  String get aiResearchNoMatchesConfigured =>
      'No matches found. Try different words.';

  @override
  String get aiResearchEntrySubtitleConfigured =>
      'Ask the research assistant across your matters and documents — advisory only.';

  @override
  String get errYouDoNotHavePermissionToViewThese2 =>
      'You do not have permission to view these tasks.';

  @override
  String get errUnableToLoadTasksPleaseTryAgain =>
      'Unable to load tasks. Please try again.';

  @override
  String get errARejectionNoteIsRequired => 'A rejection note is required.';

  @override
  String get errAcknowledgingTheAlertIsTemporarilyUnavailablePleaseTry =>
      'Acknowledging the alert is temporarily unavailable. Please try again.';

  @override
  String get errApprovalRequestNotFound => 'Approval request not found.';

  @override
  String get errApprovalsAreTemporarilyUnavailablePleaseTryAgain =>
      'Approvals are temporarily unavailable. Please try again.';

  @override
  String get errCancellingTheRequestIsTemporarilyUnavailablePleaseTry =>
      'Cancelling the request is temporarily unavailable. Please try again.';

  @override
  String get errComplianceAlertNotFound => 'Compliance alert not found.';

  @override
  String get errComplianceAlertsAreTemporarilyUnavailablePleaseTryAgain =>
      'Compliance alerts are temporarily unavailable. Please try again.';

  @override
  String get errCreatingTheAlertIsTemporarilyUnavailablePleaseTry =>
      'Creating the alert is temporarily unavailable. Please try again.';

  @override
  String get errCreatingTheRequestIsTemporarilyUnavailablePleaseTry =>
      'Creating the request is temporarily unavailable. Please try again.';

  @override
  String get errDecidingTheRequestIsTemporarilyUnavailablePleaseTry =>
      'Deciding the request is temporarily unavailable. Please try again.';

  @override
  String get errOnlyAPartnerCanDecideThisRequest =>
      'Only a partner can decide this request.';

  @override
  String get errOnlyAPartnerOrComplianceOfficerCanCreate =>
      'Only a partner or compliance officer can create alerts.';

  @override
  String get errOnlyAPartnerOrComplianceOfficerCanResolve =>
      'Only a partner or compliance officer can resolve alerts.';

  @override
  String get errOnlyAnActiveOrganizationMemberCanAcknowledgeAlerts =>
      'Only an active organization member can acknowledge alerts.';

  @override
  String get errOnlyTheRequesterOrAPartnerCanCancel =>
      'Only the requester or a partner can cancel this request.';

  @override
  String get errResolvingTheAlertIsTemporarilyUnavailablePleaseTry =>
      'Resolving the alert is temporarily unavailable. Please try again.';

  @override
  String get errSelectAnOrganizationToViewApprovals =>
      'Select an organization to view approvals.';

  @override
  String get errSelectAnOrganizationToViewComplianceAlerts =>
      'Select an organization to view compliance alerts.';

  @override
  String get errTheAlertCanNoLongerBeAcknowledged =>
      'The alert can no longer be acknowledged.';

  @override
  String get errTheAlertCanNoLongerBeResolved =>
      'The alert can no longer be resolved.';

  @override
  String get errTheAlertCouldNotBeCreatedCheckThe =>
      'The alert could not be created. Check the details and try again.';

  @override
  String get errTheRequestCanNoLongerBeCancelled =>
      'The request can no longer be cancelled.';

  @override
  String get errTheRequestCouldNotBeCreatedCheckThe =>
      'The request could not be created. Check the details and try again.';

  @override
  String get errTheRequestCouldNotBeDecidedItMay =>
      'The request could not be decided. It may no longer be pending, or the note is missing.';

  @override
  String get errTheRequestIsNoLongerPending =>
      'The request is no longer pending.';

  @override
  String get errTheSearchQueryIsTooLong =>
      'The search query is too long. Shorten it and try again.';

  @override
  String get errUnableToAcknowledgeTheAlertPleaseTryAgain =>
      'Unable to acknowledge the alert. Please try again.';

  @override
  String get errUnableToCancelTheRequestPleaseTryAgain =>
      'Unable to cancel the request. Please try again.';

  @override
  String get errUnableToCreateTheAlertPleaseTryAgain =>
      'Unable to create the alert. Please try again.';

  @override
  String get errUnableToCreateTheRequestPleaseTryAgain =>
      'Unable to create the request. Please try again.';

  @override
  String get errUnableToDecideTheRequestPleaseTryAgain =>
      'Unable to decide the request. Please try again.';

  @override
  String get errUnableToLoadApprovalsPleaseTryAgain =>
      'Unable to load approvals. Please try again.';

  @override
  String get errUnableToLoadComplianceAlertsPleaseTryAgain =>
      'Unable to load compliance alerts. Please try again.';

  @override
  String get errUnableToResolveTheAlertPleaseTryAgain =>
      'Unable to resolve the alert. Please try again.';

  @override
  String get errYouDoNotHavePermissionToCreateApproval =>
      'You do not have permission to create approval requests.';

  @override
  String get errYouDoNotHavePermissionToViewApprovals =>
      'You do not have permission to view approvals.';

  @override
  String get errYouDoNotHavePermissionToViewCompliance =>
      'You do not have permission to view compliance alerts.';

  @override
  String get errAcknowledgingTheTaskIsTemporarilyUnavailablePleaseTry =>
      'Acknowledging the task is temporarily unavailable. Please try again.';

  @override
  String get errAvailableTimesAreTemporarilyUnavailablePleaseTryAgain =>
      'Available times are temporarily unavailable. Please try again.';

  @override
  String get errBookingIsTemporarilyUnavailablePleaseTryAgain =>
      'Booking is temporarily unavailable. Please try again.';

  @override
  String get errCreatingTheTaskIsTemporarilyUnavailablePleaseTry =>
      'Creating the task is temporarily unavailable. Please try again.';

  @override
  String errMessageIsTooLongMaxMaxMessageLengthCharacters(
    int maxMessageLength,
  ) {
    return 'Message is too long (max $maxMessageLength characters).';
  }

  @override
  String get errMessagesAreTemporarilyUnavailablePleaseTryAgain =>
      'Messages are temporarily unavailable. Please try again.';

  @override
  String get errOnlyTheAssignedPersonCanAcknowledgeThisTask =>
      'Only the assigned person can acknowledge this task.';

  @override
  String get errReAssigningTheTaskIsTemporarilyUnavailablePlease =>
      'Re-assigning the task is temporarily unavailable. Please try again.';

  @override
  String get errSendingIsTemporarilyUnavailablePleaseTryAgain =>
      'Sending is temporarily unavailable. Please try again.';

  @override
  String get errTasksAreTemporarilyUnavailablePleaseTryAgain =>
      'Tasks are temporarily unavailable. Please try again.';

  @override
  String get errThatPersonCannotBeAssignedThisTaskChoose =>
      'That person cannot be assigned this task. Choose an active member of the organization.';

  @override
  String get errThatTimeIsNoLongerAvailableChooseAnother =>
      'That time is no longer available. Choose another time.';

  @override
  String get errTheBookingDetailsAreInvalidCheckThemAnd =>
      'The booking details are invalid. Check them and try again.';

  @override
  String get errTheTaskCannotMoveToThatStatusIt =>
      'The task cannot move to that status. It may already be done.';

  @override
  String get errTheTaskCouldNotBeCreatedCheckThe =>
      'The task could not be created. Check the title and try again.';

  @override
  String get errThreadsAreTemporarilyUnavailablePleaseTryAgain =>
      'Threads are temporarily unavailable. Please try again.';

  @override
  String get errUnableToAcknowledgeTheTaskPleaseTryAgain =>
      'Unable to acknowledge the task. Please try again.';

  @override
  String get errUnableToConfirmPleaseTryAgain =>
      'Unable to confirm. Please try again.';

  @override
  String get errUnableToCreateTheTaskPleaseTryAgain =>
      'Unable to create the task. Please try again.';

  @override
  String get errUnableToLoadAvailableTimesPleaseTryAgain =>
      'Unable to load available times. Please try again.';

  @override
  String get errUnableToLoadMessagesPleaseTryAgain =>
      'Unable to load messages. Please try again.';

  @override
  String get errUnableToLoadThreadsPleaseTryAgain =>
      'Unable to load threads. Please try again.';

  @override
  String get errUnableToReAssignTheTaskPleaseTry =>
      'Unable to re-assign the task. Please try again.';

  @override
  String get errUnableToSendTheMessagePleaseTryAgain =>
      'Unable to send the message. Please try again.';

  @override
  String get errUnableToUpdateTheTaskPleaseTryAgain =>
      'Unable to update the task. Please try again.';

  @override
  String get errUpdatingTheTaskIsTemporarilyUnavailablePleaseTry =>
      'Updating the task is temporarily unavailable. Please try again.';

  @override
  String get errYouDoNotHavePermissionToAdvanceThis =>
      'You do not have permission to advance this task.';

  @override
  String get errYouDoNotHavePermissionToBookThis =>
      'You do not have permission to book this consultation.';

  @override
  String get errYouDoNotHavePermissionToCreateTasks =>
      'You do not have permission to create tasks on this matter.';

  @override
  String get errYouDoNotHavePermissionToReAssign =>
      'You do not have permission to re-assign this task.';

  @override
  String get errYouDoNotHavePermissionToSendMessages =>
      'You do not have permission to send messages on this thread.';

  @override
  String get errYouDoNotHavePermissionToViewAvailable =>
      'You do not have permission to view available times.';

  @override
  String get errYouDoNotHavePermissionToViewThese =>
      'You do not have permission to view these messages.';

  @override
  String get errYouDoNotHavePermissionToViewThese3 =>
      'You do not have permission to view these threads.';

  @override
  String get errAttorneyNotFound => 'Attorney not found.';

  @override
  String get errTheDirectoryIsTemporarilyUnavailableTryAgain =>
      'The directory is temporarily unavailable. Try again.';

  @override
  String get errTheLegalArticleWasNotFound => 'The article was not found.';

  @override
  String get errTheLegalDocumentWasNotFound => 'The document was not found.';

  @override
  String get errTheProfileDetailsAreInvalidCheckThemAnd =>
      'The profile details are invalid. Check them and retry.';

  @override
  String get errUnableToLoadTheDirectoryPleaseTryAgain =>
      'Unable to load the directory. Please try again.';

  @override
  String get errUnableToLoadTheLibraryPleaseTryAgain =>
      'Unable to load the library. Please try again.';

  @override
  String get errYouDoNotHavePermissionToManageThe =>
      'You do not have permission to manage the directory.';

  @override
  String get errYouDoNotHavePermissionToViewThe =>
      'You do not have permission to view the directory.';

  @override
  String get errNotificationsAreTemporarilyUnavailablePleaseTryAgain =>
      'Notifications are temporarily unavailable. Please try again.';

  @override
  String get errThisFileIsTooLarge => 'This file is too large.';

  @override
  String get errThisFileTypeIsNotSupported =>
      'This file type is not supported.';

  @override
  String get errUnableToCheckThePaymentStatusPleaseTry =>
      'Unable to check the payment status. Please try again.';

  @override
  String get errUnableToLoadDocumentsPleaseTryAgain =>
      'Unable to load documents. Please try again.';

  @override
  String get errUnableToLoadFilesPleaseTryAgain =>
      'Unable to load files. Please try again.';

  @override
  String get errUnableToLoadInvoicesPleaseTryAgain =>
      'Unable to load invoices. Please try again.';

  @override
  String get errUnableToLoadMattersPleaseTryAgain =>
      'Unable to load matters. Please try again.';

  @override
  String get errUnableToLoadNotificationsPleaseTryAgain =>
      'Unable to load notifications. Please try again.';

  @override
  String get errUnableToOpenTheFilePleaseTryAgain =>
      'Unable to open the file. Please try again.';

  @override
  String get errUnableToStartThePaymentPleaseTryAgain =>
      'Unable to start the payment. Please try again.';

  @override
  String get errUnableToUploadTheFilePleaseTryAgain =>
      'Unable to upload the file. Please try again.';

  @override
  String get errYouDoNotHavePermissionToUploadFiles =>
      'You do not have permission to upload files to this matter.';

  @override
  String get errAIResearchIsNotConfiguredForThisDeployment =>
      'AI research is not configured for this deployment. No analysis was run.';

  @override
  String get errAnActionIsAlreadyInProgress =>
      'An action is already in progress.';

  @override
  String get errEndingTheConsultationIsTemporarilyUnavailablePleaseTry =>
      'Ending the consultation is temporarily unavailable. Please try again.';

  @override
  String
  errEnterAQuestionBetweenResearchRequestMinQuestionLengthAndResearchRequest(
    int minQuestionLength,
    int maxQuestionLength,
  ) {
    return 'Enter a question between $minQuestionLength and $maxQuestionLength characters and select an organization.';
  }

  @override
  String get errOnlyAPartnerOrAttorneyCanScheduleA =>
      'Only a partner or attorney can schedule a video consultation.';

  @override
  String get errOnlyTheCreatorOrAPartnerCanEnd =>
      'Only the creator or a partner can end this consultation.';

  @override
  String get errOrganizationMembershipsCouldNotBeLoaded =>
      'Organization memberships could not be loaded.';

  @override
  String get errSchedulingAConsultationIsTemporarilyUnavailablePleaseTry =>
      'Scheduling a consultation is temporarily unavailable. Please try again.';

  @override
  String get errSelectAResearchRunToViewItsFindings =>
      'Select a research run to view its findings.';

  @override
  String get errSelectAVideoConsultationToJoin =>
      'Select a video consultation to join.';

  @override
  String get errSelectAnOrganizationToScheduleAConsultation =>
      'Select an organization to schedule a consultation.';

  @override
  String get errSelectAnOrganizationToViewResearchRuns =>
      'Select an organization to view research runs.';

  @override
  String get errSelectAnOrganizationToViewVideoConsultations =>
      'Select an organization to view video consultations.';

  @override
  String get errSignInAgainToUseVideoConsultations =>
      'Sign in again to use video consultations.';

  @override
  String get errStartingTheConsultationIsTemporarilyUnavailablePleaseTry =>
      'Starting the consultation is temporarily unavailable. Please try again.';

  @override
  String get errTheAIProviderReturnedAnUnexpectedResponsePlease =>
      'The AI provider returned an unexpected response. Please try again.';

  @override
  String get errTheConsultationCouldNotBeScheduledCheckThe =>
      'The consultation could not be scheduled. Check the details and try again.';

  @override
  String get errTheConsultationIsNotAvailableToJoinRight =>
      'The consultation is not available to join right now.';

  @override
  String get errTheSelectedContextIsTooLargeRemoveDocuments =>
      'The selected context is too large. Remove documents and try again.';

  @override
  String get errTheSelectedResearchRunWasNotFound =>
      'The selected research run was not found.';

  @override
  String get errThisConsultationCanNoLongerBeEnded =>
      'This consultation can no longer be ended.';

  @override
  String get errThisConsultationCanNoLongerBeStarted =>
      'This consultation can no longer be started.';

  @override
  String get errThisVideoConsultationHasAlreadyEnded =>
      'This video consultation has already ended.';

  @override
  String get errThisVideoConsultationWasNotFound =>
      'This video consultation was not found.';

  @override
  String get errUnableToEndTheConsultationPleaseTryAgain =>
      'Unable to end the consultation. Please try again.';

  @override
  String get errUnableToJoinTheConsultationPleaseTryAgain =>
      'Unable to join the consultation. Please try again.';

  @override
  String get errUnableToLoadVideoConsultationsPleaseTryAgain =>
      'Unable to load video consultations. Please try again.';

  @override
  String get errUnableToReadTheVideoConsultationPleaseTry =>
      'Unable to read the video consultation. Please try again.';

  @override
  String get errUnableToRunAIResearchPleaseTryAgain =>
      'Unable to run AI research. Please try again.';

  @override
  String get errUnableToScheduleTheConsultationPleaseTryAgain =>
      'Unable to schedule the consultation. Please try again.';

  @override
  String get errUnableToStartTheConsultationPleaseTryAgain =>
      'Unable to start the consultation. Please try again.';

  @override
  String get errVideoCallsAreNotConfiguredForThisDeployment =>
      'Video calls are not configured for this deployment. No call was started.';

  @override
  String get errVideoCallsAreTemporarilyUnavailablePleaseTryAgain =>
      'Video calls are temporarily unavailable. Please try again.';

  @override
  String get errVideoConsultationsAreTemporarilyUnavailablePleaseTryAgain =>
      'Video consultations are temporarily unavailable. Please try again.';

  @override
  String get errWeCouldnTCompleteThatRequestPleaseTry =>
      'We couldn\'t complete that request. Please try again.';

  @override
  String get errYouDoNotHavePermissionToJoinThis =>
      'You do not have permission to join this consultation.';

  @override
  String get errYouDoNotHavePermissionToStartThis =>
      'You do not have permission to start this consultation.';

  @override
  String get errYouDoNotHavePermissionToViewVideo =>
      'You do not have permission to view video consultations.';

  @override
  String get libraryTitle => 'Legal Library';

  @override
  String get libraryEntryTitle => 'Legal Library';

  @override
  String get libraryEntrySubtitle =>
      'Browse sample legal documents — development demo.';

  @override
  String get libraryEntrySubtitleConfigured =>
      'Browse statutes, regulations and rulings.';

  @override
  String get librarySearchHint => 'Search articles';

  @override
  String get librarySearchNoQuery => 'Type a word to search the articles.';

  @override
  String get librarySearchNoResults => 'No articles match this search.';

  @override
  String get librarySearchError => 'Unable to search the library.';

  @override
  String get libraryEmpty => 'No documents are available.';

  @override
  String get libraryError => 'Unable to load the library.';

  @override
  String get libraryArticleError =>
      'Unable to update your library. Please try again.';

  @override
  String get libraryLocalOnlyNote =>
      'Demo mode — sample documents only. Not official legal text.';

  @override
  String get libraryCategoryAll => 'All';

  @override
  String get libraryCategoryCivil => 'Civil';

  @override
  String get libraryCategoryCriminal => 'Criminal';

  @override
  String get libraryCategoryLabor => 'Labour';

  @override
  String get libraryCategoryCommercial => 'Commercial';

  @override
  String get libraryCategoryFamily => 'Family';

  @override
  String get libraryCategoryAdministrative => 'Administrative';

  @override
  String get libraryCategoryConstitutional => 'Constitutional';

  @override
  String get libraryCategoryOther => 'Other';

  @override
  String get libraryStatusInForce => 'In force';

  @override
  String get libraryStatusAmended => 'Amended';

  @override
  String get libraryStatusRepealed => 'Repealed';

  @override
  String get libraryStatusUnknown => 'Status unknown';

  @override
  String get librarySampleBadge => 'Sample content';

  @override
  String get librarySampleNotice => 'Sample content, not official legal text.';

  @override
  String get libraryDisclaimer => 'Informational only. Not legal advice.';

  @override
  String get libraryDocumentArticles => 'Articles';

  @override
  String get libraryDocumentEmpty => 'This document has no articles yet.';

  @override
  String get libraryDocumentError => 'Unable to load this document.';

  @override
  String get libraryArticleMissing => 'This article could not be found.';

  @override
  String get libraryPreviousArticle => 'Previous article';

  @override
  String get libraryNextArticle => 'Next article';

  @override
  String libraryArticleNumberLabel(String number) {
    return 'Article $number';
  }

  @override
  String libraryArticlePosition(int current, int total) {
    return '$current of $total';
  }

  @override
  String get libraryOpenDocument => 'Open document';

  @override
  String get errTheBookmarkCouldNotBeUpdated =>
      'The bookmark could not be updated. Please try again.';

  @override
  String get errTheHighlightCouldNotBeSaved =>
      'That selection could not be highlighted. Select the text again and retry.';

  @override
  String get errTheHighlightWasNotFound => 'The highlight was not found.';

  @override
  String get errTheSavedItemsLimitWasReached =>
      'You have reached the limit for saved items.';

  @override
  String get errUnableToLoadYourSavedItems =>
      'Unable to load your saved items. Please try again.';

  @override
  String get libraryBookmarkAdd => 'Save article';

  @override
  String get libraryBookmarkRemove => 'Remove from saved';

  @override
  String get libraryHighlightAction => 'Highlight';

  @override
  String get libraryHighlightSheetTitle => 'New highlight';

  @override
  String get libraryHighlightEditTitle => 'Edit highlight';

  @override
  String get libraryHighlightColourLabel => 'Colour';

  @override
  String get libraryHighlightNoteLabel => 'Note (optional)';

  @override
  String get libraryHighlightSaveAction => 'Save highlight';

  @override
  String get libraryHighlightDeleteAction => 'Delete highlight';

  @override
  String get libraryHighlightDeleteConfirm => 'Delete this highlight?';

  @override
  String get libraryHighlightStaleTitle => 'Highlighted text has changed';

  @override
  String get libraryHighlightStaleBody =>
      'The article was amended after you highlighted this. The saved quote is shown instead.';

  @override
  String get librarySavedTitle => 'Saved';

  @override
  String get librarySavedBookmarks => 'Bookmarks';

  @override
  String get librarySavedHighlights => 'Highlights';

  @override
  String get librarySavedHistory => 'History';

  @override
  String get librarySavedEmptyBookmarks =>
      'No saved articles yet. Bookmark an article to find it here.';

  @override
  String get librarySavedEmptyHighlights =>
      'No highlights yet. Select text in an article to highlight it.';

  @override
  String get librarySavedEmptyHistory => 'No reading history yet.';

  @override
  String get librarySavedClearHistory => 'Clear history';

  @override
  String get librarySavedClearHistoryConfirm =>
      'Clear your reading history? This cannot be undone.';

  @override
  String get librarySavedCleared => 'Reading history cleared.';

  @override
  String get libraryColourYellow => 'Yellow';

  @override
  String get libraryColourGreen => 'Green';

  @override
  String get libraryColourBlue => 'Blue';

  @override
  String get libraryColourPink => 'Pink';

  @override
  String get errTheNameIsInvalid =>
      'Enter a name between 2 and 120 characters.';

  @override
  String get errYourProfileCouldNotBeFound =>
      'Your profile could not be found.';

  @override
  String get errYouAreTheLastActivePartner =>
      'You are the last active partner. Add another partner before deleting your account.';

  @override
  String get errYouAreThePlatformOwner =>
      'You are the platform owner. Transfer ownership before deleting your account.';

  @override
  String get errUnableToUpdateYourAccount =>
      'Unable to update your account. Please try again.';

  @override
  String get accountTitle => 'Account';

  @override
  String get accountProfileTitle => 'Edit profile';

  @override
  String get accountDisplayNameLabel => 'Display name';

  @override
  String get accountSave => 'Save';

  @override
  String get accountSaved => 'Profile saved.';

  @override
  String get accountSaveError =>
      'Unable to save your profile. Please try again.';

  @override
  String get accountPasswordTitle => 'Change password';

  @override
  String get accountNewPasswordLabel => 'New password';

  @override
  String get accountConfirmPasswordLabel => 'Confirm new password';

  @override
  String get accountChangePassword => 'Change password';

  @override
  String get accountPasswordChanged => 'Password changed.';

  @override
  String get accountPasswordMismatch => 'The two passwords do not match.';

  @override
  String get accountPasswordReauth =>
      'Sign in again before changing your password.';

  @override
  String get accountPasswordError =>
      'Unable to change your password. Please try again.';

  @override
  String get accountDangerTitle => 'Danger zone';

  @override
  String get accountDeleteAction => 'Delete account';

  @override
  String get accountDeleteTitle => 'Delete your account?';

  @override
  String get accountDeleteIntro =>
      'This permanently removes your sign-in and the personal data listed below. Read this carefully.';

  @override
  String get accountDeleteRemovesTitle => 'This removes';

  @override
  String get accountDeleteRemovesIdentity => 'Your sign-in and profile.';

  @override
  String get accountDeleteRemovesLibrary =>
      'Your saved articles, highlights and reading history.';

  @override
  String get accountDeleteRemovesFiles => 'File records and their metadata.';

  @override
  String get accountDeleteKeepsTitle => 'This does not remove';

  @override
  String get accountDeleteKeepsOthers =>
      'Files or records owned by other people in your organizations.';

  @override
  String get accountDeleteKeepsAudit =>
      'Redacted audit records; the actor reference is cleared.';

  @override
  String get accountDeleteConfirmLabel => 'Type DELETE to confirm';

  @override
  String get accountDeleteConfirmHint => 'DELETE';

  @override
  String get accountDeleteSubmit => 'Permanently delete my account';

  @override
  String get accountDeleteSuccess =>
      'Your account was deleted. Sign-in, profile, saved library data and your file records were removed. Stored file bytes are removed automatically, usually within a few minutes.';

  @override
  String get accountDeleteLastPartner =>
      'Add another active partner to this organization before deleting your account.';

  @override
  String get accountDeleteOwner =>
      'Transfer platform ownership before deleting your account.';

  @override
  String get accountDeleteGenericError =>
      'Unable to delete your account. Please try again.';

  @override
  String get accountDeleteInProgress => 'Deleting your account…';

  @override
  String get legalPrivacyTitle => 'Privacy Policy';

  @override
  String get legalTermsTitle => 'Terms of Service';

  @override
  String legalLastUpdated(Object date) {
    return 'Last updated: $date';
  }

  @override
  String get legalOperator => 'Operator';

  @override
  String get legalContact => 'Contact';

  @override
  String get legalGoverningLaw => 'Governing law';

  @override
  String get legalAcceptTerms => 'I have read and accept the';

  @override
  String get legalAcceptTermsHint =>
      'Both links open in this app and can be read before you agree.';

  @override
  String get legalContactNotConfigured =>
      'The operator has not provided contact details in this build.';

  @override
  String notificationsUnreadBadge(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count unread notifications',
      one: '1 unread notification',
      zero: 'No unread notifications',
    );
    return '$_temp0';
  }

  @override
  String get passwordShow => 'Show password';

  @override
  String get passwordHide => 'Hide password';

  @override
  String get accountDeleteKeepsStorage =>
      'Stored file bytes are removed by an automatic cleanup, usually within a few minutes.';

  @override
  String get conflictsDiscloseTitle => 'Conflict Disclosure';

  @override
  String get conflictsStepMatter => 'Matter';

  @override
  String get conflictsStepParties => 'Parties';

  @override
  String get conflictsStepAnalysis => 'Analysis';

  @override
  String get conflictsStepReview => 'Review';

  @override
  String conflictsStepOf(Object step) {
    return 'STEP $step OF 4';
  }

  @override
  String get conflictsIdentifyMatter => 'Identify Matter';

  @override
  String get conflictsIdentifyBody =>
      'Search by case ID, client name, or primary attorney to link this disclosure to an active record.';

  @override
  String get conflictsSearchMatters => 'Search matters...';

  @override
  String get conflictsRecentMatters => 'RECENT MATTERS';

  @override
  String conflictsLead(Object attorney) {
    return 'Lead: $attorney';
  }

  @override
  String get conflictsNextStep => 'Next Step';

  @override
  String get conflictsBack => 'Back';

  @override
  String get conflictsContinueReview => 'Continue to Review';

  @override
  String get conflictsSubmitDisclosure => 'Submit Disclosure';

  @override
  String get conflictsPartyIdentification => 'Party Identification';

  @override
  String get conflictsPartyBody =>
      'Identify all entities and individuals involved in the matter to ensure comprehensive conflict checking.';

  @override
  String get conflictsAddInvolvedParty => 'Add Involved Party';

  @override
  String get conflictsPartyName => 'Party Name';

  @override
  String get conflictsPartyNameHint => 'Enter a party name';

  @override
  String get conflictsPartyRole => 'Role';

  @override
  String get conflictsRoleAdverse => 'Adverse Party';

  @override
  String get conflictsRoleCoCounsel => 'Co-Counsel';

  @override
  String get conflictsRoleRelated => 'Related Entity';

  @override
  String get conflictsRoleWitness => 'Key Witness';

  @override
  String get conflictsPartyJurisdiction => 'Jurisdiction';

  @override
  String get conflictsPartyJurisdictionHint => 'Enter a jurisdiction';

  @override
  String get conflictsAddParty => 'Add Party';

  @override
  String conflictsIdentifiedParties(Object count) {
    return 'Identified Parties ($count)';
  }

  @override
  String get conflictsRemoveParty => 'Remove Party';

  @override
  String get conflictsAnalysisFindings => 'Analysis Findings';

  @override
  String get conflictsRiskAssessment => 'RISK ASSESSMENT';

  @override
  String get conflictsMatchFound => 'Match found — review required';

  @override
  String get conflictsNoMatches => 'No matches found';

  @override
  String get conflictsAnalysisSummary => 'Analysis Summary';

  @override
  String conflictsCheckedParties(Object matters, Object parties) {
    return 'Checked $parties parties against $matters matters.';
  }

  @override
  String get conflictsDirectMatch => 'Direct Match';

  @override
  String get conflictsIndirectLink => 'Indirect Link';

  @override
  String get conflictsViewDetails => 'View Details';

  @override
  String get conflictsNoConflicts =>
      'No potential conflicts found in the checked records.';

  @override
  String get conflictsRecommendation =>
      'Obtain a waiver or establish an ethical wall prior to onboarding.';

  @override
  String get conflictsFinalReview => 'Final Review';

  @override
  String get conflictsReviewBody =>
      'Please review the details below before submitting your disclosure.';

  @override
  String get conflictsEdit => 'Edit';

  @override
  String get conflictsMatterDetails => 'Matter Details';

  @override
  String get conflictsMatterType => 'Matter Type';

  @override
  String get conflictsDescription => 'Description';

  @override
  String get conflictsProposedResolution => 'Proposed Resolution';

  @override
  String get conflictsCertifyLabel => 'Certification of Accuracy';

  @override
  String get conflictsCertification =>
      'I certify that, to the best of my knowledge, the information provided in this disclosure is complete and accurate. I understand that failure to disclose relevant information may result in professional disciplinary action.';

  @override
  String get conflictsSubmitSuccess => 'Disclosure submitted.';

  @override
  String get conflictsCheckTitle => 'Conflict Check';

  @override
  String get conflictsCheckHeading => 'Check New Party or Entity';

  @override
  String get conflictsCheckBody =>
      'Search the firm\'s matters, documents, messages, and attorneys for associations with a party or entity.';

  @override
  String get conflictsCheckPlaceholder =>
      'Enter Entity Name, Case ID, or Individual...';

  @override
  String get conflictsFilterBy => 'FILTER BY:';

  @override
  String get conflictsFilterClient => 'Client';

  @override
  String get conflictsFilterAdverse => 'Adverse Party';

  @override
  String get conflictsFilterRelated => 'Related Entity';

  @override
  String get conflictsStartSearch => 'START SEARCH';

  @override
  String get conflictsRecentSearches => 'Recent Searches';

  @override
  String get conflictsClearHistory => 'Clear History';

  @override
  String get conflictsWatchlist => 'Watchlist';

  @override
  String get conflictsAddWatchlist => 'Add to watchlist';

  @override
  String conflictsSearchedAgo(Object time) {
    return 'Searched $time ago';
  }

  @override
  String get conflictsJustNow => 'just now';

  @override
  String conflictsMinutesAgo(Object count) {
    return '$count min';
  }

  @override
  String conflictsHoursAgo(Object count) {
    return '$count h';
  }

  @override
  String get conflictsConflictMarker => 'Conflict';

  @override
  String get conflictsNoResults => 'No results yet. Start a search above.';

  @override
  String get conflictsActionRequired => 'ACTION REQUIRED';

  @override
  String get conflictsResolution => 'Conflict Resolution';

  @override
  String conflictsActionBody(Object id) {
    return 'Choose a procedure for the conflict alert on matter $id.';
  }

  @override
  String conflictsEstTime(Object time) {
    return 'Est. $time';
  }

  @override
  String get conflictsInitiateWall => 'Initiate Ethical Wall';

  @override
  String get conflictsRequestWaiver => 'Request Waiver';

  @override
  String get conflictsEscalatePartner => 'Escalate to Partner';

  @override
  String get conflictsFileDisclosure => 'File Regulatory Disclosure';

  @override
  String get conflictsSelectProcedure => 'SELECT PROCEDURE';

  @override
  String get conflictsWallDisabled =>
      'Requires the ethical-wall feature (not in this build)';

  @override
  String get conflictsFilingDisabled =>
      'Requires the filings feature (not in this build)';

  @override
  String get conflictsCancel => 'CANCEL';

  @override
  String get conflictsSummaryHighOpen => 'High-severity open';

  @override
  String get conflictsSummaryInvestigations => 'Open investigations';

  @override
  String get conflictsSummaryCleared => 'Cleared';

  @override
  String get conflictsCheckEntry => 'Conflict check';

  @override
  String get conflictsNewDisclosure => 'New disclosure';

  @override
  String get alertTakeAction => 'Take action';

  @override
  String get conflictWaiversTitle => 'Conflict Waiver Status';

  @override
  String get conflictWaiversBody =>
      'Monitor and track the lifecycle of active conflict of interest waivers.';

  @override
  String get conflictWaiversFilterAll => 'All';

  @override
  String get conflictWaiverApproved => 'Approved';

  @override
  String get conflictWaiverUnderReview => 'Under Review';

  @override
  String get conflictWaiverActionRequired => 'Action Required';

  @override
  String get conflictWaiverSubmitted => 'Submitted';

  @override
  String get conflictWaiverLastAction => 'Last action';

  @override
  String conflictWaiversShowing(int shown, int total) {
    return 'Showing $shown of $total active waivers';
  }

  @override
  String get conflictWaiversEmpty => 'No waivers match this filter.';

  @override
  String get conflictWaiversLoadError => 'Could not load conflict waivers.';

  @override
  String get conflictWaiversDemoNote =>
      'Demo data — waiver requests are local-only.';

  @override
  String get conflictWaiversLink => 'Waivers';

  @override
  String get conflictWaiverRequestTitle => 'Request Conflict Waiver';

  @override
  String get conflictWaiverRequestBody =>
      'Prepare a formal waiver justification for submission to the Ethics Committee regarding the detected relationship.';

  @override
  String get conflictWaiverEntityLabel => 'Entity Under Review';

  @override
  String get conflictWaiverConflictDetected => 'Conflict detected';

  @override
  String get conflictWaiverMatterRef => 'Matter reference';

  @override
  String get conflictWaiverAssignedPartner => 'Assigned partner';

  @override
  String get conflictWaiverDetectionDate => 'Detection date';

  @override
  String get conflictWaiverJustificationLabel => 'Justification for waiver';

  @override
  String get conflictWaiverJustificationHint =>
      'Minimum 500 characters recommended for expedited review.';

  @override
  String get conflictWaiverJustificationTooShort =>
      'Please provide at least 50 characters.';

  @override
  String get conflictWaiverUrgentTitle => 'Urgent review';

  @override
  String get conflictWaiverUrgentBody => 'Requires Managing Partner sign-off';

  @override
  String get conflictWaiverDocumentsTitle => 'Supporting documents';

  @override
  String get conflictWaiverDocumentsDemo =>
      'Document upload arrives with the server slice; the demo attaches one analysis report.';

  @override
  String get conflictWaiverSubmit => 'Submit for approval';

  @override
  String get conflictWaiverAffirmation =>
      'By submitting, you affirm that the representations in this request are accurate.';

  @override
  String get conflictWaiverSubmitFailed =>
      'The waiver request could not be submitted.';

  @override
  String get conflictWaiverNewRequest => 'New waiver request';

  @override
  String get conflictWaiverReviewTitle => 'Waiver review';

  @override
  String get conflictWaiverEntityIdentity => 'Entity identity';

  @override
  String get conflictWaiverClientId => 'Client ID';

  @override
  String get conflictWaiverIndustry => 'Industry';

  @override
  String get conflictWaiverJurisdiction => 'Jurisdiction';

  @override
  String get conflictWaiverCurrentStatus => 'Current status';

  @override
  String get conflictWaiverAttachedDocs => 'Attached documents';

  @override
  String get conflictWaiverExecutiveSummary => 'Executive summary';

  @override
  String get conflictWaiverRequestId => 'Request ID';

  @override
  String get conflictWaiverSubmittedBy => 'Submitted by';

  @override
  String get conflictWaiverConflictDetectedTitle => 'Conflict detected';

  @override
  String get conflictWaiverProposedSafeguard => 'Proposed safeguard';

  @override
  String get conflictWaiverJustificationSection =>
      'Attorney justification & analysis';

  @override
  String get conflictWaiverApprovalHistory => 'Approval history';

  @override
  String get conflictWaiverApprove => 'Approve waiver';

  @override
  String get conflictWaiverRequestInfo => 'Request more information';

  @override
  String get conflictWaiverReviewLoadError => 'Could not load this waiver.';

  @override
  String get conflictWaiverNotFound => 'Waiver not found.';

  @override
  String get conflictWaiverDecisionFailed => 'The decision could not be saved.';

  @override
  String get conflictResolutionTitle => 'Conflict Resolution Overview';

  @override
  String get conflictResolutionNewSearch => 'New conflict search';

  @override
  String get conflictResolutionHighRisk => 'High risk conflicts';

  @override
  String get conflictResolutionHighRiskBody =>
      'Requiring immediate partner review.';

  @override
  String get conflictResolutionInvestigations => 'Active investigations';

  @override
  String get conflictResolutionInvestigationsBody =>
      'Mid-level materiality checks pending.';

  @override
  String get conflictResolutionClearance => 'Administrative clearance';

  @override
  String get conflictResolutionClearanceBody =>
      'Routine conflicts awaiting sign-off.';

  @override
  String get conflictResolutionQueue => 'Resolution queue';

  @override
  String get conflictResolutionAssignedTo => 'Assigned to';

  @override
  String get conflictResolutionDeadline => 'Deadline';

  @override
  String get conflictResolutionMateriality => 'Materiality';

  @override
  String get conflictResolutionStatus => 'Status';

  @override
  String get conflictResolutionRisk => 'Risk';

  @override
  String get conflictResolutionInitiateWaiver => 'Initiate waiver';

  @override
  String get conflictResolutionDetails => 'Details';

  @override
  String get conflictResolutionAssignInvestigator => 'Assign investigator';

  @override
  String get conflictResolutionMarkCleared => 'Mark as cleared';

  @override
  String get conflictResolutionHistory => 'Resolution history';

  @override
  String get conflictResolutionViewArchive => 'View full archive';

  @override
  String get conflictResolutionActionDemo =>
      'Demo only — this action lands with the server slice.';

  @override
  String get conflictResolutionPriorityNeedsWaiver => 'Needs waiver';

  @override
  String get conflictResolutionPriorityInvestigation =>
      'Investigation required';

  @override
  String get conflictResolutionPriorityEthicalWall => 'Ethical wall pending';

  @override
  String get conflictResolutionClearedAgo => 'Cleared • 2 hours ago';

  @override
  String get conflictResolutionWallAgo => 'Wall active • 5 hours ago';

  @override
  String get conflictResolutionWithdrawnAgo => 'Conflict withdrawn • yesterday';

  @override
  String get conflictResolutionLoadError =>
      'The resolution overview could not be loaded.';

  @override
  String get conflictDashboardTitle => 'Executive dashboard';

  @override
  String get conflictDashboardSubtitle =>
      'Strategic overview of firm-wide ethical compliance.';

  @override
  String get conflictDashboardGenerateReport => 'Generate report';

  @override
  String get conflictDashboardNewMatter => 'New matter';

  @override
  String get conflictDashboardActiveConflicts => 'Active conflicts';

  @override
  String get conflictDashboardPendingWaivers => 'Pending waivers';

  @override
  String get conflictDashboardPendingWaiversBody => 'Awaiting sign-off';

  @override
  String get conflictDashboardEscalated => 'Escalated matters';

  @override
  String get conflictDashboardEscalatedBody => 'Partner review';

  @override
  String get conflictDashboardClearedToday => 'Cleared today';

  @override
  String get conflictDashboardQueue => 'Priority resolution queue';

  @override
  String get conflictDashboardViewAll => 'View all';

  @override
  String get conflictDashboardMatter => 'Matter';

  @override
  String conflictDashboardDaysPending(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count days pending',
      one: '1 day pending',
    );
    return '$_temp0';
  }

  @override
  String get conflictDashboardReview => 'Review';

  @override
  String get conflictDashboardRiskHigh => 'High risk';

  @override
  String get conflictDashboardRiskMedium => 'Medium risk';

  @override
  String get conflictDashboardRiskLow => 'Low risk';

  @override
  String get conflictDashboardRecentWalls => 'Recent ethical walls';

  @override
  String get conflictDashboardWallsBody =>
      'Information barriers established in the last 7 days.';

  @override
  String get conflictDashboardBarrier => 'Barrier:';

  @override
  String get conflictDashboardLead => 'Lead';

  @override
  String get conflictDashboardRiskByDept => 'Risk by department';

  @override
  String get conflictDashboardVelocity => 'Resolution velocity';

  @override
  String get conflictDashboardVelocityBody =>
      'Average days to clear conflict per quarter';

  @override
  String get conflictDashboardCurrentAvg => 'Current average';

  @override
  String get conflictDashboardDays => 'days';

  @override
  String get conflictDashboardPolicy => 'Policy updates available';

  @override
  String get conflictDashboardReviewChanges => 'Review changes';

  @override
  String get conflictDashboardActionDemo =>
      'Demo only — this action lands with the server slice.';

  @override
  String get conflictDashboardLoadError => 'The dashboard could not be loaded.';

  @override
  String get conflictActionTitle => 'Conflict resolution';

  @override
  String get conflictActionRequired => 'Action required';

  @override
  String get conflictActionBody =>
      'A potential conflict of interest has been identified in matter #892-A. Please select the appropriate procedural action below to mitigate risk and ensure compliance.';

  @override
  String get conflictActionSelect => 'Select procedure';

  @override
  String get conflictActionCancel => 'Cancel';

  @override
  String get conflictActionEthicalWall => 'Initiate ethical wall';

  @override
  String get conflictActionEthicalWallEta => 'Est. 24-48h';

  @override
  String get conflictActionEthicalWallBody =>
      'Establish an information barrier between specific attorneys or practice groups; document access is restricted and communications are logged.';

  @override
  String get conflictActionWaiver => 'Request waiver';

  @override
  String get conflictActionWaiverEta => 'Est. 3-5 days';

  @override
  String get conflictActionWaiverBody =>
      'Draft and route a formal conflict waiver to affected clients; requires client signature and partner approval.';

  @override
  String get conflictActionEscalate => 'Escalate to partner';

  @override
  String get conflictActionEscalateEta => 'Est. 12-24h';

  @override
  String get conflictActionEscalateBody =>
      'Route this potential conflict directly to the supervising partner and ethics committee for review and determination.';

  @override
  String get conflictActionDisclosure => 'File regulatory disclosure';

  @override
  String get conflictActionDisclosureEta => 'Est. 7-14 days';

  @override
  String get conflictActionDisclosureBody =>
      'Prepare external disclosures for regulatory bodies; this triggers compliance workflows and external audit logging.';

  @override
  String get conflictActionDemo =>
      'Demo only — this procedure lands with the server slice.';

  @override
  String get conflictActionEntry => 'Take action';

  @override
  String get conflictWallStep => 'Step 04: Ethical wall deployment';

  @override
  String get conflictWallTitle => 'Configure information barrier';

  @override
  String get conflictWallBody =>
      'Establish a formal ethical wall to prevent the flow of sensitive information between conflicted parties and ensure compliance with regulatory standards.';

  @override
  String get conflictWallMatter => 'Matter identification';

  @override
  String get conflictWallClientEntity => 'Client entity';

  @override
  String get conflictWallActiveConflict =>
      'Active conflict: adverse party representation';

  @override
  String get conflictWallAdminOverride => 'Administrative override req.';

  @override
  String get conflictWallScope => 'Define barrier scope';

  @override
  String get conflictWallScopeBody =>
      'Identify departments or individuals to be isolated from this matter.';

  @override
  String get conflictWallBlockedAreas => 'Blocked practice areas';

  @override
  String get conflictWallAreaMergers => 'Mergers & Acq.';

  @override
  String get conflictWallAreaLitigation => 'Litigation';

  @override
  String get conflictWallAreaIp => 'Intellectual Prop.';

  @override
  String get conflictWallAreaTax => 'Taxation';

  @override
  String get conflictWallIsolation => 'Targeted professional isolation';

  @override
  String get conflictWallBlock => 'Block';

  @override
  String get conflictWallBlocked => 'Blocked';

  @override
  String get conflictWallAddIndividual => 'Add individual';

  @override
  String get conflictWallProtocols => 'Security protocols';

  @override
  String get conflictWallProtocolDocs => 'Restrict document access';

  @override
  String get conflictWallProtocolDocsBody =>
      'Immediate lockdown of iManage and SharePoint folders.';

  @override
  String get conflictWallProtocolCalendar => 'Disable shared calendar';

  @override
  String get conflictWallProtocolCalendarBody =>
      'Block visibility of matter-related meeting schedules.';

  @override
  String get conflictWallProtocolEmail => 'Email monitoring';

  @override
  String get conflictWallProtocolEmailBody =>
      'Automated lexical scanning for matter keywords.';

  @override
  String get conflictWallProtocolPhysical => 'Physical office separation';

  @override
  String get conflictWallProtocolPhysicalBody =>
      'Restricted badge access to designated floors.';

  @override
  String get conflictWallQuote =>
      'The information barrier must be robust enough to withstand regulatory audit. Any breach will trigger an immediate compliance incident.';

  @override
  String get conflictWallQuoteBy => '— Chief Compliance Officer';

  @override
  String get conflictWallWorkflow => 'Workflow status';

  @override
  String get conflictWallWorkflowDetected => 'Conflict detected';

  @override
  String get conflictWallWorkflowReviewed => 'Mitigation reviewed';

  @override
  String get conflictWallWorkflowConfig => 'Wall configuration';

  @override
  String get conflictWallWorkflowPending => 'Pending deploy';

  @override
  String get conflictWallConfigStatus => 'Configuration status';

  @override
  String get conflictWallConfigValid => 'Valid & audit-ready';

  @override
  String get conflictWallSaveDraft => 'Save draft';

  @override
  String get conflictWallDeploy => 'Acknowledge & deploy';

  @override
  String get conflictWallDeployTitle => 'Deploy ethical wall?';

  @override
  String get conflictWallDeployBody =>
      'This establishes the barrier and records the deployment in the audit trail.';

  @override
  String get conflictWallDeployConfirm => 'Deploy';

  @override
  String get conflictWallDeployed => 'Ethical wall deployed (demo).';

  @override
  String get conflictWallDemo =>
      'Demo only — this action lands with the server slice.';

  @override
  String get conflictAnalyticsTitle => 'Conflict analytics';

  @override
  String get conflictAnalyticsOverview => 'Q3 conflict clearance overview';

  @override
  String get conflictAnalyticsCritical => 'Critical conflicts identified';

  @override
  String get conflictAnalyticsFromLastWeek => 'from last week';

  @override
  String get conflictAnalyticsPending => 'Pending clearance';

  @override
  String get conflictAnalyticsTurnaround => 'Average turnaround: 2.4 days';

  @override
  String get conflictAnalyticsCleared => 'Cleared matters (MTD)';

  @override
  String get conflictAnalyticsVsLastQuarter => 'vs last quarter';

  @override
  String get conflictAnalyticsRiskByArea => 'Risk by practice area';

  @override
  String get conflictAnalyticsGlobalRisk => 'Global jurisdictional risk';

  @override
  String get conflictAnalyticsViewMap => 'View map';

  @override
  String get conflictAnalyticsFlagged => 'Recent flagged entities';

  @override
  String get conflictAnalyticsDetails => 'Details';

  @override
  String get conflictAnalyticsRiskCritical => 'Critical';

  @override
  String get conflictAnalyticsRiskElevated => 'Elevated';

  @override
  String get conflictAnalyticsRiskStandard => 'Standard';

  @override
  String get conflictAnalyticsStatusWaiverPending => 'Waiver pending';

  @override
  String get conflictAnalyticsStatusUnderReview => 'Under review';

  @override
  String get conflictAnalyticsStatusCleared => 'Cleared (auto)';

  @override
  String get conflictAnalyticsDemo =>
      'Demo only — this action lands with the server slice.';

  @override
  String get conflictAnalyticsLoadError =>
      'The analytics report could not be loaded.';

  @override
  String get conflictSummaryTitle => 'Executive summary';

  @override
  String get conflictSummaryPeriod => 'Q3 2023 overview';

  @override
  String get conflictSummaryTotalChecked => 'Total conflicts checked';

  @override
  String get conflictSummaryAvgRisk => 'Average risk score';

  @override
  String get conflictSummaryRiskModerate => 'Moderate';

  @override
  String get conflictSummaryWaiverRate => 'Waiver approval rate';

  @override
  String get conflictSummaryNarrative => 'Executive narrative';

  @override
  String get conflictSummaryNarrativeBody =>
      'Analysis of Q3 conflict vectors indicates a stable domestic environment, heavily offset by elevated risk detected in cross-border M&A transactions.';

  @override
  String get conflictSummaryQuote =>
      'The integration of legacy European subsidiaries has triggered multiple lateral ethical wall deployments, requiring immediate compliance review.';

  @override
  String get conflictSummaryQuoteBy => '— Office of the General Counsel';

  @override
  String get conflictSummaryBriefing => 'View full briefing';

  @override
  String get conflictSummaryRiskByArea => 'Risk by practice area';

  @override
  String get conflictSummaryDensity => 'Global conflict density';

  @override
  String get conflictSummaryExport => 'Export PDF';

  @override
  String get conflictSummaryDemo =>
      'Demo only — this action lands with the server slice.';

  @override
  String get conflictSummaryLoadError =>
      'The executive summary could not be loaded.';

  @override
  String get conflictSummaryRiskHigh => 'High risk';

  @override
  String get conflictSummaryRiskElevated => 'Elevated';

  @override
  String get conflictSummaryRiskLow => 'Low';

  @override
  String get conflictWallAuditTitle => 'Ethical wall audit';

  @override
  String get conflictWallAuditDetailed => 'Detailed view';

  @override
  String get conflictWallAuditExport => 'Export report';

  @override
  String get conflictWallAuditIntegrity => 'Wall integrity score';

  @override
  String get conflictWallAuditCompliant => 'Compliant';

  @override
  String get conflictWallAuditIntegrityBody =>
      'Overall effectiveness of information barriers across all active matters based on recent automated scans.';

  @override
  String get conflictWallAuditBarriers => 'Active information barriers';

  @override
  String conflictWallAuditIntactDays(int days) {
    return 'Intact (${days}d)';
  }

  @override
  String conflictWallAuditReviewDays(int days) {
    return 'Review (${days}d)';
  }

  @override
  String get conflictWallAuditViewAllWalls => 'View all active walls';

  @override
  String get conflictWallAuditFeed => 'Live audit feed';

  @override
  String get conflictWallAuditScan => 'System scan completed';

  @override
  String get conflictWallAuditDenied => 'Access request flagged';

  @override
  String get conflictWallAuditOnboard => 'Personnel onboarded to wall';

  @override
  String get conflictWallAuditScreened => 'Highly screened professionals';

  @override
  String get conflictWallAuditScreenedBody =>
      'Individuals operating under multiple active walls';

  @override
  String conflictWallAuditActiveWalls(int count) {
    return '$count active walls';
  }

  @override
  String get conflictWallAuditRegistry => 'View full registry';

  @override
  String get conflictWallAuditDemo =>
      'Demo only — this action lands with the server slice.';

  @override
  String get conflictWallAuditLoadError =>
      'The wall audit could not be loaded.';

  @override
  String get conflictRiskTitle => 'Risk dashboard';

  @override
  String get conflictRiskKpiWaivers => 'Active waivers';

  @override
  String get conflictRiskKpiPending => 'Pending reviews';

  @override
  String get conflictRiskKpiConflicts => 'Direct conflicts found';

  @override
  String get conflictRiskImmediate => 'Immediate action required';

  @override
  String get conflictRiskDistribution => 'Risk distribution';

  @override
  String get conflictRiskDistributionBody =>
      'Cross-practice area analysis of identified liabilities.';

  @override
  String get conflictRiskGenerate => 'Generate report';

  @override
  String conflictRiskVolatility(int percent) {
    return '$percent% volatility';
  }

  @override
  String get conflictRiskPipeline => 'Waiver pipeline';

  @override
  String get conflictRiskDrafting => 'Drafting';

  @override
  String get conflictRiskLegalReview => 'Legal review';

  @override
  String get conflictRiskSignature => 'Signature';

  @override
  String get conflictRiskFiled => 'Filed';

  @override
  String get conflictRiskQuote =>
      'Current waiver processing time has decreased by 14% since the last audit cycle. We recommend prioritizing the \'AeroDynamics\' conflict waiver before the Friday close.';

  @override
  String get conflictRiskQuoteBy => '— Compliance Director Justification';

  @override
  String get conflictRiskAlerts => 'Priority alerts';

  @override
  String get conflictRiskViewFeed => 'View full feed';

  @override
  String get conflictRiskQuarterly => 'Quarterly review';

  @override
  String get conflictRiskQuarterlyBody =>
      'Deep dive into enterprise-wide conflict resolutions and liability management.';

  @override
  String get conflictRiskOpenDossier => 'Open dossier';

  @override
  String get conflictRiskDocuments => 'Recent case documents';

  @override
  String get conflictRiskDemo =>
      'Demo only — this action lands with the server slice.';

  @override
  String get conflictRiskLoadError => 'The risk dashboard could not be loaded.';

  @override
  String get conflictResearchTitle => 'Research browser';

  @override
  String get conflictResearchSubtitle =>
      'Refined search for regulatory compliance and case law.';

  @override
  String get conflictResearchExport => 'Export results';

  @override
  String get conflictResearchSaved => 'Saved searches';

  @override
  String get conflictResearchFederal => 'Federal statutes';

  @override
  String get conflictResearchState => 'State case law';

  @override
  String get conflictResearchSecondary => 'Secondary sources';

  @override
  String get conflictResearchDateRange => 'Date range';

  @override
  String get conflictResearchLast12 => 'Last 12 months';

  @override
  String get conflictResearchJurisdiction => 'Jurisdiction';

  @override
  String conflictResearchMatch(int percent) {
    return '$percent% match';
  }

  @override
  String conflictResearchPage(int page, int total) {
    return 'Page $page of $total';
  }

  @override
  String get conflictResearchSearchHint =>
      'Search statutes, case law and sources';

  @override
  String get conflictResearchSummarize => 'AI summarize results';

  @override
  String get conflictResearchHistory => 'History';

  @override
  String get conflictResearchSavedItems => 'Saved';

  @override
  String get conflictResearchProjects => 'Projects';

  @override
  String get conflictResearchDrafts => 'Drafts';

  @override
  String get conflictResearchNoResults => 'No results match this search.';

  @override
  String get conflictResearchDemo =>
      'Demo only — this action lands with the server slice.';

  @override
  String get conflictResearchLoadError =>
      'The research browser could not be loaded.';

  @override
  String get conflictCitationTitle => 'Citation manager';

  @override
  String get conflictCitationExport => 'Export table';

  @override
  String get conflictCitationAdd => 'Add citation';

  @override
  String get conflictCitationSearchHint => 'Search citations';

  @override
  String get conflictCitationAllAuthority => 'All authority levels';

  @override
  String get conflictCitationSupreme => 'Supreme Court';

  @override
  String get conflictCitationAppellate => 'Appellate';

  @override
  String get conflictCitationDistrict => 'District';

  @override
  String get conflictCitationAllSignals => 'All signals';

  @override
  String get conflictCitationPositive => 'Positive';

  @override
  String get conflictCitationWarning => 'Warning';

  @override
  String get conflictCitationNegative => 'Negative';

  @override
  String conflictCitationEntries(int count) {
    return '$count entries';
  }

  @override
  String conflictCitationShowing(int shown, int total, String matter) {
    return 'Showing $shown of $total citations for matter \'$matter\'';
  }

  @override
  String get conflictCitationNoResults => 'No citations match these filters.';

  @override
  String get conflictCitationViewText => 'View full text';

  @override
  String get conflictCitationDemo =>
      'Demo only — this action lands with the server slice.';

  @override
  String get conflictCitationLoadError =>
      'The citation manager could not be loaded.';

  @override
  String get conflictDraftTitle => 'Draft workspace';

  @override
  String get conflictDraftCheck => 'Check for citations';

  @override
  String get conflictDraftSave => 'Save draft';

  @override
  String get conflictDraftPlaintiffLabel => 'Plaintiff,';

  @override
  String get conflictDraftVersus => 'v.';

  @override
  String get conflictDraftDefendantLabel => 'Defendant.';

  @override
  String conflictDraftCaseNumber(String caseNo) {
    return 'Case No. $caseNo';
  }

  @override
  String get conflictDraftPlaceholder =>
      'Continue drafting legal argument here...';

  @override
  String conflictDraftWordCount(int count) {
    return 'Word count: $count words';
  }

  @override
  String get conflictDraftSynced => 'Synced to cloud';

  @override
  String get conflictDraftAiResearch => 'AI citation research';

  @override
  String get conflictDraftManualSearch => 'Manual citation search';

  @override
  String get conflictDraftDemo =>
      'Demo only — this action lands with the server slice.';

  @override
  String get conflictDraftLoadError =>
      'The draft workspace could not be loaded.';

  @override
  String get conflictSharedTitle => 'Shared case workspace';

  @override
  String get conflictSharedNewFiling => 'New filing';

  @override
  String get conflictSharedSettings => 'Matter settings';

  @override
  String get conflictSharedDocuments => 'Shared documents';

  @override
  String get conflictSharedViewAll => 'View all files';

  @override
  String get conflictSharedStatusDrafting => 'Drafting';

  @override
  String get conflictSharedStatusFiled => 'Filed';

  @override
  String get conflictSharedStatusReview => 'Review';

  @override
  String get conflictSharedProgression => 'Matter progression';

  @override
  String get conflictSharedTeam => 'Team presence';

  @override
  String get conflictSharedActivity => 'Activity feed';

  @override
  String get conflictSharedDemo =>
      'Demo only — this action lands with the server slice.';

  @override
  String get conflictSharedLoadError =>
      'The shared workspace could not be loaded.';

  @override
  String get conflictMapTitle => 'Global compliance map';

  @override
  String get conflictMapRiskElevated => 'Elevated';

  @override
  String get conflictMapRiskModerate => 'Moderate';

  @override
  String get conflictMapRiskStandard => 'Standard';

  @override
  String get conflictMapRegulator => 'Regulator';

  @override
  String get conflictMapStatute => 'Primary statute';

  @override
  String get conflictMapMatters => 'Active global matters';

  @override
  String get conflictMapViewAll => 'View all';

  @override
  String get conflictMapActionReq => 'Action required';

  @override
  String get conflictMapInReview => 'In review';

  @override
  String get conflictMapExport => 'Export global risk report';

  @override
  String get conflictMapDemo =>
      'Demo only — this action lands with the server slice.';

  @override
  String get conflictMapLoadError => 'The compliance map could not be loaded.';

  @override
  String get conflictFilingTitle => 'Filing submission';

  @override
  String get conflictFilingTargetAgency => 'Target agency';

  @override
  String get conflictFilingSaveDraft => 'Save draft';

  @override
  String get conflictFilingSubmit => 'Submit for review';

  @override
  String get conflictFilingAttachments => 'Required attachments';

  @override
  String conflictFilingUploaded(int done, int total) {
    return '$done of $total uploaded';
  }

  @override
  String get conflictFilingUploadHint =>
      'Click to browse or drag and drop files';

  @override
  String get conflictFilingComments => 'Comments/justification';

  @override
  String get conflictFilingCommentsNote =>
      'Comments will be visible to the legal review team only.';

  @override
  String get conflictFilingChecklist => 'Submission checklist';

  @override
  String get conflictFilingHealth => 'Filing health';

  @override
  String get conflictFilingScore => 'Automated compliance score';

  @override
  String get conflictFilingMissing => '1 missing required attachment';

  @override
  String get conflictFilingDemo =>
      'Demo only — this action lands with the server slice.';

  @override
  String get conflictFilingLoadError =>
      'The filing workspace could not be loaded.';

  @override
  String get conflictFilingsTitle => 'Regulatory filings';

  @override
  String get conflictFilingsSubtitle =>
      'Monitor and manage institutional regulatory submissions across global jurisdictions.';

  @override
  String get conflictFilingsNew => 'New filing';

  @override
  String get conflictFilingsPending => 'Pending';

  @override
  String get conflictFilingsActionRequired => 'Action required';

  @override
  String get conflictFilingsCompleted => 'Completed (monthly)';

  @override
  String get conflictFilingsAllAgencies => 'All agencies';

  @override
  String get conflictFilingsLatest => 'Latest submissions';

  @override
  String get conflictFilingsDueSoonest => 'Due soonest';

  @override
  String get conflictFilingsUrgent => 'Urgent only';

  @override
  String get conflictFilingsFlagged => 'Flagged';

  @override
  String get conflictFilingsInProgress => 'In progress';

  @override
  String get conflictFilingsSubmitted => 'Submitted';

  @override
  String conflictFilingsShowing(int shown, int total) {
    return 'Showing $shown of $total filings';
  }

  @override
  String get conflictFilingsPrevious => 'Previous page';

  @override
  String get conflictFilingsNext => 'Next page';

  @override
  String get conflictFilingsMore => 'Filing actions';

  @override
  String get conflictFilingsDue => 'Due';

  @override
  String get conflictFilingsEmpty => 'No filings match these filters.';

  @override
  String get conflictFilingsDemo =>
      'Demo only — this action lands with the server slice.';

  @override
  String get conflictFilingsLoadError =>
      'The filings dashboard could not be loaded.';

  @override
  String get conflictAdvTitle => 'Advanced analytics';

  @override
  String get conflictAdvSubtitle =>
      'High-level diagnostics of firm-wide efficiency and realization.';

  @override
  String get conflictAdvMonthly => 'Monthly';

  @override
  String get conflictAdvQuarterly => 'Quarterly';

  @override
  String get conflictAdvResolution => 'Avg case resolution';

  @override
  String conflictAdvDays(int count) {
    return '$count days';
  }

  @override
  String get conflictAdvRealization => 'Billable realization';

  @override
  String get conflictAdvMatters => 'Active matters';

  @override
  String get conflictAdvStable => 'Stable';

  @override
  String get conflictAdvRevenueYtd => 'YTD revenue growth';

  @override
  String get conflictAdvRevenueQuarter => 'Quarterly revenue growth';

  @override
  String get conflictAdvInvoiced => 'Invoiced matters';

  @override
  String get conflictAdvRetainer => 'Retainer funds';

  @override
  String get conflictAdvDownload => 'Download financial statement';

  @override
  String get conflictAdvDistribution => 'Practice area distribution';

  @override
  String conflictAdvActiveAreas(int count) {
    return '$count active areas';
  }

  @override
  String get conflictAdvLead => 'Lead efficiency';

  @override
  String get conflictAdvViewReport => 'View report';

  @override
  String get conflictAdvDemo =>
      'Demo only — this action lands with the server slice.';

  @override
  String get conflictAdvLoadError =>
      'The analytics overview could not be loaded.';

  @override
  String get conflictPortfolioTitle => 'Case management';

  @override
  String get conflictPortfolioSubtitle => 'Portfolio overview';

  @override
  String get conflictPortfolioActive => 'Active cases';

  @override
  String get conflictPortfolioPending => 'Pending actions';

  @override
  String get conflictPortfolioHearings => 'Upcoming hearings';

  @override
  String get conflictPortfolioTasks => 'Priority tasks';

  @override
  String get conflictPortfolioViewAll => 'View all';

  @override
  String get conflictPortfolioFilings => 'Recent filings';

  @override
  String get conflictPortfolioQuick => 'Quick actions';

  @override
  String get conflictPortfolioNewCase => 'New case';

  @override
  String get conflictPortfolioUpload => 'Upload';

  @override
  String get conflictPortfolioSchedule => 'Schedule meeting';

  @override
  String get conflictPortfolioLibrary => 'Library access';

  @override
  String get conflictPortfolioLibraryBody =>
      'Explore over 2.4 million case precedents and statutes.';

  @override
  String get conflictPortfolioGoLibrary => 'Go to library';

  @override
  String get conflictPortfolioNextHearing => 'Next hearing';

  @override
  String get conflictPortfolioPrepare => 'Prepare documents';

  @override
  String get conflictPortfolioUrgent => 'Urgent';

  @override
  String get conflictPortfolioHigh => 'High';

  @override
  String get conflictPortfolioMedium => 'Medium';

  @override
  String get conflictPortfolioDemo =>
      'Demo only — this action lands with the server slice.';

  @override
  String get conflictPortfolioLoadError =>
      'The case portfolio could not be loaded.';

  @override
  String get conflictAuditTitle => 'Compliance audit trail';

  @override
  String get conflictAuditQuote =>
      'Maintaining a rigorous, transparent record of all conflict determinations and waiver protocols ensures the firm\'s adherence to the highest regulatory standards.';

  @override
  String get conflictAuditQuoteSource => '— Legal Operations Manual, Sec. 4.2';

  @override
  String get conflictAuditExport => 'Export PDF';

  @override
  String get conflictAuditEvents => 'Total events (24h)';

  @override
  String get conflictAuditWaivers => 'Waiver approvals';

  @override
  String get conflictAuditFlagged => 'Flagged conflicts';

  @override
  String get conflictAuditOverrides => 'System overrides';

  @override
  String get conflictAuditAll => 'All';

  @override
  String get conflictAuditVerified => 'Verified';

  @override
  String get conflictAuditFlaggedStatus => 'Flagged';

  @override
  String get conflictAuditOverridden => 'Overridden';

  @override
  String get conflictAuditEmpty => 'No entries match this status.';

  @override
  String conflictAuditShowing(int total) {
    return 'Showing 4 of $total entries';
  }

  @override
  String get conflictAuditSpotlight => 'Integrity spotlight';

  @override
  String get conflictAuditSystemStatus => 'All nodes operational';

  @override
  String get conflictAuditSync => 'Last synchronized: 3 minutes ago';

  @override
  String get conflictAuditIso => 'ISO 27001';

  @override
  String get conflictAuditNotice =>
      'This audit log is immutable and generated in accordance with FINRA Rule 3110 and SEC Rule 17a-4. All timestamps are captured at the point of database commitment.';

  @override
  String get conflictAuditMatter => 'Matter';

  @override
  String get conflictAuditImmutable =>
      'This entry is immutable and cannot be edited.';

  @override
  String get conflictAuditDetails => 'Entry details';

  @override
  String get conflictAuditDemo =>
      'Demo only — this action lands with the server slice.';

  @override
  String get conflictAuditLoadError => 'The audit trail could not be loaded.';

  @override
  String get conflictNotifyTitle => 'Partner notifications';

  @override
  String get conflictNotifySubtitle =>
      'Configure alerts for high-stakes compliance mandates, crucial case developments, and practice operations management.';

  @override
  String get conflictNotifyQuiet => 'Global quiet mode';

  @override
  String get conflictNotifyQuietBody =>
      'Silence all non-critical alerts across all practice devices immediately.';

  @override
  String get conflictNotifyGroupCompliance => 'Critical compliance';

  @override
  String get conflictNotifyGroupCase => 'Case intelligence';

  @override
  String get conflictNotifyGroupPractice => 'Practice management';

  @override
  String get conflictNotifyConflictAlerts => 'Conflict alerts';

  @override
  String get conflictNotifyConflictAlertsBody =>
      'Real-time alerts when new potential client conflicts are detected within the firm database.';

  @override
  String get conflictNotifyWallBreaches => 'Ethical wall breaches';

  @override
  String get conflictNotifyWallBreachesBody =>
      'Instant notification of any unauthorized attempts to access protected case files.';

  @override
  String get conflictNotifyStatutoryUpdates => 'Statutory updates';

  @override
  String get conflictNotifyStatutoryUpdatesBody =>
      'Summary of legislative changes affecting active practice jurisdictions.';

  @override
  String get conflictNotifyNewFilings => 'New filings';

  @override
  String get conflictNotifyNewFilingsBody =>
      'Alerts for adversarial motions and discovery filings.';

  @override
  String get conflictNotifyCourtRulings => 'Court rulings';

  @override
  String get conflictNotifyCourtRulingsBody =>
      'Judicial decisions and orders issued in managed cases.';

  @override
  String get conflictNotifyDepositions => 'Deposition alerts';

  @override
  String get conflictNotifyDepositionsBody =>
      'Summaries of scheduled testimonies and completed deposition transcripts.';

  @override
  String get conflictNotifyBilling => 'Billing milestones';

  @override
  String get conflictNotifyBillingBody =>
      'Notifications for trust account thresholds and retainer exhaustion.';

  @override
  String get conflictNotifyInvoices => 'Invoice approvals';

  @override
  String get conflictNotifyInvoicesBody =>
      'Pending partner sign-off requirements for associate and vendor invoices.';

  @override
  String get conflictNotifyReferrals => 'Referral inquiries';

  @override
  String get conflictNotifyReferralsBody =>
      'Notifications regarding new potential matters from existing network partners.';

  @override
  String get conflictNotifyImmediate => 'Immediate';

  @override
  String get conflictNotifyDailyDigest => 'Daily digest';

  @override
  String get conflictNotifyWeekly => 'Weekly';

  @override
  String get conflictNotifySave => 'Save preferences';

  @override
  String get conflictNotifyReset => 'Reset to firm defaults';

  @override
  String get conflictNotifyDemo =>
      'Demo only — this action lands with the server slice.';

  @override
  String get conflictNotifyLoadError =>
      'The notification settings could not be loaded.';

  @override
  String get discussionsTitle => 'Discussions';

  @override
  String get discussionsNew => 'New discussion';

  @override
  String get discussionsEmpty => 'No discussions yet.';

  @override
  String get discussionsError => 'The discussions could not be loaded.';

  @override
  String get discussionsLocalOnlyNote =>
      'Demo mode — synthetic discussion threads only. Nothing is sent or stored.';

  @override
  String discussionsMatterRef(String reference) {
    return 'Matter $reference';
  }

  @override
  String discussionsParticipants(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count participants',
      one: '1 participant',
    );
    return '$_temp0';
  }

  @override
  String get discussionsDemo =>
      'Demo only — this action lands with the server slice.';

  @override
  String get discussionsThreadTitle => 'Discussion';

  @override
  String get discussionsThreadLoadError =>
      'This discussion could not be loaded.';

  @override
  String get discussionsViewFullText => 'View full text';

  @override
  String get discussionsFlagged => 'Flagged for review';

  @override
  String get discussionsComposerHint => 'Write a message…';

  @override
  String get discussionsSend => 'Send message';

  @override
  String get discussionsAttach => 'Attach a file';

  @override
  String get discussionsTag => 'Tag a participant';

  @override
  String get discussionsYou => 'You';

  @override
  String get discussionsComposerLocalNote =>
      'Demo mode — messages stay in this session.';

  @override
  String get discussionsAttachSheetTitle => 'Attach from matter files';

  @override
  String get discussionsAttachEmpty => 'No files on this matter yet.';

  @override
  String get discussionsAttachError => 'Couldn\'t load the matter files.';

  @override
  String get discussionsAttachmentRemove => 'Remove attachment';

  @override
  String get discussionsAttachmentOpenError => 'Couldn\'t open this file.';

  @override
  String get discussionsMentionSheetTitle => 'Mention a participant';

  @override
  String get discussionsMentionEmpty => 'No participants on this thread yet.';
}
