part of 'service_locator.dart';

void _registerAppCubits() {
  if (!serviceLocator.isRegistered<AuthCubit>()) {
    // App-scoped because the router and all screens observe one session seam.
    serviceLocator.registerLazySingleton<AuthCubit>(
      () => AuthCubit(
        serviceLocator<AuthGateway>(),
        serviceLocator<ErrorReporter>(),
        serviceLocator<MembershipRepository>(),
        serviceLocator<OrganizationGateway>(),
      ),
      dispose: (AuthCubit cubit) => cubit.close(),
    );
  }
}

void _registerDemoGateways() {
  // v1 queue (2026-08-09 scope drafts): read-only demo surfaces behind dev
  // fakes only — no server surface exists yet, so there is no env flip (the
  // Phase 5–12 fake-domain pattern, "the fake is the product posture"). The
  // task board LEFT this group in the task-writes slice (Gate 3 spec
  // 2026-09-27): TaskBoardGateway now flips in _registerContentSeams like
  // the other applied-table seams. The approvals queue LEFT it in the
  // approvals slice (design §3) and flips in _registerApprovalSeams; the
  // compliance alerts LEFT it in the compliance slice (design §4) and flips
  // in _registerComplianceSeams. The AI research seam LEFT it in the research
  // slice (design §5): SyntheticAiGateway is now the env-less arm of
  // _registerResearchSeams, and configured builds use SupabaseResearchGateway.

  // W1 of the Phase 10 Stitch gap plan: the waiver-status surface is demo
  // only until a server surface exists (no env flip by design).
  if (!serviceLocator.isRegistered<ConflictWaiverGateway>()) {
    serviceLocator.registerLazySingleton<ConflictWaiverGateway>(
      FakeConflictWaiverGateway.new,
    );
  }
  if (!serviceLocator.isRegistered<ConflictResolutionGateway>()) {
    serviceLocator.registerLazySingleton<ConflictResolutionGateway>(
      FakeConflictResolutionGateway.new,
    );
  }
  if (!serviceLocator.isRegistered<ResolutionDashboardGateway>()) {
    serviceLocator.registerLazySingleton<ResolutionDashboardGateway>(
      FakeResolutionDashboardGateway.new,
    );
  }
  if (!serviceLocator.isRegistered<ConflictAnalyticsGateway>()) {
    serviceLocator.registerLazySingleton<ConflictAnalyticsGateway>(
      FakeConflictAnalyticsGateway.new,
    );
  }
  if (!serviceLocator.isRegistered<ConflictExecutiveSummaryGateway>()) {
    serviceLocator.registerLazySingleton<ConflictExecutiveSummaryGateway>(
      FakeConflictExecutiveSummaryGateway.new,
    );
  }
  if (!serviceLocator.isRegistered<EthicalWallAuditGateway>()) {
    serviceLocator.registerLazySingleton<EthicalWallAuditGateway>(
      FakeEthicalWallAuditGateway.new,
    );
  }
  if (!serviceLocator.isRegistered<RiskDashboardGateway>()) {
    serviceLocator.registerLazySingleton<RiskDashboardGateway>(
      FakeRiskDashboardGateway.new,
    );
  }
  if (!serviceLocator.isRegistered<StatutoryResearchGateway>()) {
    serviceLocator.registerLazySingleton<StatutoryResearchGateway>(
      FakeStatutoryResearchGateway.new,
    );
  }
  if (!serviceLocator.isRegistered<CitationManagerGateway>()) {
    serviceLocator.registerLazySingleton<CitationManagerGateway>(
      FakeCitationManagerGateway.new,
    );
  }
  if (!serviceLocator.isRegistered<LegalDraftGateway>()) {
    serviceLocator.registerLazySingleton<LegalDraftGateway>(
      FakeLegalDraftGateway.new,
    );
  }
  if (!serviceLocator.isRegistered<SharedCaseGateway>()) {
    serviceLocator.registerLazySingleton<SharedCaseGateway>(
      FakeSharedCaseGateway.new,
    );
  }
  if (!serviceLocator.isRegistered<GlobalComplianceMapGateway>()) {
    serviceLocator.registerLazySingleton<GlobalComplianceMapGateway>(
      FakeGlobalComplianceMapGateway.new,
    );
  }
  if (!serviceLocator.isRegistered<FilingWorkspaceGateway>()) {
    serviceLocator.registerLazySingleton<FilingWorkspaceGateway>(
      FakeFilingWorkspaceGateway.new,
    );
  }
  if (!serviceLocator.isRegistered<RegulatoryFilingsGateway>()) {
    serviceLocator.registerLazySingleton<RegulatoryFilingsGateway>(
      FakeRegulatoryFilingsGateway.new,
    );
  }
  if (!serviceLocator.isRegistered<AdvancedAnalyticsGateway>()) {
    serviceLocator.registerLazySingleton<AdvancedAnalyticsGateway>(
      FakeAdvancedAnalyticsGateway.new,
    );
  }
  if (!serviceLocator.isRegistered<CasePortfolioGateway>()) {
    serviceLocator.registerLazySingleton<CasePortfolioGateway>(
      FakeCasePortfolioGateway.new,
    );
  }
  if (!serviceLocator.isRegistered<ComplianceAuditTrailGateway>()) {
    serviceLocator.registerLazySingleton<ComplianceAuditTrailGateway>(
      FakeComplianceAuditTrailGateway.new,
    );
  }
  if (!serviceLocator.isRegistered<PartnerNotificationSettingsGateway>()) {
    serviceLocator.registerLazySingleton<PartnerNotificationSettingsGateway>(
      FakePartnerNotificationSettingsGateway.new,
    );
  }
  // The demo Matter Discussion surface (Phase 10 §2.2 promotion): read-only
  // fakes only, no server surface and no env flip.
  if (!serviceLocator.isRegistered<DiscussionGateway>()) {
    serviceLocator.registerLazySingleton<DiscussionGateway>(
      FakeDiscussionGateway.new,
    );
  }
}
