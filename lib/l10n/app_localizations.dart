import 'dart:async';

import 'package:cupertino_ui/cupertino_ui.dart'
    show GlobalCupertinoLocalizations;
import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart'
    show GlobalWidgetsLocalizations;
import 'package:intl/intl.dart' as intl;
import 'package:material_ui/material_ui.dart' show GlobalMaterialLocalizations;

import 'app_localizations_ar.dart';
import 'app_localizations_en.dart';
import 'app_localizations_tr.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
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
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('ar'),
    Locale('en'),
    Locale('tr'),
  ];

  /// No description provided for @appTitle.
  ///
  /// In en, this message translates to:
  /// **'LegalHub'**
  String get appTitle;

  /// No description provided for @continueAsDemo.
  ///
  /// In en, this message translates to:
  /// **'Continue with demo session'**
  String get continueAsDemo;

  /// No description provided for @demoSessionNotice.
  ///
  /// In en, this message translates to:
  /// **'Development-only demo session'**
  String get demoSessionNotice;

  /// No description provided for @sessionNoticeConfigured.
  ///
  /// In en, this message translates to:
  /// **'Live session — data comes from the server.'**
  String get sessionNoticeConfigured;

  /// No description provided for @settingsTitle.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get settingsTitle;

  /// No description provided for @languageLabel.
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get languageLabel;

  /// No description provided for @themeLabel.
  ///
  /// In en, this message translates to:
  /// **'Theme'**
  String get themeLabel;

  /// No description provided for @themeModeSystem.
  ///
  /// In en, this message translates to:
  /// **'System default'**
  String get themeModeSystem;

  /// No description provided for @themeModeLight.
  ///
  /// In en, this message translates to:
  /// **'Light'**
  String get themeModeLight;

  /// No description provided for @themeModeDark.
  ///
  /// In en, this message translates to:
  /// **'Dark'**
  String get themeModeDark;

  /// No description provided for @roleLabel.
  ///
  /// In en, this message translates to:
  /// **'Placeholder role'**
  String get roleLabel;

  /// No description provided for @roleClient.
  ///
  /// In en, this message translates to:
  /// **'Client'**
  String get roleClient;

  /// No description provided for @roleAttorney.
  ///
  /// In en, this message translates to:
  /// **'Attorney'**
  String get roleAttorney;

  /// No description provided for @rolePartner.
  ///
  /// In en, this message translates to:
  /// **'Partner'**
  String get rolePartner;

  /// No description provided for @roleComplianceOfficer.
  ///
  /// In en, this message translates to:
  /// **'Compliance officer'**
  String get roleComplianceOfficer;

  /// No description provided for @roleResearchAnalyst.
  ///
  /// In en, this message translates to:
  /// **'Research analyst'**
  String get roleResearchAnalyst;

  /// No description provided for @roleAdmin.
  ///
  /// In en, this message translates to:
  /// **'Admin'**
  String get roleAdmin;

  /// No description provided for @homeNavigation.
  ///
  /// In en, this message translates to:
  /// **'Home'**
  String get homeNavigation;

  /// No description provided for @settingsNavigation.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get settingsNavigation;

  /// No description provided for @stateSuccess.
  ///
  /// In en, this message translates to:
  /// **'Ready'**
  String get stateSuccess;

  /// No description provided for @stateEmpty.
  ///
  /// In en, this message translates to:
  /// **'Nothing to show'**
  String get stateEmpty;

  /// No description provided for @stateError.
  ///
  /// In en, this message translates to:
  /// **'Something went wrong. Please try again.'**
  String get stateError;

  /// No description provided for @stateOffline.
  ///
  /// In en, this message translates to:
  /// **'Offline'**
  String get stateOffline;

  /// No description provided for @stateUnauthorized.
  ///
  /// In en, this message translates to:
  /// **'Access not available'**
  String get stateUnauthorized;

  /// No description provided for @stateLoading.
  ///
  /// In en, this message translates to:
  /// **'Loading'**
  String get stateLoading;

  /// No description provided for @retry.
  ///
  /// In en, this message translates to:
  /// **'Retry'**
  String get retry;

  /// No description provided for @signOut.
  ///
  /// In en, this message translates to:
  /// **'End demo session'**
  String get signOut;

  /// No description provided for @signOutConfigured.
  ///
  /// In en, this message translates to:
  /// **'Sign out'**
  String get signOutConfigured;

  /// No description provided for @back.
  ///
  /// In en, this message translates to:
  /// **'Back'**
  String get back;

  /// No description provided for @signInWelcome.
  ///
  /// In en, this message translates to:
  /// **'Welcome Back'**
  String get signInWelcome;

  /// No description provided for @signInSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Sign in to access your secure legal workstation.'**
  String get signInSubtitle;

  /// No description provided for @emailLabel.
  ///
  /// In en, this message translates to:
  /// **'Email Address'**
  String get emailLabel;

  /// No description provided for @emailPlaceholder.
  ///
  /// In en, this message translates to:
  /// **'e.g. counsel@firm.com'**
  String get emailPlaceholder;

  /// No description provided for @passwordLabel.
  ///
  /// In en, this message translates to:
  /// **'Password'**
  String get passwordLabel;

  /// No description provided for @passwordPlaceholder.
  ///
  /// In en, this message translates to:
  /// **'••••••••'**
  String get passwordPlaceholder;

  /// No description provided for @forgotPassword.
  ///
  /// In en, this message translates to:
  /// **'Forgot Password?'**
  String get forgotPassword;

  /// No description provided for @signInButton.
  ///
  /// In en, this message translates to:
  /// **'Sign In'**
  String get signInButton;

  /// No description provided for @orContinueWith.
  ///
  /// In en, this message translates to:
  /// **'OR CONTINUE WITH'**
  String get orContinueWith;

  /// No description provided for @continueWithGoogle.
  ///
  /// In en, this message translates to:
  /// **'Google'**
  String get continueWithGoogle;

  /// No description provided for @continueWithApple.
  ///
  /// In en, this message translates to:
  /// **'Apple'**
  String get continueWithApple;

  /// No description provided for @socialSignInUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Apple sign-in is not available yet. Use Google, email, or the demo session.'**
  String get socialSignInUnavailable;

  /// No description provided for @newToLegalHub.
  ///
  /// In en, this message translates to:
  /// **'New to LegalHub?'**
  String get newToLegalHub;

  /// No description provided for @createAccount.
  ///
  /// In en, this message translates to:
  /// **'Create an account'**
  String get createAccount;

  /// No description provided for @signUpErrorEmailInUse.
  ///
  /// In en, this message translates to:
  /// **'An account with this email already exists.'**
  String get signUpErrorEmailInUse;

  /// No description provided for @signUpErrorRateLimited.
  ///
  /// In en, this message translates to:
  /// **'Too many attempts. Please try again later.'**
  String get signUpErrorRateLimited;

  /// No description provided for @signUpErrorServiceUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Sign-up is temporarily unavailable. Please try again.'**
  String get signUpErrorServiceUnavailable;

  /// No description provided for @signUpErrorGeneric.
  ///
  /// In en, this message translates to:
  /// **'Sign up failed. Please try again.'**
  String get signUpErrorGeneric;

  /// No description provided for @signUpTitle.
  ///
  /// In en, this message translates to:
  /// **'Create Account'**
  String get signUpTitle;

  /// No description provided for @signUpSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Enter your details to register your practice.'**
  String get signUpSubtitle;

  /// No description provided for @fullNameLabel.
  ///
  /// In en, this message translates to:
  /// **'Full Name'**
  String get fullNameLabel;

  /// No description provided for @fullNamePlaceholder.
  ///
  /// In en, this message translates to:
  /// **'Jane Doe'**
  String get fullNamePlaceholder;

  /// No description provided for @phoneLabel.
  ///
  /// In en, this message translates to:
  /// **'Phone Number'**
  String get phoneLabel;

  /// No description provided for @phonePlaceholder.
  ///
  /// In en, this message translates to:
  /// **'+1 (555) 000-0000'**
  String get phonePlaceholder;

  /// No description provided for @passwordHint.
  ///
  /// In en, this message translates to:
  /// **'At least 12 characters with 3 of 4: uppercase, lowercase, digit, symbol.'**
  String get passwordHint;

  /// No description provided for @agreeToTerms.
  ///
  /// In en, this message translates to:
  /// **'I agree to the Terms & Conditions and Privacy Policy.'**
  String get agreeToTerms;

  /// No description provided for @signUpButton.
  ///
  /// In en, this message translates to:
  /// **'Create Account'**
  String get signUpButton;

  /// No description provided for @alreadyHaveAccount.
  ///
  /// In en, this message translates to:
  /// **'Already have an account?'**
  String get alreadyHaveAccount;

  /// No description provided for @signInLink.
  ///
  /// In en, this message translates to:
  /// **'Sign In'**
  String get signInLink;

  /// No description provided for @recoverPasswordTitle.
  ///
  /// In en, this message translates to:
  /// **'Recover Password'**
  String get recoverPasswordTitle;

  /// No description provided for @recoverPasswordBody.
  ///
  /// In en, this message translates to:
  /// **'Enter your registered email address to receive a verification code.'**
  String get recoverPasswordBody;

  /// No description provided for @recoveryErrorNotice.
  ///
  /// In en, this message translates to:
  /// **'We couldn\'t complete that request. Please try again.'**
  String get recoveryErrorNotice;

  /// No description provided for @sendCodeButton.
  ///
  /// In en, this message translates to:
  /// **'Send Code'**
  String get sendCodeButton;

  /// No description provided for @backToSignIn.
  ///
  /// In en, this message translates to:
  /// **'Back to Sign In'**
  String get backToSignIn;

  /// No description provided for @codeSentNotice.
  ///
  /// In en, this message translates to:
  /// **'Verification code sent to your inbox.'**
  String get codeSentNotice;

  /// No description provided for @verifyEmailTitle.
  ///
  /// In en, this message translates to:
  /// **'Verify Email'**
  String get verifyEmailTitle;

  /// No description provided for @verifyEmailBody.
  ///
  /// In en, this message translates to:
  /// **'We\'ve sent a 6-digit code to your email address.'**
  String get verifyEmailBody;

  /// No description provided for @verifyAndContinueButton.
  ///
  /// In en, this message translates to:
  /// **'Verify & Continue'**
  String get verifyAndContinueButton;

  /// No description provided for @otpIncompleteHint.
  ///
  /// In en, this message translates to:
  /// **'Enter the 6-digit code to continue.'**
  String get otpIncompleteHint;

  /// No description provided for @notifTypeInvoiceStatus.
  ///
  /// In en, this message translates to:
  /// **'Invoice issued'**
  String get notifTypeInvoiceStatus;

  /// No description provided for @notifTypeMatterUpdated.
  ///
  /// In en, this message translates to:
  /// **'Matter updated'**
  String get notifTypeMatterUpdated;

  /// No description provided for @notifTypeAppointmentReminder.
  ///
  /// In en, this message translates to:
  /// **'Appointment reminder'**
  String get notifTypeAppointmentReminder;

  /// No description provided for @notifTypeMessageReceived.
  ///
  /// In en, this message translates to:
  /// **'Message received'**
  String get notifTypeMessageReceived;

  /// No description provided for @notifTypeSystemMaintenance.
  ///
  /// In en, this message translates to:
  /// **'System maintenance'**
  String get notifTypeSystemMaintenance;

  /// No description provided for @notifSummaryInvoiceStatus.
  ///
  /// In en, this message translates to:
  /// **'Demo notification — invoice issued'**
  String get notifSummaryInvoiceStatus;

  /// No description provided for @notifSummaryMatterUpdated.
  ///
  /// In en, this message translates to:
  /// **'Demo notification — matter status update'**
  String get notifSummaryMatterUpdated;

  /// No description provided for @notifSummaryAppointmentReminder.
  ///
  /// In en, this message translates to:
  /// **'Demo notification — consultation reminder'**
  String get notifSummaryAppointmentReminder;

  /// No description provided for @notifSummaryMessageReceived.
  ///
  /// In en, this message translates to:
  /// **'Demo notification — new message in thread'**
  String get notifSummaryMessageReceived;

  /// No description provided for @notifSummarySystemMaintenance.
  ///
  /// In en, this message translates to:
  /// **'Demo notification — scheduled maintenance'**
  String get notifSummarySystemMaintenance;

  /// No description provided for @demoMatterTitle1.
  ///
  /// In en, this message translates to:
  /// **'Demo acquisition review'**
  String get demoMatterTitle1;

  /// No description provided for @demoMatterTitle2.
  ///
  /// In en, this message translates to:
  /// **'Commercial lease consultation'**
  String get demoMatterTitle2;

  /// No description provided for @demoMatterTitle3.
  ///
  /// In en, this message translates to:
  /// **'Procedural review matter'**
  String get demoMatterTitle3;

  /// No description provided for @demoMatterTitle4.
  ///
  /// In en, this message translates to:
  /// **'Family status consultation'**
  String get demoMatterTitle4;

  /// No description provided for @demoMatterTitle5.
  ///
  /// In en, this message translates to:
  /// **'Startup formation advisory'**
  String get demoMatterTitle5;

  /// No description provided for @demoAttorneyBio1.
  ///
  /// In en, this message translates to:
  /// **'Corporate transactions and governance counsel.'**
  String get demoAttorneyBio1;

  /// No description provided for @demoAttorneyBio2.
  ///
  /// In en, this message translates to:
  /// **'Civil litigation and contracts.'**
  String get demoAttorneyBio2;

  /// No description provided for @demoAttorneyBio3.
  ///
  /// In en, this message translates to:
  /// **'Criminal defense and procedure.'**
  String get demoAttorneyBio3;

  /// No description provided for @demoAttorneyBio4.
  ///
  /// In en, this message translates to:
  /// **'Family law and personal status matters.'**
  String get demoAttorneyBio4;

  /// No description provided for @demoAttorneyBio5.
  ///
  /// In en, this message translates to:
  /// **'Startup formation and advisory work.'**
  String get demoAttorneyBio5;

  /// No description provided for @demoThreadTitle1.
  ///
  /// In en, this message translates to:
  /// **'Demo matter updates'**
  String get demoThreadTitle1;

  /// No description provided for @demoThreadTitle2.
  ///
  /// In en, this message translates to:
  /// **'Consultation follow-up — demo'**
  String get demoThreadTitle2;

  /// No description provided for @demoThreadTitle3.
  ///
  /// In en, this message translates to:
  /// **'Demo procedural notes'**
  String get demoThreadTitle3;

  /// No description provided for @demoThreadTitle4.
  ///
  /// In en, this message translates to:
  /// **'Family matter thread — demo'**
  String get demoThreadTitle4;

  /// No description provided for @demoThreadTitle5.
  ///
  /// In en, this message translates to:
  /// **'Startup advisory — demo'**
  String get demoThreadTitle5;

  /// No description provided for @demoMessageBody.
  ///
  /// In en, this message translates to:
  /// **'Demo message {count} — generic demo content, no real client or legal data.'**
  String demoMessageBody(int count);

  /// No description provided for @demoAuthorAttorney.
  ///
  /// In en, this message translates to:
  /// **'Demo attorney'**
  String get demoAuthorAttorney;

  /// No description provided for @demoAuthorClient.
  ///
  /// In en, this message translates to:
  /// **'Demo client'**
  String get demoAuthorClient;

  /// No description provided for @demoDocumentTitle1.
  ///
  /// In en, this message translates to:
  /// **'Demo engagement letter'**
  String get demoDocumentTitle1;

  /// No description provided for @demoDocumentTitle2.
  ///
  /// In en, this message translates to:
  /// **'Sample matter brief — demo'**
  String get demoDocumentTitle2;

  /// No description provided for @demoDocumentTitle3.
  ///
  /// In en, this message translates to:
  /// **'Demo evidence index'**
  String get demoDocumentTitle3;

  /// No description provided for @demoDocumentTitle4.
  ///
  /// In en, this message translates to:
  /// **'Correspondence log — demo'**
  String get demoDocumentTitle4;

  /// No description provided for @demoDocumentTitle5.
  ///
  /// In en, this message translates to:
  /// **'Demo settlement draft'**
  String get demoDocumentTitle5;

  /// No description provided for @demoFileName1.
  ///
  /// In en, this message translates to:
  /// **'Demo retainer scan'**
  String get demoFileName1;

  /// No description provided for @demoFileName2.
  ///
  /// In en, this message translates to:
  /// **'Demo lease annex'**
  String get demoFileName2;

  /// No description provided for @demoFileName3.
  ///
  /// In en, this message translates to:
  /// **'Demo evidence register'**
  String get demoFileName3;

  /// No description provided for @demoFileName4.
  ///
  /// In en, this message translates to:
  /// **'Demo correspondence copy'**
  String get demoFileName4;

  /// No description provided for @demoFileName5.
  ///
  /// In en, this message translates to:
  /// **'Demo formation checklist'**
  String get demoFileName5;

  /// No description provided for @demoAlertTitle1.
  ///
  /// In en, this message translates to:
  /// **'Demo: review pending invitations'**
  String get demoAlertTitle1;

  /// No description provided for @demoAlertTitle2.
  ///
  /// In en, this message translates to:
  /// **'Demo: data-access review due'**
  String get demoAlertTitle2;

  /// No description provided for @demoAlertTitle3.
  ///
  /// In en, this message translates to:
  /// **'Demo: sample alert — high traffic'**
  String get demoAlertTitle3;

  /// No description provided for @demoAlertTitle4.
  ///
  /// In en, this message translates to:
  /// **'Demo: retention window expiring'**
  String get demoAlertTitle4;

  /// No description provided for @demoAlertTitle5.
  ///
  /// In en, this message translates to:
  /// **'Demo: review completed'**
  String get demoAlertTitle5;

  /// No description provided for @demoTaskTitle1.
  ///
  /// In en, this message translates to:
  /// **'Demo: draft response checklist'**
  String get demoTaskTitle1;

  /// No description provided for @demoTaskTitle2.
  ///
  /// In en, this message translates to:
  /// **'Demo: gather documents'**
  String get demoTaskTitle2;

  /// No description provided for @demoTaskTitle3.
  ///
  /// In en, this message translates to:
  /// **'Demo: review client notes'**
  String get demoTaskTitle3;

  /// No description provided for @demoTaskTitle4.
  ///
  /// In en, this message translates to:
  /// **'Demo: schedule follow-up'**
  String get demoTaskTitle4;

  /// No description provided for @demoTaskTitle5.
  ///
  /// In en, this message translates to:
  /// **'Demo: update matter timeline'**
  String get demoTaskTitle5;

  /// No description provided for @researchHeadline.
  ///
  /// In en, this message translates to:
  /// **'Research note — {title}'**
  String researchHeadline(String title);

  /// No description provided for @researchSummaryDoc.
  ///
  /// In en, this message translates to:
  /// **'Demo research note compiled from the synthetic corpus row \"{title}\" ({ref}). This is static demo copy generated for the demo corpus — not legal analysis.'**
  String researchSummaryDoc(String title, String ref);

  /// No description provided for @researchSummaryMatter.
  ///
  /// In en, this message translates to:
  /// **'Demo research note compiled from the synthetic corpus row \"{title}\" ({area}). This is static demo copy generated for the demo corpus — not legal analysis.'**
  String researchSummaryMatter(String title, String area);

  /// No description provided for @researchExcerptDoc.
  ///
  /// In en, this message translates to:
  /// **'Corpus excerpt: {type} metadata row, matter ref \"{ref}\".'**
  String researchExcerptDoc(String type, String ref);

  /// No description provided for @researchExcerptMatter.
  ///
  /// In en, this message translates to:
  /// **'Corpus excerpt: matter row, practice area \"{area}\".'**
  String researchExcerptMatter(String area);

  /// No description provided for @researchRelatedMatter.
  ///
  /// In en, this message translates to:
  /// **'related demo matter'**
  String get researchRelatedMatter;

  /// No description provided for @resendCode.
  ///
  /// In en, this message translates to:
  /// **'Resend Code'**
  String get resendCode;

  /// No description provided for @resendHelp.
  ///
  /// In en, this message translates to:
  /// **'Didn\'t receive the email? Check your spam folder or contact support.'**
  String get resendHelp;

  /// No description provided for @resetPasswordTitle.
  ///
  /// In en, this message translates to:
  /// **'Reset Password'**
  String get resetPasswordTitle;

  /// No description provided for @newPasswordLabel.
  ///
  /// In en, this message translates to:
  /// **'New Password'**
  String get newPasswordLabel;

  /// No description provided for @confirmPasswordLabel.
  ///
  /// In en, this message translates to:
  /// **'Confirm Password'**
  String get confirmPasswordLabel;

  /// No description provided for @resetPasswordButton.
  ///
  /// In en, this message translates to:
  /// **'Reset Password'**
  String get resetPasswordButton;

  /// No description provided for @resetSuccessNotice.
  ///
  /// In en, this message translates to:
  /// **'Your password has been reset. You can sign in now.'**
  String get resetSuccessNotice;

  /// No description provided for @onboardingTitle1.
  ///
  /// In en, this message translates to:
  /// **'Expert Legal Advice'**
  String get onboardingTitle1;

  /// No description provided for @onboardingDesc1.
  ///
  /// In en, this message translates to:
  /// **'Connect seamlessly with top-tier legal professionals. Unparalleled expertise tailored for your most critical and complex matters.'**
  String get onboardingDesc1;

  /// No description provided for @onboardingTitle2.
  ///
  /// In en, this message translates to:
  /// **'Case Tracking'**
  String get onboardingTitle2;

  /// No description provided for @onboardingDesc2.
  ///
  /// In en, this message translates to:
  /// **'Monitor your legal matters in real-time with precise updates. Stay informed at every procedural step with our structured timeline view.'**
  String get onboardingDesc2;

  /// No description provided for @onboardingTitle3.
  ///
  /// In en, this message translates to:
  /// **'Secure Communication'**
  String get onboardingTitle3;

  /// No description provided for @onboardingDesc3.
  ///
  /// In en, this message translates to:
  /// **'Confidential messaging utilizing state-of-the-art encryption protocols. Your attorney-client privilege, protected in the digital realm.'**
  String get onboardingDesc3;

  /// No description provided for @onboardingContinue.
  ///
  /// In en, this message translates to:
  /// **'Continue'**
  String get onboardingContinue;

  /// No description provided for @onboardingGetStarted.
  ///
  /// In en, this message translates to:
  /// **'Get Started'**
  String get onboardingGetStarted;

  /// No description provided for @skip.
  ///
  /// In en, this message translates to:
  /// **'SKIP'**
  String get skip;

  /// No description provided for @onboardingSuccessTitle.
  ///
  /// In en, this message translates to:
  /// **'You\'re All Set'**
  String get onboardingSuccessTitle;

  /// No description provided for @onboardingSuccessBody.
  ///
  /// In en, this message translates to:
  /// **'Your secure legal workstation is ready. Sign in to begin.'**
  String get onboardingSuccessBody;

  /// No description provided for @onboardingSuccessAction.
  ///
  /// In en, this message translates to:
  /// **'Continue to Sign In'**
  String get onboardingSuccessAction;

  /// No description provided for @homeGreeting.
  ///
  /// In en, this message translates to:
  /// **'Hello, {name}'**
  String homeGreeting(String name);

  /// No description provided for @homeFallbackName.
  ///
  /// In en, this message translates to:
  /// **'Guest'**
  String get homeFallbackName;

  /// No description provided for @homeSubtitle.
  ///
  /// In en, this message translates to:
  /// **'How can we assist you with your legal needs today?'**
  String get homeSubtitle;

  /// No description provided for @searchPlaceholder.
  ///
  /// In en, this message translates to:
  /// **'Find a lawyer or legal topic...'**
  String get searchPlaceholder;

  /// No description provided for @practiceAreas.
  ///
  /// In en, this message translates to:
  /// **'Practice Areas'**
  String get practiceAreas;

  /// No description provided for @viewAll.
  ///
  /// In en, this message translates to:
  /// **'VIEW ALL'**
  String get viewAll;

  /// No description provided for @recentActivity.
  ///
  /// In en, this message translates to:
  /// **'Recent Activity'**
  String get recentActivity;

  /// No description provided for @areaCriminal.
  ///
  /// In en, this message translates to:
  /// **'Criminal'**
  String get areaCriminal;

  /// No description provided for @areaCivil.
  ///
  /// In en, this message translates to:
  /// **'Civil'**
  String get areaCivil;

  /// No description provided for @areaCorporate.
  ///
  /// In en, this message translates to:
  /// **'Corporate'**
  String get areaCorporate;

  /// No description provided for @areaFamily.
  ///
  /// In en, this message translates to:
  /// **'Family'**
  String get areaFamily;

  /// No description provided for @activeCaseChip.
  ///
  /// In en, this message translates to:
  /// **'ACTIVE CASE'**
  String get activeCaseChip;

  /// No description provided for @activeCaseTime.
  ///
  /// In en, this message translates to:
  /// **'Today, 10:00 AM'**
  String get activeCaseTime;

  /// No description provided for @activeCaseTitle.
  ///
  /// In en, this message translates to:
  /// **'Estate of H. Vance vs. City'**
  String get activeCaseTitle;

  /// No description provided for @activeCaseBody.
  ///
  /// In en, this message translates to:
  /// **'Hearing scheduled for preliminary injunction regarding property line dispute in district court.'**
  String get activeCaseBody;

  /// No description provided for @activeCaseAttorney.
  ///
  /// In en, this message translates to:
  /// **'Atty. R. Sterling'**
  String get activeCaseAttorney;

  /// No description provided for @actionRequiredTitle.
  ///
  /// In en, this message translates to:
  /// **'Action Required'**
  String get actionRequiredTitle;

  /// No description provided for @actionRequiredBody.
  ///
  /// In en, this message translates to:
  /// **'Signature needed for retainer agreement.'**
  String get actionRequiredBody;

  /// No description provided for @consultationTitle.
  ///
  /// In en, this message translates to:
  /// **'Consultation'**
  String get consultationTitle;

  /// No description provided for @consultationBody.
  ///
  /// In en, this message translates to:
  /// **'Tomorrow at 2:00 PM via Video Call.'**
  String get consultationBody;

  /// No description provided for @signInErrorNotice.
  ///
  /// In en, this message translates to:
  /// **'Unable to sign in. Please check your credentials and try again.'**
  String get signInErrorNotice;

  /// No description provided for @validatorRequired.
  ///
  /// In en, this message translates to:
  /// **'This field is required.'**
  String get validatorRequired;

  /// No description provided for @validatorEmailInvalid.
  ///
  /// In en, this message translates to:
  /// **'Enter a valid email address.'**
  String get validatorEmailInvalid;

  /// No description provided for @validatorMinLength.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{Must be at least 1 character.} other{Must be at least {count} characters.}}'**
  String validatorMinLength(int count);

  /// No description provided for @validatorMismatch.
  ///
  /// In en, this message translates to:
  /// **'Passwords do not match.'**
  String get validatorMismatch;

  /// No description provided for @validatorPasswordLength.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{Must be at least 1 character.} other{Must be at least {count} characters.}}'**
  String validatorPasswordLength(int count);

  /// No description provided for @validatorPasswordClasses.
  ///
  /// In en, this message translates to:
  /// **'Include at least 3 of 4: uppercase, lowercase, digit, symbol.'**
  String get validatorPasswordClasses;

  /// No description provided for @validatorPasswordEmail.
  ///
  /// In en, this message translates to:
  /// **'Don\'t include your email address in the password.'**
  String get validatorPasswordEmail;

  /// No description provided for @passwordStrengthWeak.
  ///
  /// In en, this message translates to:
  /// **'Weak'**
  String get passwordStrengthWeak;

  /// No description provided for @passwordStrengthFair.
  ///
  /// In en, this message translates to:
  /// **'Fair'**
  String get passwordStrengthFair;

  /// No description provided for @passwordStrengthStrong.
  ///
  /// In en, this message translates to:
  /// **'Strong'**
  String get passwordStrengthStrong;

  /// No description provided for @profileNavigation.
  ///
  /// In en, this message translates to:
  /// **'Profile'**
  String get profileNavigation;

  /// No description provided for @profileNameLabel.
  ///
  /// In en, this message translates to:
  /// **'Name'**
  String get profileNameLabel;

  /// No description provided for @profileAccountIdLabel.
  ///
  /// In en, this message translates to:
  /// **'Account ID'**
  String get profileAccountIdLabel;

  /// No description provided for @profileRoleLabel.
  ///
  /// In en, this message translates to:
  /// **'Role'**
  String get profileRoleLabel;

  /// No description provided for @profileExpiresLabel.
  ///
  /// In en, this message translates to:
  /// **'Session expires'**
  String get profileExpiresLabel;

  /// No description provided for @deleteAccountAction.
  ///
  /// In en, this message translates to:
  /// **'Delete account'**
  String get deleteAccountAction;

  /// No description provided for @deleteAccountConfirmTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete your account?'**
  String get deleteAccountConfirmTitle;

  /// No description provided for @deleteAccountConfirmBody.
  ///
  /// In en, this message translates to:
  /// **'This permanently deletes your account and removes you from every organization. It cannot be undone.'**
  String get deleteAccountConfirmBody;

  /// No description provided for @deleteAccountAuditNote.
  ///
  /// In en, this message translates to:
  /// **'Your data is deleted; audit records of your activity are retained.'**
  String get deleteAccountAuditNote;

  /// No description provided for @deleteAccountConfirmAction.
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get deleteAccountConfirmAction;

  /// No description provided for @profileSessionExpired.
  ///
  /// In en, this message translates to:
  /// **'Session expired. Please sign in again.'**
  String get profileSessionExpired;

  /// No description provided for @notificationsTitle.
  ///
  /// In en, this message translates to:
  /// **'Notifications'**
  String get notificationsTitle;

  /// No description provided for @notificationsNote.
  ///
  /// In en, this message translates to:
  /// **'Preferences are stored on this device. Notification delivery is planned for a later release.'**
  String get notificationsNote;

  /// No description provided for @notifAppointmentReminders.
  ///
  /// In en, this message translates to:
  /// **'Appointment reminders'**
  String get notifAppointmentReminders;

  /// No description provided for @notifActivityUpdates.
  ///
  /// In en, this message translates to:
  /// **'Activity updates'**
  String get notifActivityUpdates;

  /// No description provided for @notifSystemAlerts.
  ///
  /// In en, this message translates to:
  /// **'System alerts'**
  String get notifSystemAlerts;

  /// No description provided for @cancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get cancel;

  /// No description provided for @orgTitle.
  ///
  /// In en, this message translates to:
  /// **'Organization'**
  String get orgTitle;

  /// No description provided for @createOrgTitle.
  ///
  /// In en, this message translates to:
  /// **'Create Organization'**
  String get createOrgTitle;

  /// No description provided for @createOrgSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Give your firm a name. You will become its first partner.'**
  String get createOrgSubtitle;

  /// No description provided for @orgNameLabel.
  ///
  /// In en, this message translates to:
  /// **'Organization name'**
  String get orgNameLabel;

  /// No description provided for @orgNamePlaceholder.
  ///
  /// In en, this message translates to:
  /// **'e.g. Sterling & Associates'**
  String get orgNamePlaceholder;

  /// No description provided for @createOrgButton.
  ///
  /// In en, this message translates to:
  /// **'Create Organization'**
  String get createOrgButton;

  /// No description provided for @rosterTitle.
  ///
  /// In en, this message translates to:
  /// **'Members'**
  String get rosterTitle;

  /// No description provided for @rosterEmpty.
  ///
  /// In en, this message translates to:
  /// **'No members yet.'**
  String get rosterEmpty;

  /// No description provided for @orgSwitcherLabel.
  ///
  /// In en, this message translates to:
  /// **'Organization'**
  String get orgSwitcherLabel;

  /// No description provided for @acceptInvitationTitle.
  ///
  /// In en, this message translates to:
  /// **'Accept invitation'**
  String get acceptInvitationTitle;

  /// No description provided for @acceptInvitationBody.
  ///
  /// In en, this message translates to:
  /// **'Paste the one-time token your partner shared with you.'**
  String get acceptInvitationBody;

  /// No description provided for @acceptInvitationAction.
  ///
  /// In en, this message translates to:
  /// **'Accept'**
  String get acceptInvitationAction;

  /// No description provided for @invitationAccepted.
  ///
  /// In en, this message translates to:
  /// **'Invitation accepted.'**
  String get invitationAccepted;

  /// No description provided for @invitationAcceptedBody.
  ///
  /// In en, this message translates to:
  /// **'You joined the organization.'**
  String get invitationAcceptedBody;

  /// No description provided for @done.
  ///
  /// In en, this message translates to:
  /// **'Done'**
  String get done;

  /// No description provided for @inviteMember.
  ///
  /// In en, this message translates to:
  /// **'Invite Member'**
  String get inviteMember;

  /// No description provided for @inviteEmailLabel.
  ///
  /// In en, this message translates to:
  /// **'Invite by email'**
  String get inviteEmailLabel;

  /// No description provided for @inviteRoleLabel.
  ///
  /// In en, this message translates to:
  /// **'Assign role'**
  String get inviteRoleLabel;

  /// No description provided for @inviteTokenLabel.
  ///
  /// In en, this message translates to:
  /// **'One-time token'**
  String get inviteTokenLabel;

  /// No description provided for @inviteSendButton.
  ///
  /// In en, this message translates to:
  /// **'Send Invitation'**
  String get inviteSendButton;

  /// No description provided for @inviteTokenBody.
  ///
  /// In en, this message translates to:
  /// **'Share this one-time token with {email}. It cannot be shown again.'**
  String inviteTokenBody(String email);

  /// No description provided for @inviteTokenCopy.
  ///
  /// In en, this message translates to:
  /// **'Copy token'**
  String get inviteTokenCopy;

  /// No description provided for @inviteTokenCopied.
  ///
  /// In en, this message translates to:
  /// **'Token copied to clipboard.'**
  String get inviteTokenCopied;

  /// No description provided for @inviteShareLink.
  ///
  /// In en, this message translates to:
  /// **'Copy invite link'**
  String get inviteShareLink;

  /// No description provided for @inviteShareLinkCopied.
  ///
  /// In en, this message translates to:
  /// **'Invite link copied to clipboard.'**
  String get inviteShareLinkCopied;

  /// No description provided for @actionResendInvitation.
  ///
  /// In en, this message translates to:
  /// **'Resend invitation'**
  String get actionResendInvitation;

  /// No description provided for @actionRevokeInvitation.
  ///
  /// In en, this message translates to:
  /// **'Revoke invitation'**
  String get actionRevokeInvitation;

  /// No description provided for @invitationRevoked.
  ///
  /// In en, this message translates to:
  /// **'Invitation revoked.'**
  String get invitationRevoked;

  /// No description provided for @inviteTokenResentBody.
  ///
  /// In en, this message translates to:
  /// **'A fresh one-time token for {email}. It cannot be shown again.'**
  String inviteTokenResentBody(String email);

  /// No description provided for @memberStatusInvited.
  ///
  /// In en, this message translates to:
  /// **'INVITED'**
  String get memberStatusInvited;

  /// No description provided for @memberStatusActive.
  ///
  /// In en, this message translates to:
  /// **'ACTIVE'**
  String get memberStatusActive;

  /// No description provided for @memberStatusSuspended.
  ///
  /// In en, this message translates to:
  /// **'SUSPENDED'**
  String get memberStatusSuspended;

  /// No description provided for @memberStatusRemoved.
  ///
  /// In en, this message translates to:
  /// **'REMOVED'**
  String get memberStatusRemoved;

  /// No description provided for @actionSuspend.
  ///
  /// In en, this message translates to:
  /// **'Suspend'**
  String get actionSuspend;

  /// No description provided for @actionReactivate.
  ///
  /// In en, this message translates to:
  /// **'Reactivate'**
  String get actionReactivate;

  /// No description provided for @actionRemove.
  ///
  /// In en, this message translates to:
  /// **'Remove'**
  String get actionRemove;

  /// No description provided for @removeMemberConfirmTitle.
  ///
  /// In en, this message translates to:
  /// **'Remove member?'**
  String get removeMemberConfirmTitle;

  /// No description provided for @removeMemberConfirmBody.
  ///
  /// In en, this message translates to:
  /// **'Remove {name} from this organization?'**
  String removeMemberConfirmBody(String name);

  /// No description provided for @removeMemberConfirmAction.
  ///
  /// In en, this message translates to:
  /// **'Remove'**
  String get removeMemberConfirmAction;

  /// No description provided for @platformAdminTitle.
  ///
  /// In en, this message translates to:
  /// **'Platform admin'**
  String get platformAdminTitle;

  /// No description provided for @platformAdminOrganizations.
  ///
  /// In en, this message translates to:
  /// **'Organizations'**
  String get platformAdminOrganizations;

  /// No description provided for @platformAdminMembers.
  ///
  /// In en, this message translates to:
  /// **'Members'**
  String get platformAdminMembers;

  /// No description provided for @platformAdminDeleteDemo.
  ///
  /// In en, this message translates to:
  /// **'Delete demo account'**
  String get platformAdminDeleteDemo;

  /// No description provided for @platformAdminDeleteConfirmTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete demo account?'**
  String get platformAdminDeleteConfirmTitle;

  /// No description provided for @platformAdminDeleteConfirmBody.
  ///
  /// In en, this message translates to:
  /// **'Delete the demo account for {name}? This cannot be undone.'**
  String platformAdminDeleteConfirmBody(String name);

  /// No description provided for @platformAdminDeleteConfirmAction.
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get platformAdminDeleteConfirmAction;

  /// No description provided for @platformAdminAudit.
  ///
  /// In en, this message translates to:
  /// **'Audit log'**
  String get platformAdminAudit;

  /// No description provided for @platformAdminAuditPlatform.
  ///
  /// In en, this message translates to:
  /// **'Platform activity'**
  String get platformAdminAuditPlatform;

  /// No description provided for @orgErrorDenied.
  ///
  /// In en, this message translates to:
  /// **'You don\'t have permission to perform this action.'**
  String get orgErrorDenied;

  /// No description provided for @orgErrorDuplicateMember.
  ///
  /// In en, this message translates to:
  /// **'This person is already a member of the organization.'**
  String get orgErrorDuplicateMember;

  /// No description provided for @orgErrorLastPartner.
  ///
  /// In en, this message translates to:
  /// **'The organization must keep at least one active partner.'**
  String get orgErrorLastPartner;

  /// No description provided for @orgErrorInvalidRole.
  ///
  /// In en, this message translates to:
  /// **'This role cannot be assigned.'**
  String get orgErrorInvalidRole;

  /// No description provided for @orgErrorInvalidName.
  ///
  /// In en, this message translates to:
  /// **'The organization name cannot be empty.'**
  String get orgErrorInvalidName;

  /// No description provided for @orgErrorInvalidInvitation.
  ///
  /// In en, this message translates to:
  /// **'The invitation is invalid or expired.'**
  String get orgErrorInvalidInvitation;

  /// No description provided for @orgErrorProviderUnavailable.
  ///
  /// In en, this message translates to:
  /// **'The service is unavailable right now. Please try again.'**
  String get orgErrorProviderUnavailable;

  /// No description provided for @orgErrorUnknown.
  ///
  /// In en, this message translates to:
  /// **'Something went wrong. Please try again.'**
  String get orgErrorUnknown;

  /// No description provided for @actionInProgress.
  ///
  /// In en, this message translates to:
  /// **'An action is already in progress.'**
  String get actionInProgress;

  /// No description provided for @signUpCheckInboxTitle.
  ///
  /// In en, this message translates to:
  /// **'Check Your Inbox'**
  String get signUpCheckInboxTitle;

  /// No description provided for @signUpCheckInboxBody.
  ///
  /// In en, this message translates to:
  /// **'We\'ve sent a verification link to your email. Open it to activate your account, then sign in.'**
  String get signUpCheckInboxBody;

  /// No description provided for @signUpCheckInboxAction.
  ///
  /// In en, this message translates to:
  /// **'Continue to Sign In'**
  String get signUpCheckInboxAction;

  /// No description provided for @bookingTitle.
  ///
  /// In en, this message translates to:
  /// **'Book a Consultation'**
  String get bookingTitle;

  /// No description provided for @bookingLocalOnlyNote.
  ///
  /// In en, this message translates to:
  /// **'Demo mode — no consultation is actually booked or sent.'**
  String get bookingLocalOnlyNote;

  /// No description provided for @bookingNoPaymentNote.
  ///
  /// In en, this message translates to:
  /// **'No payment is taken at this step.'**
  String get bookingNoPaymentNote;

  /// No description provided for @bookingCategoryStepTitle.
  ///
  /// In en, this message translates to:
  /// **'Consultation type'**
  String get bookingCategoryStepTitle;

  /// No description provided for @bookingCategoryGeneral.
  ///
  /// In en, this message translates to:
  /// **'General'**
  String get bookingCategoryGeneral;

  /// No description provided for @bookingCategoryFollowUp.
  ///
  /// In en, this message translates to:
  /// **'Follow-up'**
  String get bookingCategoryFollowUp;

  /// No description provided for @bookingCategoryUrgent.
  ///
  /// In en, this message translates to:
  /// **'Urgent'**
  String get bookingCategoryUrgent;

  /// No description provided for @bookingTopicLabel.
  ///
  /// In en, this message translates to:
  /// **'Topic (optional)'**
  String get bookingTopicLabel;

  /// No description provided for @bookingTopicPlaceholder.
  ///
  /// In en, this message translates to:
  /// **'Briefly describe your question'**
  String get bookingTopicPlaceholder;

  /// No description provided for @bookingContinue.
  ///
  /// In en, this message translates to:
  /// **'Continue'**
  String get bookingContinue;

  /// No description provided for @bookingSelectDateTimeStep.
  ///
  /// In en, this message translates to:
  /// **'Select date & time'**
  String get bookingSelectDateTimeStep;

  /// No description provided for @bookingSlotsEmpty.
  ///
  /// In en, this message translates to:
  /// **'No times available.'**
  String get bookingSlotsEmpty;

  /// No description provided for @bookingSlotsError.
  ///
  /// In en, this message translates to:
  /// **'Unable to load available times.'**
  String get bookingSlotsError;

  /// No description provided for @bookingDurationMinutes.
  ///
  /// In en, this message translates to:
  /// **'{minutes, plural, =1{1 min} other{{minutes} min}}'**
  String bookingDurationMinutes(int minutes);

  /// No description provided for @bookingReviewStep.
  ///
  /// In en, this message translates to:
  /// **'Review your booking'**
  String get bookingReviewStep;

  /// No description provided for @bookingSummaryType.
  ///
  /// In en, this message translates to:
  /// **'Type'**
  String get bookingSummaryType;

  /// No description provided for @bookingSummaryTopic.
  ///
  /// In en, this message translates to:
  /// **'Topic'**
  String get bookingSummaryTopic;

  /// No description provided for @bookingSummaryTime.
  ///
  /// In en, this message translates to:
  /// **'Time'**
  String get bookingSummaryTime;

  /// No description provided for @bookingSummaryNotSet.
  ///
  /// In en, this message translates to:
  /// **'Not specified'**
  String get bookingSummaryNotSet;

  /// No description provided for @bookingEditCategory.
  ///
  /// In en, this message translates to:
  /// **'Edit category'**
  String get bookingEditCategory;

  /// No description provided for @bookingConfirm.
  ///
  /// In en, this message translates to:
  /// **'Confirm booking'**
  String get bookingConfirm;

  /// No description provided for @bookingConfirmFailed.
  ///
  /// In en, this message translates to:
  /// **'Unable to confirm. Please try again.'**
  String get bookingConfirmFailed;

  /// No description provided for @bookingSlotUnavailable.
  ///
  /// In en, this message translates to:
  /// **'That time is no longer available. Choose another time.'**
  String get bookingSlotUnavailable;

  /// No description provided for @bookingChooseAnotherTime.
  ///
  /// In en, this message translates to:
  /// **'Choose another time'**
  String get bookingChooseAnotherTime;

  /// No description provided for @bookingSuccessTitle.
  ///
  /// In en, this message translates to:
  /// **'Booking confirmed'**
  String get bookingSuccessTitle;

  /// No description provided for @bookingSuccessBody.
  ///
  /// In en, this message translates to:
  /// **'Reference: {referenceId}'**
  String bookingSuccessBody(String referenceId);

  /// No description provided for @bookingDone.
  ///
  /// In en, this message translates to:
  /// **'Done'**
  String get bookingDone;

  /// No description provided for @bookingEntryTitle.
  ///
  /// In en, this message translates to:
  /// **'Book a consultation'**
  String get bookingEntryTitle;

  /// No description provided for @bookingEntrySubtitle.
  ///
  /// In en, this message translates to:
  /// **'Schedule a consultation — development demo.'**
  String get bookingEntrySubtitle;

  /// No description provided for @bookingEntrySubtitleConfigured.
  ///
  /// In en, this message translates to:
  /// **'Schedule a consultation with an available attorney.'**
  String get bookingEntrySubtitleConfigured;

  /// No description provided for @discoveryTitle.
  ///
  /// In en, this message translates to:
  /// **'Find an Attorney'**
  String get discoveryTitle;

  /// No description provided for @discoverySearchHint.
  ///
  /// In en, this message translates to:
  /// **'Search by name or practice area'**
  String get discoverySearchHint;

  /// No description provided for @discoveryFilterAll.
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get discoveryFilterAll;

  /// No description provided for @discoveryEmpty.
  ///
  /// In en, this message translates to:
  /// **'No attorneys match your search.'**
  String get discoveryEmpty;

  /// No description provided for @discoveryError.
  ///
  /// In en, this message translates to:
  /// **'Unable to load attorneys.'**
  String get discoveryError;

  /// No description provided for @discoveryLocalOnlyNote.
  ///
  /// In en, this message translates to:
  /// **'Demo mode — synthetic profiles only. No real attorneys are listed or contacted.'**
  String get discoveryLocalOnlyNote;

  /// No description provided for @discoveryEntryTitle.
  ///
  /// In en, this message translates to:
  /// **'Find an attorney'**
  String get discoveryEntryTitle;

  /// No description provided for @discoveryEntrySubtitle.
  ///
  /// In en, this message translates to:
  /// **'Browse demo attorney profiles — development demo.'**
  String get discoveryEntrySubtitle;

  /// No description provided for @bookingSummaryAttorney.
  ///
  /// In en, this message translates to:
  /// **'Attorney'**
  String get bookingSummaryAttorney;

  /// No description provided for @bookingAttorneyPrefill.
  ///
  /// In en, this message translates to:
  /// **'Booking with {name}'**
  String bookingAttorneyPrefill(String name);

  /// No description provided for @discoveryProfileTitle.
  ///
  /// In en, this message translates to:
  /// **'Attorney profile'**
  String get discoveryProfileTitle;

  /// No description provided for @discoveryProfileNotFound.
  ///
  /// In en, this message translates to:
  /// **'Attorney not found.'**
  String get discoveryProfileNotFound;

  /// No description provided for @discoveryProfileBio.
  ///
  /// In en, this message translates to:
  /// **'About'**
  String get discoveryProfileBio;

  /// No description provided for @discoveryProfileBook.
  ///
  /// In en, this message translates to:
  /// **'Book with this attorney'**
  String get discoveryProfileBook;

  /// No description provided for @discoveryDirectoryNote.
  ///
  /// In en, this message translates to:
  /// **'Directory profiles are maintained by the platform administrator. No credential verification is performed.'**
  String get discoveryDirectoryNote;

  /// No description provided for @discoveryProfileSpecialties.
  ///
  /// In en, this message translates to:
  /// **'Specialties'**
  String get discoveryProfileSpecialties;

  /// No description provided for @discoveryProfileLanguages.
  ///
  /// In en, this message translates to:
  /// **'Languages'**
  String get discoveryProfileLanguages;

  /// No description provided for @discoveryProfileYears.
  ///
  /// In en, this message translates to:
  /// **'{years} years of experience'**
  String discoveryProfileYears(int years);

  /// No description provided for @attorneyStatusActive.
  ///
  /// In en, this message translates to:
  /// **'Active'**
  String get attorneyStatusActive;

  /// No description provided for @attorneyStatusInactive.
  ///
  /// In en, this message translates to:
  /// **'Inactive'**
  String get attorneyStatusInactive;

  /// No description provided for @attorneyAdminTitle.
  ///
  /// In en, this message translates to:
  /// **'Attorney directory'**
  String get attorneyAdminTitle;

  /// No description provided for @attorneyAdminEntryTitle.
  ///
  /// In en, this message translates to:
  /// **'Attorney directory'**
  String get attorneyAdminEntryTitle;

  /// No description provided for @attorneyAdminEntrySubtitle.
  ///
  /// In en, this message translates to:
  /// **'Review and manage directory profiles.'**
  String get attorneyAdminEntrySubtitle;

  /// No description provided for @attorneyAdminCreate.
  ///
  /// In en, this message translates to:
  /// **'Add attorney'**
  String get attorneyAdminCreate;

  /// No description provided for @attorneyAdminEditTitle.
  ///
  /// In en, this message translates to:
  /// **'Edit attorney'**
  String get attorneyAdminEditTitle;

  /// No description provided for @attorneyAdminSave.
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get attorneyAdminSave;

  /// No description provided for @attorneyAdminDeactivate.
  ///
  /// In en, this message translates to:
  /// **'Deactivate'**
  String get attorneyAdminDeactivate;

  /// No description provided for @attorneyAdminDeactivateTitle.
  ///
  /// In en, this message translates to:
  /// **'Deactivate attorney?'**
  String get attorneyAdminDeactivateTitle;

  /// No description provided for @attorneyAdminDeactivateBody.
  ///
  /// In en, this message translates to:
  /// **'Deactivate {name}? The profile stays in the admin list but leaves the public directory.'**
  String attorneyAdminDeactivateBody(String name);

  /// No description provided for @attorneyAdminDeactivateFailed.
  ///
  /// In en, this message translates to:
  /// **'Unable to deactivate the profile. Please try again.'**
  String get attorneyAdminDeactivateFailed;

  /// No description provided for @attorneyAdminEmpty.
  ///
  /// In en, this message translates to:
  /// **'No attorney profiles yet.'**
  String get attorneyAdminEmpty;

  /// No description provided for @attorneyAdminError.
  ///
  /// In en, this message translates to:
  /// **'Unable to load attorney profiles.'**
  String get attorneyAdminError;

  /// No description provided for @attorneyAdminNote.
  ///
  /// In en, this message translates to:
  /// **'Profiles are maintained by the platform administrator. No credential verification is performed.'**
  String get attorneyAdminNote;

  /// No description provided for @attorneyAdminNameLabel.
  ///
  /// In en, this message translates to:
  /// **'Display name'**
  String get attorneyAdminNameLabel;

  /// No description provided for @attorneyAdminHeadlineLabel.
  ///
  /// In en, this message translates to:
  /// **'Headline (optional)'**
  String get attorneyAdminHeadlineLabel;

  /// No description provided for @attorneyAdminBioLabel.
  ///
  /// In en, this message translates to:
  /// **'Bio (optional)'**
  String get attorneyAdminBioLabel;

  /// No description provided for @attorneyAdminSpecialtiesLabel.
  ///
  /// In en, this message translates to:
  /// **'Specialties'**
  String get attorneyAdminSpecialtiesLabel;

  /// No description provided for @attorneyAdminLanguagesLabel.
  ///
  /// In en, this message translates to:
  /// **'Languages (optional)'**
  String get attorneyAdminLanguagesLabel;

  /// No description provided for @attorneyAdminLanguagesHint.
  ///
  /// In en, this message translates to:
  /// **'Comma separated, e.g. EN, AR'**
  String get attorneyAdminLanguagesHint;

  /// No description provided for @attorneyAdminCityLabel.
  ///
  /// In en, this message translates to:
  /// **'City (optional)'**
  String get attorneyAdminCityLabel;

  /// No description provided for @attorneyAdminYearsLabel.
  ///
  /// In en, this message translates to:
  /// **'Years of experience (optional)'**
  String get attorneyAdminYearsLabel;

  /// No description provided for @attorneyAdminNameRequired.
  ///
  /// In en, this message translates to:
  /// **'Enter a display name.'**
  String get attorneyAdminNameRequired;

  /// No description provided for @attorneyAdminNameTooShort.
  ///
  /// In en, this message translates to:
  /// **'Enter at least 2 characters.'**
  String get attorneyAdminNameTooShort;

  /// No description provided for @attorneyAdminYearsInvalid.
  ///
  /// In en, this message translates to:
  /// **'Enter a whole number from 0 to 80.'**
  String get attorneyAdminYearsInvalid;

  /// No description provided for @attorneyAdminSpecialtyRequired.
  ///
  /// In en, this message translates to:
  /// **'Select at least one specialty.'**
  String get attorneyAdminSpecialtyRequired;

  /// No description provided for @attorneyAdminSaveFailed.
  ///
  /// In en, this message translates to:
  /// **'Unable to save the profile. Please try again.'**
  String get attorneyAdminSaveFailed;

  /// No description provided for @matterTitle.
  ///
  /// In en, this message translates to:
  /// **'Matters'**
  String get matterTitle;

  /// No description provided for @matterFilterAll.
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get matterFilterAll;

  /// No description provided for @matterStatusOpen.
  ///
  /// In en, this message translates to:
  /// **'Open'**
  String get matterStatusOpen;

  /// No description provided for @matterStatusActive.
  ///
  /// In en, this message translates to:
  /// **'Active'**
  String get matterStatusActive;

  /// No description provided for @matterStatusClosed.
  ///
  /// In en, this message translates to:
  /// **'Closed'**
  String get matterStatusClosed;

  /// No description provided for @matterEmpty.
  ///
  /// In en, this message translates to:
  /// **'No matters match the filter.'**
  String get matterEmpty;

  /// No description provided for @matterError.
  ///
  /// In en, this message translates to:
  /// **'Unable to load matters.'**
  String get matterError;

  /// No description provided for @matterLocalOnlyNote.
  ///
  /// In en, this message translates to:
  /// **'Demo mode — synthetic matters only. No real cases are listed.'**
  String get matterLocalOnlyNote;

  /// No description provided for @matterEntryTitle.
  ///
  /// In en, this message translates to:
  /// **'My matters'**
  String get matterEntryTitle;

  /// No description provided for @matterEntrySubtitle.
  ///
  /// In en, this message translates to:
  /// **'Browse demo matter files — development demo.'**
  String get matterEntrySubtitle;

  /// No description provided for @matterEntrySubtitleConfigured.
  ///
  /// In en, this message translates to:
  /// **'Browse your matters and their case files.'**
  String get matterEntrySubtitleConfigured;

  /// No description provided for @matterDetailsTitle.
  ///
  /// In en, this message translates to:
  /// **'Matter details'**
  String get matterDetailsTitle;

  /// No description provided for @matterDetailsNotFound.
  ///
  /// In en, this message translates to:
  /// **'Matter not found.'**
  String get matterDetailsNotFound;

  /// No description provided for @matterDetailsPracticeArea.
  ///
  /// In en, this message translates to:
  /// **'Practice area'**
  String get matterDetailsPracticeArea;

  /// No description provided for @matterDetailsAssignedAttorney.
  ///
  /// In en, this message translates to:
  /// **'Assigned attorney'**
  String get matterDetailsAssignedAttorney;

  /// No description provided for @matterDetailsCreated.
  ///
  /// In en, this message translates to:
  /// **'Created'**
  String get matterDetailsCreated;

  /// No description provided for @matterCreateFab.
  ///
  /// In en, this message translates to:
  /// **'New matter'**
  String get matterCreateFab;

  /// No description provided for @matterCreateTitle.
  ///
  /// In en, this message translates to:
  /// **'Create matter'**
  String get matterCreateTitle;

  /// No description provided for @matterCreateTitleLabel.
  ///
  /// In en, this message translates to:
  /// **'Title'**
  String get matterCreateTitleLabel;

  /// No description provided for @matterCreateTitleHint.
  ///
  /// In en, this message translates to:
  /// **'Generic demo wording — never a real client or case name'**
  String get matterCreateTitleHint;

  /// No description provided for @matterCreatePracticeAreaLabel.
  ///
  /// In en, this message translates to:
  /// **'Practice area'**
  String get matterCreatePracticeAreaLabel;

  /// No description provided for @matterCreateAssignedClientLabel.
  ///
  /// In en, this message translates to:
  /// **'Assigned client (optional)'**
  String get matterCreateAssignedClientLabel;

  /// No description provided for @matterCreateAssignedAttorneyLabel.
  ///
  /// In en, this message translates to:
  /// **'Assigned attorney (optional)'**
  String get matterCreateAssignedAttorneyLabel;

  /// No description provided for @matterCreateAssigneeNone.
  ///
  /// In en, this message translates to:
  /// **'None'**
  String get matterCreateAssigneeNone;

  /// No description provided for @matterCreateNoOrg.
  ///
  /// In en, this message translates to:
  /// **'No active organization is selected. Choose an organization from the org hub, then return here to create a matter.'**
  String get matterCreateNoOrg;

  /// No description provided for @matterCreateSubmit.
  ///
  /// In en, this message translates to:
  /// **'Create matter'**
  String get matterCreateSubmit;

  /// No description provided for @matterCreateSuccessTitle.
  ///
  /// In en, this message translates to:
  /// **'Matter created'**
  String get matterCreateSuccessTitle;

  /// No description provided for @matterCreateSuccessBody.
  ///
  /// In en, this message translates to:
  /// **'Matter {id} was created.'**
  String matterCreateSuccessBody(String id);

  /// No description provided for @matterCreateSuccessNote.
  ///
  /// In en, this message translates to:
  /// **'You see it now because you created it. Others see it once it is assigned to them.'**
  String get matterCreateSuccessNote;

  /// No description provided for @matterCreateDone.
  ///
  /// In en, this message translates to:
  /// **'Done'**
  String get matterCreateDone;

  /// No description provided for @matterCreateErrorDenied.
  ///
  /// In en, this message translates to:
  /// **'You do not have permission to create matters in this organization.'**
  String get matterCreateErrorDenied;

  /// No description provided for @matterCreateErrorOwnerForbidden.
  ///
  /// In en, this message translates to:
  /// **'The platform owner cannot be assigned to a matter.'**
  String get matterCreateErrorOwnerForbidden;

  /// No description provided for @matterCreateErrorAssigneeInvalid.
  ///
  /// In en, this message translates to:
  /// **'The assigned member is not an active member of this organization.'**
  String get matterCreateErrorAssigneeInvalid;

  /// No description provided for @matterCreateErrorValidation.
  ///
  /// In en, this message translates to:
  /// **'A matter title is required.'**
  String get matterCreateErrorValidation;

  /// No description provided for @matterCreateErrorUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Matter creation is temporarily unavailable. Please try again.'**
  String get matterCreateErrorUnavailable;

  /// No description provided for @matterCreateErrorFailed.
  ///
  /// In en, this message translates to:
  /// **'Unable to create the matter. Please try again.'**
  String get matterCreateErrorFailed;

  /// No description provided for @vaultTitle.
  ///
  /// In en, this message translates to:
  /// **'Documents'**
  String get vaultTitle;

  /// No description provided for @vaultEmpty.
  ///
  /// In en, this message translates to:
  /// **'No documents are available.'**
  String get vaultEmpty;

  /// No description provided for @vaultError.
  ///
  /// In en, this message translates to:
  /// **'Unable to load documents.'**
  String get vaultError;

  /// No description provided for @vaultLocalOnlyNote.
  ///
  /// In en, this message translates to:
  /// **'Demo mode — synthetic document metadata only. No real files are listed.'**
  String get vaultLocalOnlyNote;

  /// No description provided for @documentDetailsTitle.
  ///
  /// In en, this message translates to:
  /// **'Document details'**
  String get documentDetailsTitle;

  /// No description provided for @documentDetailsType.
  ///
  /// In en, this message translates to:
  /// **'Type'**
  String get documentDetailsType;

  /// No description provided for @documentDetailsMatter.
  ///
  /// In en, this message translates to:
  /// **'Matter'**
  String get documentDetailsMatter;

  /// No description provided for @documentDetailsCreated.
  ///
  /// In en, this message translates to:
  /// **'Created'**
  String get documentDetailsCreated;

  /// No description provided for @documentDetailsNotFound.
  ///
  /// In en, this message translates to:
  /// **'Document not found.'**
  String get documentDetailsNotFound;

  /// No description provided for @viewMatter.
  ///
  /// In en, this message translates to:
  /// **'View matter'**
  String get viewMatter;

  /// No description provided for @vaultEntryTitle.
  ///
  /// In en, this message translates to:
  /// **'Document vault'**
  String get vaultEntryTitle;

  /// No description provided for @vaultEntrySubtitle.
  ///
  /// In en, this message translates to:
  /// **'Browse demo document metadata — development demo.'**
  String get vaultEntrySubtitle;

  /// No description provided for @vaultEntrySubtitleConfigured.
  ///
  /// In en, this message translates to:
  /// **'Browse the documents filed in your matters.'**
  String get vaultEntrySubtitleConfigured;

  /// No description provided for @documentTypeContract.
  ///
  /// In en, this message translates to:
  /// **'Contract'**
  String get documentTypeContract;

  /// No description provided for @documentTypeBrief.
  ///
  /// In en, this message translates to:
  /// **'Brief'**
  String get documentTypeBrief;

  /// No description provided for @documentTypeEvidence.
  ///
  /// In en, this message translates to:
  /// **'Evidence'**
  String get documentTypeEvidence;

  /// No description provided for @documentTypeCorrespondence.
  ///
  /// In en, this message translates to:
  /// **'Correspondence'**
  String get documentTypeCorrespondence;

  /// No description provided for @messagesTitle.
  ///
  /// In en, this message translates to:
  /// **'Messages'**
  String get messagesTitle;

  /// No description provided for @messagesEmpty.
  ///
  /// In en, this message translates to:
  /// **'No message threads are available.'**
  String get messagesEmpty;

  /// No description provided for @messagesError.
  ///
  /// In en, this message translates to:
  /// **'Unable to load message threads.'**
  String get messagesError;

  /// No description provided for @messagesLocalOnlyNote.
  ///
  /// In en, this message translates to:
  /// **'Demo mode — synthetic thread metadata only. No real messages are listed.'**
  String get messagesLocalOnlyNote;

  /// No description provided for @messagesEntryTitle.
  ///
  /// In en, this message translates to:
  /// **'Messages'**
  String get messagesEntryTitle;

  /// No description provided for @messagesEntrySubtitle.
  ///
  /// In en, this message translates to:
  /// **'Browse demo message threads — development demo.'**
  String get messagesEntrySubtitle;

  /// No description provided for @messagesEntrySubtitleConfigured.
  ///
  /// In en, this message translates to:
  /// **'Browse your message threads.'**
  String get messagesEntrySubtitleConfigured;

  /// No description provided for @messagesMessageCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =0{No messages} =1{1 message} other{{count} messages}}'**
  String messagesMessageCount(int count);

  /// No description provided for @messageThreadDetailTitle.
  ///
  /// In en, this message translates to:
  /// **'Thread messages'**
  String get messageThreadDetailTitle;

  /// No description provided for @messagesDetailEmpty.
  ///
  /// In en, this message translates to:
  /// **'No messages are available in this thread.'**
  String get messagesDetailEmpty;

  /// No description provided for @messagesDetailError.
  ///
  /// In en, this message translates to:
  /// **'Unable to load messages.'**
  String get messagesDetailError;

  /// No description provided for @messageComposerHint.
  ///
  /// In en, this message translates to:
  /// **'Type a message'**
  String get messageComposerHint;

  /// No description provided for @messageSend.
  ///
  /// In en, this message translates to:
  /// **'Send'**
  String get messageSend;

  /// No description provided for @messageErrorTooLong.
  ///
  /// In en, this message translates to:
  /// **'Message is too long. The maximum is {max} characters.'**
  String messageErrorTooLong(int max);

  /// No description provided for @messageErrorDenied.
  ///
  /// In en, this message translates to:
  /// **'You do not have permission to send messages on this thread.'**
  String get messageErrorDenied;

  /// No description provided for @messageErrorUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Sending is temporarily unavailable. Please try again.'**
  String get messageErrorUnavailable;

  /// No description provided for @messageErrorFailed.
  ///
  /// In en, this message translates to:
  /// **'Unable to send the message. Please try again.'**
  String get messageErrorFailed;

  /// No description provided for @searchTitle.
  ///
  /// In en, this message translates to:
  /// **'Search'**
  String get searchTitle;

  /// No description provided for @searchNoQuery.
  ///
  /// In en, this message translates to:
  /// **'Type a search term to find demo matters, documents, messages, or attorneys.'**
  String get searchNoQuery;

  /// No description provided for @searchEmpty.
  ///
  /// In en, this message translates to:
  /// **'No results match your search.'**
  String get searchEmpty;

  /// No description provided for @searchError.
  ///
  /// In en, this message translates to:
  /// **'Unable to run the search.'**
  String get searchError;

  /// No description provided for @searchPartialUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Some sources were unavailable — results may be incomplete.'**
  String get searchPartialUnavailable;

  /// No description provided for @searchLocalOnlyNote.
  ///
  /// In en, this message translates to:
  /// **'Demo mode — results come from synthetic lists only. No real data is searched.'**
  String get searchLocalOnlyNote;

  /// No description provided for @matterWorkspaceDocumentsTitle.
  ///
  /// In en, this message translates to:
  /// **'Documents'**
  String get matterWorkspaceDocumentsTitle;

  /// No description provided for @matterWorkspaceDocumentsEmpty.
  ///
  /// In en, this message translates to:
  /// **'No documents are available for this matter.'**
  String get matterWorkspaceDocumentsEmpty;

  /// No description provided for @matterWorkspaceMessagesTitle.
  ///
  /// In en, this message translates to:
  /// **'Messages'**
  String get matterWorkspaceMessagesTitle;

  /// No description provided for @matterWorkspaceMessagesEmpty.
  ///
  /// In en, this message translates to:
  /// **'No message threads are available for this matter.'**
  String get matterWorkspaceMessagesEmpty;

  /// No description provided for @matterWorkspaceFilesTitle.
  ///
  /// In en, this message translates to:
  /// **'Files'**
  String get matterWorkspaceFilesTitle;

  /// No description provided for @matterWorkspaceFilesEmpty.
  ///
  /// In en, this message translates to:
  /// **'No files are available for this matter.'**
  String get matterWorkspaceFilesEmpty;

  /// No description provided for @filesError.
  ///
  /// In en, this message translates to:
  /// **'Unable to load files.'**
  String get filesError;

  /// No description provided for @fileUploadAction.
  ///
  /// In en, this message translates to:
  /// **'Upload file'**
  String get fileUploadAction;

  /// No description provided for @fileUploading.
  ///
  /// In en, this message translates to:
  /// **'Uploading {fileName}…'**
  String fileUploading(String fileName);

  /// No description provided for @fileUploadSuccess.
  ///
  /// In en, this message translates to:
  /// **'File uploaded.'**
  String get fileUploadSuccess;

  /// No description provided for @fileUploadFailed.
  ///
  /// In en, this message translates to:
  /// **'Unable to upload the file. Please try again.'**
  String get fileUploadFailed;

  /// No description provided for @fileUploadTooLarge.
  ///
  /// In en, this message translates to:
  /// **'This file is too large. The maximum size is 25 MB.'**
  String get fileUploadTooLarge;

  /// No description provided for @fileUploadUnsupportedType.
  ///
  /// In en, this message translates to:
  /// **'This file type is not supported.'**
  String get fileUploadUnsupportedType;

  /// No description provided for @fileUploadDenied.
  ///
  /// In en, this message translates to:
  /// **'You do not have permission to upload files to this matter.'**
  String get fileUploadDenied;

  /// No description provided for @fileOpenAction.
  ///
  /// In en, this message translates to:
  /// **'Open'**
  String get fileOpenAction;

  /// No description provided for @fileOpenFailed.
  ///
  /// In en, this message translates to:
  /// **'Unable to open the file. Please try again.'**
  String get fileOpenFailed;

  /// No description provided for @fileSizeMb.
  ///
  /// In en, this message translates to:
  /// **'{value} MB'**
  String fileSizeMb(String value);

  /// No description provided for @fileSizeKb.
  ///
  /// In en, this message translates to:
  /// **'{value} KB'**
  String fileSizeKb(String value);

  /// No description provided for @fileSizeBytes.
  ///
  /// In en, this message translates to:
  /// **'{value} B'**
  String fileSizeBytes(String value);

  /// No description provided for @matterWorkspaceInvoicesTitle.
  ///
  /// In en, this message translates to:
  /// **'Invoices'**
  String get matterWorkspaceInvoicesTitle;

  /// No description provided for @matterWorkspaceInvoicesEmpty.
  ///
  /// In en, this message translates to:
  /// **'No invoices are available for this matter.'**
  String get matterWorkspaceInvoicesEmpty;

  /// No description provided for @invoicesTitle.
  ///
  /// In en, this message translates to:
  /// **'Invoices'**
  String get invoicesTitle;

  /// No description provided for @invoicesEmpty.
  ///
  /// In en, this message translates to:
  /// **'No invoices are available.'**
  String get invoicesEmpty;

  /// No description provided for @invoicesError.
  ///
  /// In en, this message translates to:
  /// **'Unable to load invoices.'**
  String get invoicesError;

  /// No description provided for @invoicesLocalOnlyNote.
  ///
  /// In en, this message translates to:
  /// **'Demo mode — synthetic invoice metadata only. No real payments are shown.'**
  String get invoicesLocalOnlyNote;

  /// No description provided for @invoiceDetailsTitle.
  ///
  /// In en, this message translates to:
  /// **'Invoice details'**
  String get invoiceDetailsTitle;

  /// No description provided for @invoiceDetailsStatus.
  ///
  /// In en, this message translates to:
  /// **'Status'**
  String get invoiceDetailsStatus;

  /// No description provided for @invoiceDetailsMatter.
  ///
  /// In en, this message translates to:
  /// **'Matter'**
  String get invoiceDetailsMatter;

  /// No description provided for @invoiceDetailsIssued.
  ///
  /// In en, this message translates to:
  /// **'Issued'**
  String get invoiceDetailsIssued;

  /// No description provided for @invoiceDetailsDue.
  ///
  /// In en, this message translates to:
  /// **'Due'**
  String get invoiceDetailsDue;

  /// No description provided for @invoiceDetailsAmount.
  ///
  /// In en, this message translates to:
  /// **'Amount'**
  String get invoiceDetailsAmount;

  /// No description provided for @invoiceDetailsNotFound.
  ///
  /// In en, this message translates to:
  /// **'Invoice not found.'**
  String get invoiceDetailsNotFound;

  /// No description provided for @invoicesEntryTitle.
  ///
  /// In en, this message translates to:
  /// **'Billing'**
  String get invoicesEntryTitle;

  /// No description provided for @invoicesEntrySubtitle.
  ///
  /// In en, this message translates to:
  /// **'Browse demo invoice metadata — development demo.'**
  String get invoicesEntrySubtitle;

  /// No description provided for @invoicesEntrySubtitleConfigured.
  ///
  /// In en, this message translates to:
  /// **'Browse invoices and their payment status.'**
  String get invoicesEntrySubtitleConfigured;

  /// No description provided for @invoiceStatusIssued.
  ///
  /// In en, this message translates to:
  /// **'Issued'**
  String get invoiceStatusIssued;

  /// No description provided for @invoiceStatusPaid.
  ///
  /// In en, this message translates to:
  /// **'Paid'**
  String get invoiceStatusPaid;

  /// No description provided for @invoicePayAction.
  ///
  /// In en, this message translates to:
  /// **'Pay'**
  String get invoicePayAction;

  /// No description provided for @paymentSheetTitle.
  ///
  /// In en, this message translates to:
  /// **'Invoice payment'**
  String get paymentSheetTitle;

  /// No description provided for @paymentPreparing.
  ///
  /// In en, this message translates to:
  /// **'Preparing secure checkout…'**
  String get paymentPreparing;

  /// No description provided for @paymentWaiting.
  ///
  /// In en, this message translates to:
  /// **'Waiting for payment confirmation…'**
  String get paymentWaiting;

  /// No description provided for @paymentSuccessTitle.
  ///
  /// In en, this message translates to:
  /// **'Payment successful'**
  String get paymentSuccessTitle;

  /// No description provided for @paymentSuccessBody.
  ///
  /// In en, this message translates to:
  /// **'Your payment was confirmed. The invoice will be marked as paid.'**
  String get paymentSuccessBody;

  /// No description provided for @paymentDemoSuccessBody.
  ///
  /// In en, this message translates to:
  /// **'Demo payment simulated — no charge was made and the invoice is unchanged.'**
  String get paymentDemoSuccessBody;

  /// No description provided for @paymentFailedTitle.
  ///
  /// In en, this message translates to:
  /// **'Payment failed'**
  String get paymentFailedTitle;

  /// No description provided for @paymentFailedBody.
  ///
  /// In en, this message translates to:
  /// **'The payment did not go through. You can try again.'**
  String get paymentFailedBody;

  /// No description provided for @paymentCancelledTitle.
  ///
  /// In en, this message translates to:
  /// **'Payment cancelled'**
  String get paymentCancelledTitle;

  /// No description provided for @paymentCancelledBody.
  ///
  /// In en, this message translates to:
  /// **'The payment was cancelled. You can try again.'**
  String get paymentCancelledBody;

  /// No description provided for @paymentExpiredTitle.
  ///
  /// In en, this message translates to:
  /// **'Payment expired'**
  String get paymentExpiredTitle;

  /// No description provided for @paymentExpiredBody.
  ///
  /// In en, this message translates to:
  /// **'The checkout session expired. You can start a new payment.'**
  String get paymentExpiredBody;

  /// No description provided for @paymentCheckStatus.
  ///
  /// In en, this message translates to:
  /// **'Check status'**
  String get paymentCheckStatus;

  /// No description provided for @paymentRetry.
  ///
  /// In en, this message translates to:
  /// **'Try again'**
  String get paymentRetry;

  /// No description provided for @paymentClose.
  ///
  /// In en, this message translates to:
  /// **'Close'**
  String get paymentClose;

  /// No description provided for @paymentOpenCheckout.
  ///
  /// In en, this message translates to:
  /// **'Open checkout'**
  String get paymentOpenCheckout;

  /// No description provided for @paymentUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Payments are unavailable right now. Please try again.'**
  String get paymentUnavailable;

  /// No description provided for @paymentDemoNote.
  ///
  /// In en, this message translates to:
  /// **'Demo only — no real charge.'**
  String get paymentDemoNote;

  /// No description provided for @paymentHostedCheckoutNote.
  ///
  /// In en, this message translates to:
  /// **'Complete the payment in the secure hosted checkout, then come back to this screen.'**
  String get paymentHostedCheckoutNote;

  /// No description provided for @paymentDemoSuccess.
  ///
  /// In en, this message translates to:
  /// **'Simulate success'**
  String get paymentDemoSuccess;

  /// No description provided for @paymentDemoFailure.
  ///
  /// In en, this message translates to:
  /// **'Simulate failure'**
  String get paymentDemoFailure;

  /// No description provided for @paymentDemoCancel.
  ///
  /// In en, this message translates to:
  /// **'Simulate cancel'**
  String get paymentDemoCancel;

  /// No description provided for @orgAuditTitle.
  ///
  /// In en, this message translates to:
  /// **'Audit trail'**
  String get orgAuditTitle;

  /// No description provided for @orgAuditEmpty.
  ///
  /// In en, this message translates to:
  /// **'No audit events recorded yet.'**
  String get orgAuditEmpty;

  /// No description provided for @orgAuditNoOrganization.
  ///
  /// In en, this message translates to:
  /// **'No organization selected.'**
  String get orgAuditNoOrganization;

  /// No description provided for @orgAuditDenied.
  ///
  /// In en, this message translates to:
  /// **'You do not have permission to view this organization\'s audit trail.'**
  String get orgAuditDenied;

  /// No description provided for @orgAuditError.
  ///
  /// In en, this message translates to:
  /// **'Unable to load the audit trail.'**
  String get orgAuditError;

  /// No description provided for @orgAuditRetry.
  ///
  /// In en, this message translates to:
  /// **'Try again'**
  String get orgAuditRetry;

  /// No description provided for @orgAuditHubEntry.
  ///
  /// In en, this message translates to:
  /// **'View audit trail'**
  String get orgAuditHubEntry;

  /// No description provided for @orgAuditOutcomeAllowed.
  ///
  /// In en, this message translates to:
  /// **'Allowed'**
  String get orgAuditOutcomeAllowed;

  /// No description provided for @orgAuditOutcomeDenied.
  ///
  /// In en, this message translates to:
  /// **'Denied'**
  String get orgAuditOutcomeDenied;

  /// No description provided for @auditEventMemberRoleChange.
  ///
  /// In en, this message translates to:
  /// **'Member role changed'**
  String get auditEventMemberRoleChange;

  /// No description provided for @auditEventMemberInvite.
  ///
  /// In en, this message translates to:
  /// **'Member invited'**
  String get auditEventMemberInvite;

  /// No description provided for @auditEventMemberSuspend.
  ///
  /// In en, this message translates to:
  /// **'Member suspended'**
  String get auditEventMemberSuspend;

  /// No description provided for @alertsTitle.
  ///
  /// In en, this message translates to:
  /// **'Compliance alerts'**
  String get alertsTitle;

  /// No description provided for @alertsError.
  ///
  /// In en, this message translates to:
  /// **'Unable to load compliance alerts.'**
  String get alertsError;

  /// No description provided for @alertsLocalOnlyNote.
  ///
  /// In en, this message translates to:
  /// **'Demo mode — synthetic alerts only. No real compliance event is shown.'**
  String get alertsLocalOnlyNote;

  /// No description provided for @alertsEntryTitle.
  ///
  /// In en, this message translates to:
  /// **'Compliance alerts'**
  String get alertsEntryTitle;

  /// No description provided for @alertsEntrySubtitle.
  ///
  /// In en, this message translates to:
  /// **'Browse demo alerts — development demo.'**
  String get alertsEntrySubtitle;

  /// No description provided for @alertsEntrySubtitleConfigured.
  ///
  /// In en, this message translates to:
  /// **'Review organization compliance alerts.'**
  String get alertsEntrySubtitleConfigured;

  /// No description provided for @alertsStoredNote.
  ///
  /// In en, this message translates to:
  /// **'Alerts are recorded for this organization. No automated legal verification is performed.'**
  String get alertsStoredNote;

  /// No description provided for @alertsEmptyFiltered.
  ///
  /// In en, this message translates to:
  /// **'No alerts match this filter.'**
  String get alertsEmptyFiltered;

  /// No description provided for @alertsFilterAll.
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get alertsFilterAll;

  /// No description provided for @alertsCreateFab.
  ///
  /// In en, this message translates to:
  /// **'New alert'**
  String get alertsCreateFab;

  /// No description provided for @alertStatusOpen.
  ///
  /// In en, this message translates to:
  /// **'Open'**
  String get alertStatusOpen;

  /// No description provided for @alertStatusAcknowledged.
  ///
  /// In en, this message translates to:
  /// **'Acknowledged'**
  String get alertStatusAcknowledged;

  /// No description provided for @alertStatusResolved.
  ///
  /// In en, this message translates to:
  /// **'Resolved'**
  String get alertStatusResolved;

  /// No description provided for @alertKindDeadline.
  ///
  /// In en, this message translates to:
  /// **'Deadline'**
  String get alertKindDeadline;

  /// No description provided for @alertKindConflict.
  ///
  /// In en, this message translates to:
  /// **'Conflict check'**
  String get alertKindConflict;

  /// No description provided for @alertKindRetention.
  ///
  /// In en, this message translates to:
  /// **'Retention'**
  String get alertKindRetention;

  /// No description provided for @alertKindFiling.
  ///
  /// In en, this message translates to:
  /// **'Filing'**
  String get alertKindFiling;

  /// No description provided for @alertKindOther.
  ///
  /// In en, this message translates to:
  /// **'Other'**
  String get alertKindOther;

  /// No description provided for @alertSeverityLow.
  ///
  /// In en, this message translates to:
  /// **'Low'**
  String get alertSeverityLow;

  /// No description provided for @alertSeverityMedium.
  ///
  /// In en, this message translates to:
  /// **'Medium'**
  String get alertSeverityMedium;

  /// No description provided for @alertSeverityHigh.
  ///
  /// In en, this message translates to:
  /// **'High'**
  String get alertSeverityHigh;

  /// No description provided for @alertSeverityCritical.
  ///
  /// In en, this message translates to:
  /// **'Critical'**
  String get alertSeverityCritical;

  /// No description provided for @alertCreateTitle.
  ///
  /// In en, this message translates to:
  /// **'New compliance alert'**
  String get alertCreateTitle;

  /// No description provided for @alertCreateTitleLabel.
  ///
  /// In en, this message translates to:
  /// **'Title'**
  String get alertCreateTitleLabel;

  /// No description provided for @alertCreateTitleHint.
  ///
  /// In en, this message translates to:
  /// **'e.g. Filing deadline review'**
  String get alertCreateTitleHint;

  /// No description provided for @alertCreateTitleTooShort.
  ///
  /// In en, this message translates to:
  /// **'Title must be at least 2 characters.'**
  String get alertCreateTitleTooShort;

  /// No description provided for @alertCreateTitleTooLong.
  ///
  /// In en, this message translates to:
  /// **'Title must be 160 characters or fewer.'**
  String get alertCreateTitleTooLong;

  /// No description provided for @alertCreateKindLabel.
  ///
  /// In en, this message translates to:
  /// **'Kind'**
  String get alertCreateKindLabel;

  /// No description provided for @alertCreateSeverityLabel.
  ///
  /// In en, this message translates to:
  /// **'Severity'**
  String get alertCreateSeverityLabel;

  /// No description provided for @alertCreateDescriptionLabel.
  ///
  /// In en, this message translates to:
  /// **'Description (optional)'**
  String get alertCreateDescriptionLabel;

  /// No description provided for @alertCreateDescriptionTooLong.
  ///
  /// In en, this message translates to:
  /// **'Description must be 4000 characters or fewer.'**
  String get alertCreateDescriptionTooLong;

  /// No description provided for @alertCreateSubmit.
  ///
  /// In en, this message translates to:
  /// **'Create alert'**
  String get alertCreateSubmit;

  /// No description provided for @alertCreateSuccess.
  ///
  /// In en, this message translates to:
  /// **'Alert created.'**
  String get alertCreateSuccess;

  /// No description provided for @alertCreateNoOrg.
  ///
  /// In en, this message translates to:
  /// **'Select an organization before creating an alert.'**
  String get alertCreateNoOrg;

  /// No description provided for @alertDetailKind.
  ///
  /// In en, this message translates to:
  /// **'Kind'**
  String get alertDetailKind;

  /// No description provided for @alertDetailSeverity.
  ///
  /// In en, this message translates to:
  /// **'Severity'**
  String get alertDetailSeverity;

  /// No description provided for @alertDetailCreated.
  ///
  /// In en, this message translates to:
  /// **'Created'**
  String get alertDetailCreated;

  /// No description provided for @alertDetailDue.
  ///
  /// In en, this message translates to:
  /// **'Due'**
  String get alertDetailDue;

  /// No description provided for @alertDetailDescription.
  ///
  /// In en, this message translates to:
  /// **'Description'**
  String get alertDetailDescription;

  /// No description provided for @alertDetailAcknowledged.
  ///
  /// In en, this message translates to:
  /// **'Acknowledged'**
  String get alertDetailAcknowledged;

  /// No description provided for @alertDetailResolved.
  ///
  /// In en, this message translates to:
  /// **'Resolved'**
  String get alertDetailResolved;

  /// No description provided for @alertAcknowledgeAction.
  ///
  /// In en, this message translates to:
  /// **'Acknowledge alert'**
  String get alertAcknowledgeAction;

  /// No description provided for @alertResolveAction.
  ///
  /// In en, this message translates to:
  /// **'Resolve alert'**
  String get alertResolveAction;

  /// No description provided for @alertResolveNoteLabel.
  ///
  /// In en, this message translates to:
  /// **'Note (optional)'**
  String get alertResolveNoteLabel;

  /// No description provided for @alertAcknowledgedSuccess.
  ///
  /// In en, this message translates to:
  /// **'Alert acknowledged.'**
  String get alertAcknowledgedSuccess;

  /// No description provided for @alertResolvedSuccess.
  ///
  /// In en, this message translates to:
  /// **'Alert resolved.'**
  String get alertResolvedSuccess;

  /// No description provided for @alertErrorDenied.
  ///
  /// In en, this message translates to:
  /// **'You do not have permission to do that.'**
  String get alertErrorDenied;

  /// No description provided for @alertErrorUnavailable.
  ///
  /// In en, this message translates to:
  /// **'The service is temporarily unavailable. Please try again.'**
  String get alertErrorUnavailable;

  /// No description provided for @alertErrorInvalid.
  ///
  /// In en, this message translates to:
  /// **'The alert can no longer be updated. Refresh and try again.'**
  String get alertErrorInvalid;

  /// No description provided for @alertErrorFailed.
  ///
  /// In en, this message translates to:
  /// **'Something went wrong. Please try again.'**
  String get alertErrorFailed;

  /// No description provided for @tasksTitle.
  ///
  /// In en, this message translates to:
  /// **'Task board'**
  String get tasksTitle;

  /// No description provided for @tasksEmpty.
  ///
  /// In en, this message translates to:
  /// **'No tasks are available.'**
  String get tasksEmpty;

  /// No description provided for @tasksError.
  ///
  /// In en, this message translates to:
  /// **'Unable to load tasks.'**
  String get tasksError;

  /// No description provided for @tasksLocalOnlyNote.
  ///
  /// In en, this message translates to:
  /// **'Demo mode — synthetic tasks only. No real case work is listed.'**
  String get tasksLocalOnlyNote;

  /// No description provided for @tasksEntryTitle.
  ///
  /// In en, this message translates to:
  /// **'Task board'**
  String get tasksEntryTitle;

  /// No description provided for @tasksEntrySubtitle.
  ///
  /// In en, this message translates to:
  /// **'Browse demo tasks — development demo.'**
  String get tasksEntrySubtitle;

  /// No description provided for @tasksEntrySubtitleConfigured.
  ///
  /// In en, this message translates to:
  /// **'Browse the tasks assigned to you.'**
  String get tasksEntrySubtitleConfigured;

  /// No description provided for @taskStatusTodo.
  ///
  /// In en, this message translates to:
  /// **'To do'**
  String get taskStatusTodo;

  /// No description provided for @taskStatusInProgress.
  ///
  /// In en, this message translates to:
  /// **'In progress'**
  String get taskStatusInProgress;

  /// No description provided for @taskStatusBlocked.
  ///
  /// In en, this message translates to:
  /// **'Blocked'**
  String get taskStatusBlocked;

  /// No description provided for @taskStatusDone.
  ///
  /// In en, this message translates to:
  /// **'Done'**
  String get taskStatusDone;

  /// No description provided for @taskAcknowledge.
  ///
  /// In en, this message translates to:
  /// **'Acknowledge'**
  String get taskAcknowledge;

  /// No description provided for @taskAcknowledged.
  ///
  /// In en, this message translates to:
  /// **'Acknowledged'**
  String get taskAcknowledged;

  /// Button label that opens the create-task sheet from the task board header.
  ///
  /// In en, this message translates to:
  /// **'New task'**
  String get taskCreateAction;

  /// Title of the create-task bottom sheet.
  ///
  /// In en, this message translates to:
  /// **'New task'**
  String get taskCreateTitle;

  /// Label above the task title field in the create-task sheet.
  ///
  /// In en, this message translates to:
  /// **'Task title'**
  String get taskCreateTitleLabel;

  /// Placeholder example for the task title field.
  ///
  /// In en, this message translates to:
  /// **'e.g. Draft response checklist'**
  String get taskCreateTitleHint;

  /// Label for the matter dropdown in the create-task sheet.
  ///
  /// In en, this message translates to:
  /// **'Matter'**
  String get taskCreateMatterLabel;

  /// Placeholder shown when no matter is selected.
  ///
  /// In en, this message translates to:
  /// **'Select a matter'**
  String get taskCreateMatterHint;

  /// Submit button of the create-task sheet.
  ///
  /// In en, this message translates to:
  /// **'Create task'**
  String get taskCreateSubmit;

  /// Honest empty state when the matter list is empty.
  ///
  /// In en, this message translates to:
  /// **'No matters are available to create a task on.'**
  String get taskCreateNoMatters;

  /// Inline error when the matter list fails to load.
  ///
  /// In en, this message translates to:
  /// **'Unable to load matters. Please try again.'**
  String get taskCreateMattersError;

  /// Tooltip of a task row's assign button.
  ///
  /// In en, this message translates to:
  /// **'Assign'**
  String get taskAssignAction;

  /// Title of the assign-task bottom sheet.
  ///
  /// In en, this message translates to:
  /// **'Assign task'**
  String get taskAssignTitle;

  /// Label for the assignee dropdown in the assign-task sheet.
  ///
  /// In en, this message translates to:
  /// **'Assignee'**
  String get taskAssignMemberLabel;

  /// Dropdown option that clears the task assignee.
  ///
  /// In en, this message translates to:
  /// **'Unassigned'**
  String get taskAssignUnassigned;

  /// Submit button of the assign-task sheet.
  ///
  /// In en, this message translates to:
  /// **'Save assignment'**
  String get taskAssignSubmit;

  /// Inline error when the assignable roster fails to load.
  ///
  /// In en, this message translates to:
  /// **'Unable to load members. Please try again.'**
  String get taskAssignMembersError;

  /// Neutral row shown when the task's current assignee is not in the active roster.
  ///
  /// In en, this message translates to:
  /// **'Current assignee unavailable'**
  String get taskAssigneeUnavailable;

  /// Localized task action denial.
  ///
  /// In en, this message translates to:
  /// **'You do not have permission to do that.'**
  String get taskErrorDenied;

  /// Localized task action outage.
  ///
  /// In en, this message translates to:
  /// **'This is temporarily unavailable. Please try again.'**
  String get taskErrorUnavailable;

  /// Localized task action validation refusal.
  ///
  /// In en, this message translates to:
  /// **'That change is not valid. Check the details and try again.'**
  String get taskErrorInvalid;

  /// Localized generic task action failure.
  ///
  /// In en, this message translates to:
  /// **'Something went wrong. Please try again.'**
  String get taskErrorFailed;

  /// No description provided for @approvalsTitle.
  ///
  /// In en, this message translates to:
  /// **'Pending approvals'**
  String get approvalsTitle;

  /// No description provided for @approvalsError.
  ///
  /// In en, this message translates to:
  /// **'Unable to load approvals.'**
  String get approvalsError;

  /// No description provided for @approvalsLocalOnlyNote.
  ///
  /// In en, this message translates to:
  /// **'Demo mode — synthetic redacted rows only. No real approval is pending.'**
  String get approvalsLocalOnlyNote;

  /// No description provided for @approvalsEntryTitle.
  ///
  /// In en, this message translates to:
  /// **'Pending approvals'**
  String get approvalsEntryTitle;

  /// No description provided for @approvalsEntrySubtitle.
  ///
  /// In en, this message translates to:
  /// **'Browse demo approvals — development demo.'**
  String get approvalsEntrySubtitle;

  /// No description provided for @approvalsEntrySubtitleConfigured.
  ///
  /// In en, this message translates to:
  /// **'Review organization approval requests.'**
  String get approvalsEntrySubtitleConfigured;

  /// No description provided for @approvalStatusPending.
  ///
  /// In en, this message translates to:
  /// **'Pending'**
  String get approvalStatusPending;

  /// No description provided for @approvalStatusApproved.
  ///
  /// In en, this message translates to:
  /// **'Approved'**
  String get approvalStatusApproved;

  /// No description provided for @approvalStatusDenied.
  ///
  /// In en, this message translates to:
  /// **'Denied'**
  String get approvalStatusDenied;

  /// No description provided for @approvalStatusCancelled.
  ///
  /// In en, this message translates to:
  /// **'Cancelled'**
  String get approvalStatusCancelled;

  /// No description provided for @approvalsScreenTitle.
  ///
  /// In en, this message translates to:
  /// **'Approvals'**
  String get approvalsScreenTitle;

  /// No description provided for @approvalsStoredNote.
  ///
  /// In en, this message translates to:
  /// **'Requests are stored for this organization.'**
  String get approvalsStoredNote;

  /// No description provided for @approvalsEmptyFiltered.
  ///
  /// In en, this message translates to:
  /// **'No approvals match this filter.'**
  String get approvalsEmptyFiltered;

  /// No description provided for @approvalsFilterAll.
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get approvalsFilterAll;

  /// No description provided for @approvalsCreateFab.
  ///
  /// In en, this message translates to:
  /// **'New request'**
  String get approvalsCreateFab;

  /// No description provided for @approvalKindConflict.
  ///
  /// In en, this message translates to:
  /// **'Conflict check'**
  String get approvalKindConflict;

  /// No description provided for @approvalKindWaiver.
  ///
  /// In en, this message translates to:
  /// **'Waiver'**
  String get approvalKindWaiver;

  /// No description provided for @approvalKindFiling.
  ///
  /// In en, this message translates to:
  /// **'Filing'**
  String get approvalKindFiling;

  /// No description provided for @approvalKindExpense.
  ///
  /// In en, this message translates to:
  /// **'Expense'**
  String get approvalKindExpense;

  /// No description provided for @approvalKindOther.
  ///
  /// In en, this message translates to:
  /// **'Other'**
  String get approvalKindOther;

  /// No description provided for @approvalCreateTitle.
  ///
  /// In en, this message translates to:
  /// **'New approval request'**
  String get approvalCreateTitle;

  /// No description provided for @approvalCreateTitleLabel.
  ///
  /// In en, this message translates to:
  /// **'Title'**
  String get approvalCreateTitleLabel;

  /// No description provided for @approvalCreateTitleHint.
  ///
  /// In en, this message translates to:
  /// **'e.g. Conflict waiver for a new matter'**
  String get approvalCreateTitleHint;

  /// No description provided for @approvalCreateTitleTooShort.
  ///
  /// In en, this message translates to:
  /// **'Title must be at least 2 characters.'**
  String get approvalCreateTitleTooShort;

  /// No description provided for @approvalCreateTitleTooLong.
  ///
  /// In en, this message translates to:
  /// **'Title must be 160 characters or fewer.'**
  String get approvalCreateTitleTooLong;

  /// No description provided for @approvalCreateKindLabel.
  ///
  /// In en, this message translates to:
  /// **'Kind'**
  String get approvalCreateKindLabel;

  /// No description provided for @approvalCreateMatterLabel.
  ///
  /// In en, this message translates to:
  /// **'Matter (optional)'**
  String get approvalCreateMatterLabel;

  /// No description provided for @approvalCreateMatterNone.
  ///
  /// In en, this message translates to:
  /// **'No matter'**
  String get approvalCreateMatterNone;

  /// No description provided for @approvalCreateMattersError.
  ///
  /// In en, this message translates to:
  /// **'Unable to load matters. You can still submit without a matter.'**
  String get approvalCreateMattersError;

  /// No description provided for @approvalCreateDescriptionLabel.
  ///
  /// In en, this message translates to:
  /// **'Description (optional)'**
  String get approvalCreateDescriptionLabel;

  /// No description provided for @approvalCreateDescriptionTooLong.
  ///
  /// In en, this message translates to:
  /// **'Description must be 4000 characters or fewer.'**
  String get approvalCreateDescriptionTooLong;

  /// No description provided for @approvalCreateSubmit.
  ///
  /// In en, this message translates to:
  /// **'Submit request'**
  String get approvalCreateSubmit;

  /// No description provided for @approvalCreateSuccess.
  ///
  /// In en, this message translates to:
  /// **'Request submitted.'**
  String get approvalCreateSuccess;

  /// No description provided for @approvalCreateNoOrg.
  ///
  /// In en, this message translates to:
  /// **'Select an organization before creating a request.'**
  String get approvalCreateNoOrg;

  /// No description provided for @approvalDetailKind.
  ///
  /// In en, this message translates to:
  /// **'Kind'**
  String get approvalDetailKind;

  /// No description provided for @approvalDetailCreated.
  ///
  /// In en, this message translates to:
  /// **'Created'**
  String get approvalDetailCreated;

  /// No description provided for @approvalDetailDescription.
  ///
  /// In en, this message translates to:
  /// **'Description'**
  String get approvalDetailDescription;

  /// No description provided for @approvalDetailDecided.
  ///
  /// In en, this message translates to:
  /// **'Decided'**
  String get approvalDetailDecided;

  /// No description provided for @approvalDetailDecisionNote.
  ///
  /// In en, this message translates to:
  /// **'Decision note'**
  String get approvalDetailDecisionNote;

  /// No description provided for @approvalApprove.
  ///
  /// In en, this message translates to:
  /// **'Approve'**
  String get approvalApprove;

  /// No description provided for @approvalReject.
  ///
  /// In en, this message translates to:
  /// **'Reject'**
  String get approvalReject;

  /// No description provided for @approvalDecideNoteLabel.
  ///
  /// In en, this message translates to:
  /// **'Note (required to reject)'**
  String get approvalDecideNoteLabel;

  /// No description provided for @approvalRejectNoteRequired.
  ///
  /// In en, this message translates to:
  /// **'Add a note of at least 2 characters to reject.'**
  String get approvalRejectNoteRequired;

  /// No description provided for @approvalCancelAction.
  ///
  /// In en, this message translates to:
  /// **'Cancel request'**
  String get approvalCancelAction;

  /// No description provided for @approvalCancelConfirmTitle.
  ///
  /// In en, this message translates to:
  /// **'Cancel this request?'**
  String get approvalCancelConfirmTitle;

  /// No description provided for @approvalCancelConfirmBody.
  ///
  /// In en, this message translates to:
  /// **'The request will be marked as cancelled. This cannot be undone.'**
  String get approvalCancelConfirmBody;

  /// No description provided for @approvalDecidedApproved.
  ///
  /// In en, this message translates to:
  /// **'Request approved.'**
  String get approvalDecidedApproved;

  /// No description provided for @approvalDecidedRejected.
  ///
  /// In en, this message translates to:
  /// **'Request rejected.'**
  String get approvalDecidedRejected;

  /// No description provided for @approvalCancelled.
  ///
  /// In en, this message translates to:
  /// **'Request cancelled.'**
  String get approvalCancelled;

  /// No description provided for @approvalErrorDenied.
  ///
  /// In en, this message translates to:
  /// **'You do not have permission to do that.'**
  String get approvalErrorDenied;

  /// No description provided for @approvalErrorUnavailable.
  ///
  /// In en, this message translates to:
  /// **'The service is temporarily unavailable. Please try again.'**
  String get approvalErrorUnavailable;

  /// No description provided for @approvalErrorInvalid.
  ///
  /// In en, this message translates to:
  /// **'The request can no longer be updated. Refresh and try again.'**
  String get approvalErrorInvalid;

  /// No description provided for @approvalErrorFailed.
  ///
  /// In en, this message translates to:
  /// **'Something went wrong. Please try again.'**
  String get approvalErrorFailed;

  /// No description provided for @notificationsFeedTitle.
  ///
  /// In en, this message translates to:
  /// **'Notification feed'**
  String get notificationsFeedTitle;

  /// No description provided for @notificationsFeedEmpty.
  ///
  /// In en, this message translates to:
  /// **'No notifications are available.'**
  String get notificationsFeedEmpty;

  /// No description provided for @notificationsFeedError.
  ///
  /// In en, this message translates to:
  /// **'Unable to load notifications.'**
  String get notificationsFeedError;

  /// No description provided for @notificationsFeedLocalOnlyNote.
  ///
  /// In en, this message translates to:
  /// **'Demo mode — synthetic notification metadata only. No push or delivery is shown.'**
  String get notificationsFeedLocalOnlyNote;

  /// No description provided for @notificationsFeedEntryTitle.
  ///
  /// In en, this message translates to:
  /// **'Notification feed'**
  String get notificationsFeedEntryTitle;

  /// No description provided for @notificationsFeedEntrySubtitle.
  ///
  /// In en, this message translates to:
  /// **'View org activity alerts — read-only demo feed.'**
  String get notificationsFeedEntrySubtitle;

  /// No description provided for @notificationsFeedEntrySubtitleConfigured.
  ///
  /// In en, this message translates to:
  /// **'View your organization\'s activity alerts.'**
  String get notificationsFeedEntrySubtitleConfigured;

  /// No description provided for @notificationCategoryAppointment.
  ///
  /// In en, this message translates to:
  /// **'Appointment'**
  String get notificationCategoryAppointment;

  /// No description provided for @notificationCategoryActivity.
  ///
  /// In en, this message translates to:
  /// **'Activity'**
  String get notificationCategoryActivity;

  /// No description provided for @notificationCategorySystem.
  ///
  /// In en, this message translates to:
  /// **'System'**
  String get notificationCategorySystem;

  /// No description provided for @aiResearchTitle.
  ///
  /// In en, this message translates to:
  /// **'AI research'**
  String get aiResearchTitle;

  /// No description provided for @aiResearchAdvisoryBanner.
  ///
  /// In en, this message translates to:
  /// **'AI-suggested — not legal advice. Demo research over synthetic demo data only.'**
  String get aiResearchAdvisoryBanner;

  /// No description provided for @aiResearchFieldHint.
  ///
  /// In en, this message translates to:
  /// **'Ask a research question…'**
  String get aiResearchFieldHint;

  /// No description provided for @aiResearchIdlePrompt.
  ///
  /// In en, this message translates to:
  /// **'Ask a question to search the demo research corpus.'**
  String get aiResearchIdlePrompt;

  /// No description provided for @aiResearchNoMatches.
  ///
  /// In en, this message translates to:
  /// **'No matches in the demo corpus. Try different words.'**
  String get aiResearchNoMatches;

  /// No description provided for @aiResearchError.
  ///
  /// In en, this message translates to:
  /// **'Unable to run the research query.'**
  String get aiResearchError;

  /// No description provided for @aiResearchLocalOnlyNote.
  ///
  /// In en, this message translates to:
  /// **'Demo mode — synthetic findings with citations only. Nothing is stored or sent.'**
  String get aiResearchLocalOnlyNote;

  /// No description provided for @aiResearchCitationsLabel.
  ///
  /// In en, this message translates to:
  /// **'Sources'**
  String get aiResearchCitationsLabel;

  /// No description provided for @aiResearchEntryTitle.
  ///
  /// In en, this message translates to:
  /// **'AI research'**
  String get aiResearchEntryTitle;

  /// No description provided for @aiResearchEntrySubtitle.
  ///
  /// In en, this message translates to:
  /// **'Ask the demo research assistant — advisory only.'**
  String get aiResearchEntrySubtitle;

  /// No description provided for @notificationsFeedUnreadSemantics.
  ///
  /// In en, this message translates to:
  /// **'Unread notification. Tap to mark as read.'**
  String get notificationsFeedUnreadSemantics;

  /// No description provided for @notificationsFeedMutedEmpty.
  ///
  /// In en, this message translates to:
  /// **'Notifications are muted in your notification settings.'**
  String get notificationsFeedMutedEmpty;

  /// No description provided for @videoTitle.
  ///
  /// In en, this message translates to:
  /// **'Video consultations'**
  String get videoTitle;

  /// No description provided for @videoEmpty.
  ///
  /// In en, this message translates to:
  /// **'No video consultations yet.'**
  String get videoEmpty;

  /// No description provided for @videoError.
  ///
  /// In en, this message translates to:
  /// **'Unable to load video consultations.'**
  String get videoError;

  /// No description provided for @videoLocalOnlyNote.
  ///
  /// In en, this message translates to:
  /// **'Demo mode — sample sessions only. Video calls require a configured deployment.'**
  String get videoLocalOnlyNote;

  /// No description provided for @videoEntryTitle.
  ///
  /// In en, this message translates to:
  /// **'Video consultation'**
  String get videoEntryTitle;

  /// No description provided for @videoEntrySubtitle.
  ///
  /// In en, this message translates to:
  /// **'Schedule or join a video consultation.'**
  String get videoEntrySubtitle;

  /// No description provided for @videoEntrySubtitleConfigured.
  ///
  /// In en, this message translates to:
  /// **'Schedule or join a video consultation with your legal team.'**
  String get videoEntrySubtitleConfigured;

  /// No description provided for @videoJoin.
  ///
  /// In en, this message translates to:
  /// **'Join call'**
  String get videoJoin;

  /// No description provided for @videoCallElapsed.
  ///
  /// In en, this message translates to:
  /// **'Elapsed {duration}'**
  String videoCallElapsed(String duration);

  /// No description provided for @videoCallYou.
  ///
  /// In en, this message translates to:
  /// **'You'**
  String get videoCallYou;

  /// No description provided for @videoMicOn.
  ///
  /// In en, this message translates to:
  /// **'Mute microphone'**
  String get videoMicOn;

  /// No description provided for @videoMicMuted.
  ///
  /// In en, this message translates to:
  /// **'Unmute microphone'**
  String get videoMicMuted;

  /// No description provided for @videoCameraOn.
  ///
  /// In en, this message translates to:
  /// **'Turn camera off'**
  String get videoCameraOn;

  /// No description provided for @videoCameraOff.
  ///
  /// In en, this message translates to:
  /// **'Turn camera on'**
  String get videoCameraOff;

  /// No description provided for @videoLeave.
  ///
  /// In en, this message translates to:
  /// **'Leave call'**
  String get videoLeave;

  /// No description provided for @videoStoredNote.
  ///
  /// In en, this message translates to:
  /// **'Video consultations are stored with your organization. Calls use LiveKit; nothing is recorded.'**
  String get videoStoredNote;

  /// No description provided for @videoCreateFab.
  ///
  /// In en, this message translates to:
  /// **'Schedule'**
  String get videoCreateFab;

  /// No description provided for @videoCreateTitle.
  ///
  /// In en, this message translates to:
  /// **'Schedule a video consultation'**
  String get videoCreateTitle;

  /// No description provided for @videoCreateMatterLabel.
  ///
  /// In en, this message translates to:
  /// **'Matter (optional)'**
  String get videoCreateMatterLabel;

  /// No description provided for @videoCreateMatterNone.
  ///
  /// In en, this message translates to:
  /// **'No matter'**
  String get videoCreateMatterNone;

  /// No description provided for @videoCreateMattersError.
  ///
  /// In en, this message translates to:
  /// **'Unable to load matters.'**
  String get videoCreateMattersError;

  /// No description provided for @videoCreateDateLabel.
  ///
  /// In en, this message translates to:
  /// **'Date and time'**
  String get videoCreateDateLabel;

  /// No description provided for @videoCreateDateRequired.
  ///
  /// In en, this message translates to:
  /// **'Choose a date and time for the session.'**
  String get videoCreateDateRequired;

  /// No description provided for @videoCreateDateFuture.
  ///
  /// In en, this message translates to:
  /// **'Choose a date and time in the future.'**
  String get videoCreateDateFuture;

  /// No description provided for @videoCreateNoOrg.
  ///
  /// In en, this message translates to:
  /// **'Select an organization before scheduling a session.'**
  String get videoCreateNoOrg;

  /// No description provided for @videoCreateSubmit.
  ///
  /// In en, this message translates to:
  /// **'Schedule session'**
  String get videoCreateSubmit;

  /// No description provided for @videoCreateSuccess.
  ///
  /// In en, this message translates to:
  /// **'Video consultation scheduled.'**
  String get videoCreateSuccess;

  /// No description provided for @videoEnd.
  ///
  /// In en, this message translates to:
  /// **'End'**
  String get videoEnd;

  /// No description provided for @videoEndConfirmTitle.
  ///
  /// In en, this message translates to:
  /// **'End this consultation?'**
  String get videoEndConfirmTitle;

  /// No description provided for @videoEndConfirmBody.
  ///
  /// In en, this message translates to:
  /// **'Everyone will be disconnected and the session will be marked ended.'**
  String get videoEndConfirmBody;

  /// No description provided for @videoEndConfirm.
  ///
  /// In en, this message translates to:
  /// **'End session'**
  String get videoEndConfirm;

  /// No description provided for @videoEndSuccess.
  ///
  /// In en, this message translates to:
  /// **'Video consultation ended.'**
  String get videoEndSuccess;

  /// No description provided for @videoStatusScheduled.
  ///
  /// In en, this message translates to:
  /// **'Scheduled'**
  String get videoStatusScheduled;

  /// No description provided for @videoStatusLive.
  ///
  /// In en, this message translates to:
  /// **'Live'**
  String get videoStatusLive;

  /// No description provided for @videoStatusEnded.
  ///
  /// In en, this message translates to:
  /// **'Ended'**
  String get videoStatusEnded;

  /// No description provided for @videoStatusCancelled.
  ///
  /// In en, this message translates to:
  /// **'Cancelled'**
  String get videoStatusCancelled;

  /// No description provided for @videoSessionTitle.
  ///
  /// In en, this message translates to:
  /// **'Video consultation'**
  String get videoSessionTitle;

  /// No description provided for @videoProviderNotConfigured.
  ///
  /// In en, this message translates to:
  /// **'Video calls are not configured for this deployment. No call was started.'**
  String get videoProviderNotConfigured;

  /// No description provided for @videoJoinUnavailableTitle.
  ///
  /// In en, this message translates to:
  /// **'Call unavailable'**
  String get videoJoinUnavailableTitle;

  /// No description provided for @videoErrorUnauthorized.
  ///
  /// In en, this message translates to:
  /// **'Sign in again to use video consultations.'**
  String get videoErrorUnauthorized;

  /// No description provided for @videoErrorForbidden.
  ///
  /// In en, this message translates to:
  /// **'You do not have permission to do that.'**
  String get videoErrorForbidden;

  /// No description provided for @videoErrorNotFound.
  ///
  /// In en, this message translates to:
  /// **'This video consultation was not found.'**
  String get videoErrorNotFound;

  /// No description provided for @videoErrorEnded.
  ///
  /// In en, this message translates to:
  /// **'This video consultation has already ended.'**
  String get videoErrorEnded;

  /// No description provided for @videoErrorInvalid.
  ///
  /// In en, this message translates to:
  /// **'Check the session details and try again.'**
  String get videoErrorInvalid;

  /// No description provided for @videoErrorUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Video calls are temporarily unavailable. Please try again.'**
  String get videoErrorUnavailable;

  /// No description provided for @videoErrorFailed.
  ///
  /// In en, this message translates to:
  /// **'Unable to complete that action. Please try again.'**
  String get videoErrorFailed;

  /// No description provided for @videoNoOrg.
  ///
  /// In en, this message translates to:
  /// **'Select an organization to view video consultations.'**
  String get videoNoOrg;

  /// No description provided for @videoCallConnecting.
  ///
  /// In en, this message translates to:
  /// **'Connecting…'**
  String get videoCallConnecting;

  /// No description provided for @videoCallFailed.
  ///
  /// In en, this message translates to:
  /// **'Unable to connect to the call.'**
  String get videoCallFailed;

  /// No description provided for @videoCallMediaWarning.
  ///
  /// In en, this message translates to:
  /// **'Connected, but the camera or microphone could not be enabled.'**
  String get videoCallMediaWarning;

  /// No description provided for @unmatchedRouteTitle.
  ///
  /// In en, this message translates to:
  /// **'This link could not be opened.'**
  String get unmatchedRouteTitle;

  /// No description provided for @aiResearchQuestionLabel.
  ///
  /// In en, this message translates to:
  /// **'Research question'**
  String get aiResearchQuestionLabel;

  /// No description provided for @aiResearchQuestionTooShort.
  ///
  /// In en, this message translates to:
  /// **'Enter at least 2 characters.'**
  String get aiResearchQuestionTooShort;

  /// No description provided for @aiResearchQuestionTooLong.
  ///
  /// In en, this message translates to:
  /// **'Keep the question at 500 characters or fewer.'**
  String get aiResearchQuestionTooLong;

  /// No description provided for @aiResearchMatterLabel.
  ///
  /// In en, this message translates to:
  /// **'Matter (optional)'**
  String get aiResearchMatterLabel;

  /// No description provided for @aiResearchMatterNone.
  ///
  /// In en, this message translates to:
  /// **'No matter'**
  String get aiResearchMatterNone;

  /// No description provided for @aiResearchMattersError.
  ///
  /// In en, this message translates to:
  /// **'Unable to load matters.'**
  String get aiResearchMattersError;

  /// No description provided for @aiResearchDocumentsLabel.
  ///
  /// In en, this message translates to:
  /// **'Documents (optional)'**
  String get aiResearchDocumentsLabel;

  /// No description provided for @aiResearchDocumentsError.
  ///
  /// In en, this message translates to:
  /// **'Unable to load documents.'**
  String get aiResearchDocumentsError;

  /// No description provided for @aiResearchDocumentsNone.
  ///
  /// In en, this message translates to:
  /// **'No documents available.'**
  String get aiResearchDocumentsNone;

  /// No description provided for @aiResearchReload.
  ///
  /// In en, this message translates to:
  /// **'Reload'**
  String get aiResearchReload;

  /// No description provided for @aiResearchGenerate.
  ///
  /// In en, this message translates to:
  /// **'Generate findings'**
  String get aiResearchGenerate;

  /// No description provided for @aiResearchRunsTitle.
  ///
  /// In en, this message translates to:
  /// **'Recent research runs'**
  String get aiResearchRunsTitle;

  /// No description provided for @aiResearchRunsEmpty.
  ///
  /// In en, this message translates to:
  /// **'No research runs yet.'**
  String get aiResearchRunsEmpty;

  /// No description provided for @aiResearchRunsError.
  ///
  /// In en, this message translates to:
  /// **'Unable to load run history.'**
  String get aiResearchRunsError;

  /// No description provided for @aiResearchRunStatusRunning.
  ///
  /// In en, this message translates to:
  /// **'Running'**
  String get aiResearchRunStatusRunning;

  /// No description provided for @aiResearchRunStatusCompleted.
  ///
  /// In en, this message translates to:
  /// **'Completed'**
  String get aiResearchRunStatusCompleted;

  /// No description provided for @aiResearchRunStatusFailed.
  ///
  /// In en, this message translates to:
  /// **'Failed'**
  String get aiResearchRunStatusFailed;

  /// No description provided for @aiResearchProviderNotConfigured.
  ///
  /// In en, this message translates to:
  /// **'AI research is not configured for this deployment. No analysis was run.'**
  String get aiResearchProviderNotConfigured;

  /// No description provided for @aiResearchGeneratedNotice.
  ///
  /// In en, this message translates to:
  /// **'AI-generated — review before relying on it. Not legal advice.'**
  String get aiResearchGeneratedNotice;

  /// No description provided for @aiResearchStoredNote.
  ///
  /// In en, this message translates to:
  /// **'AI-generated findings are stored with your organization.'**
  String get aiResearchStoredNote;

  /// No description provided for @aiResearchIdlePromptReal.
  ///
  /// In en, this message translates to:
  /// **'Ask a question across the selected matter and documents.'**
  String get aiResearchIdlePromptReal;

  /// No description provided for @aiResearchErrorUnauthorized.
  ///
  /// In en, this message translates to:
  /// **'Sign in again to use AI research.'**
  String get aiResearchErrorUnauthorized;

  /// No description provided for @aiResearchErrorForbidden.
  ///
  /// In en, this message translates to:
  /// **'Your role cannot run AI research.'**
  String get aiResearchErrorForbidden;

  /// No description provided for @aiResearchErrorInvalidRequest.
  ///
  /// In en, this message translates to:
  /// **'Check the question and selected items, then try again.'**
  String get aiResearchErrorInvalidRequest;

  /// No description provided for @aiResearchErrorContextTooLarge.
  ///
  /// In en, this message translates to:
  /// **'The selected context is too large. Remove documents and try again.'**
  String get aiResearchErrorContextTooLarge;

  /// No description provided for @aiResearchErrorProviderUnavailable.
  ///
  /// In en, this message translates to:
  /// **'The AI provider is temporarily unavailable. Please try again.'**
  String get aiResearchErrorProviderUnavailable;

  /// No description provided for @aiResearchErrorInvalidResponse.
  ///
  /// In en, this message translates to:
  /// **'The AI provider returned an unexpected response. Please try again.'**
  String get aiResearchErrorInvalidResponse;

  /// No description provided for @aiResearchErrorNoOrg.
  ///
  /// In en, this message translates to:
  /// **'Select an organization to run research.'**
  String get aiResearchErrorNoOrg;

  /// No description provided for @aiResearchNoSourceCited.
  ///
  /// In en, this message translates to:
  /// **'No source cited.'**
  String get aiResearchNoSourceCited;

  /// No description provided for @aiResearchSourceDocument.
  ///
  /// In en, this message translates to:
  /// **'Document'**
  String get aiResearchSourceDocument;

  /// No description provided for @aiResearchSourceMatter.
  ///
  /// In en, this message translates to:
  /// **'Matter'**
  String get aiResearchSourceMatter;

  /// No description provided for @demoApprovalTitleConflictNew.
  ///
  /// In en, this message translates to:
  /// **'Demo conflict check — new intake'**
  String get demoApprovalTitleConflictNew;

  /// No description provided for @demoApprovalTitleEngagementWaiver.
  ///
  /// In en, this message translates to:
  /// **'Demo engagement waiver'**
  String get demoApprovalTitleEngagementWaiver;

  /// No description provided for @demoApprovalTitleCourtFiling.
  ///
  /// In en, this message translates to:
  /// **'Demo court filing approval'**
  String get demoApprovalTitleCourtFiling;

  /// No description provided for @demoApprovalTitleExpense.
  ///
  /// In en, this message translates to:
  /// **'Demo expense approval'**
  String get demoApprovalTitleExpense;

  /// No description provided for @demoApprovalTitleConflictOpposing.
  ///
  /// In en, this message translates to:
  /// **'Demo conflict check — opposing counsel'**
  String get demoApprovalTitleConflictOpposing;

  /// No description provided for @demoApprovalDescriptionWaiver.
  ///
  /// In en, this message translates to:
  /// **'Synthetic demo request — no real client or case data.'**
  String get demoApprovalDescriptionWaiver;

  /// No description provided for @demoApprovalDecisionApproved.
  ///
  /// In en, this message translates to:
  /// **'Demo decision — approved.'**
  String get demoApprovalDecisionApproved;

  /// No description provided for @demoApprovalDecisionRejected.
  ///
  /// In en, this message translates to:
  /// **'Demo decision — rejected.'**
  String get demoApprovalDecisionRejected;

  /// No description provided for @demoAlertDescriptionReview.
  ///
  /// In en, this message translates to:
  /// **'Synthetic demo alert — no real compliance event is shown.'**
  String get demoAlertDescriptionReview;

  /// No description provided for @demoAttorneyHeadlineCorporate.
  ///
  /// In en, this message translates to:
  /// **'Corporate and governance counsel'**
  String get demoAttorneyHeadlineCorporate;

  /// No description provided for @demoAttorneyHeadlineCivil.
  ///
  /// In en, this message translates to:
  /// **'Civil litigation and contracts'**
  String get demoAttorneyHeadlineCivil;

  /// No description provided for @demoAttorneyHeadlineCriminal.
  ///
  /// In en, this message translates to:
  /// **'Criminal defense and procedure'**
  String get demoAttorneyHeadlineCriminal;

  /// No description provided for @demoAttorneyHeadlineFamily.
  ///
  /// In en, this message translates to:
  /// **'Family law and personal status'**
  String get demoAttorneyHeadlineFamily;

  /// No description provided for @demoAttorneyHeadlineStartup.
  ///
  /// In en, this message translates to:
  /// **'Startup formation and advisory'**
  String get demoAttorneyHeadlineStartup;

  /// No description provided for @demoAuditOrganizationCreated.
  ///
  /// In en, this message translates to:
  /// **'Organization created (metadata only)'**
  String get demoAuditOrganizationCreated;

  /// No description provided for @demoAuditMemberInvited.
  ///
  /// In en, this message translates to:
  /// **'Member invited (metadata only)'**
  String get demoAuditMemberInvited;

  /// No description provided for @demoAuditMemberRoleChanged.
  ///
  /// In en, this message translates to:
  /// **'Member role changed (metadata only)'**
  String get demoAuditMemberRoleChanged;

  /// No description provided for @demoAuditMembershipSuspended.
  ///
  /// In en, this message translates to:
  /// **'Membership suspended (metadata only)'**
  String get demoAuditMembershipSuspended;

  /// No description provided for @demoAuditDemoAccountDeleted.
  ///
  /// In en, this message translates to:
  /// **'Demo account deleted (metadata only)'**
  String get demoAuditDemoAccountDeleted;

  /// No description provided for @demoAuditRoleChange.
  ///
  /// In en, this message translates to:
  /// **'role change'**
  String get demoAuditRoleChange;

  /// No description provided for @demoAuditInvitationSent.
  ///
  /// In en, this message translates to:
  /// **'invitation sent'**
  String get demoAuditInvitationSent;

  /// No description provided for @demoAuditSuspensionDenied.
  ///
  /// In en, this message translates to:
  /// **'suspension denied'**
  String get demoAuditSuspensionDenied;

  /// No description provided for @homeActivityEmpty.
  ///
  /// In en, this message translates to:
  /// **'No recent activity yet.'**
  String get homeActivityEmpty;

  /// No description provided for @discoveryEntrySubtitleConfigured.
  ///
  /// In en, this message translates to:
  /// **'Browse attorney profiles and practice areas.'**
  String get discoveryEntrySubtitleConfigured;

  /// No description provided for @searchNoQueryConfigured.
  ///
  /// In en, this message translates to:
  /// **'Type a search term to search matters, documents, messages, and attorneys.'**
  String get searchNoQueryConfigured;

  /// No description provided for @aiResearchNoMatchesConfigured.
  ///
  /// In en, this message translates to:
  /// **'No matches found. Try different words.'**
  String get aiResearchNoMatchesConfigured;

  /// No description provided for @aiResearchEntrySubtitleConfigured.
  ///
  /// In en, this message translates to:
  /// **'Ask the research assistant across your matters and documents — advisory only.'**
  String get aiResearchEntrySubtitleConfigured;

  /// No description provided for @errYouDoNotHavePermissionToViewThese2.
  ///
  /// In en, this message translates to:
  /// **'You do not have permission to view these tasks.'**
  String get errYouDoNotHavePermissionToViewThese2;

  /// No description provided for @errUnableToLoadTasksPleaseTryAgain.
  ///
  /// In en, this message translates to:
  /// **'Unable to load tasks. Please try again.'**
  String get errUnableToLoadTasksPleaseTryAgain;

  /// No description provided for @errARejectionNoteIsRequired.
  ///
  /// In en, this message translates to:
  /// **'A rejection note is required.'**
  String get errARejectionNoteIsRequired;

  /// No description provided for @errAcknowledgingTheAlertIsTemporarilyUnavailablePleaseTry.
  ///
  /// In en, this message translates to:
  /// **'Acknowledging the alert is temporarily unavailable. Please try again.'**
  String get errAcknowledgingTheAlertIsTemporarilyUnavailablePleaseTry;

  /// No description provided for @errApprovalRequestNotFound.
  ///
  /// In en, this message translates to:
  /// **'Approval request not found.'**
  String get errApprovalRequestNotFound;

  /// No description provided for @errApprovalsAreTemporarilyUnavailablePleaseTryAgain.
  ///
  /// In en, this message translates to:
  /// **'Approvals are temporarily unavailable. Please try again.'**
  String get errApprovalsAreTemporarilyUnavailablePleaseTryAgain;

  /// No description provided for @errCancellingTheRequestIsTemporarilyUnavailablePleaseTry.
  ///
  /// In en, this message translates to:
  /// **'Cancelling the request is temporarily unavailable. Please try again.'**
  String get errCancellingTheRequestIsTemporarilyUnavailablePleaseTry;

  /// No description provided for @errComplianceAlertNotFound.
  ///
  /// In en, this message translates to:
  /// **'Compliance alert not found.'**
  String get errComplianceAlertNotFound;

  /// No description provided for @errComplianceAlertsAreTemporarilyUnavailablePleaseTryAgain.
  ///
  /// In en, this message translates to:
  /// **'Compliance alerts are temporarily unavailable. Please try again.'**
  String get errComplianceAlertsAreTemporarilyUnavailablePleaseTryAgain;

  /// No description provided for @errCreatingTheAlertIsTemporarilyUnavailablePleaseTry.
  ///
  /// In en, this message translates to:
  /// **'Creating the alert is temporarily unavailable. Please try again.'**
  String get errCreatingTheAlertIsTemporarilyUnavailablePleaseTry;

  /// No description provided for @errCreatingTheRequestIsTemporarilyUnavailablePleaseTry.
  ///
  /// In en, this message translates to:
  /// **'Creating the request is temporarily unavailable. Please try again.'**
  String get errCreatingTheRequestIsTemporarilyUnavailablePleaseTry;

  /// No description provided for @errDecidingTheRequestIsTemporarilyUnavailablePleaseTry.
  ///
  /// In en, this message translates to:
  /// **'Deciding the request is temporarily unavailable. Please try again.'**
  String get errDecidingTheRequestIsTemporarilyUnavailablePleaseTry;

  /// No description provided for @errOnlyAPartnerCanDecideThisRequest.
  ///
  /// In en, this message translates to:
  /// **'Only a partner can decide this request.'**
  String get errOnlyAPartnerCanDecideThisRequest;

  /// No description provided for @errOnlyAPartnerOrComplianceOfficerCanCreate.
  ///
  /// In en, this message translates to:
  /// **'Only a partner or compliance officer can create alerts.'**
  String get errOnlyAPartnerOrComplianceOfficerCanCreate;

  /// No description provided for @errOnlyAPartnerOrComplianceOfficerCanResolve.
  ///
  /// In en, this message translates to:
  /// **'Only a partner or compliance officer can resolve alerts.'**
  String get errOnlyAPartnerOrComplianceOfficerCanResolve;

  /// No description provided for @errOnlyAnActiveOrganizationMemberCanAcknowledgeAlerts.
  ///
  /// In en, this message translates to:
  /// **'Only an active organization member can acknowledge alerts.'**
  String get errOnlyAnActiveOrganizationMemberCanAcknowledgeAlerts;

  /// No description provided for @errOnlyTheRequesterOrAPartnerCanCancel.
  ///
  /// In en, this message translates to:
  /// **'Only the requester or a partner can cancel this request.'**
  String get errOnlyTheRequesterOrAPartnerCanCancel;

  /// No description provided for @errResolvingTheAlertIsTemporarilyUnavailablePleaseTry.
  ///
  /// In en, this message translates to:
  /// **'Resolving the alert is temporarily unavailable. Please try again.'**
  String get errResolvingTheAlertIsTemporarilyUnavailablePleaseTry;

  /// No description provided for @errSelectAnOrganizationToViewApprovals.
  ///
  /// In en, this message translates to:
  /// **'Select an organization to view approvals.'**
  String get errSelectAnOrganizationToViewApprovals;

  /// No description provided for @errSelectAnOrganizationToViewComplianceAlerts.
  ///
  /// In en, this message translates to:
  /// **'Select an organization to view compliance alerts.'**
  String get errSelectAnOrganizationToViewComplianceAlerts;

  /// No description provided for @errTheAlertCanNoLongerBeAcknowledged.
  ///
  /// In en, this message translates to:
  /// **'The alert can no longer be acknowledged.'**
  String get errTheAlertCanNoLongerBeAcknowledged;

  /// No description provided for @errTheAlertCanNoLongerBeResolved.
  ///
  /// In en, this message translates to:
  /// **'The alert can no longer be resolved.'**
  String get errTheAlertCanNoLongerBeResolved;

  /// No description provided for @errTheAlertCouldNotBeCreatedCheckThe.
  ///
  /// In en, this message translates to:
  /// **'The alert could not be created. Check the details and try again.'**
  String get errTheAlertCouldNotBeCreatedCheckThe;

  /// No description provided for @errTheRequestCanNoLongerBeCancelled.
  ///
  /// In en, this message translates to:
  /// **'The request can no longer be cancelled.'**
  String get errTheRequestCanNoLongerBeCancelled;

  /// No description provided for @errTheRequestCouldNotBeCreatedCheckThe.
  ///
  /// In en, this message translates to:
  /// **'The request could not be created. Check the details and try again.'**
  String get errTheRequestCouldNotBeCreatedCheckThe;

  /// No description provided for @errTheRequestCouldNotBeDecidedItMay.
  ///
  /// In en, this message translates to:
  /// **'The request could not be decided. It may no longer be pending, or the note is missing.'**
  String get errTheRequestCouldNotBeDecidedItMay;

  /// No description provided for @errTheRequestIsNoLongerPending.
  ///
  /// In en, this message translates to:
  /// **'The request is no longer pending.'**
  String get errTheRequestIsNoLongerPending;

  /// No description provided for @errTheSearchQueryIsTooLong.
  ///
  /// In en, this message translates to:
  /// **'The search query is too long. Shorten it and try again.'**
  String get errTheSearchQueryIsTooLong;

  /// No description provided for @errUnableToAcknowledgeTheAlertPleaseTryAgain.
  ///
  /// In en, this message translates to:
  /// **'Unable to acknowledge the alert. Please try again.'**
  String get errUnableToAcknowledgeTheAlertPleaseTryAgain;

  /// No description provided for @errUnableToCancelTheRequestPleaseTryAgain.
  ///
  /// In en, this message translates to:
  /// **'Unable to cancel the request. Please try again.'**
  String get errUnableToCancelTheRequestPleaseTryAgain;

  /// No description provided for @errUnableToCreateTheAlertPleaseTryAgain.
  ///
  /// In en, this message translates to:
  /// **'Unable to create the alert. Please try again.'**
  String get errUnableToCreateTheAlertPleaseTryAgain;

  /// No description provided for @errUnableToCreateTheRequestPleaseTryAgain.
  ///
  /// In en, this message translates to:
  /// **'Unable to create the request. Please try again.'**
  String get errUnableToCreateTheRequestPleaseTryAgain;

  /// No description provided for @errUnableToDecideTheRequestPleaseTryAgain.
  ///
  /// In en, this message translates to:
  /// **'Unable to decide the request. Please try again.'**
  String get errUnableToDecideTheRequestPleaseTryAgain;

  /// No description provided for @errUnableToLoadApprovalsPleaseTryAgain.
  ///
  /// In en, this message translates to:
  /// **'Unable to load approvals. Please try again.'**
  String get errUnableToLoadApprovalsPleaseTryAgain;

  /// No description provided for @errUnableToLoadComplianceAlertsPleaseTryAgain.
  ///
  /// In en, this message translates to:
  /// **'Unable to load compliance alerts. Please try again.'**
  String get errUnableToLoadComplianceAlertsPleaseTryAgain;

  /// No description provided for @errUnableToResolveTheAlertPleaseTryAgain.
  ///
  /// In en, this message translates to:
  /// **'Unable to resolve the alert. Please try again.'**
  String get errUnableToResolveTheAlertPleaseTryAgain;

  /// No description provided for @errYouDoNotHavePermissionToCreateApproval.
  ///
  /// In en, this message translates to:
  /// **'You do not have permission to create approval requests.'**
  String get errYouDoNotHavePermissionToCreateApproval;

  /// No description provided for @errYouDoNotHavePermissionToViewApprovals.
  ///
  /// In en, this message translates to:
  /// **'You do not have permission to view approvals.'**
  String get errYouDoNotHavePermissionToViewApprovals;

  /// No description provided for @errYouDoNotHavePermissionToViewCompliance.
  ///
  /// In en, this message translates to:
  /// **'You do not have permission to view compliance alerts.'**
  String get errYouDoNotHavePermissionToViewCompliance;

  /// No description provided for @errAcknowledgingTheTaskIsTemporarilyUnavailablePleaseTry.
  ///
  /// In en, this message translates to:
  /// **'Acknowledging the task is temporarily unavailable. Please try again.'**
  String get errAcknowledgingTheTaskIsTemporarilyUnavailablePleaseTry;

  /// No description provided for @errAvailableTimesAreTemporarilyUnavailablePleaseTryAgain.
  ///
  /// In en, this message translates to:
  /// **'Available times are temporarily unavailable. Please try again.'**
  String get errAvailableTimesAreTemporarilyUnavailablePleaseTryAgain;

  /// No description provided for @errBookingIsTemporarilyUnavailablePleaseTryAgain.
  ///
  /// In en, this message translates to:
  /// **'Booking is temporarily unavailable. Please try again.'**
  String get errBookingIsTemporarilyUnavailablePleaseTryAgain;

  /// No description provided for @errCreatingTheTaskIsTemporarilyUnavailablePleaseTry.
  ///
  /// In en, this message translates to:
  /// **'Creating the task is temporarily unavailable. Please try again.'**
  String get errCreatingTheTaskIsTemporarilyUnavailablePleaseTry;

  /// No description provided for @errMessageIsTooLongMaxMaxMessageLengthCharacters.
  ///
  /// In en, this message translates to:
  /// **'Message is too long (max {maxMessageLength} characters).'**
  String errMessageIsTooLongMaxMaxMessageLengthCharacters(int maxMessageLength);

  /// No description provided for @errMessagesAreTemporarilyUnavailablePleaseTryAgain.
  ///
  /// In en, this message translates to:
  /// **'Messages are temporarily unavailable. Please try again.'**
  String get errMessagesAreTemporarilyUnavailablePleaseTryAgain;

  /// No description provided for @errOnlyTheAssignedPersonCanAcknowledgeThisTask.
  ///
  /// In en, this message translates to:
  /// **'Only the assigned person can acknowledge this task.'**
  String get errOnlyTheAssignedPersonCanAcknowledgeThisTask;

  /// No description provided for @errReAssigningTheTaskIsTemporarilyUnavailablePlease.
  ///
  /// In en, this message translates to:
  /// **'Re-assigning the task is temporarily unavailable. Please try again.'**
  String get errReAssigningTheTaskIsTemporarilyUnavailablePlease;

  /// No description provided for @errSendingIsTemporarilyUnavailablePleaseTryAgain.
  ///
  /// In en, this message translates to:
  /// **'Sending is temporarily unavailable. Please try again.'**
  String get errSendingIsTemporarilyUnavailablePleaseTryAgain;

  /// No description provided for @errTasksAreTemporarilyUnavailablePleaseTryAgain.
  ///
  /// In en, this message translates to:
  /// **'Tasks are temporarily unavailable. Please try again.'**
  String get errTasksAreTemporarilyUnavailablePleaseTryAgain;

  /// No description provided for @errThatPersonCannotBeAssignedThisTaskChoose.
  ///
  /// In en, this message translates to:
  /// **'That person cannot be assigned this task. Choose an active member of the organization.'**
  String get errThatPersonCannotBeAssignedThisTaskChoose;

  /// No description provided for @errThatTimeIsNoLongerAvailableChooseAnother.
  ///
  /// In en, this message translates to:
  /// **'That time is no longer available. Choose another time.'**
  String get errThatTimeIsNoLongerAvailableChooseAnother;

  /// No description provided for @errTheBookingDetailsAreInvalidCheckThemAnd.
  ///
  /// In en, this message translates to:
  /// **'The booking details are invalid. Check them and try again.'**
  String get errTheBookingDetailsAreInvalidCheckThemAnd;

  /// No description provided for @errTheTaskCannotMoveToThatStatusIt.
  ///
  /// In en, this message translates to:
  /// **'The task cannot move to that status. It may already be done.'**
  String get errTheTaskCannotMoveToThatStatusIt;

  /// No description provided for @errTheTaskCouldNotBeCreatedCheckThe.
  ///
  /// In en, this message translates to:
  /// **'The task could not be created. Check the title and try again.'**
  String get errTheTaskCouldNotBeCreatedCheckThe;

  /// No description provided for @errThreadsAreTemporarilyUnavailablePleaseTryAgain.
  ///
  /// In en, this message translates to:
  /// **'Threads are temporarily unavailable. Please try again.'**
  String get errThreadsAreTemporarilyUnavailablePleaseTryAgain;

  /// No description provided for @errUnableToAcknowledgeTheTaskPleaseTryAgain.
  ///
  /// In en, this message translates to:
  /// **'Unable to acknowledge the task. Please try again.'**
  String get errUnableToAcknowledgeTheTaskPleaseTryAgain;

  /// No description provided for @errUnableToConfirmPleaseTryAgain.
  ///
  /// In en, this message translates to:
  /// **'Unable to confirm. Please try again.'**
  String get errUnableToConfirmPleaseTryAgain;

  /// No description provided for @errUnableToCreateTheTaskPleaseTryAgain.
  ///
  /// In en, this message translates to:
  /// **'Unable to create the task. Please try again.'**
  String get errUnableToCreateTheTaskPleaseTryAgain;

  /// No description provided for @errUnableToLoadAvailableTimesPleaseTryAgain.
  ///
  /// In en, this message translates to:
  /// **'Unable to load available times. Please try again.'**
  String get errUnableToLoadAvailableTimesPleaseTryAgain;

  /// No description provided for @errUnableToLoadMessagesPleaseTryAgain.
  ///
  /// In en, this message translates to:
  /// **'Unable to load messages. Please try again.'**
  String get errUnableToLoadMessagesPleaseTryAgain;

  /// No description provided for @errUnableToLoadThreadsPleaseTryAgain.
  ///
  /// In en, this message translates to:
  /// **'Unable to load threads. Please try again.'**
  String get errUnableToLoadThreadsPleaseTryAgain;

  /// No description provided for @errUnableToReAssignTheTaskPleaseTry.
  ///
  /// In en, this message translates to:
  /// **'Unable to re-assign the task. Please try again.'**
  String get errUnableToReAssignTheTaskPleaseTry;

  /// No description provided for @errUnableToSendTheMessagePleaseTryAgain.
  ///
  /// In en, this message translates to:
  /// **'Unable to send the message. Please try again.'**
  String get errUnableToSendTheMessagePleaseTryAgain;

  /// No description provided for @errUnableToUpdateTheTaskPleaseTryAgain.
  ///
  /// In en, this message translates to:
  /// **'Unable to update the task. Please try again.'**
  String get errUnableToUpdateTheTaskPleaseTryAgain;

  /// No description provided for @errUpdatingTheTaskIsTemporarilyUnavailablePleaseTry.
  ///
  /// In en, this message translates to:
  /// **'Updating the task is temporarily unavailable. Please try again.'**
  String get errUpdatingTheTaskIsTemporarilyUnavailablePleaseTry;

  /// No description provided for @errYouDoNotHavePermissionToAdvanceThis.
  ///
  /// In en, this message translates to:
  /// **'You do not have permission to advance this task.'**
  String get errYouDoNotHavePermissionToAdvanceThis;

  /// No description provided for @errYouDoNotHavePermissionToBookThis.
  ///
  /// In en, this message translates to:
  /// **'You do not have permission to book this consultation.'**
  String get errYouDoNotHavePermissionToBookThis;

  /// No description provided for @errYouDoNotHavePermissionToCreateTasks.
  ///
  /// In en, this message translates to:
  /// **'You do not have permission to create tasks on this matter.'**
  String get errYouDoNotHavePermissionToCreateTasks;

  /// No description provided for @errYouDoNotHavePermissionToReAssign.
  ///
  /// In en, this message translates to:
  /// **'You do not have permission to re-assign this task.'**
  String get errYouDoNotHavePermissionToReAssign;

  /// No description provided for @errYouDoNotHavePermissionToSendMessages.
  ///
  /// In en, this message translates to:
  /// **'You do not have permission to send messages on this thread.'**
  String get errYouDoNotHavePermissionToSendMessages;

  /// No description provided for @errYouDoNotHavePermissionToViewAvailable.
  ///
  /// In en, this message translates to:
  /// **'You do not have permission to view available times.'**
  String get errYouDoNotHavePermissionToViewAvailable;

  /// No description provided for @errYouDoNotHavePermissionToViewThese.
  ///
  /// In en, this message translates to:
  /// **'You do not have permission to view these messages.'**
  String get errYouDoNotHavePermissionToViewThese;

  /// No description provided for @errYouDoNotHavePermissionToViewThese3.
  ///
  /// In en, this message translates to:
  /// **'You do not have permission to view these threads.'**
  String get errYouDoNotHavePermissionToViewThese3;

  /// No description provided for @errAttorneyNotFound.
  ///
  /// In en, this message translates to:
  /// **'Attorney not found.'**
  String get errAttorneyNotFound;

  /// No description provided for @errTheDirectoryIsTemporarilyUnavailableTryAgain.
  ///
  /// In en, this message translates to:
  /// **'The directory is temporarily unavailable. Try again.'**
  String get errTheDirectoryIsTemporarilyUnavailableTryAgain;

  /// No description provided for @errTheLegalArticleWasNotFound.
  ///
  /// In en, this message translates to:
  /// **'The article was not found.'**
  String get errTheLegalArticleWasNotFound;

  /// No description provided for @errTheLegalDocumentWasNotFound.
  ///
  /// In en, this message translates to:
  /// **'The document was not found.'**
  String get errTheLegalDocumentWasNotFound;

  /// No description provided for @errTheProfileDetailsAreInvalidCheckThemAnd.
  ///
  /// In en, this message translates to:
  /// **'The profile details are invalid. Check them and retry.'**
  String get errTheProfileDetailsAreInvalidCheckThemAnd;

  /// No description provided for @errUnableToLoadTheDirectoryPleaseTryAgain.
  ///
  /// In en, this message translates to:
  /// **'Unable to load the directory. Please try again.'**
  String get errUnableToLoadTheDirectoryPleaseTryAgain;

  /// No description provided for @errUnableToLoadTheLibraryPleaseTryAgain.
  ///
  /// In en, this message translates to:
  /// **'Unable to load the library. Please try again.'**
  String get errUnableToLoadTheLibraryPleaseTryAgain;

  /// No description provided for @errYouDoNotHavePermissionToManageThe.
  ///
  /// In en, this message translates to:
  /// **'You do not have permission to manage the directory.'**
  String get errYouDoNotHavePermissionToManageThe;

  /// No description provided for @errYouDoNotHavePermissionToViewThe.
  ///
  /// In en, this message translates to:
  /// **'You do not have permission to view the directory.'**
  String get errYouDoNotHavePermissionToViewThe;

  /// No description provided for @errNotificationsAreTemporarilyUnavailablePleaseTryAgain.
  ///
  /// In en, this message translates to:
  /// **'Notifications are temporarily unavailable. Please try again.'**
  String get errNotificationsAreTemporarilyUnavailablePleaseTryAgain;

  /// No description provided for @errThisFileIsTooLarge.
  ///
  /// In en, this message translates to:
  /// **'This file is too large.'**
  String get errThisFileIsTooLarge;

  /// No description provided for @errThisFileTypeIsNotSupported.
  ///
  /// In en, this message translates to:
  /// **'This file type is not supported.'**
  String get errThisFileTypeIsNotSupported;

  /// No description provided for @errUnableToCheckThePaymentStatusPleaseTry.
  ///
  /// In en, this message translates to:
  /// **'Unable to check the payment status. Please try again.'**
  String get errUnableToCheckThePaymentStatusPleaseTry;

  /// No description provided for @errUnableToLoadDocumentsPleaseTryAgain.
  ///
  /// In en, this message translates to:
  /// **'Unable to load documents. Please try again.'**
  String get errUnableToLoadDocumentsPleaseTryAgain;

  /// No description provided for @errUnableToLoadFilesPleaseTryAgain.
  ///
  /// In en, this message translates to:
  /// **'Unable to load files. Please try again.'**
  String get errUnableToLoadFilesPleaseTryAgain;

  /// No description provided for @errUnableToLoadInvoicesPleaseTryAgain.
  ///
  /// In en, this message translates to:
  /// **'Unable to load invoices. Please try again.'**
  String get errUnableToLoadInvoicesPleaseTryAgain;

  /// No description provided for @errUnableToLoadMattersPleaseTryAgain.
  ///
  /// In en, this message translates to:
  /// **'Unable to load matters. Please try again.'**
  String get errUnableToLoadMattersPleaseTryAgain;

  /// No description provided for @errUnableToLoadNotificationsPleaseTryAgain.
  ///
  /// In en, this message translates to:
  /// **'Unable to load notifications. Please try again.'**
  String get errUnableToLoadNotificationsPleaseTryAgain;

  /// No description provided for @errUnableToOpenTheFilePleaseTryAgain.
  ///
  /// In en, this message translates to:
  /// **'Unable to open the file. Please try again.'**
  String get errUnableToOpenTheFilePleaseTryAgain;

  /// No description provided for @errUnableToStartThePaymentPleaseTryAgain.
  ///
  /// In en, this message translates to:
  /// **'Unable to start the payment. Please try again.'**
  String get errUnableToStartThePaymentPleaseTryAgain;

  /// No description provided for @errUnableToUploadTheFilePleaseTryAgain.
  ///
  /// In en, this message translates to:
  /// **'Unable to upload the file. Please try again.'**
  String get errUnableToUploadTheFilePleaseTryAgain;

  /// No description provided for @errYouDoNotHavePermissionToUploadFiles.
  ///
  /// In en, this message translates to:
  /// **'You do not have permission to upload files to this matter.'**
  String get errYouDoNotHavePermissionToUploadFiles;

  /// No description provided for @errAIResearchIsNotConfiguredForThisDeployment.
  ///
  /// In en, this message translates to:
  /// **'AI research is not configured for this deployment. No analysis was run.'**
  String get errAIResearchIsNotConfiguredForThisDeployment;

  /// No description provided for @errAnActionIsAlreadyInProgress.
  ///
  /// In en, this message translates to:
  /// **'An action is already in progress.'**
  String get errAnActionIsAlreadyInProgress;

  /// No description provided for @errEndingTheConsultationIsTemporarilyUnavailablePleaseTry.
  ///
  /// In en, this message translates to:
  /// **'Ending the consultation is temporarily unavailable. Please try again.'**
  String get errEndingTheConsultationIsTemporarilyUnavailablePleaseTry;

  /// No description provided for @errEnterAQuestionBetweenResearchRequestMinQuestionLengthAndResearchRequest.
  ///
  /// In en, this message translates to:
  /// **'Enter a question between {minQuestionLength} and {maxQuestionLength} characters and select an organization.'**
  String
  errEnterAQuestionBetweenResearchRequestMinQuestionLengthAndResearchRequest(
    int minQuestionLength,
    int maxQuestionLength,
  );

  /// No description provided for @errOnlyAPartnerOrAttorneyCanScheduleA.
  ///
  /// In en, this message translates to:
  /// **'Only a partner or attorney can schedule a video consultation.'**
  String get errOnlyAPartnerOrAttorneyCanScheduleA;

  /// No description provided for @errOnlyTheCreatorOrAPartnerCanEnd.
  ///
  /// In en, this message translates to:
  /// **'Only the creator or a partner can end this consultation.'**
  String get errOnlyTheCreatorOrAPartnerCanEnd;

  /// No description provided for @errOrganizationMembershipsCouldNotBeLoaded.
  ///
  /// In en, this message translates to:
  /// **'Organization memberships could not be loaded.'**
  String get errOrganizationMembershipsCouldNotBeLoaded;

  /// No description provided for @errSchedulingAConsultationIsTemporarilyUnavailablePleaseTry.
  ///
  /// In en, this message translates to:
  /// **'Scheduling a consultation is temporarily unavailable. Please try again.'**
  String get errSchedulingAConsultationIsTemporarilyUnavailablePleaseTry;

  /// No description provided for @errSelectAResearchRunToViewItsFindings.
  ///
  /// In en, this message translates to:
  /// **'Select a research run to view its findings.'**
  String get errSelectAResearchRunToViewItsFindings;

  /// No description provided for @errSelectAVideoConsultationToJoin.
  ///
  /// In en, this message translates to:
  /// **'Select a video consultation to join.'**
  String get errSelectAVideoConsultationToJoin;

  /// No description provided for @errSelectAnOrganizationToScheduleAConsultation.
  ///
  /// In en, this message translates to:
  /// **'Select an organization to schedule a consultation.'**
  String get errSelectAnOrganizationToScheduleAConsultation;

  /// No description provided for @errSelectAnOrganizationToViewResearchRuns.
  ///
  /// In en, this message translates to:
  /// **'Select an organization to view research runs.'**
  String get errSelectAnOrganizationToViewResearchRuns;

  /// No description provided for @errSelectAnOrganizationToViewVideoConsultations.
  ///
  /// In en, this message translates to:
  /// **'Select an organization to view video consultations.'**
  String get errSelectAnOrganizationToViewVideoConsultations;

  /// No description provided for @errSignInAgainToUseVideoConsultations.
  ///
  /// In en, this message translates to:
  /// **'Sign in again to use video consultations.'**
  String get errSignInAgainToUseVideoConsultations;

  /// No description provided for @errStartingTheConsultationIsTemporarilyUnavailablePleaseTry.
  ///
  /// In en, this message translates to:
  /// **'Starting the consultation is temporarily unavailable. Please try again.'**
  String get errStartingTheConsultationIsTemporarilyUnavailablePleaseTry;

  /// No description provided for @errTheAIProviderReturnedAnUnexpectedResponsePlease.
  ///
  /// In en, this message translates to:
  /// **'The AI provider returned an unexpected response. Please try again.'**
  String get errTheAIProviderReturnedAnUnexpectedResponsePlease;

  /// No description provided for @errTheConsultationCouldNotBeScheduledCheckThe.
  ///
  /// In en, this message translates to:
  /// **'The consultation could not be scheduled. Check the details and try again.'**
  String get errTheConsultationCouldNotBeScheduledCheckThe;

  /// No description provided for @errTheConsultationIsNotAvailableToJoinRight.
  ///
  /// In en, this message translates to:
  /// **'The consultation is not available to join right now.'**
  String get errTheConsultationIsNotAvailableToJoinRight;

  /// No description provided for @errTheSelectedContextIsTooLargeRemoveDocuments.
  ///
  /// In en, this message translates to:
  /// **'The selected context is too large. Remove documents and try again.'**
  String get errTheSelectedContextIsTooLargeRemoveDocuments;

  /// No description provided for @errTheSelectedResearchRunWasNotFound.
  ///
  /// In en, this message translates to:
  /// **'The selected research run was not found.'**
  String get errTheSelectedResearchRunWasNotFound;

  /// No description provided for @errThisConsultationCanNoLongerBeEnded.
  ///
  /// In en, this message translates to:
  /// **'This consultation can no longer be ended.'**
  String get errThisConsultationCanNoLongerBeEnded;

  /// No description provided for @errThisConsultationCanNoLongerBeStarted.
  ///
  /// In en, this message translates to:
  /// **'This consultation can no longer be started.'**
  String get errThisConsultationCanNoLongerBeStarted;

  /// No description provided for @errThisVideoConsultationHasAlreadyEnded.
  ///
  /// In en, this message translates to:
  /// **'This video consultation has already ended.'**
  String get errThisVideoConsultationHasAlreadyEnded;

  /// No description provided for @errThisVideoConsultationWasNotFound.
  ///
  /// In en, this message translates to:
  /// **'This video consultation was not found.'**
  String get errThisVideoConsultationWasNotFound;

  /// No description provided for @errUnableToEndTheConsultationPleaseTryAgain.
  ///
  /// In en, this message translates to:
  /// **'Unable to end the consultation. Please try again.'**
  String get errUnableToEndTheConsultationPleaseTryAgain;

  /// No description provided for @errUnableToJoinTheConsultationPleaseTryAgain.
  ///
  /// In en, this message translates to:
  /// **'Unable to join the consultation. Please try again.'**
  String get errUnableToJoinTheConsultationPleaseTryAgain;

  /// No description provided for @errUnableToLoadVideoConsultationsPleaseTryAgain.
  ///
  /// In en, this message translates to:
  /// **'Unable to load video consultations. Please try again.'**
  String get errUnableToLoadVideoConsultationsPleaseTryAgain;

  /// No description provided for @errUnableToReadTheVideoConsultationPleaseTry.
  ///
  /// In en, this message translates to:
  /// **'Unable to read the video consultation. Please try again.'**
  String get errUnableToReadTheVideoConsultationPleaseTry;

  /// No description provided for @errUnableToRunAIResearchPleaseTryAgain.
  ///
  /// In en, this message translates to:
  /// **'Unable to run AI research. Please try again.'**
  String get errUnableToRunAIResearchPleaseTryAgain;

  /// No description provided for @errUnableToScheduleTheConsultationPleaseTryAgain.
  ///
  /// In en, this message translates to:
  /// **'Unable to schedule the consultation. Please try again.'**
  String get errUnableToScheduleTheConsultationPleaseTryAgain;

  /// No description provided for @errUnableToStartTheConsultationPleaseTryAgain.
  ///
  /// In en, this message translates to:
  /// **'Unable to start the consultation. Please try again.'**
  String get errUnableToStartTheConsultationPleaseTryAgain;

  /// No description provided for @errVideoCallsAreNotConfiguredForThisDeployment.
  ///
  /// In en, this message translates to:
  /// **'Video calls are not configured for this deployment. No call was started.'**
  String get errVideoCallsAreNotConfiguredForThisDeployment;

  /// No description provided for @errVideoCallsAreTemporarilyUnavailablePleaseTryAgain.
  ///
  /// In en, this message translates to:
  /// **'Video calls are temporarily unavailable. Please try again.'**
  String get errVideoCallsAreTemporarilyUnavailablePleaseTryAgain;

  /// No description provided for @errVideoConsultationsAreTemporarilyUnavailablePleaseTryAgain.
  ///
  /// In en, this message translates to:
  /// **'Video consultations are temporarily unavailable. Please try again.'**
  String get errVideoConsultationsAreTemporarilyUnavailablePleaseTryAgain;

  /// No description provided for @errWeCouldnTCompleteThatRequestPleaseTry.
  ///
  /// In en, this message translates to:
  /// **'We couldn\'t complete that request. Please try again.'**
  String get errWeCouldnTCompleteThatRequestPleaseTry;

  /// No description provided for @errYouDoNotHavePermissionToJoinThis.
  ///
  /// In en, this message translates to:
  /// **'You do not have permission to join this consultation.'**
  String get errYouDoNotHavePermissionToJoinThis;

  /// No description provided for @errYouDoNotHavePermissionToStartThis.
  ///
  /// In en, this message translates to:
  /// **'You do not have permission to start this consultation.'**
  String get errYouDoNotHavePermissionToStartThis;

  /// No description provided for @errYouDoNotHavePermissionToViewVideo.
  ///
  /// In en, this message translates to:
  /// **'You do not have permission to view video consultations.'**
  String get errYouDoNotHavePermissionToViewVideo;

  /// No description provided for @libraryTitle.
  ///
  /// In en, this message translates to:
  /// **'Legal Library'**
  String get libraryTitle;

  /// No description provided for @libraryEntryTitle.
  ///
  /// In en, this message translates to:
  /// **'Legal Library'**
  String get libraryEntryTitle;

  /// No description provided for @libraryEntrySubtitle.
  ///
  /// In en, this message translates to:
  /// **'Browse sample legal documents — development demo.'**
  String get libraryEntrySubtitle;

  /// No description provided for @libraryEntrySubtitleConfigured.
  ///
  /// In en, this message translates to:
  /// **'Browse statutes, regulations and rulings.'**
  String get libraryEntrySubtitleConfigured;

  /// No description provided for @librarySearchHint.
  ///
  /// In en, this message translates to:
  /// **'Search articles'**
  String get librarySearchHint;

  /// No description provided for @librarySearchNoQuery.
  ///
  /// In en, this message translates to:
  /// **'Type a word to search the articles.'**
  String get librarySearchNoQuery;

  /// No description provided for @librarySearchNoResults.
  ///
  /// In en, this message translates to:
  /// **'No articles match this search.'**
  String get librarySearchNoResults;

  /// No description provided for @librarySearchError.
  ///
  /// In en, this message translates to:
  /// **'Unable to search the library.'**
  String get librarySearchError;

  /// No description provided for @libraryEmpty.
  ///
  /// In en, this message translates to:
  /// **'No documents are available.'**
  String get libraryEmpty;

  /// No description provided for @libraryError.
  ///
  /// In en, this message translates to:
  /// **'Unable to load the library.'**
  String get libraryError;

  /// No description provided for @libraryArticleError.
  ///
  /// In en, this message translates to:
  /// **'Unable to update your library. Please try again.'**
  String get libraryArticleError;

  /// No description provided for @libraryLocalOnlyNote.
  ///
  /// In en, this message translates to:
  /// **'Demo mode — sample documents only. Not official legal text.'**
  String get libraryLocalOnlyNote;

  /// No description provided for @libraryCategoryAll.
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get libraryCategoryAll;

  /// No description provided for @libraryCategoryCivil.
  ///
  /// In en, this message translates to:
  /// **'Civil'**
  String get libraryCategoryCivil;

  /// No description provided for @libraryCategoryCriminal.
  ///
  /// In en, this message translates to:
  /// **'Criminal'**
  String get libraryCategoryCriminal;

  /// No description provided for @libraryCategoryLabor.
  ///
  /// In en, this message translates to:
  /// **'Labour'**
  String get libraryCategoryLabor;

  /// No description provided for @libraryCategoryCommercial.
  ///
  /// In en, this message translates to:
  /// **'Commercial'**
  String get libraryCategoryCommercial;

  /// No description provided for @libraryCategoryFamily.
  ///
  /// In en, this message translates to:
  /// **'Family'**
  String get libraryCategoryFamily;

  /// No description provided for @libraryCategoryAdministrative.
  ///
  /// In en, this message translates to:
  /// **'Administrative'**
  String get libraryCategoryAdministrative;

  /// No description provided for @libraryCategoryConstitutional.
  ///
  /// In en, this message translates to:
  /// **'Constitutional'**
  String get libraryCategoryConstitutional;

  /// No description provided for @libraryCategoryOther.
  ///
  /// In en, this message translates to:
  /// **'Other'**
  String get libraryCategoryOther;

  /// No description provided for @libraryStatusInForce.
  ///
  /// In en, this message translates to:
  /// **'In force'**
  String get libraryStatusInForce;

  /// No description provided for @libraryStatusAmended.
  ///
  /// In en, this message translates to:
  /// **'Amended'**
  String get libraryStatusAmended;

  /// No description provided for @libraryStatusRepealed.
  ///
  /// In en, this message translates to:
  /// **'Repealed'**
  String get libraryStatusRepealed;

  /// No description provided for @libraryStatusUnknown.
  ///
  /// In en, this message translates to:
  /// **'Status unknown'**
  String get libraryStatusUnknown;

  /// No description provided for @librarySampleBadge.
  ///
  /// In en, this message translates to:
  /// **'Sample content'**
  String get librarySampleBadge;

  /// No description provided for @librarySampleNotice.
  ///
  /// In en, this message translates to:
  /// **'Sample content, not official legal text.'**
  String get librarySampleNotice;

  /// No description provided for @libraryDisclaimer.
  ///
  /// In en, this message translates to:
  /// **'Informational only. Not legal advice.'**
  String get libraryDisclaimer;

  /// No description provided for @libraryDocumentArticles.
  ///
  /// In en, this message translates to:
  /// **'Articles'**
  String get libraryDocumentArticles;

  /// No description provided for @libraryDocumentEmpty.
  ///
  /// In en, this message translates to:
  /// **'This document has no articles yet.'**
  String get libraryDocumentEmpty;

  /// No description provided for @libraryDocumentError.
  ///
  /// In en, this message translates to:
  /// **'Unable to load this document.'**
  String get libraryDocumentError;

  /// No description provided for @libraryArticleMissing.
  ///
  /// In en, this message translates to:
  /// **'This article could not be found.'**
  String get libraryArticleMissing;

  /// No description provided for @libraryPreviousArticle.
  ///
  /// In en, this message translates to:
  /// **'Previous article'**
  String get libraryPreviousArticle;

  /// No description provided for @libraryNextArticle.
  ///
  /// In en, this message translates to:
  /// **'Next article'**
  String get libraryNextArticle;

  /// No description provided for @libraryArticleNumberLabel.
  ///
  /// In en, this message translates to:
  /// **'Article {number}'**
  String libraryArticleNumberLabel(String number);

  /// No description provided for @libraryArticlePosition.
  ///
  /// In en, this message translates to:
  /// **'{current} of {total}'**
  String libraryArticlePosition(int current, int total);

  /// No description provided for @libraryOpenDocument.
  ///
  /// In en, this message translates to:
  /// **'Open document'**
  String get libraryOpenDocument;

  /// No description provided for @errTheBookmarkCouldNotBeUpdated.
  ///
  /// In en, this message translates to:
  /// **'The bookmark could not be updated. Please try again.'**
  String get errTheBookmarkCouldNotBeUpdated;

  /// No description provided for @errTheHighlightCouldNotBeSaved.
  ///
  /// In en, this message translates to:
  /// **'That selection could not be highlighted. Select the text again and retry.'**
  String get errTheHighlightCouldNotBeSaved;

  /// No description provided for @errTheHighlightWasNotFound.
  ///
  /// In en, this message translates to:
  /// **'The highlight was not found.'**
  String get errTheHighlightWasNotFound;

  /// No description provided for @errTheSavedItemsLimitWasReached.
  ///
  /// In en, this message translates to:
  /// **'You have reached the limit for saved items.'**
  String get errTheSavedItemsLimitWasReached;

  /// No description provided for @errUnableToLoadYourSavedItems.
  ///
  /// In en, this message translates to:
  /// **'Unable to load your saved items. Please try again.'**
  String get errUnableToLoadYourSavedItems;

  /// No description provided for @libraryBookmarkAdd.
  ///
  /// In en, this message translates to:
  /// **'Save article'**
  String get libraryBookmarkAdd;

  /// No description provided for @libraryBookmarkRemove.
  ///
  /// In en, this message translates to:
  /// **'Remove from saved'**
  String get libraryBookmarkRemove;

  /// No description provided for @libraryHighlightAction.
  ///
  /// In en, this message translates to:
  /// **'Highlight'**
  String get libraryHighlightAction;

  /// No description provided for @libraryHighlightSheetTitle.
  ///
  /// In en, this message translates to:
  /// **'New highlight'**
  String get libraryHighlightSheetTitle;

  /// No description provided for @libraryHighlightEditTitle.
  ///
  /// In en, this message translates to:
  /// **'Edit highlight'**
  String get libraryHighlightEditTitle;

  /// No description provided for @libraryHighlightColourLabel.
  ///
  /// In en, this message translates to:
  /// **'Colour'**
  String get libraryHighlightColourLabel;

  /// No description provided for @libraryHighlightNoteLabel.
  ///
  /// In en, this message translates to:
  /// **'Note (optional)'**
  String get libraryHighlightNoteLabel;

  /// No description provided for @libraryHighlightSaveAction.
  ///
  /// In en, this message translates to:
  /// **'Save highlight'**
  String get libraryHighlightSaveAction;

  /// No description provided for @libraryHighlightDeleteAction.
  ///
  /// In en, this message translates to:
  /// **'Delete highlight'**
  String get libraryHighlightDeleteAction;

  /// No description provided for @libraryHighlightDeleteConfirm.
  ///
  /// In en, this message translates to:
  /// **'Delete this highlight?'**
  String get libraryHighlightDeleteConfirm;

  /// No description provided for @libraryHighlightStaleTitle.
  ///
  /// In en, this message translates to:
  /// **'Highlighted text has changed'**
  String get libraryHighlightStaleTitle;

  /// No description provided for @libraryHighlightStaleBody.
  ///
  /// In en, this message translates to:
  /// **'The article was amended after you highlighted this. The saved quote is shown instead.'**
  String get libraryHighlightStaleBody;

  /// No description provided for @librarySavedTitle.
  ///
  /// In en, this message translates to:
  /// **'Saved'**
  String get librarySavedTitle;

  /// No description provided for @librarySavedBookmarks.
  ///
  /// In en, this message translates to:
  /// **'Bookmarks'**
  String get librarySavedBookmarks;

  /// No description provided for @librarySavedHighlights.
  ///
  /// In en, this message translates to:
  /// **'Highlights'**
  String get librarySavedHighlights;

  /// No description provided for @librarySavedHistory.
  ///
  /// In en, this message translates to:
  /// **'History'**
  String get librarySavedHistory;

  /// No description provided for @librarySavedEmptyBookmarks.
  ///
  /// In en, this message translates to:
  /// **'No saved articles yet. Bookmark an article to find it here.'**
  String get librarySavedEmptyBookmarks;

  /// No description provided for @librarySavedEmptyHighlights.
  ///
  /// In en, this message translates to:
  /// **'No highlights yet. Select text in an article to highlight it.'**
  String get librarySavedEmptyHighlights;

  /// No description provided for @librarySavedEmptyHistory.
  ///
  /// In en, this message translates to:
  /// **'No reading history yet.'**
  String get librarySavedEmptyHistory;

  /// No description provided for @librarySavedClearHistory.
  ///
  /// In en, this message translates to:
  /// **'Clear history'**
  String get librarySavedClearHistory;

  /// No description provided for @librarySavedClearHistoryConfirm.
  ///
  /// In en, this message translates to:
  /// **'Clear your reading history? This cannot be undone.'**
  String get librarySavedClearHistoryConfirm;

  /// No description provided for @librarySavedCleared.
  ///
  /// In en, this message translates to:
  /// **'Reading history cleared.'**
  String get librarySavedCleared;

  /// No description provided for @libraryColourYellow.
  ///
  /// In en, this message translates to:
  /// **'Yellow'**
  String get libraryColourYellow;

  /// No description provided for @libraryColourGreen.
  ///
  /// In en, this message translates to:
  /// **'Green'**
  String get libraryColourGreen;

  /// No description provided for @libraryColourBlue.
  ///
  /// In en, this message translates to:
  /// **'Blue'**
  String get libraryColourBlue;

  /// No description provided for @libraryColourPink.
  ///
  /// In en, this message translates to:
  /// **'Pink'**
  String get libraryColourPink;

  /// No description provided for @errTheNameIsInvalid.
  ///
  /// In en, this message translates to:
  /// **'Enter a name between 2 and 120 characters.'**
  String get errTheNameIsInvalid;

  /// No description provided for @errYourProfileCouldNotBeFound.
  ///
  /// In en, this message translates to:
  /// **'Your profile could not be found.'**
  String get errYourProfileCouldNotBeFound;

  /// No description provided for @errYouAreTheLastActivePartner.
  ///
  /// In en, this message translates to:
  /// **'You are the last active partner. Add another partner before deleting your account.'**
  String get errYouAreTheLastActivePartner;

  /// No description provided for @errYouAreThePlatformOwner.
  ///
  /// In en, this message translates to:
  /// **'You are the platform owner. Transfer ownership before deleting your account.'**
  String get errYouAreThePlatformOwner;

  /// No description provided for @errUnableToUpdateYourAccount.
  ///
  /// In en, this message translates to:
  /// **'Unable to update your account. Please try again.'**
  String get errUnableToUpdateYourAccount;

  /// No description provided for @accountTitle.
  ///
  /// In en, this message translates to:
  /// **'Account'**
  String get accountTitle;

  /// No description provided for @accountProfileTitle.
  ///
  /// In en, this message translates to:
  /// **'Edit profile'**
  String get accountProfileTitle;

  /// No description provided for @accountDisplayNameLabel.
  ///
  /// In en, this message translates to:
  /// **'Display name'**
  String get accountDisplayNameLabel;

  /// No description provided for @accountSave.
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get accountSave;

  /// No description provided for @accountSaved.
  ///
  /// In en, this message translates to:
  /// **'Profile saved.'**
  String get accountSaved;

  /// No description provided for @accountSaveError.
  ///
  /// In en, this message translates to:
  /// **'Unable to save your profile. Please try again.'**
  String get accountSaveError;

  /// No description provided for @accountPasswordTitle.
  ///
  /// In en, this message translates to:
  /// **'Change password'**
  String get accountPasswordTitle;

  /// No description provided for @accountNewPasswordLabel.
  ///
  /// In en, this message translates to:
  /// **'New password'**
  String get accountNewPasswordLabel;

  /// No description provided for @accountConfirmPasswordLabel.
  ///
  /// In en, this message translates to:
  /// **'Confirm new password'**
  String get accountConfirmPasswordLabel;

  /// No description provided for @accountChangePassword.
  ///
  /// In en, this message translates to:
  /// **'Change password'**
  String get accountChangePassword;

  /// No description provided for @accountPasswordChanged.
  ///
  /// In en, this message translates to:
  /// **'Password changed.'**
  String get accountPasswordChanged;

  /// No description provided for @accountPasswordMismatch.
  ///
  /// In en, this message translates to:
  /// **'The two passwords do not match.'**
  String get accountPasswordMismatch;

  /// No description provided for @accountPasswordReauth.
  ///
  /// In en, this message translates to:
  /// **'Sign in again before changing your password.'**
  String get accountPasswordReauth;

  /// No description provided for @accountPasswordError.
  ///
  /// In en, this message translates to:
  /// **'Unable to change your password. Please try again.'**
  String get accountPasswordError;

  /// No description provided for @accountDangerTitle.
  ///
  /// In en, this message translates to:
  /// **'Danger zone'**
  String get accountDangerTitle;

  /// No description provided for @accountDeleteAction.
  ///
  /// In en, this message translates to:
  /// **'Delete account'**
  String get accountDeleteAction;

  /// No description provided for @accountDeleteTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete your account?'**
  String get accountDeleteTitle;

  /// No description provided for @accountDeleteIntro.
  ///
  /// In en, this message translates to:
  /// **'This permanently removes your sign-in and the personal data listed below. Read this carefully.'**
  String get accountDeleteIntro;

  /// No description provided for @accountDeleteRemovesTitle.
  ///
  /// In en, this message translates to:
  /// **'This removes'**
  String get accountDeleteRemovesTitle;

  /// No description provided for @accountDeleteRemovesIdentity.
  ///
  /// In en, this message translates to:
  /// **'Your sign-in and profile.'**
  String get accountDeleteRemovesIdentity;

  /// No description provided for @accountDeleteRemovesLibrary.
  ///
  /// In en, this message translates to:
  /// **'Your saved articles, highlights and reading history.'**
  String get accountDeleteRemovesLibrary;

  /// No description provided for @accountDeleteRemovesFiles.
  ///
  /// In en, this message translates to:
  /// **'File records and their metadata.'**
  String get accountDeleteRemovesFiles;

  /// No description provided for @accountDeleteKeepsTitle.
  ///
  /// In en, this message translates to:
  /// **'This does not remove'**
  String get accountDeleteKeepsTitle;

  /// No description provided for @accountDeleteKeepsOthers.
  ///
  /// In en, this message translates to:
  /// **'Files or records owned by other people in your organizations.'**
  String get accountDeleteKeepsOthers;

  /// No description provided for @accountDeleteKeepsAudit.
  ///
  /// In en, this message translates to:
  /// **'Redacted audit records; the actor reference is cleared.'**
  String get accountDeleteKeepsAudit;

  /// No description provided for @accountDeleteConfirmLabel.
  ///
  /// In en, this message translates to:
  /// **'Type DELETE to confirm'**
  String get accountDeleteConfirmLabel;

  /// No description provided for @accountDeleteConfirmHint.
  ///
  /// In en, this message translates to:
  /// **'DELETE'**
  String get accountDeleteConfirmHint;

  /// No description provided for @accountDeleteSubmit.
  ///
  /// In en, this message translates to:
  /// **'Permanently delete my account'**
  String get accountDeleteSubmit;

  /// No description provided for @accountDeleteSuccess.
  ///
  /// In en, this message translates to:
  /// **'Your account was deleted. Sign-in, profile, saved library data and your file records were removed. Stored file bytes are removed automatically, usually within a few minutes.'**
  String get accountDeleteSuccess;

  /// No description provided for @accountDeleteLastPartner.
  ///
  /// In en, this message translates to:
  /// **'Add another active partner to this organization before deleting your account.'**
  String get accountDeleteLastPartner;

  /// No description provided for @accountDeleteOwner.
  ///
  /// In en, this message translates to:
  /// **'Transfer platform ownership before deleting your account.'**
  String get accountDeleteOwner;

  /// No description provided for @accountDeleteGenericError.
  ///
  /// In en, this message translates to:
  /// **'Unable to delete your account. Please try again.'**
  String get accountDeleteGenericError;

  /// No description provided for @accountDeleteInProgress.
  ///
  /// In en, this message translates to:
  /// **'Deleting your account…'**
  String get accountDeleteInProgress;

  /// No description provided for @legalPrivacyTitle.
  ///
  /// In en, this message translates to:
  /// **'Privacy Policy'**
  String get legalPrivacyTitle;

  /// No description provided for @legalTermsTitle.
  ///
  /// In en, this message translates to:
  /// **'Terms of Service'**
  String get legalTermsTitle;

  /// No description provided for @legalLastUpdated.
  ///
  /// In en, this message translates to:
  /// **'Last updated: {date}'**
  String legalLastUpdated(Object date);

  /// No description provided for @legalOperator.
  ///
  /// In en, this message translates to:
  /// **'Operator'**
  String get legalOperator;

  /// No description provided for @legalContact.
  ///
  /// In en, this message translates to:
  /// **'Contact'**
  String get legalContact;

  /// No description provided for @legalGoverningLaw.
  ///
  /// In en, this message translates to:
  /// **'Governing law'**
  String get legalGoverningLaw;

  /// No description provided for @legalAcceptTerms.
  ///
  /// In en, this message translates to:
  /// **'I have read and accept the'**
  String get legalAcceptTerms;

  /// No description provided for @legalAcceptTermsHint.
  ///
  /// In en, this message translates to:
  /// **'Both links open in this app and can be read before you agree.'**
  String get legalAcceptTermsHint;

  /// No description provided for @legalContactNotConfigured.
  ///
  /// In en, this message translates to:
  /// **'The operator has not provided contact details in this build.'**
  String get legalContactNotConfigured;

  /// Accessible label for the Home notification unread badge.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =0{No unread notifications} =1{1 unread notification} other{{count} unread notifications}}'**
  String notificationsUnreadBadge(int count);

  /// No description provided for @passwordShow.
  ///
  /// In en, this message translates to:
  /// **'Show password'**
  String get passwordShow;

  /// No description provided for @passwordHide.
  ///
  /// In en, this message translates to:
  /// **'Hide password'**
  String get passwordHide;

  /// Third keeps bullet for the deletion sheet.
  ///
  /// In en, this message translates to:
  /// **'Stored file bytes are removed by an automatic cleanup, usually within a few minutes.'**
  String get accountDeleteKeepsStorage;

  /// No description provided for @conflictsDiscloseTitle.
  ///
  /// In en, this message translates to:
  /// **'Conflict Disclosure'**
  String get conflictsDiscloseTitle;

  /// No description provided for @conflictsStepMatter.
  ///
  /// In en, this message translates to:
  /// **'Matter'**
  String get conflictsStepMatter;

  /// No description provided for @conflictsStepParties.
  ///
  /// In en, this message translates to:
  /// **'Parties'**
  String get conflictsStepParties;

  /// No description provided for @conflictsStepAnalysis.
  ///
  /// In en, this message translates to:
  /// **'Analysis'**
  String get conflictsStepAnalysis;

  /// No description provided for @conflictsStepReview.
  ///
  /// In en, this message translates to:
  /// **'Review'**
  String get conflictsStepReview;

  /// No description provided for @conflictsStepOf.
  ///
  /// In en, this message translates to:
  /// **'STEP {step} OF 4'**
  String conflictsStepOf(Object step);

  /// No description provided for @conflictsIdentifyMatter.
  ///
  /// In en, this message translates to:
  /// **'Identify Matter'**
  String get conflictsIdentifyMatter;

  /// No description provided for @conflictsIdentifyBody.
  ///
  /// In en, this message translates to:
  /// **'Search by case ID, client name, or primary attorney to link this disclosure to an active record.'**
  String get conflictsIdentifyBody;

  /// No description provided for @conflictsSearchMatters.
  ///
  /// In en, this message translates to:
  /// **'Search matters...'**
  String get conflictsSearchMatters;

  /// No description provided for @conflictsRecentMatters.
  ///
  /// In en, this message translates to:
  /// **'RECENT MATTERS'**
  String get conflictsRecentMatters;

  /// No description provided for @conflictsLead.
  ///
  /// In en, this message translates to:
  /// **'Lead: {attorney}'**
  String conflictsLead(Object attorney);

  /// No description provided for @conflictsNextStep.
  ///
  /// In en, this message translates to:
  /// **'Next Step'**
  String get conflictsNextStep;

  /// No description provided for @conflictsBack.
  ///
  /// In en, this message translates to:
  /// **'Back'**
  String get conflictsBack;

  /// No description provided for @conflictsContinueReview.
  ///
  /// In en, this message translates to:
  /// **'Continue to Review'**
  String get conflictsContinueReview;

  /// No description provided for @conflictsSubmitDisclosure.
  ///
  /// In en, this message translates to:
  /// **'Submit Disclosure'**
  String get conflictsSubmitDisclosure;

  /// No description provided for @conflictsPartyIdentification.
  ///
  /// In en, this message translates to:
  /// **'Party Identification'**
  String get conflictsPartyIdentification;

  /// No description provided for @conflictsPartyBody.
  ///
  /// In en, this message translates to:
  /// **'Identify all entities and individuals involved in the matter to ensure comprehensive conflict checking.'**
  String get conflictsPartyBody;

  /// No description provided for @conflictsAddInvolvedParty.
  ///
  /// In en, this message translates to:
  /// **'Add Involved Party'**
  String get conflictsAddInvolvedParty;

  /// No description provided for @conflictsPartyName.
  ///
  /// In en, this message translates to:
  /// **'Party Name'**
  String get conflictsPartyName;

  /// No description provided for @conflictsPartyNameHint.
  ///
  /// In en, this message translates to:
  /// **'Enter a party name'**
  String get conflictsPartyNameHint;

  /// No description provided for @conflictsPartyRole.
  ///
  /// In en, this message translates to:
  /// **'Role'**
  String get conflictsPartyRole;

  /// No description provided for @conflictsRoleAdverse.
  ///
  /// In en, this message translates to:
  /// **'Adverse Party'**
  String get conflictsRoleAdverse;

  /// No description provided for @conflictsRoleCoCounsel.
  ///
  /// In en, this message translates to:
  /// **'Co-Counsel'**
  String get conflictsRoleCoCounsel;

  /// No description provided for @conflictsRoleRelated.
  ///
  /// In en, this message translates to:
  /// **'Related Entity'**
  String get conflictsRoleRelated;

  /// No description provided for @conflictsRoleWitness.
  ///
  /// In en, this message translates to:
  /// **'Key Witness'**
  String get conflictsRoleWitness;

  /// No description provided for @conflictsPartyJurisdiction.
  ///
  /// In en, this message translates to:
  /// **'Jurisdiction'**
  String get conflictsPartyJurisdiction;

  /// No description provided for @conflictsPartyJurisdictionHint.
  ///
  /// In en, this message translates to:
  /// **'Enter a jurisdiction'**
  String get conflictsPartyJurisdictionHint;

  /// No description provided for @conflictsAddParty.
  ///
  /// In en, this message translates to:
  /// **'Add Party'**
  String get conflictsAddParty;

  /// No description provided for @conflictsIdentifiedParties.
  ///
  /// In en, this message translates to:
  /// **'Identified Parties ({count})'**
  String conflictsIdentifiedParties(Object count);

  /// No description provided for @conflictsRemoveParty.
  ///
  /// In en, this message translates to:
  /// **'Remove Party'**
  String get conflictsRemoveParty;

  /// No description provided for @conflictsAnalysisFindings.
  ///
  /// In en, this message translates to:
  /// **'Analysis Findings'**
  String get conflictsAnalysisFindings;

  /// No description provided for @conflictsRiskAssessment.
  ///
  /// In en, this message translates to:
  /// **'RISK ASSESSMENT'**
  String get conflictsRiskAssessment;

  /// No description provided for @conflictsMatchFound.
  ///
  /// In en, this message translates to:
  /// **'Match found — review required'**
  String get conflictsMatchFound;

  /// No description provided for @conflictsNoMatches.
  ///
  /// In en, this message translates to:
  /// **'No matches found'**
  String get conflictsNoMatches;

  /// No description provided for @conflictsAnalysisSummary.
  ///
  /// In en, this message translates to:
  /// **'Analysis Summary'**
  String get conflictsAnalysisSummary;

  /// No description provided for @conflictsCheckedParties.
  ///
  /// In en, this message translates to:
  /// **'Checked {parties} parties against {matters} matters.'**
  String conflictsCheckedParties(Object matters, Object parties);

  /// No description provided for @conflictsDirectMatch.
  ///
  /// In en, this message translates to:
  /// **'Direct Match'**
  String get conflictsDirectMatch;

  /// No description provided for @conflictsIndirectLink.
  ///
  /// In en, this message translates to:
  /// **'Indirect Link'**
  String get conflictsIndirectLink;

  /// No description provided for @conflictsViewDetails.
  ///
  /// In en, this message translates to:
  /// **'View Details'**
  String get conflictsViewDetails;

  /// No description provided for @conflictsNoConflicts.
  ///
  /// In en, this message translates to:
  /// **'No potential conflicts found in the checked records.'**
  String get conflictsNoConflicts;

  /// No description provided for @conflictsRecommendation.
  ///
  /// In en, this message translates to:
  /// **'Obtain a waiver or establish an ethical wall prior to onboarding.'**
  String get conflictsRecommendation;

  /// No description provided for @conflictsFinalReview.
  ///
  /// In en, this message translates to:
  /// **'Final Review'**
  String get conflictsFinalReview;

  /// No description provided for @conflictsReviewBody.
  ///
  /// In en, this message translates to:
  /// **'Please review the details below before submitting your disclosure.'**
  String get conflictsReviewBody;

  /// No description provided for @conflictsEdit.
  ///
  /// In en, this message translates to:
  /// **'Edit'**
  String get conflictsEdit;

  /// No description provided for @conflictsMatterDetails.
  ///
  /// In en, this message translates to:
  /// **'Matter Details'**
  String get conflictsMatterDetails;

  /// No description provided for @conflictsMatterType.
  ///
  /// In en, this message translates to:
  /// **'Matter Type'**
  String get conflictsMatterType;

  /// No description provided for @conflictsDescription.
  ///
  /// In en, this message translates to:
  /// **'Description'**
  String get conflictsDescription;

  /// No description provided for @conflictsProposedResolution.
  ///
  /// In en, this message translates to:
  /// **'Proposed Resolution'**
  String get conflictsProposedResolution;

  /// No description provided for @conflictsCertifyLabel.
  ///
  /// In en, this message translates to:
  /// **'Certification of Accuracy'**
  String get conflictsCertifyLabel;

  /// No description provided for @conflictsCertification.
  ///
  /// In en, this message translates to:
  /// **'I certify that, to the best of my knowledge, the information provided in this disclosure is complete and accurate. I understand that failure to disclose relevant information may result in professional disciplinary action.'**
  String get conflictsCertification;

  /// No description provided for @conflictsSubmitSuccess.
  ///
  /// In en, this message translates to:
  /// **'Disclosure submitted.'**
  String get conflictsSubmitSuccess;

  /// No description provided for @conflictsCheckTitle.
  ///
  /// In en, this message translates to:
  /// **'Conflict Check'**
  String get conflictsCheckTitle;

  /// No description provided for @conflictsCheckHeading.
  ///
  /// In en, this message translates to:
  /// **'Check New Party or Entity'**
  String get conflictsCheckHeading;

  /// No description provided for @conflictsCheckBody.
  ///
  /// In en, this message translates to:
  /// **'Search the firm\'s matters, documents, messages, and attorneys for associations with a party or entity.'**
  String get conflictsCheckBody;

  /// No description provided for @conflictsCheckPlaceholder.
  ///
  /// In en, this message translates to:
  /// **'Enter Entity Name, Case ID, or Individual...'**
  String get conflictsCheckPlaceholder;

  /// No description provided for @conflictsFilterBy.
  ///
  /// In en, this message translates to:
  /// **'FILTER BY:'**
  String get conflictsFilterBy;

  /// No description provided for @conflictsFilterClient.
  ///
  /// In en, this message translates to:
  /// **'Client'**
  String get conflictsFilterClient;

  /// No description provided for @conflictsFilterAdverse.
  ///
  /// In en, this message translates to:
  /// **'Adverse Party'**
  String get conflictsFilterAdverse;

  /// No description provided for @conflictsFilterRelated.
  ///
  /// In en, this message translates to:
  /// **'Related Entity'**
  String get conflictsFilterRelated;

  /// No description provided for @conflictsStartSearch.
  ///
  /// In en, this message translates to:
  /// **'START SEARCH'**
  String get conflictsStartSearch;

  /// No description provided for @conflictsRecentSearches.
  ///
  /// In en, this message translates to:
  /// **'Recent Searches'**
  String get conflictsRecentSearches;

  /// No description provided for @conflictsClearHistory.
  ///
  /// In en, this message translates to:
  /// **'Clear History'**
  String get conflictsClearHistory;

  /// No description provided for @conflictsWatchlist.
  ///
  /// In en, this message translates to:
  /// **'Watchlist'**
  String get conflictsWatchlist;

  /// No description provided for @conflictsAddWatchlist.
  ///
  /// In en, this message translates to:
  /// **'Add to watchlist'**
  String get conflictsAddWatchlist;

  /// No description provided for @conflictsSearchedAgo.
  ///
  /// In en, this message translates to:
  /// **'Searched {time} ago'**
  String conflictsSearchedAgo(Object time);

  /// No description provided for @conflictsJustNow.
  ///
  /// In en, this message translates to:
  /// **'just now'**
  String get conflictsJustNow;

  /// No description provided for @conflictsMinutesAgo.
  ///
  /// In en, this message translates to:
  /// **'{count} min'**
  String conflictsMinutesAgo(Object count);

  /// No description provided for @conflictsHoursAgo.
  ///
  /// In en, this message translates to:
  /// **'{count} h'**
  String conflictsHoursAgo(Object count);

  /// No description provided for @conflictsConflictMarker.
  ///
  /// In en, this message translates to:
  /// **'Conflict'**
  String get conflictsConflictMarker;

  /// No description provided for @conflictsNoResults.
  ///
  /// In en, this message translates to:
  /// **'No results yet. Start a search above.'**
  String get conflictsNoResults;

  /// No description provided for @conflictsActionRequired.
  ///
  /// In en, this message translates to:
  /// **'ACTION REQUIRED'**
  String get conflictsActionRequired;

  /// No description provided for @conflictsResolution.
  ///
  /// In en, this message translates to:
  /// **'Conflict Resolution'**
  String get conflictsResolution;

  /// No description provided for @conflictsActionBody.
  ///
  /// In en, this message translates to:
  /// **'Choose a procedure for the conflict alert on matter {id}.'**
  String conflictsActionBody(Object id);

  /// No description provided for @conflictsEstTime.
  ///
  /// In en, this message translates to:
  /// **'Est. {time}'**
  String conflictsEstTime(Object time);

  /// No description provided for @conflictsInitiateWall.
  ///
  /// In en, this message translates to:
  /// **'Initiate Ethical Wall'**
  String get conflictsInitiateWall;

  /// No description provided for @conflictsRequestWaiver.
  ///
  /// In en, this message translates to:
  /// **'Request Waiver'**
  String get conflictsRequestWaiver;

  /// No description provided for @conflictsEscalatePartner.
  ///
  /// In en, this message translates to:
  /// **'Escalate to Partner'**
  String get conflictsEscalatePartner;

  /// No description provided for @conflictsFileDisclosure.
  ///
  /// In en, this message translates to:
  /// **'File Regulatory Disclosure'**
  String get conflictsFileDisclosure;

  /// No description provided for @conflictsSelectProcedure.
  ///
  /// In en, this message translates to:
  /// **'SELECT PROCEDURE'**
  String get conflictsSelectProcedure;

  /// No description provided for @conflictsWallDisabled.
  ///
  /// In en, this message translates to:
  /// **'Requires the ethical-wall feature (not in this build)'**
  String get conflictsWallDisabled;

  /// No description provided for @conflictsFilingDisabled.
  ///
  /// In en, this message translates to:
  /// **'Requires the filings feature (not in this build)'**
  String get conflictsFilingDisabled;

  /// No description provided for @conflictsCancel.
  ///
  /// In en, this message translates to:
  /// **'CANCEL'**
  String get conflictsCancel;

  /// No description provided for @conflictsSummaryHighOpen.
  ///
  /// In en, this message translates to:
  /// **'High-severity open'**
  String get conflictsSummaryHighOpen;

  /// No description provided for @conflictsSummaryInvestigations.
  ///
  /// In en, this message translates to:
  /// **'Open investigations'**
  String get conflictsSummaryInvestigations;

  /// No description provided for @conflictsSummaryCleared.
  ///
  /// In en, this message translates to:
  /// **'Cleared'**
  String get conflictsSummaryCleared;

  /// No description provided for @conflictsCheckEntry.
  ///
  /// In en, this message translates to:
  /// **'Conflict check'**
  String get conflictsCheckEntry;

  /// No description provided for @conflictsNewDisclosure.
  ///
  /// In en, this message translates to:
  /// **'New disclosure'**
  String get conflictsNewDisclosure;

  /// No description provided for @alertTakeAction.
  ///
  /// In en, this message translates to:
  /// **'Take action'**
  String get alertTakeAction;

  /// No description provided for @conflictWaiversTitle.
  ///
  /// In en, this message translates to:
  /// **'Conflict Waiver Status'**
  String get conflictWaiversTitle;

  /// No description provided for @conflictWaiversBody.
  ///
  /// In en, this message translates to:
  /// **'Monitor and track the lifecycle of active conflict of interest waivers.'**
  String get conflictWaiversBody;

  /// No description provided for @conflictWaiversFilterAll.
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get conflictWaiversFilterAll;

  /// No description provided for @conflictWaiverApproved.
  ///
  /// In en, this message translates to:
  /// **'Approved'**
  String get conflictWaiverApproved;

  /// No description provided for @conflictWaiverUnderReview.
  ///
  /// In en, this message translates to:
  /// **'Under Review'**
  String get conflictWaiverUnderReview;

  /// No description provided for @conflictWaiverActionRequired.
  ///
  /// In en, this message translates to:
  /// **'Action Required'**
  String get conflictWaiverActionRequired;

  /// No description provided for @conflictWaiverSubmitted.
  ///
  /// In en, this message translates to:
  /// **'Submitted'**
  String get conflictWaiverSubmitted;

  /// No description provided for @conflictWaiverLastAction.
  ///
  /// In en, this message translates to:
  /// **'Last action'**
  String get conflictWaiverLastAction;

  /// No description provided for @conflictWaiversShowing.
  ///
  /// In en, this message translates to:
  /// **'Showing {shown} of {total} active waivers'**
  String conflictWaiversShowing(int shown, int total);

  /// No description provided for @conflictWaiversEmpty.
  ///
  /// In en, this message translates to:
  /// **'No waivers match this filter.'**
  String get conflictWaiversEmpty;

  /// No description provided for @conflictWaiversLoadError.
  ///
  /// In en, this message translates to:
  /// **'Could not load conflict waivers.'**
  String get conflictWaiversLoadError;

  /// No description provided for @conflictWaiversDemoNote.
  ///
  /// In en, this message translates to:
  /// **'Demo data — waiver requests are local-only.'**
  String get conflictWaiversDemoNote;

  /// No description provided for @conflictWaiversLink.
  ///
  /// In en, this message translates to:
  /// **'Waivers'**
  String get conflictWaiversLink;

  /// No description provided for @conflictWaiverRequestTitle.
  ///
  /// In en, this message translates to:
  /// **'Request Conflict Waiver'**
  String get conflictWaiverRequestTitle;

  /// No description provided for @conflictWaiverRequestBody.
  ///
  /// In en, this message translates to:
  /// **'Prepare a formal waiver justification for submission to the Ethics Committee regarding the detected relationship.'**
  String get conflictWaiverRequestBody;

  /// No description provided for @conflictWaiverEntityLabel.
  ///
  /// In en, this message translates to:
  /// **'Entity Under Review'**
  String get conflictWaiverEntityLabel;

  /// No description provided for @conflictWaiverConflictDetected.
  ///
  /// In en, this message translates to:
  /// **'Conflict detected'**
  String get conflictWaiverConflictDetected;

  /// No description provided for @conflictWaiverMatterRef.
  ///
  /// In en, this message translates to:
  /// **'Matter reference'**
  String get conflictWaiverMatterRef;

  /// No description provided for @conflictWaiverAssignedPartner.
  ///
  /// In en, this message translates to:
  /// **'Assigned partner'**
  String get conflictWaiverAssignedPartner;

  /// No description provided for @conflictWaiverDetectionDate.
  ///
  /// In en, this message translates to:
  /// **'Detection date'**
  String get conflictWaiverDetectionDate;

  /// No description provided for @conflictWaiverJustificationLabel.
  ///
  /// In en, this message translates to:
  /// **'Justification for waiver'**
  String get conflictWaiverJustificationLabel;

  /// No description provided for @conflictWaiverJustificationHint.
  ///
  /// In en, this message translates to:
  /// **'Minimum 500 characters recommended for expedited review.'**
  String get conflictWaiverJustificationHint;

  /// No description provided for @conflictWaiverJustificationTooShort.
  ///
  /// In en, this message translates to:
  /// **'Please provide at least 50 characters.'**
  String get conflictWaiverJustificationTooShort;

  /// No description provided for @conflictWaiverUrgentTitle.
  ///
  /// In en, this message translates to:
  /// **'Urgent review'**
  String get conflictWaiverUrgentTitle;

  /// No description provided for @conflictWaiverUrgentBody.
  ///
  /// In en, this message translates to:
  /// **'Requires Managing Partner sign-off'**
  String get conflictWaiverUrgentBody;

  /// No description provided for @conflictWaiverDocumentsTitle.
  ///
  /// In en, this message translates to:
  /// **'Supporting documents'**
  String get conflictWaiverDocumentsTitle;

  /// No description provided for @conflictWaiverDocumentsDemo.
  ///
  /// In en, this message translates to:
  /// **'Document upload arrives with the server slice; the demo attaches one analysis report.'**
  String get conflictWaiverDocumentsDemo;

  /// No description provided for @conflictWaiverSubmit.
  ///
  /// In en, this message translates to:
  /// **'Submit for approval'**
  String get conflictWaiverSubmit;

  /// No description provided for @conflictWaiverAffirmation.
  ///
  /// In en, this message translates to:
  /// **'By submitting, you affirm that the representations in this request are accurate.'**
  String get conflictWaiverAffirmation;

  /// No description provided for @conflictWaiverSubmitFailed.
  ///
  /// In en, this message translates to:
  /// **'The waiver request could not be submitted.'**
  String get conflictWaiverSubmitFailed;

  /// No description provided for @conflictWaiverNewRequest.
  ///
  /// In en, this message translates to:
  /// **'New waiver request'**
  String get conflictWaiverNewRequest;

  /// No description provided for @conflictWaiverReviewTitle.
  ///
  /// In en, this message translates to:
  /// **'Waiver review'**
  String get conflictWaiverReviewTitle;

  /// No description provided for @conflictWaiverEntityIdentity.
  ///
  /// In en, this message translates to:
  /// **'Entity identity'**
  String get conflictWaiverEntityIdentity;

  /// No description provided for @conflictWaiverClientId.
  ///
  /// In en, this message translates to:
  /// **'Client ID'**
  String get conflictWaiverClientId;

  /// No description provided for @conflictWaiverIndustry.
  ///
  /// In en, this message translates to:
  /// **'Industry'**
  String get conflictWaiverIndustry;

  /// No description provided for @conflictWaiverJurisdiction.
  ///
  /// In en, this message translates to:
  /// **'Jurisdiction'**
  String get conflictWaiverJurisdiction;

  /// No description provided for @conflictWaiverCurrentStatus.
  ///
  /// In en, this message translates to:
  /// **'Current status'**
  String get conflictWaiverCurrentStatus;

  /// No description provided for @conflictWaiverAttachedDocs.
  ///
  /// In en, this message translates to:
  /// **'Attached documents'**
  String get conflictWaiverAttachedDocs;

  /// No description provided for @conflictWaiverExecutiveSummary.
  ///
  /// In en, this message translates to:
  /// **'Executive summary'**
  String get conflictWaiverExecutiveSummary;

  /// No description provided for @conflictWaiverRequestId.
  ///
  /// In en, this message translates to:
  /// **'Request ID'**
  String get conflictWaiverRequestId;

  /// No description provided for @conflictWaiverSubmittedBy.
  ///
  /// In en, this message translates to:
  /// **'Submitted by'**
  String get conflictWaiverSubmittedBy;

  /// No description provided for @conflictWaiverConflictDetectedTitle.
  ///
  /// In en, this message translates to:
  /// **'Conflict detected'**
  String get conflictWaiverConflictDetectedTitle;

  /// No description provided for @conflictWaiverProposedSafeguard.
  ///
  /// In en, this message translates to:
  /// **'Proposed safeguard'**
  String get conflictWaiverProposedSafeguard;

  /// No description provided for @conflictWaiverJustificationSection.
  ///
  /// In en, this message translates to:
  /// **'Attorney justification & analysis'**
  String get conflictWaiverJustificationSection;

  /// No description provided for @conflictWaiverApprovalHistory.
  ///
  /// In en, this message translates to:
  /// **'Approval history'**
  String get conflictWaiverApprovalHistory;

  /// No description provided for @conflictWaiverApprove.
  ///
  /// In en, this message translates to:
  /// **'Approve waiver'**
  String get conflictWaiverApprove;

  /// No description provided for @conflictWaiverRequestInfo.
  ///
  /// In en, this message translates to:
  /// **'Request more information'**
  String get conflictWaiverRequestInfo;

  /// No description provided for @conflictWaiverReviewLoadError.
  ///
  /// In en, this message translates to:
  /// **'Could not load this waiver.'**
  String get conflictWaiverReviewLoadError;

  /// No description provided for @conflictWaiverNotFound.
  ///
  /// In en, this message translates to:
  /// **'Waiver not found.'**
  String get conflictWaiverNotFound;

  /// No description provided for @conflictWaiverDecisionFailed.
  ///
  /// In en, this message translates to:
  /// **'The decision could not be saved.'**
  String get conflictWaiverDecisionFailed;

  /// No description provided for @conflictResolutionTitle.
  ///
  /// In en, this message translates to:
  /// **'Conflict Resolution Overview'**
  String get conflictResolutionTitle;

  /// No description provided for @conflictResolutionNewSearch.
  ///
  /// In en, this message translates to:
  /// **'New conflict search'**
  String get conflictResolutionNewSearch;

  /// No description provided for @conflictResolutionHighRisk.
  ///
  /// In en, this message translates to:
  /// **'High risk conflicts'**
  String get conflictResolutionHighRisk;

  /// No description provided for @conflictResolutionHighRiskBody.
  ///
  /// In en, this message translates to:
  /// **'Requiring immediate partner review.'**
  String get conflictResolutionHighRiskBody;

  /// No description provided for @conflictResolutionInvestigations.
  ///
  /// In en, this message translates to:
  /// **'Active investigations'**
  String get conflictResolutionInvestigations;

  /// No description provided for @conflictResolutionInvestigationsBody.
  ///
  /// In en, this message translates to:
  /// **'Mid-level materiality checks pending.'**
  String get conflictResolutionInvestigationsBody;

  /// No description provided for @conflictResolutionClearance.
  ///
  /// In en, this message translates to:
  /// **'Administrative clearance'**
  String get conflictResolutionClearance;

  /// No description provided for @conflictResolutionClearanceBody.
  ///
  /// In en, this message translates to:
  /// **'Routine conflicts awaiting sign-off.'**
  String get conflictResolutionClearanceBody;

  /// No description provided for @conflictResolutionQueue.
  ///
  /// In en, this message translates to:
  /// **'Resolution queue'**
  String get conflictResolutionQueue;

  /// No description provided for @conflictResolutionAssignedTo.
  ///
  /// In en, this message translates to:
  /// **'Assigned to'**
  String get conflictResolutionAssignedTo;

  /// No description provided for @conflictResolutionDeadline.
  ///
  /// In en, this message translates to:
  /// **'Deadline'**
  String get conflictResolutionDeadline;

  /// No description provided for @conflictResolutionMateriality.
  ///
  /// In en, this message translates to:
  /// **'Materiality'**
  String get conflictResolutionMateriality;

  /// No description provided for @conflictResolutionStatus.
  ///
  /// In en, this message translates to:
  /// **'Status'**
  String get conflictResolutionStatus;

  /// No description provided for @conflictResolutionRisk.
  ///
  /// In en, this message translates to:
  /// **'Risk'**
  String get conflictResolutionRisk;

  /// No description provided for @conflictResolutionInitiateWaiver.
  ///
  /// In en, this message translates to:
  /// **'Initiate waiver'**
  String get conflictResolutionInitiateWaiver;

  /// No description provided for @conflictResolutionDetails.
  ///
  /// In en, this message translates to:
  /// **'Details'**
  String get conflictResolutionDetails;

  /// No description provided for @conflictResolutionAssignInvestigator.
  ///
  /// In en, this message translates to:
  /// **'Assign investigator'**
  String get conflictResolutionAssignInvestigator;

  /// No description provided for @conflictResolutionMarkCleared.
  ///
  /// In en, this message translates to:
  /// **'Mark as cleared'**
  String get conflictResolutionMarkCleared;

  /// No description provided for @conflictResolutionHistory.
  ///
  /// In en, this message translates to:
  /// **'Resolution history'**
  String get conflictResolutionHistory;

  /// No description provided for @conflictResolutionViewArchive.
  ///
  /// In en, this message translates to:
  /// **'View full archive'**
  String get conflictResolutionViewArchive;

  /// No description provided for @conflictResolutionActionDemo.
  ///
  /// In en, this message translates to:
  /// **'Demo only — this action lands with the server slice.'**
  String get conflictResolutionActionDemo;

  /// No description provided for @conflictResolutionPriorityNeedsWaiver.
  ///
  /// In en, this message translates to:
  /// **'Needs waiver'**
  String get conflictResolutionPriorityNeedsWaiver;

  /// No description provided for @conflictResolutionPriorityInvestigation.
  ///
  /// In en, this message translates to:
  /// **'Investigation required'**
  String get conflictResolutionPriorityInvestigation;

  /// No description provided for @conflictResolutionPriorityEthicalWall.
  ///
  /// In en, this message translates to:
  /// **'Ethical wall pending'**
  String get conflictResolutionPriorityEthicalWall;

  /// No description provided for @conflictResolutionClearedAgo.
  ///
  /// In en, this message translates to:
  /// **'Cleared • 2 hours ago'**
  String get conflictResolutionClearedAgo;

  /// No description provided for @conflictResolutionWallAgo.
  ///
  /// In en, this message translates to:
  /// **'Wall active • 5 hours ago'**
  String get conflictResolutionWallAgo;

  /// No description provided for @conflictResolutionWithdrawnAgo.
  ///
  /// In en, this message translates to:
  /// **'Conflict withdrawn • yesterday'**
  String get conflictResolutionWithdrawnAgo;

  /// No description provided for @conflictResolutionLoadError.
  ///
  /// In en, this message translates to:
  /// **'The resolution overview could not be loaded.'**
  String get conflictResolutionLoadError;

  /// No description provided for @conflictDashboardTitle.
  ///
  /// In en, this message translates to:
  /// **'Executive dashboard'**
  String get conflictDashboardTitle;

  /// No description provided for @conflictDashboardSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Strategic overview of firm-wide ethical compliance.'**
  String get conflictDashboardSubtitle;

  /// No description provided for @conflictDashboardGenerateReport.
  ///
  /// In en, this message translates to:
  /// **'Generate report'**
  String get conflictDashboardGenerateReport;

  /// No description provided for @conflictDashboardNewMatter.
  ///
  /// In en, this message translates to:
  /// **'New matter'**
  String get conflictDashboardNewMatter;

  /// No description provided for @conflictDashboardActiveConflicts.
  ///
  /// In en, this message translates to:
  /// **'Active conflicts'**
  String get conflictDashboardActiveConflicts;

  /// No description provided for @conflictDashboardPendingWaivers.
  ///
  /// In en, this message translates to:
  /// **'Pending waivers'**
  String get conflictDashboardPendingWaivers;

  /// No description provided for @conflictDashboardPendingWaiversBody.
  ///
  /// In en, this message translates to:
  /// **'Awaiting sign-off'**
  String get conflictDashboardPendingWaiversBody;

  /// No description provided for @conflictDashboardEscalated.
  ///
  /// In en, this message translates to:
  /// **'Escalated matters'**
  String get conflictDashboardEscalated;

  /// No description provided for @conflictDashboardEscalatedBody.
  ///
  /// In en, this message translates to:
  /// **'Partner review'**
  String get conflictDashboardEscalatedBody;

  /// No description provided for @conflictDashboardClearedToday.
  ///
  /// In en, this message translates to:
  /// **'Cleared today'**
  String get conflictDashboardClearedToday;

  /// No description provided for @conflictDashboardQueue.
  ///
  /// In en, this message translates to:
  /// **'Priority resolution queue'**
  String get conflictDashboardQueue;

  /// No description provided for @conflictDashboardViewAll.
  ///
  /// In en, this message translates to:
  /// **'View all'**
  String get conflictDashboardViewAll;

  /// No description provided for @conflictDashboardMatter.
  ///
  /// In en, this message translates to:
  /// **'Matter'**
  String get conflictDashboardMatter;

  /// No description provided for @conflictDashboardDaysPending.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 day pending} other{{count} days pending}}'**
  String conflictDashboardDaysPending(int count);

  /// No description provided for @conflictDashboardReview.
  ///
  /// In en, this message translates to:
  /// **'Review'**
  String get conflictDashboardReview;

  /// No description provided for @conflictDashboardRiskHigh.
  ///
  /// In en, this message translates to:
  /// **'High risk'**
  String get conflictDashboardRiskHigh;

  /// No description provided for @conflictDashboardRiskMedium.
  ///
  /// In en, this message translates to:
  /// **'Medium risk'**
  String get conflictDashboardRiskMedium;

  /// No description provided for @conflictDashboardRiskLow.
  ///
  /// In en, this message translates to:
  /// **'Low risk'**
  String get conflictDashboardRiskLow;

  /// No description provided for @conflictDashboardRecentWalls.
  ///
  /// In en, this message translates to:
  /// **'Recent ethical walls'**
  String get conflictDashboardRecentWalls;

  /// No description provided for @conflictDashboardWallsBody.
  ///
  /// In en, this message translates to:
  /// **'Information barriers established in the last 7 days.'**
  String get conflictDashboardWallsBody;

  /// No description provided for @conflictDashboardBarrier.
  ///
  /// In en, this message translates to:
  /// **'Barrier:'**
  String get conflictDashboardBarrier;

  /// No description provided for @conflictDashboardLead.
  ///
  /// In en, this message translates to:
  /// **'Lead'**
  String get conflictDashboardLead;

  /// No description provided for @conflictDashboardRiskByDept.
  ///
  /// In en, this message translates to:
  /// **'Risk by department'**
  String get conflictDashboardRiskByDept;

  /// No description provided for @conflictDashboardVelocity.
  ///
  /// In en, this message translates to:
  /// **'Resolution velocity'**
  String get conflictDashboardVelocity;

  /// No description provided for @conflictDashboardVelocityBody.
  ///
  /// In en, this message translates to:
  /// **'Average days to clear conflict per quarter'**
  String get conflictDashboardVelocityBody;

  /// No description provided for @conflictDashboardCurrentAvg.
  ///
  /// In en, this message translates to:
  /// **'Current average'**
  String get conflictDashboardCurrentAvg;

  /// No description provided for @conflictDashboardDays.
  ///
  /// In en, this message translates to:
  /// **'days'**
  String get conflictDashboardDays;

  /// No description provided for @conflictDashboardPolicy.
  ///
  /// In en, this message translates to:
  /// **'Policy updates available'**
  String get conflictDashboardPolicy;

  /// No description provided for @conflictDashboardReviewChanges.
  ///
  /// In en, this message translates to:
  /// **'Review changes'**
  String get conflictDashboardReviewChanges;

  /// No description provided for @conflictDashboardActionDemo.
  ///
  /// In en, this message translates to:
  /// **'Demo only — this action lands with the server slice.'**
  String get conflictDashboardActionDemo;

  /// No description provided for @conflictDashboardLoadError.
  ///
  /// In en, this message translates to:
  /// **'The dashboard could not be loaded.'**
  String get conflictDashboardLoadError;

  /// No description provided for @conflictActionTitle.
  ///
  /// In en, this message translates to:
  /// **'Conflict resolution'**
  String get conflictActionTitle;

  /// No description provided for @conflictActionRequired.
  ///
  /// In en, this message translates to:
  /// **'Action required'**
  String get conflictActionRequired;

  /// No description provided for @conflictActionBody.
  ///
  /// In en, this message translates to:
  /// **'A potential conflict of interest has been identified in matter #892-A. Please select the appropriate procedural action below to mitigate risk and ensure compliance.'**
  String get conflictActionBody;

  /// No description provided for @conflictActionSelect.
  ///
  /// In en, this message translates to:
  /// **'Select procedure'**
  String get conflictActionSelect;

  /// No description provided for @conflictActionCancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get conflictActionCancel;

  /// No description provided for @conflictActionEthicalWall.
  ///
  /// In en, this message translates to:
  /// **'Initiate ethical wall'**
  String get conflictActionEthicalWall;

  /// No description provided for @conflictActionEthicalWallEta.
  ///
  /// In en, this message translates to:
  /// **'Est. 24-48h'**
  String get conflictActionEthicalWallEta;

  /// No description provided for @conflictActionEthicalWallBody.
  ///
  /// In en, this message translates to:
  /// **'Establish an information barrier between specific attorneys or practice groups; document access is restricted and communications are logged.'**
  String get conflictActionEthicalWallBody;

  /// No description provided for @conflictActionWaiver.
  ///
  /// In en, this message translates to:
  /// **'Request waiver'**
  String get conflictActionWaiver;

  /// No description provided for @conflictActionWaiverEta.
  ///
  /// In en, this message translates to:
  /// **'Est. 3-5 days'**
  String get conflictActionWaiverEta;

  /// No description provided for @conflictActionWaiverBody.
  ///
  /// In en, this message translates to:
  /// **'Draft and route a formal conflict waiver to affected clients; requires client signature and partner approval.'**
  String get conflictActionWaiverBody;

  /// No description provided for @conflictActionEscalate.
  ///
  /// In en, this message translates to:
  /// **'Escalate to partner'**
  String get conflictActionEscalate;

  /// No description provided for @conflictActionEscalateEta.
  ///
  /// In en, this message translates to:
  /// **'Est. 12-24h'**
  String get conflictActionEscalateEta;

  /// No description provided for @conflictActionEscalateBody.
  ///
  /// In en, this message translates to:
  /// **'Route this potential conflict directly to the supervising partner and ethics committee for review and determination.'**
  String get conflictActionEscalateBody;

  /// No description provided for @conflictActionDisclosure.
  ///
  /// In en, this message translates to:
  /// **'File regulatory disclosure'**
  String get conflictActionDisclosure;

  /// No description provided for @conflictActionDisclosureEta.
  ///
  /// In en, this message translates to:
  /// **'Est. 7-14 days'**
  String get conflictActionDisclosureEta;

  /// No description provided for @conflictActionDisclosureBody.
  ///
  /// In en, this message translates to:
  /// **'Prepare external disclosures for regulatory bodies; this triggers compliance workflows and external audit logging.'**
  String get conflictActionDisclosureBody;

  /// No description provided for @conflictActionDemo.
  ///
  /// In en, this message translates to:
  /// **'Demo only — this procedure lands with the server slice.'**
  String get conflictActionDemo;

  /// No description provided for @conflictActionEntry.
  ///
  /// In en, this message translates to:
  /// **'Take action'**
  String get conflictActionEntry;

  /// No description provided for @conflictWallStep.
  ///
  /// In en, this message translates to:
  /// **'Step 04: Ethical wall deployment'**
  String get conflictWallStep;

  /// No description provided for @conflictWallTitle.
  ///
  /// In en, this message translates to:
  /// **'Configure information barrier'**
  String get conflictWallTitle;

  /// No description provided for @conflictWallBody.
  ///
  /// In en, this message translates to:
  /// **'Establish a formal ethical wall to prevent the flow of sensitive information between conflicted parties and ensure compliance with regulatory standards.'**
  String get conflictWallBody;

  /// No description provided for @conflictWallMatter.
  ///
  /// In en, this message translates to:
  /// **'Matter identification'**
  String get conflictWallMatter;

  /// No description provided for @conflictWallClientEntity.
  ///
  /// In en, this message translates to:
  /// **'Client entity'**
  String get conflictWallClientEntity;

  /// No description provided for @conflictWallActiveConflict.
  ///
  /// In en, this message translates to:
  /// **'Active conflict: adverse party representation'**
  String get conflictWallActiveConflict;

  /// No description provided for @conflictWallAdminOverride.
  ///
  /// In en, this message translates to:
  /// **'Administrative override req.'**
  String get conflictWallAdminOverride;

  /// No description provided for @conflictWallScope.
  ///
  /// In en, this message translates to:
  /// **'Define barrier scope'**
  String get conflictWallScope;

  /// No description provided for @conflictWallScopeBody.
  ///
  /// In en, this message translates to:
  /// **'Identify departments or individuals to be isolated from this matter.'**
  String get conflictWallScopeBody;

  /// No description provided for @conflictWallBlockedAreas.
  ///
  /// In en, this message translates to:
  /// **'Blocked practice areas'**
  String get conflictWallBlockedAreas;

  /// No description provided for @conflictWallAreaMergers.
  ///
  /// In en, this message translates to:
  /// **'Mergers & Acq.'**
  String get conflictWallAreaMergers;

  /// No description provided for @conflictWallAreaLitigation.
  ///
  /// In en, this message translates to:
  /// **'Litigation'**
  String get conflictWallAreaLitigation;

  /// No description provided for @conflictWallAreaIp.
  ///
  /// In en, this message translates to:
  /// **'Intellectual Prop.'**
  String get conflictWallAreaIp;

  /// No description provided for @conflictWallAreaTax.
  ///
  /// In en, this message translates to:
  /// **'Taxation'**
  String get conflictWallAreaTax;

  /// No description provided for @conflictWallIsolation.
  ///
  /// In en, this message translates to:
  /// **'Targeted professional isolation'**
  String get conflictWallIsolation;

  /// No description provided for @conflictWallBlock.
  ///
  /// In en, this message translates to:
  /// **'Block'**
  String get conflictWallBlock;

  /// No description provided for @conflictWallBlocked.
  ///
  /// In en, this message translates to:
  /// **'Blocked'**
  String get conflictWallBlocked;

  /// No description provided for @conflictWallAddIndividual.
  ///
  /// In en, this message translates to:
  /// **'Add individual'**
  String get conflictWallAddIndividual;

  /// No description provided for @conflictWallProtocols.
  ///
  /// In en, this message translates to:
  /// **'Security protocols'**
  String get conflictWallProtocols;

  /// No description provided for @conflictWallProtocolDocs.
  ///
  /// In en, this message translates to:
  /// **'Restrict document access'**
  String get conflictWallProtocolDocs;

  /// No description provided for @conflictWallProtocolDocsBody.
  ///
  /// In en, this message translates to:
  /// **'Immediate lockdown of iManage and SharePoint folders.'**
  String get conflictWallProtocolDocsBody;

  /// No description provided for @conflictWallProtocolCalendar.
  ///
  /// In en, this message translates to:
  /// **'Disable shared calendar'**
  String get conflictWallProtocolCalendar;

  /// No description provided for @conflictWallProtocolCalendarBody.
  ///
  /// In en, this message translates to:
  /// **'Block visibility of matter-related meeting schedules.'**
  String get conflictWallProtocolCalendarBody;

  /// No description provided for @conflictWallProtocolEmail.
  ///
  /// In en, this message translates to:
  /// **'Email monitoring'**
  String get conflictWallProtocolEmail;

  /// No description provided for @conflictWallProtocolEmailBody.
  ///
  /// In en, this message translates to:
  /// **'Automated lexical scanning for matter keywords.'**
  String get conflictWallProtocolEmailBody;

  /// No description provided for @conflictWallProtocolPhysical.
  ///
  /// In en, this message translates to:
  /// **'Physical office separation'**
  String get conflictWallProtocolPhysical;

  /// No description provided for @conflictWallProtocolPhysicalBody.
  ///
  /// In en, this message translates to:
  /// **'Restricted badge access to designated floors.'**
  String get conflictWallProtocolPhysicalBody;

  /// No description provided for @conflictWallQuote.
  ///
  /// In en, this message translates to:
  /// **'The information barrier must be robust enough to withstand regulatory audit. Any breach will trigger an immediate compliance incident.'**
  String get conflictWallQuote;

  /// No description provided for @conflictWallQuoteBy.
  ///
  /// In en, this message translates to:
  /// **'— Chief Compliance Officer'**
  String get conflictWallQuoteBy;

  /// No description provided for @conflictWallWorkflow.
  ///
  /// In en, this message translates to:
  /// **'Workflow status'**
  String get conflictWallWorkflow;

  /// No description provided for @conflictWallWorkflowDetected.
  ///
  /// In en, this message translates to:
  /// **'Conflict detected'**
  String get conflictWallWorkflowDetected;

  /// No description provided for @conflictWallWorkflowReviewed.
  ///
  /// In en, this message translates to:
  /// **'Mitigation reviewed'**
  String get conflictWallWorkflowReviewed;

  /// No description provided for @conflictWallWorkflowConfig.
  ///
  /// In en, this message translates to:
  /// **'Wall configuration'**
  String get conflictWallWorkflowConfig;

  /// No description provided for @conflictWallWorkflowPending.
  ///
  /// In en, this message translates to:
  /// **'Pending deploy'**
  String get conflictWallWorkflowPending;

  /// No description provided for @conflictWallConfigStatus.
  ///
  /// In en, this message translates to:
  /// **'Configuration status'**
  String get conflictWallConfigStatus;

  /// No description provided for @conflictWallConfigValid.
  ///
  /// In en, this message translates to:
  /// **'Valid & audit-ready'**
  String get conflictWallConfigValid;

  /// No description provided for @conflictWallSaveDraft.
  ///
  /// In en, this message translates to:
  /// **'Save draft'**
  String get conflictWallSaveDraft;

  /// No description provided for @conflictWallDeploy.
  ///
  /// In en, this message translates to:
  /// **'Acknowledge & deploy'**
  String get conflictWallDeploy;

  /// No description provided for @conflictWallDeployTitle.
  ///
  /// In en, this message translates to:
  /// **'Deploy ethical wall?'**
  String get conflictWallDeployTitle;

  /// No description provided for @conflictWallDeployBody.
  ///
  /// In en, this message translates to:
  /// **'This establishes the barrier and records the deployment in the audit trail.'**
  String get conflictWallDeployBody;

  /// No description provided for @conflictWallDeployConfirm.
  ///
  /// In en, this message translates to:
  /// **'Deploy'**
  String get conflictWallDeployConfirm;

  /// No description provided for @conflictWallDeployed.
  ///
  /// In en, this message translates to:
  /// **'Ethical wall deployed (demo).'**
  String get conflictWallDeployed;

  /// No description provided for @conflictWallDemo.
  ///
  /// In en, this message translates to:
  /// **'Demo only — this action lands with the server slice.'**
  String get conflictWallDemo;

  /// No description provided for @conflictAnalyticsTitle.
  ///
  /// In en, this message translates to:
  /// **'Conflict analytics'**
  String get conflictAnalyticsTitle;

  /// No description provided for @conflictAnalyticsOverview.
  ///
  /// In en, this message translates to:
  /// **'Q3 conflict clearance overview'**
  String get conflictAnalyticsOverview;

  /// No description provided for @conflictAnalyticsCritical.
  ///
  /// In en, this message translates to:
  /// **'Critical conflicts identified'**
  String get conflictAnalyticsCritical;

  /// No description provided for @conflictAnalyticsFromLastWeek.
  ///
  /// In en, this message translates to:
  /// **'from last week'**
  String get conflictAnalyticsFromLastWeek;

  /// No description provided for @conflictAnalyticsPending.
  ///
  /// In en, this message translates to:
  /// **'Pending clearance'**
  String get conflictAnalyticsPending;

  /// No description provided for @conflictAnalyticsTurnaround.
  ///
  /// In en, this message translates to:
  /// **'Average turnaround: 2.4 days'**
  String get conflictAnalyticsTurnaround;

  /// No description provided for @conflictAnalyticsCleared.
  ///
  /// In en, this message translates to:
  /// **'Cleared matters (MTD)'**
  String get conflictAnalyticsCleared;

  /// No description provided for @conflictAnalyticsVsLastQuarter.
  ///
  /// In en, this message translates to:
  /// **'vs last quarter'**
  String get conflictAnalyticsVsLastQuarter;

  /// No description provided for @conflictAnalyticsRiskByArea.
  ///
  /// In en, this message translates to:
  /// **'Risk by practice area'**
  String get conflictAnalyticsRiskByArea;

  /// No description provided for @conflictAnalyticsGlobalRisk.
  ///
  /// In en, this message translates to:
  /// **'Global jurisdictional risk'**
  String get conflictAnalyticsGlobalRisk;

  /// No description provided for @conflictAnalyticsViewMap.
  ///
  /// In en, this message translates to:
  /// **'View map'**
  String get conflictAnalyticsViewMap;

  /// No description provided for @conflictAnalyticsFlagged.
  ///
  /// In en, this message translates to:
  /// **'Recent flagged entities'**
  String get conflictAnalyticsFlagged;

  /// No description provided for @conflictAnalyticsDetails.
  ///
  /// In en, this message translates to:
  /// **'Details'**
  String get conflictAnalyticsDetails;

  /// No description provided for @conflictAnalyticsRiskCritical.
  ///
  /// In en, this message translates to:
  /// **'Critical'**
  String get conflictAnalyticsRiskCritical;

  /// No description provided for @conflictAnalyticsRiskElevated.
  ///
  /// In en, this message translates to:
  /// **'Elevated'**
  String get conflictAnalyticsRiskElevated;

  /// No description provided for @conflictAnalyticsRiskStandard.
  ///
  /// In en, this message translates to:
  /// **'Standard'**
  String get conflictAnalyticsRiskStandard;

  /// No description provided for @conflictAnalyticsStatusWaiverPending.
  ///
  /// In en, this message translates to:
  /// **'Waiver pending'**
  String get conflictAnalyticsStatusWaiverPending;

  /// No description provided for @conflictAnalyticsStatusUnderReview.
  ///
  /// In en, this message translates to:
  /// **'Under review'**
  String get conflictAnalyticsStatusUnderReview;

  /// No description provided for @conflictAnalyticsStatusCleared.
  ///
  /// In en, this message translates to:
  /// **'Cleared (auto)'**
  String get conflictAnalyticsStatusCleared;

  /// No description provided for @conflictAnalyticsDemo.
  ///
  /// In en, this message translates to:
  /// **'Demo only — this action lands with the server slice.'**
  String get conflictAnalyticsDemo;

  /// No description provided for @conflictAnalyticsLoadError.
  ///
  /// In en, this message translates to:
  /// **'The analytics report could not be loaded.'**
  String get conflictAnalyticsLoadError;

  /// No description provided for @conflictSummaryTitle.
  ///
  /// In en, this message translates to:
  /// **'Executive summary'**
  String get conflictSummaryTitle;

  /// No description provided for @conflictSummaryPeriod.
  ///
  /// In en, this message translates to:
  /// **'Q3 2023 overview'**
  String get conflictSummaryPeriod;

  /// No description provided for @conflictSummaryTotalChecked.
  ///
  /// In en, this message translates to:
  /// **'Total conflicts checked'**
  String get conflictSummaryTotalChecked;

  /// No description provided for @conflictSummaryAvgRisk.
  ///
  /// In en, this message translates to:
  /// **'Average risk score'**
  String get conflictSummaryAvgRisk;

  /// No description provided for @conflictSummaryRiskModerate.
  ///
  /// In en, this message translates to:
  /// **'Moderate'**
  String get conflictSummaryRiskModerate;

  /// No description provided for @conflictSummaryWaiverRate.
  ///
  /// In en, this message translates to:
  /// **'Waiver approval rate'**
  String get conflictSummaryWaiverRate;

  /// No description provided for @conflictSummaryNarrative.
  ///
  /// In en, this message translates to:
  /// **'Executive narrative'**
  String get conflictSummaryNarrative;

  /// No description provided for @conflictSummaryNarrativeBody.
  ///
  /// In en, this message translates to:
  /// **'Analysis of Q3 conflict vectors indicates a stable domestic environment, heavily offset by elevated risk detected in cross-border M&A transactions.'**
  String get conflictSummaryNarrativeBody;

  /// No description provided for @conflictSummaryQuote.
  ///
  /// In en, this message translates to:
  /// **'The integration of legacy European subsidiaries has triggered multiple lateral ethical wall deployments, requiring immediate compliance review.'**
  String get conflictSummaryQuote;

  /// No description provided for @conflictSummaryQuoteBy.
  ///
  /// In en, this message translates to:
  /// **'— Office of the General Counsel'**
  String get conflictSummaryQuoteBy;

  /// No description provided for @conflictSummaryBriefing.
  ///
  /// In en, this message translates to:
  /// **'View full briefing'**
  String get conflictSummaryBriefing;

  /// No description provided for @conflictSummaryRiskByArea.
  ///
  /// In en, this message translates to:
  /// **'Risk by practice area'**
  String get conflictSummaryRiskByArea;

  /// No description provided for @conflictSummaryDensity.
  ///
  /// In en, this message translates to:
  /// **'Global conflict density'**
  String get conflictSummaryDensity;

  /// No description provided for @conflictSummaryExport.
  ///
  /// In en, this message translates to:
  /// **'Export PDF'**
  String get conflictSummaryExport;

  /// No description provided for @conflictSummaryDemo.
  ///
  /// In en, this message translates to:
  /// **'Demo only — this action lands with the server slice.'**
  String get conflictSummaryDemo;

  /// No description provided for @conflictSummaryLoadError.
  ///
  /// In en, this message translates to:
  /// **'The executive summary could not be loaded.'**
  String get conflictSummaryLoadError;

  /// No description provided for @conflictSummaryRiskHigh.
  ///
  /// In en, this message translates to:
  /// **'High risk'**
  String get conflictSummaryRiskHigh;

  /// No description provided for @conflictSummaryRiskElevated.
  ///
  /// In en, this message translates to:
  /// **'Elevated'**
  String get conflictSummaryRiskElevated;

  /// No description provided for @conflictSummaryRiskLow.
  ///
  /// In en, this message translates to:
  /// **'Low'**
  String get conflictSummaryRiskLow;

  /// No description provided for @conflictWallAuditTitle.
  ///
  /// In en, this message translates to:
  /// **'Ethical wall audit'**
  String get conflictWallAuditTitle;

  /// No description provided for @conflictWallAuditDetailed.
  ///
  /// In en, this message translates to:
  /// **'Detailed view'**
  String get conflictWallAuditDetailed;

  /// No description provided for @conflictWallAuditExport.
  ///
  /// In en, this message translates to:
  /// **'Export report'**
  String get conflictWallAuditExport;

  /// No description provided for @conflictWallAuditIntegrity.
  ///
  /// In en, this message translates to:
  /// **'Wall integrity score'**
  String get conflictWallAuditIntegrity;

  /// No description provided for @conflictWallAuditCompliant.
  ///
  /// In en, this message translates to:
  /// **'Compliant'**
  String get conflictWallAuditCompliant;

  /// No description provided for @conflictWallAuditIntegrityBody.
  ///
  /// In en, this message translates to:
  /// **'Overall effectiveness of information barriers across all active matters based on recent automated scans.'**
  String get conflictWallAuditIntegrityBody;

  /// No description provided for @conflictWallAuditBarriers.
  ///
  /// In en, this message translates to:
  /// **'Active information barriers'**
  String get conflictWallAuditBarriers;

  /// No description provided for @conflictWallAuditIntactDays.
  ///
  /// In en, this message translates to:
  /// **'Intact ({days}d)'**
  String conflictWallAuditIntactDays(int days);

  /// No description provided for @conflictWallAuditReviewDays.
  ///
  /// In en, this message translates to:
  /// **'Review ({days}d)'**
  String conflictWallAuditReviewDays(int days);

  /// No description provided for @conflictWallAuditViewAllWalls.
  ///
  /// In en, this message translates to:
  /// **'View all active walls'**
  String get conflictWallAuditViewAllWalls;

  /// No description provided for @conflictWallAuditFeed.
  ///
  /// In en, this message translates to:
  /// **'Live audit feed'**
  String get conflictWallAuditFeed;

  /// No description provided for @conflictWallAuditScan.
  ///
  /// In en, this message translates to:
  /// **'System scan completed'**
  String get conflictWallAuditScan;

  /// No description provided for @conflictWallAuditDenied.
  ///
  /// In en, this message translates to:
  /// **'Access request flagged'**
  String get conflictWallAuditDenied;

  /// No description provided for @conflictWallAuditOnboard.
  ///
  /// In en, this message translates to:
  /// **'Personnel onboarded to wall'**
  String get conflictWallAuditOnboard;

  /// No description provided for @conflictWallAuditScreened.
  ///
  /// In en, this message translates to:
  /// **'Highly screened professionals'**
  String get conflictWallAuditScreened;

  /// No description provided for @conflictWallAuditScreenedBody.
  ///
  /// In en, this message translates to:
  /// **'Individuals operating under multiple active walls'**
  String get conflictWallAuditScreenedBody;

  /// No description provided for @conflictWallAuditActiveWalls.
  ///
  /// In en, this message translates to:
  /// **'{count} active walls'**
  String conflictWallAuditActiveWalls(int count);

  /// No description provided for @conflictWallAuditRegistry.
  ///
  /// In en, this message translates to:
  /// **'View full registry'**
  String get conflictWallAuditRegistry;

  /// No description provided for @conflictWallAuditDemo.
  ///
  /// In en, this message translates to:
  /// **'Demo only — this action lands with the server slice.'**
  String get conflictWallAuditDemo;

  /// No description provided for @conflictWallAuditLoadError.
  ///
  /// In en, this message translates to:
  /// **'The wall audit could not be loaded.'**
  String get conflictWallAuditLoadError;

  /// No description provided for @conflictRiskTitle.
  ///
  /// In en, this message translates to:
  /// **'Risk dashboard'**
  String get conflictRiskTitle;

  /// No description provided for @conflictRiskKpiWaivers.
  ///
  /// In en, this message translates to:
  /// **'Active waivers'**
  String get conflictRiskKpiWaivers;

  /// No description provided for @conflictRiskKpiPending.
  ///
  /// In en, this message translates to:
  /// **'Pending reviews'**
  String get conflictRiskKpiPending;

  /// No description provided for @conflictRiskKpiConflicts.
  ///
  /// In en, this message translates to:
  /// **'Direct conflicts found'**
  String get conflictRiskKpiConflicts;

  /// No description provided for @conflictRiskImmediate.
  ///
  /// In en, this message translates to:
  /// **'Immediate action required'**
  String get conflictRiskImmediate;

  /// No description provided for @conflictRiskDistribution.
  ///
  /// In en, this message translates to:
  /// **'Risk distribution'**
  String get conflictRiskDistribution;

  /// No description provided for @conflictRiskDistributionBody.
  ///
  /// In en, this message translates to:
  /// **'Cross-practice area analysis of identified liabilities.'**
  String get conflictRiskDistributionBody;

  /// No description provided for @conflictRiskGenerate.
  ///
  /// In en, this message translates to:
  /// **'Generate report'**
  String get conflictRiskGenerate;

  /// No description provided for @conflictRiskVolatility.
  ///
  /// In en, this message translates to:
  /// **'{percent}% volatility'**
  String conflictRiskVolatility(int percent);

  /// No description provided for @conflictRiskPipeline.
  ///
  /// In en, this message translates to:
  /// **'Waiver pipeline'**
  String get conflictRiskPipeline;

  /// No description provided for @conflictRiskDrafting.
  ///
  /// In en, this message translates to:
  /// **'Drafting'**
  String get conflictRiskDrafting;

  /// No description provided for @conflictRiskLegalReview.
  ///
  /// In en, this message translates to:
  /// **'Legal review'**
  String get conflictRiskLegalReview;

  /// No description provided for @conflictRiskSignature.
  ///
  /// In en, this message translates to:
  /// **'Signature'**
  String get conflictRiskSignature;

  /// No description provided for @conflictRiskFiled.
  ///
  /// In en, this message translates to:
  /// **'Filed'**
  String get conflictRiskFiled;

  /// No description provided for @conflictRiskQuote.
  ///
  /// In en, this message translates to:
  /// **'Current waiver processing time has decreased by 14% since the last audit cycle. We recommend prioritizing the \'AeroDynamics\' conflict waiver before the Friday close.'**
  String get conflictRiskQuote;

  /// No description provided for @conflictRiskQuoteBy.
  ///
  /// In en, this message translates to:
  /// **'— Compliance Director Justification'**
  String get conflictRiskQuoteBy;

  /// No description provided for @conflictRiskAlerts.
  ///
  /// In en, this message translates to:
  /// **'Priority alerts'**
  String get conflictRiskAlerts;

  /// No description provided for @conflictRiskViewFeed.
  ///
  /// In en, this message translates to:
  /// **'View full feed'**
  String get conflictRiskViewFeed;

  /// No description provided for @conflictRiskQuarterly.
  ///
  /// In en, this message translates to:
  /// **'Quarterly review'**
  String get conflictRiskQuarterly;

  /// No description provided for @conflictRiskQuarterlyBody.
  ///
  /// In en, this message translates to:
  /// **'Deep dive into enterprise-wide conflict resolutions and liability management.'**
  String get conflictRiskQuarterlyBody;

  /// No description provided for @conflictRiskOpenDossier.
  ///
  /// In en, this message translates to:
  /// **'Open dossier'**
  String get conflictRiskOpenDossier;

  /// No description provided for @conflictRiskDocuments.
  ///
  /// In en, this message translates to:
  /// **'Recent case documents'**
  String get conflictRiskDocuments;

  /// No description provided for @conflictRiskDemo.
  ///
  /// In en, this message translates to:
  /// **'Demo only — this action lands with the server slice.'**
  String get conflictRiskDemo;

  /// No description provided for @conflictRiskLoadError.
  ///
  /// In en, this message translates to:
  /// **'The risk dashboard could not be loaded.'**
  String get conflictRiskLoadError;

  /// No description provided for @conflictResearchTitle.
  ///
  /// In en, this message translates to:
  /// **'Research browser'**
  String get conflictResearchTitle;

  /// No description provided for @conflictResearchSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Refined search for regulatory compliance and case law.'**
  String get conflictResearchSubtitle;

  /// No description provided for @conflictResearchExport.
  ///
  /// In en, this message translates to:
  /// **'Export results'**
  String get conflictResearchExport;

  /// No description provided for @conflictResearchSaved.
  ///
  /// In en, this message translates to:
  /// **'Saved searches'**
  String get conflictResearchSaved;

  /// No description provided for @conflictResearchFederal.
  ///
  /// In en, this message translates to:
  /// **'Federal statutes'**
  String get conflictResearchFederal;

  /// No description provided for @conflictResearchState.
  ///
  /// In en, this message translates to:
  /// **'State case law'**
  String get conflictResearchState;

  /// No description provided for @conflictResearchSecondary.
  ///
  /// In en, this message translates to:
  /// **'Secondary sources'**
  String get conflictResearchSecondary;

  /// No description provided for @conflictResearchDateRange.
  ///
  /// In en, this message translates to:
  /// **'Date range'**
  String get conflictResearchDateRange;

  /// No description provided for @conflictResearchLast12.
  ///
  /// In en, this message translates to:
  /// **'Last 12 months'**
  String get conflictResearchLast12;

  /// No description provided for @conflictResearchJurisdiction.
  ///
  /// In en, this message translates to:
  /// **'Jurisdiction'**
  String get conflictResearchJurisdiction;

  /// No description provided for @conflictResearchMatch.
  ///
  /// In en, this message translates to:
  /// **'{percent}% match'**
  String conflictResearchMatch(int percent);

  /// No description provided for @conflictResearchPage.
  ///
  /// In en, this message translates to:
  /// **'Page {page} of {total}'**
  String conflictResearchPage(int page, int total);

  /// No description provided for @conflictResearchSearchHint.
  ///
  /// In en, this message translates to:
  /// **'Search statutes, case law and sources'**
  String get conflictResearchSearchHint;

  /// No description provided for @conflictResearchSummarize.
  ///
  /// In en, this message translates to:
  /// **'AI summarize results'**
  String get conflictResearchSummarize;

  /// No description provided for @conflictResearchHistory.
  ///
  /// In en, this message translates to:
  /// **'History'**
  String get conflictResearchHistory;

  /// No description provided for @conflictResearchSavedItems.
  ///
  /// In en, this message translates to:
  /// **'Saved'**
  String get conflictResearchSavedItems;

  /// No description provided for @conflictResearchProjects.
  ///
  /// In en, this message translates to:
  /// **'Projects'**
  String get conflictResearchProjects;

  /// No description provided for @conflictResearchDrafts.
  ///
  /// In en, this message translates to:
  /// **'Drafts'**
  String get conflictResearchDrafts;

  /// No description provided for @conflictResearchNoResults.
  ///
  /// In en, this message translates to:
  /// **'No results match this search.'**
  String get conflictResearchNoResults;

  /// No description provided for @conflictResearchDemo.
  ///
  /// In en, this message translates to:
  /// **'Demo only — this action lands with the server slice.'**
  String get conflictResearchDemo;

  /// No description provided for @conflictResearchLoadError.
  ///
  /// In en, this message translates to:
  /// **'The research browser could not be loaded.'**
  String get conflictResearchLoadError;

  /// No description provided for @conflictCitationTitle.
  ///
  /// In en, this message translates to:
  /// **'Citation manager'**
  String get conflictCitationTitle;

  /// No description provided for @conflictCitationExport.
  ///
  /// In en, this message translates to:
  /// **'Export table'**
  String get conflictCitationExport;

  /// No description provided for @conflictCitationAdd.
  ///
  /// In en, this message translates to:
  /// **'Add citation'**
  String get conflictCitationAdd;

  /// No description provided for @conflictCitationSearchHint.
  ///
  /// In en, this message translates to:
  /// **'Search citations'**
  String get conflictCitationSearchHint;

  /// No description provided for @conflictCitationAllAuthority.
  ///
  /// In en, this message translates to:
  /// **'All authority levels'**
  String get conflictCitationAllAuthority;

  /// No description provided for @conflictCitationSupreme.
  ///
  /// In en, this message translates to:
  /// **'Supreme Court'**
  String get conflictCitationSupreme;

  /// No description provided for @conflictCitationAppellate.
  ///
  /// In en, this message translates to:
  /// **'Appellate'**
  String get conflictCitationAppellate;

  /// No description provided for @conflictCitationDistrict.
  ///
  /// In en, this message translates to:
  /// **'District'**
  String get conflictCitationDistrict;

  /// No description provided for @conflictCitationAllSignals.
  ///
  /// In en, this message translates to:
  /// **'All signals'**
  String get conflictCitationAllSignals;

  /// No description provided for @conflictCitationPositive.
  ///
  /// In en, this message translates to:
  /// **'Positive'**
  String get conflictCitationPositive;

  /// No description provided for @conflictCitationWarning.
  ///
  /// In en, this message translates to:
  /// **'Warning'**
  String get conflictCitationWarning;

  /// No description provided for @conflictCitationNegative.
  ///
  /// In en, this message translates to:
  /// **'Negative'**
  String get conflictCitationNegative;

  /// No description provided for @conflictCitationEntries.
  ///
  /// In en, this message translates to:
  /// **'{count} entries'**
  String conflictCitationEntries(int count);

  /// No description provided for @conflictCitationShowing.
  ///
  /// In en, this message translates to:
  /// **'Showing {shown} of {total} citations for matter \'{matter}\''**
  String conflictCitationShowing(int shown, int total, String matter);

  /// No description provided for @conflictCitationNoResults.
  ///
  /// In en, this message translates to:
  /// **'No citations match these filters.'**
  String get conflictCitationNoResults;

  /// No description provided for @conflictCitationViewText.
  ///
  /// In en, this message translates to:
  /// **'View full text'**
  String get conflictCitationViewText;

  /// No description provided for @conflictCitationDemo.
  ///
  /// In en, this message translates to:
  /// **'Demo only — this action lands with the server slice.'**
  String get conflictCitationDemo;

  /// No description provided for @conflictCitationLoadError.
  ///
  /// In en, this message translates to:
  /// **'The citation manager could not be loaded.'**
  String get conflictCitationLoadError;

  /// No description provided for @conflictDraftTitle.
  ///
  /// In en, this message translates to:
  /// **'Draft workspace'**
  String get conflictDraftTitle;

  /// No description provided for @conflictDraftCheck.
  ///
  /// In en, this message translates to:
  /// **'Check for citations'**
  String get conflictDraftCheck;

  /// No description provided for @conflictDraftSave.
  ///
  /// In en, this message translates to:
  /// **'Save draft'**
  String get conflictDraftSave;

  /// No description provided for @conflictDraftPlaintiffLabel.
  ///
  /// In en, this message translates to:
  /// **'Plaintiff,'**
  String get conflictDraftPlaintiffLabel;

  /// No description provided for @conflictDraftVersus.
  ///
  /// In en, this message translates to:
  /// **'v.'**
  String get conflictDraftVersus;

  /// No description provided for @conflictDraftDefendantLabel.
  ///
  /// In en, this message translates to:
  /// **'Defendant.'**
  String get conflictDraftDefendantLabel;

  /// No description provided for @conflictDraftCaseNumber.
  ///
  /// In en, this message translates to:
  /// **'Case No. {caseNo}'**
  String conflictDraftCaseNumber(String caseNo);

  /// No description provided for @conflictDraftPlaceholder.
  ///
  /// In en, this message translates to:
  /// **'Continue drafting legal argument here...'**
  String get conflictDraftPlaceholder;

  /// No description provided for @conflictDraftWordCount.
  ///
  /// In en, this message translates to:
  /// **'Word count: {count} words'**
  String conflictDraftWordCount(int count);

  /// No description provided for @conflictDraftSynced.
  ///
  /// In en, this message translates to:
  /// **'Synced to cloud'**
  String get conflictDraftSynced;

  /// No description provided for @conflictDraftAiResearch.
  ///
  /// In en, this message translates to:
  /// **'AI citation research'**
  String get conflictDraftAiResearch;

  /// No description provided for @conflictDraftManualSearch.
  ///
  /// In en, this message translates to:
  /// **'Manual citation search'**
  String get conflictDraftManualSearch;

  /// No description provided for @conflictDraftDemo.
  ///
  /// In en, this message translates to:
  /// **'Demo only — this action lands with the server slice.'**
  String get conflictDraftDemo;

  /// No description provided for @conflictDraftLoadError.
  ///
  /// In en, this message translates to:
  /// **'The draft workspace could not be loaded.'**
  String get conflictDraftLoadError;

  /// No description provided for @conflictSharedTitle.
  ///
  /// In en, this message translates to:
  /// **'Shared case workspace'**
  String get conflictSharedTitle;

  /// No description provided for @conflictSharedNewFiling.
  ///
  /// In en, this message translates to:
  /// **'New filing'**
  String get conflictSharedNewFiling;

  /// No description provided for @conflictSharedSettings.
  ///
  /// In en, this message translates to:
  /// **'Matter settings'**
  String get conflictSharedSettings;

  /// No description provided for @conflictSharedDocuments.
  ///
  /// In en, this message translates to:
  /// **'Shared documents'**
  String get conflictSharedDocuments;

  /// No description provided for @conflictSharedViewAll.
  ///
  /// In en, this message translates to:
  /// **'View all files'**
  String get conflictSharedViewAll;

  /// No description provided for @conflictSharedStatusDrafting.
  ///
  /// In en, this message translates to:
  /// **'Drafting'**
  String get conflictSharedStatusDrafting;

  /// No description provided for @conflictSharedStatusFiled.
  ///
  /// In en, this message translates to:
  /// **'Filed'**
  String get conflictSharedStatusFiled;

  /// No description provided for @conflictSharedStatusReview.
  ///
  /// In en, this message translates to:
  /// **'Review'**
  String get conflictSharedStatusReview;

  /// No description provided for @conflictSharedProgression.
  ///
  /// In en, this message translates to:
  /// **'Matter progression'**
  String get conflictSharedProgression;

  /// No description provided for @conflictSharedTeam.
  ///
  /// In en, this message translates to:
  /// **'Team presence'**
  String get conflictSharedTeam;

  /// No description provided for @conflictSharedActivity.
  ///
  /// In en, this message translates to:
  /// **'Activity feed'**
  String get conflictSharedActivity;

  /// No description provided for @conflictSharedDemo.
  ///
  /// In en, this message translates to:
  /// **'Demo only — this action lands with the server slice.'**
  String get conflictSharedDemo;

  /// No description provided for @conflictSharedLoadError.
  ///
  /// In en, this message translates to:
  /// **'The shared workspace could not be loaded.'**
  String get conflictSharedLoadError;

  /// No description provided for @conflictMapTitle.
  ///
  /// In en, this message translates to:
  /// **'Global compliance map'**
  String get conflictMapTitle;

  /// No description provided for @conflictMapRiskElevated.
  ///
  /// In en, this message translates to:
  /// **'Elevated'**
  String get conflictMapRiskElevated;

  /// No description provided for @conflictMapRiskModerate.
  ///
  /// In en, this message translates to:
  /// **'Moderate'**
  String get conflictMapRiskModerate;

  /// No description provided for @conflictMapRiskStandard.
  ///
  /// In en, this message translates to:
  /// **'Standard'**
  String get conflictMapRiskStandard;

  /// No description provided for @conflictMapRegulator.
  ///
  /// In en, this message translates to:
  /// **'Regulator'**
  String get conflictMapRegulator;

  /// No description provided for @conflictMapStatute.
  ///
  /// In en, this message translates to:
  /// **'Primary statute'**
  String get conflictMapStatute;

  /// No description provided for @conflictMapMatters.
  ///
  /// In en, this message translates to:
  /// **'Active global matters'**
  String get conflictMapMatters;

  /// No description provided for @conflictMapViewAll.
  ///
  /// In en, this message translates to:
  /// **'View all'**
  String get conflictMapViewAll;

  /// No description provided for @conflictMapActionReq.
  ///
  /// In en, this message translates to:
  /// **'Action required'**
  String get conflictMapActionReq;

  /// No description provided for @conflictMapInReview.
  ///
  /// In en, this message translates to:
  /// **'In review'**
  String get conflictMapInReview;

  /// No description provided for @conflictMapExport.
  ///
  /// In en, this message translates to:
  /// **'Export global risk report'**
  String get conflictMapExport;

  /// No description provided for @conflictMapDemo.
  ///
  /// In en, this message translates to:
  /// **'Demo only — this action lands with the server slice.'**
  String get conflictMapDemo;

  /// No description provided for @conflictMapLoadError.
  ///
  /// In en, this message translates to:
  /// **'The compliance map could not be loaded.'**
  String get conflictMapLoadError;

  /// No description provided for @conflictFilingTitle.
  ///
  /// In en, this message translates to:
  /// **'Filing submission'**
  String get conflictFilingTitle;

  /// No description provided for @conflictFilingTargetAgency.
  ///
  /// In en, this message translates to:
  /// **'Target agency'**
  String get conflictFilingTargetAgency;

  /// No description provided for @conflictFilingSaveDraft.
  ///
  /// In en, this message translates to:
  /// **'Save draft'**
  String get conflictFilingSaveDraft;

  /// No description provided for @conflictFilingSubmit.
  ///
  /// In en, this message translates to:
  /// **'Submit for review'**
  String get conflictFilingSubmit;

  /// No description provided for @conflictFilingAttachments.
  ///
  /// In en, this message translates to:
  /// **'Required attachments'**
  String get conflictFilingAttachments;

  /// No description provided for @conflictFilingUploaded.
  ///
  /// In en, this message translates to:
  /// **'{done} of {total} uploaded'**
  String conflictFilingUploaded(int done, int total);

  /// No description provided for @conflictFilingUploadHint.
  ///
  /// In en, this message translates to:
  /// **'Click to browse or drag and drop files'**
  String get conflictFilingUploadHint;

  /// No description provided for @conflictFilingComments.
  ///
  /// In en, this message translates to:
  /// **'Comments/justification'**
  String get conflictFilingComments;

  /// No description provided for @conflictFilingCommentsNote.
  ///
  /// In en, this message translates to:
  /// **'Comments will be visible to the legal review team only.'**
  String get conflictFilingCommentsNote;

  /// No description provided for @conflictFilingChecklist.
  ///
  /// In en, this message translates to:
  /// **'Submission checklist'**
  String get conflictFilingChecklist;

  /// No description provided for @conflictFilingHealth.
  ///
  /// In en, this message translates to:
  /// **'Filing health'**
  String get conflictFilingHealth;

  /// No description provided for @conflictFilingScore.
  ///
  /// In en, this message translates to:
  /// **'Automated compliance score'**
  String get conflictFilingScore;

  /// No description provided for @conflictFilingMissing.
  ///
  /// In en, this message translates to:
  /// **'1 missing required attachment'**
  String get conflictFilingMissing;

  /// No description provided for @conflictFilingDemo.
  ///
  /// In en, this message translates to:
  /// **'Demo only — this action lands with the server slice.'**
  String get conflictFilingDemo;

  /// No description provided for @conflictFilingLoadError.
  ///
  /// In en, this message translates to:
  /// **'The filing workspace could not be loaded.'**
  String get conflictFilingLoadError;

  /// No description provided for @conflictFilingsTitle.
  ///
  /// In en, this message translates to:
  /// **'Regulatory filings'**
  String get conflictFilingsTitle;

  /// No description provided for @conflictFilingsSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Monitor and manage institutional regulatory submissions across global jurisdictions.'**
  String get conflictFilingsSubtitle;

  /// No description provided for @conflictFilingsNew.
  ///
  /// In en, this message translates to:
  /// **'New filing'**
  String get conflictFilingsNew;

  /// No description provided for @conflictFilingsPending.
  ///
  /// In en, this message translates to:
  /// **'Pending'**
  String get conflictFilingsPending;

  /// No description provided for @conflictFilingsActionRequired.
  ///
  /// In en, this message translates to:
  /// **'Action required'**
  String get conflictFilingsActionRequired;

  /// No description provided for @conflictFilingsCompleted.
  ///
  /// In en, this message translates to:
  /// **'Completed (monthly)'**
  String get conflictFilingsCompleted;

  /// No description provided for @conflictFilingsAllAgencies.
  ///
  /// In en, this message translates to:
  /// **'All agencies'**
  String get conflictFilingsAllAgencies;

  /// No description provided for @conflictFilingsLatest.
  ///
  /// In en, this message translates to:
  /// **'Latest submissions'**
  String get conflictFilingsLatest;

  /// No description provided for @conflictFilingsDueSoonest.
  ///
  /// In en, this message translates to:
  /// **'Due soonest'**
  String get conflictFilingsDueSoonest;

  /// No description provided for @conflictFilingsUrgent.
  ///
  /// In en, this message translates to:
  /// **'Urgent only'**
  String get conflictFilingsUrgent;

  /// No description provided for @conflictFilingsFlagged.
  ///
  /// In en, this message translates to:
  /// **'Flagged'**
  String get conflictFilingsFlagged;

  /// No description provided for @conflictFilingsInProgress.
  ///
  /// In en, this message translates to:
  /// **'In progress'**
  String get conflictFilingsInProgress;

  /// No description provided for @conflictFilingsSubmitted.
  ///
  /// In en, this message translates to:
  /// **'Submitted'**
  String get conflictFilingsSubmitted;

  /// No description provided for @conflictFilingsShowing.
  ///
  /// In en, this message translates to:
  /// **'Showing {shown} of {total} filings'**
  String conflictFilingsShowing(int shown, int total);

  /// No description provided for @conflictFilingsPrevious.
  ///
  /// In en, this message translates to:
  /// **'Previous page'**
  String get conflictFilingsPrevious;

  /// No description provided for @conflictFilingsNext.
  ///
  /// In en, this message translates to:
  /// **'Next page'**
  String get conflictFilingsNext;

  /// No description provided for @conflictFilingsMore.
  ///
  /// In en, this message translates to:
  /// **'Filing actions'**
  String get conflictFilingsMore;

  /// No description provided for @conflictFilingsDue.
  ///
  /// In en, this message translates to:
  /// **'Due'**
  String get conflictFilingsDue;

  /// No description provided for @conflictFilingsEmpty.
  ///
  /// In en, this message translates to:
  /// **'No filings match these filters.'**
  String get conflictFilingsEmpty;

  /// No description provided for @conflictFilingsDemo.
  ///
  /// In en, this message translates to:
  /// **'Demo only — this action lands with the server slice.'**
  String get conflictFilingsDemo;

  /// No description provided for @conflictFilingsLoadError.
  ///
  /// In en, this message translates to:
  /// **'The filings dashboard could not be loaded.'**
  String get conflictFilingsLoadError;

  /// No description provided for @conflictAdvTitle.
  ///
  /// In en, this message translates to:
  /// **'Advanced analytics'**
  String get conflictAdvTitle;

  /// No description provided for @conflictAdvSubtitle.
  ///
  /// In en, this message translates to:
  /// **'High-level diagnostics of firm-wide efficiency and realization.'**
  String get conflictAdvSubtitle;

  /// No description provided for @conflictAdvMonthly.
  ///
  /// In en, this message translates to:
  /// **'Monthly'**
  String get conflictAdvMonthly;

  /// No description provided for @conflictAdvQuarterly.
  ///
  /// In en, this message translates to:
  /// **'Quarterly'**
  String get conflictAdvQuarterly;

  /// No description provided for @conflictAdvResolution.
  ///
  /// In en, this message translates to:
  /// **'Avg case resolution'**
  String get conflictAdvResolution;

  /// No description provided for @conflictAdvDays.
  ///
  /// In en, this message translates to:
  /// **'{count} days'**
  String conflictAdvDays(int count);

  /// No description provided for @conflictAdvRealization.
  ///
  /// In en, this message translates to:
  /// **'Billable realization'**
  String get conflictAdvRealization;

  /// No description provided for @conflictAdvMatters.
  ///
  /// In en, this message translates to:
  /// **'Active matters'**
  String get conflictAdvMatters;

  /// No description provided for @conflictAdvStable.
  ///
  /// In en, this message translates to:
  /// **'Stable'**
  String get conflictAdvStable;

  /// No description provided for @conflictAdvRevenueYtd.
  ///
  /// In en, this message translates to:
  /// **'YTD revenue growth'**
  String get conflictAdvRevenueYtd;

  /// No description provided for @conflictAdvRevenueQuarter.
  ///
  /// In en, this message translates to:
  /// **'Quarterly revenue growth'**
  String get conflictAdvRevenueQuarter;

  /// No description provided for @conflictAdvInvoiced.
  ///
  /// In en, this message translates to:
  /// **'Invoiced matters'**
  String get conflictAdvInvoiced;

  /// No description provided for @conflictAdvRetainer.
  ///
  /// In en, this message translates to:
  /// **'Retainer funds'**
  String get conflictAdvRetainer;

  /// No description provided for @conflictAdvDownload.
  ///
  /// In en, this message translates to:
  /// **'Download financial statement'**
  String get conflictAdvDownload;

  /// No description provided for @conflictAdvDistribution.
  ///
  /// In en, this message translates to:
  /// **'Practice area distribution'**
  String get conflictAdvDistribution;

  /// No description provided for @conflictAdvActiveAreas.
  ///
  /// In en, this message translates to:
  /// **'{count} active areas'**
  String conflictAdvActiveAreas(int count);

  /// No description provided for @conflictAdvLead.
  ///
  /// In en, this message translates to:
  /// **'Lead efficiency'**
  String get conflictAdvLead;

  /// No description provided for @conflictAdvViewReport.
  ///
  /// In en, this message translates to:
  /// **'View report'**
  String get conflictAdvViewReport;

  /// No description provided for @conflictAdvDemo.
  ///
  /// In en, this message translates to:
  /// **'Demo only — this action lands with the server slice.'**
  String get conflictAdvDemo;

  /// No description provided for @conflictAdvLoadError.
  ///
  /// In en, this message translates to:
  /// **'The analytics overview could not be loaded.'**
  String get conflictAdvLoadError;

  /// No description provided for @conflictPortfolioTitle.
  ///
  /// In en, this message translates to:
  /// **'Case management'**
  String get conflictPortfolioTitle;

  /// No description provided for @conflictPortfolioSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Portfolio overview'**
  String get conflictPortfolioSubtitle;

  /// No description provided for @conflictPortfolioActive.
  ///
  /// In en, this message translates to:
  /// **'Active cases'**
  String get conflictPortfolioActive;

  /// No description provided for @conflictPortfolioPending.
  ///
  /// In en, this message translates to:
  /// **'Pending actions'**
  String get conflictPortfolioPending;

  /// No description provided for @conflictPortfolioHearings.
  ///
  /// In en, this message translates to:
  /// **'Upcoming hearings'**
  String get conflictPortfolioHearings;

  /// No description provided for @conflictPortfolioTasks.
  ///
  /// In en, this message translates to:
  /// **'Priority tasks'**
  String get conflictPortfolioTasks;

  /// No description provided for @conflictPortfolioViewAll.
  ///
  /// In en, this message translates to:
  /// **'View all'**
  String get conflictPortfolioViewAll;

  /// No description provided for @conflictPortfolioFilings.
  ///
  /// In en, this message translates to:
  /// **'Recent filings'**
  String get conflictPortfolioFilings;

  /// No description provided for @conflictPortfolioQuick.
  ///
  /// In en, this message translates to:
  /// **'Quick actions'**
  String get conflictPortfolioQuick;

  /// No description provided for @conflictPortfolioNewCase.
  ///
  /// In en, this message translates to:
  /// **'New case'**
  String get conflictPortfolioNewCase;

  /// No description provided for @conflictPortfolioUpload.
  ///
  /// In en, this message translates to:
  /// **'Upload'**
  String get conflictPortfolioUpload;

  /// No description provided for @conflictPortfolioSchedule.
  ///
  /// In en, this message translates to:
  /// **'Schedule meeting'**
  String get conflictPortfolioSchedule;

  /// No description provided for @conflictPortfolioLibrary.
  ///
  /// In en, this message translates to:
  /// **'Library access'**
  String get conflictPortfolioLibrary;

  /// No description provided for @conflictPortfolioLibraryBody.
  ///
  /// In en, this message translates to:
  /// **'Explore over 2.4 million case precedents and statutes.'**
  String get conflictPortfolioLibraryBody;

  /// No description provided for @conflictPortfolioGoLibrary.
  ///
  /// In en, this message translates to:
  /// **'Go to library'**
  String get conflictPortfolioGoLibrary;

  /// No description provided for @conflictPortfolioNextHearing.
  ///
  /// In en, this message translates to:
  /// **'Next hearing'**
  String get conflictPortfolioNextHearing;

  /// No description provided for @conflictPortfolioPrepare.
  ///
  /// In en, this message translates to:
  /// **'Prepare documents'**
  String get conflictPortfolioPrepare;

  /// No description provided for @conflictPortfolioUrgent.
  ///
  /// In en, this message translates to:
  /// **'Urgent'**
  String get conflictPortfolioUrgent;

  /// No description provided for @conflictPortfolioHigh.
  ///
  /// In en, this message translates to:
  /// **'High'**
  String get conflictPortfolioHigh;

  /// No description provided for @conflictPortfolioMedium.
  ///
  /// In en, this message translates to:
  /// **'Medium'**
  String get conflictPortfolioMedium;

  /// No description provided for @conflictPortfolioDemo.
  ///
  /// In en, this message translates to:
  /// **'Demo only — this action lands with the server slice.'**
  String get conflictPortfolioDemo;

  /// No description provided for @conflictPortfolioLoadError.
  ///
  /// In en, this message translates to:
  /// **'The case portfolio could not be loaded.'**
  String get conflictPortfolioLoadError;

  /// No description provided for @conflictAuditTitle.
  ///
  /// In en, this message translates to:
  /// **'Compliance audit trail'**
  String get conflictAuditTitle;

  /// No description provided for @conflictAuditQuote.
  ///
  /// In en, this message translates to:
  /// **'Maintaining a rigorous, transparent record of all conflict determinations and waiver protocols ensures the firm\'s adherence to the highest regulatory standards.'**
  String get conflictAuditQuote;

  /// No description provided for @conflictAuditQuoteSource.
  ///
  /// In en, this message translates to:
  /// **'— Legal Operations Manual, Sec. 4.2'**
  String get conflictAuditQuoteSource;

  /// No description provided for @conflictAuditExport.
  ///
  /// In en, this message translates to:
  /// **'Export PDF'**
  String get conflictAuditExport;

  /// No description provided for @conflictAuditEvents.
  ///
  /// In en, this message translates to:
  /// **'Total events (24h)'**
  String get conflictAuditEvents;

  /// No description provided for @conflictAuditWaivers.
  ///
  /// In en, this message translates to:
  /// **'Waiver approvals'**
  String get conflictAuditWaivers;

  /// No description provided for @conflictAuditFlagged.
  ///
  /// In en, this message translates to:
  /// **'Flagged conflicts'**
  String get conflictAuditFlagged;

  /// No description provided for @conflictAuditOverrides.
  ///
  /// In en, this message translates to:
  /// **'System overrides'**
  String get conflictAuditOverrides;

  /// No description provided for @conflictAuditAll.
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get conflictAuditAll;

  /// No description provided for @conflictAuditVerified.
  ///
  /// In en, this message translates to:
  /// **'Verified'**
  String get conflictAuditVerified;

  /// No description provided for @conflictAuditFlaggedStatus.
  ///
  /// In en, this message translates to:
  /// **'Flagged'**
  String get conflictAuditFlaggedStatus;

  /// No description provided for @conflictAuditOverridden.
  ///
  /// In en, this message translates to:
  /// **'Overridden'**
  String get conflictAuditOverridden;

  /// No description provided for @conflictAuditEmpty.
  ///
  /// In en, this message translates to:
  /// **'No entries match this status.'**
  String get conflictAuditEmpty;

  /// No description provided for @conflictAuditShowing.
  ///
  /// In en, this message translates to:
  /// **'Showing 4 of {total} entries'**
  String conflictAuditShowing(int total);

  /// No description provided for @conflictAuditSpotlight.
  ///
  /// In en, this message translates to:
  /// **'Integrity spotlight'**
  String get conflictAuditSpotlight;

  /// No description provided for @conflictAuditSystemStatus.
  ///
  /// In en, this message translates to:
  /// **'All nodes operational'**
  String get conflictAuditSystemStatus;

  /// No description provided for @conflictAuditSync.
  ///
  /// In en, this message translates to:
  /// **'Last synchronized: 3 minutes ago'**
  String get conflictAuditSync;

  /// No description provided for @conflictAuditIso.
  ///
  /// In en, this message translates to:
  /// **'ISO 27001'**
  String get conflictAuditIso;

  /// No description provided for @conflictAuditNotice.
  ///
  /// In en, this message translates to:
  /// **'This audit log is immutable and generated in accordance with FINRA Rule 3110 and SEC Rule 17a-4. All timestamps are captured at the point of database commitment.'**
  String get conflictAuditNotice;

  /// No description provided for @conflictAuditMatter.
  ///
  /// In en, this message translates to:
  /// **'Matter'**
  String get conflictAuditMatter;

  /// No description provided for @conflictAuditImmutable.
  ///
  /// In en, this message translates to:
  /// **'This entry is immutable and cannot be edited.'**
  String get conflictAuditImmutable;

  /// No description provided for @conflictAuditDetails.
  ///
  /// In en, this message translates to:
  /// **'Entry details'**
  String get conflictAuditDetails;

  /// No description provided for @conflictAuditDemo.
  ///
  /// In en, this message translates to:
  /// **'Demo only — this action lands with the server slice.'**
  String get conflictAuditDemo;

  /// No description provided for @conflictAuditLoadError.
  ///
  /// In en, this message translates to:
  /// **'The audit trail could not be loaded.'**
  String get conflictAuditLoadError;

  /// No description provided for @conflictNotifyTitle.
  ///
  /// In en, this message translates to:
  /// **'Partner notifications'**
  String get conflictNotifyTitle;

  /// No description provided for @conflictNotifySubtitle.
  ///
  /// In en, this message translates to:
  /// **'Configure alerts for high-stakes compliance mandates, crucial case developments, and practice operations management.'**
  String get conflictNotifySubtitle;

  /// No description provided for @conflictNotifyQuiet.
  ///
  /// In en, this message translates to:
  /// **'Global quiet mode'**
  String get conflictNotifyQuiet;

  /// No description provided for @conflictNotifyQuietBody.
  ///
  /// In en, this message translates to:
  /// **'Silence all non-critical alerts across all practice devices immediately.'**
  String get conflictNotifyQuietBody;

  /// No description provided for @conflictNotifyGroupCompliance.
  ///
  /// In en, this message translates to:
  /// **'Critical compliance'**
  String get conflictNotifyGroupCompliance;

  /// No description provided for @conflictNotifyGroupCase.
  ///
  /// In en, this message translates to:
  /// **'Case intelligence'**
  String get conflictNotifyGroupCase;

  /// No description provided for @conflictNotifyGroupPractice.
  ///
  /// In en, this message translates to:
  /// **'Practice management'**
  String get conflictNotifyGroupPractice;

  /// No description provided for @conflictNotifyConflictAlerts.
  ///
  /// In en, this message translates to:
  /// **'Conflict alerts'**
  String get conflictNotifyConflictAlerts;

  /// No description provided for @conflictNotifyConflictAlertsBody.
  ///
  /// In en, this message translates to:
  /// **'Real-time alerts when new potential client conflicts are detected within the firm database.'**
  String get conflictNotifyConflictAlertsBody;

  /// No description provided for @conflictNotifyWallBreaches.
  ///
  /// In en, this message translates to:
  /// **'Ethical wall breaches'**
  String get conflictNotifyWallBreaches;

  /// No description provided for @conflictNotifyWallBreachesBody.
  ///
  /// In en, this message translates to:
  /// **'Instant notification of any unauthorized attempts to access protected case files.'**
  String get conflictNotifyWallBreachesBody;

  /// No description provided for @conflictNotifyStatutoryUpdates.
  ///
  /// In en, this message translates to:
  /// **'Statutory updates'**
  String get conflictNotifyStatutoryUpdates;

  /// No description provided for @conflictNotifyStatutoryUpdatesBody.
  ///
  /// In en, this message translates to:
  /// **'Summary of legislative changes affecting active practice jurisdictions.'**
  String get conflictNotifyStatutoryUpdatesBody;

  /// No description provided for @conflictNotifyNewFilings.
  ///
  /// In en, this message translates to:
  /// **'New filings'**
  String get conflictNotifyNewFilings;

  /// No description provided for @conflictNotifyNewFilingsBody.
  ///
  /// In en, this message translates to:
  /// **'Alerts for adversarial motions and discovery filings.'**
  String get conflictNotifyNewFilingsBody;

  /// No description provided for @conflictNotifyCourtRulings.
  ///
  /// In en, this message translates to:
  /// **'Court rulings'**
  String get conflictNotifyCourtRulings;

  /// No description provided for @conflictNotifyCourtRulingsBody.
  ///
  /// In en, this message translates to:
  /// **'Judicial decisions and orders issued in managed cases.'**
  String get conflictNotifyCourtRulingsBody;

  /// No description provided for @conflictNotifyDepositions.
  ///
  /// In en, this message translates to:
  /// **'Deposition alerts'**
  String get conflictNotifyDepositions;

  /// No description provided for @conflictNotifyDepositionsBody.
  ///
  /// In en, this message translates to:
  /// **'Summaries of scheduled testimonies and completed deposition transcripts.'**
  String get conflictNotifyDepositionsBody;

  /// No description provided for @conflictNotifyBilling.
  ///
  /// In en, this message translates to:
  /// **'Billing milestones'**
  String get conflictNotifyBilling;

  /// No description provided for @conflictNotifyBillingBody.
  ///
  /// In en, this message translates to:
  /// **'Notifications for trust account thresholds and retainer exhaustion.'**
  String get conflictNotifyBillingBody;

  /// No description provided for @conflictNotifyInvoices.
  ///
  /// In en, this message translates to:
  /// **'Invoice approvals'**
  String get conflictNotifyInvoices;

  /// No description provided for @conflictNotifyInvoicesBody.
  ///
  /// In en, this message translates to:
  /// **'Pending partner sign-off requirements for associate and vendor invoices.'**
  String get conflictNotifyInvoicesBody;

  /// No description provided for @conflictNotifyReferrals.
  ///
  /// In en, this message translates to:
  /// **'Referral inquiries'**
  String get conflictNotifyReferrals;

  /// No description provided for @conflictNotifyReferralsBody.
  ///
  /// In en, this message translates to:
  /// **'Notifications regarding new potential matters from existing network partners.'**
  String get conflictNotifyReferralsBody;

  /// No description provided for @conflictNotifyImmediate.
  ///
  /// In en, this message translates to:
  /// **'Immediate'**
  String get conflictNotifyImmediate;

  /// No description provided for @conflictNotifyDailyDigest.
  ///
  /// In en, this message translates to:
  /// **'Daily digest'**
  String get conflictNotifyDailyDigest;

  /// No description provided for @conflictNotifyWeekly.
  ///
  /// In en, this message translates to:
  /// **'Weekly'**
  String get conflictNotifyWeekly;

  /// No description provided for @conflictNotifySave.
  ///
  /// In en, this message translates to:
  /// **'Save preferences'**
  String get conflictNotifySave;

  /// No description provided for @conflictNotifyReset.
  ///
  /// In en, this message translates to:
  /// **'Reset to firm defaults'**
  String get conflictNotifyReset;

  /// No description provided for @conflictNotifyDemo.
  ///
  /// In en, this message translates to:
  /// **'Demo only — this action lands with the server slice.'**
  String get conflictNotifyDemo;

  /// No description provided for @conflictNotifyLoadError.
  ///
  /// In en, this message translates to:
  /// **'The notification settings could not be loaded.'**
  String get conflictNotifyLoadError;

  /// No description provided for @discussionsTitle.
  ///
  /// In en, this message translates to:
  /// **'Discussions'**
  String get discussionsTitle;

  /// No description provided for @discussionsNew.
  ///
  /// In en, this message translates to:
  /// **'New discussion'**
  String get discussionsNew;

  /// No description provided for @discussionsEmpty.
  ///
  /// In en, this message translates to:
  /// **'No discussions yet.'**
  String get discussionsEmpty;

  /// No description provided for @discussionsError.
  ///
  /// In en, this message translates to:
  /// **'The discussions could not be loaded.'**
  String get discussionsError;

  /// No description provided for @discussionsLocalOnlyNote.
  ///
  /// In en, this message translates to:
  /// **'Demo mode — synthetic discussion threads only. Nothing is sent or stored.'**
  String get discussionsLocalOnlyNote;

  /// No description provided for @discussionsMatterRef.
  ///
  /// In en, this message translates to:
  /// **'Matter {reference}'**
  String discussionsMatterRef(String reference);

  /// No description provided for @discussionsParticipants.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 participant} other{{count} participants}}'**
  String discussionsParticipants(int count);

  /// No description provided for @discussionsDemo.
  ///
  /// In en, this message translates to:
  /// **'Demo only — this action lands with the server slice.'**
  String get discussionsDemo;

  /// No description provided for @discussionsThreadTitle.
  ///
  /// In en, this message translates to:
  /// **'Discussion'**
  String get discussionsThreadTitle;

  /// No description provided for @discussionsThreadLoadError.
  ///
  /// In en, this message translates to:
  /// **'This discussion could not be loaded.'**
  String get discussionsThreadLoadError;

  /// No description provided for @discussionsViewFullText.
  ///
  /// In en, this message translates to:
  /// **'View full text'**
  String get discussionsViewFullText;

  /// No description provided for @discussionsFlagged.
  ///
  /// In en, this message translates to:
  /// **'Flagged for review'**
  String get discussionsFlagged;

  /// No description provided for @discussionsComposerHint.
  ///
  /// In en, this message translates to:
  /// **'Write a message…'**
  String get discussionsComposerHint;

  /// No description provided for @discussionsSend.
  ///
  /// In en, this message translates to:
  /// **'Send message'**
  String get discussionsSend;

  /// No description provided for @discussionsAttach.
  ///
  /// In en, this message translates to:
  /// **'Attach a file'**
  String get discussionsAttach;

  /// No description provided for @discussionsTag.
  ///
  /// In en, this message translates to:
  /// **'Tag a participant'**
  String get discussionsTag;

  /// No description provided for @discussionsYou.
  ///
  /// In en, this message translates to:
  /// **'You'**
  String get discussionsYou;

  /// No description provided for @discussionsComposerLocalNote.
  ///
  /// In en, this message translates to:
  /// **'Demo mode — messages stay in this session.'**
  String get discussionsComposerLocalNote;

  /// No description provided for @discussionsAttachSheetTitle.
  ///
  /// In en, this message translates to:
  /// **'Attach from matter files'**
  String get discussionsAttachSheetTitle;

  /// No description provided for @discussionsAttachEmpty.
  ///
  /// In en, this message translates to:
  /// **'No files on this matter yet.'**
  String get discussionsAttachEmpty;

  /// No description provided for @discussionsAttachError.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t load the matter files.'**
  String get discussionsAttachError;

  /// No description provided for @discussionsAttachmentRemove.
  ///
  /// In en, this message translates to:
  /// **'Remove attachment'**
  String get discussionsAttachmentRemove;

  /// No description provided for @discussionsAttachmentOpenError.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t open this file.'**
  String get discussionsAttachmentOpenError;

  /// No description provided for @discussionsMentionSheetTitle.
  ///
  /// In en, this message translates to:
  /// **'Mention a participant'**
  String get discussionsMentionSheetTitle;

  /// No description provided for @discussionsMentionEmpty.
  ///
  /// In en, this message translates to:
  /// **'No participants on this thread yet.'**
  String get discussionsMentionEmpty;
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
      <String>['ar', 'en', 'tr'].contains(locale.languageCode);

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
    case 'tr':
      return AppLocalizationsTr();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
