part of 'service_locator.dart';

/// Core stateless seams + app-scoped store/cubit singletons (error
/// reporting, locale, onboarding, notification prefs, org selection, theme).
/// The registered [ErrorReporter], or null when DI has not run (a test
/// pumping a sheet without configuring dependencies). Resolution never
/// throws, so presentation catch-blocks can report best-effort through
/// `reportCaughtError` (LH-AUD-011) without a hard DI dependency.
ErrorReporter? get registeredErrorReporter =>
    serviceLocator.isRegistered<ErrorReporter>()
    ? serviceLocator<ErrorReporter>()
    : null;

void _registerCoreServices({SharedPreferences? preferences}) {
  if (!serviceLocator.isRegistered<ErrorReporter>()) {
    // Config-gated remote sink (LH-AUD-001): the endpoint comes from the
    // existing build-time env configuration (`ERROR_REPORTING_URL`, same
    // dart-define family as `SUPABASE_URL`). Empty keeps the historical
    // console-only reporter; non-empty adds the remote slot. No endpoint
    // or credential is invented in source.
    serviceLocator.registerLazySingleton<ErrorReporter>(
      () => buildErrorReporter(
        endpoint: const String.fromEnvironment('ERROR_REPORTING_URL'),
      ),
    );
  }
  if (!serviceLocator.isRegistered<LocaleStore>()) {
    serviceLocator.registerLazySingleton<LocaleStore>(
      () => preferences == null
          ? InMemoryLocaleStore()
          : SharedPreferencesLocaleStore(preferences),
    );
  }
  if (!serviceLocator.isRegistered<OnboardingStore>()) {
    serviceLocator.registerLazySingleton<OnboardingStore>(
      () => preferences == null
          ? InMemoryOnboardingStore()
          : SharedPreferencesOnboardingStore(preferences),
    );
  }
  if (!serviceLocator.isRegistered<OnboardingCubit>()) {
    // Factory: the cubit holds no state beyond the store seam.
    serviceLocator.registerFactory<OnboardingCubit>(
      () => OnboardingCubit(serviceLocator<OnboardingStore>()),
    );
  }
  if (!serviceLocator.isRegistered<NotificationPrefsStore>()) {
    serviceLocator.registerLazySingleton<NotificationPrefsStore>(
      () => preferences == null
          ? InMemoryNotificationPrefsStore()
          : SharedPreferencesNotificationPrefsStore(preferences),
    );
  }
  if (!serviceLocator.isRegistered<OrgSelectionStore>()) {
    // Device-local active-org selection (P3.2 D-P32.2): the LocaleStore
    // pattern — SharedPreferences when available, in-memory otherwise.
    serviceLocator.registerLazySingleton<OrgSelectionStore>(
      () => preferences == null
          ? InMemoryOrgSelectionStore()
          : SharedPreferencesOrgSelectionStore(preferences),
    );
  }
  if (!serviceLocator.isRegistered<LocaleCubit>()) {
    // App-scoped because MaterialApp and routing share the selected locale.
    serviceLocator.registerLazySingleton<LocaleCubit>(
      () => LocaleCubit(serviceLocator<LocaleStore>()),
      dispose: (LocaleCubit cubit) => cubit.close(),
    );
  }
  if (!serviceLocator.isRegistered<ThemeModeStore>()) {
    // The LocaleStore pattern: SharedPreferences when available, in-memory
    // otherwise (tests / env-less runs).
    serviceLocator.registerLazySingleton<ThemeModeStore>(
      () => preferences == null
          ? InMemoryThemeModeStore()
          : SharedPreferencesThemeModeStore(preferences),
    );
  }
  if (!serviceLocator.isRegistered<ThemeCubit>()) {
    // App-scoped because the root MaterialApp reads the selected mode to
    // pick light/dark/system.
    serviceLocator.registerLazySingleton<ThemeCubit>(
      () => ThemeCubit(serviceLocator<ThemeModeStore>()),
      dispose: (ThemeCubit cubit) => cubit.close(),
    );
  }
}
