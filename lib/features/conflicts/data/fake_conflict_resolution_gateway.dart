import 'package:legalhub/features/conflicts/domain/conflict_resolution.dart';

/// In-memory overview mirroring the Stitch "Conflict Resolution Overview"
/// sample data: 8 high-risk, 14 active investigations, 29 clearances, three
/// queue rows and three history rows.
class FakeConflictResolutionGateway implements ConflictResolutionGateway {
  FakeConflictResolutionGateway();

  @override
  Future<ConflictResolutionOverview> load() async {
    return const ConflictResolutionOverview(
      highRisk: 8,
      activeInvestigations: 14,
      administrativeClearance: 29,
      queue: <ConflictResolutionItem>[
        ConflictResolutionItem(
          id: 'resolution-vulcan',
          title: 'Project Vulcan x Zenith Group',
          summary: 'Potential Adverse Interest in Chapter 11 Proceedings',
          priority: ResolutionPriority.needsWaiver,
          assignedTo: 'Marcus Thorne, Senior Counsel',
          deadline: '24h remaining',
        ),
        ConflictResolutionItem(
          id: 'resolution-aria',
          title: 'Aria Biotics M&A Due Diligence',
          summary: 'Previous representation of target subsidiary (2021)',
          priority: ResolutionPriority.investigationRequired,
          assignedTo: 'Unassigned',
          materiality: 'Medium-High',
        ),
        ConflictResolutionItem(
          id: 'resolution-lexington',
          title: 'Lexington Real Estate Trust',
          summary: 'Internal screening protocols for multi-tenant litigation',
          priority: ResolutionPriority.ethicalWallPending,
          assignedTo: 'Unassigned',
          statusNote: 'IT Implementation',
          riskLevel: 'Low',
        ),
      ],
      history: <ResolutionHistoryEntry>[
        ResolutionHistoryEntry(
          title: 'Global Tech Acquisitions',
          status: ResolutionHistoryStatus.cleared,
          detail:
              'Waiver executed by General Counsel; no direct overlap in core '
              'technology IP identified.',
        ),
        ResolutionHistoryEntry(
          title: 'Project Silverfin',
          status: ResolutionHistoryStatus.wallActive,
          detail:
              'Ethical wall implemented for the New York Litigation group. '
              '12 attorneys restricted.',
        ),
        ResolutionHistoryEntry(
          title: 'Matter #8821-B',
          status: ResolutionHistoryStatus.withdrawn,
          detail:
              'Matter declined due to incurable direct adversity with legacy '
              "client 'OmniCorp'.",
        ),
      ],
    );
  }
}
