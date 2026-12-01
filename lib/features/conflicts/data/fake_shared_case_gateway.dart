import 'package:legalhub/features/conflicts/domain/shared_case.dart';

/// In-memory shared workspace mirroring the Stitch sample data for
/// "TechCorp vs. Nexus".
class FakeSharedCaseGateway implements SharedCaseGateway {
  FakeSharedCaseGateway();

  @override
  Future<SharedCase> load() async {
    return const SharedCase(
      matter: 'TechCorp vs. Nexus',
      description:
          'Comprehensive litigation workspace for the intellectual property '
          'dispute regarding algorithmic data processing patents.',
      documents: <SharedDoc>[
        SharedDoc(
          id: 'shared-initial-brief',
          name: 'Initial_Brief_v4.pdf',
          modified: '2h ago by Sarah W.',
          status: SharedDocStatus.drafting,
        ),
        SharedDoc(
          id: 'shared-patent-exhibit',
          name: 'Patent_Exhibit_A.zip',
          modified: 'Yesterday by John D.',
          status: SharedDocStatus.filed,
        ),
        SharedDoc(
          id: 'shared-research-memo',
          name: 'Research_Memo_Case_Law.docx',
          modified: 'Oct 24 by Marcus T.',
          status: SharedDocStatus.review,
        ),
      ],
      milestones: <MatterMilestone>[
        MatterMilestone(
          date: 'NOV 12, 2023',
          title: 'Discovery phase commencement',
          body:
              'Scheduled exchange of electronic evidence and witness '
              'depositions.',
        ),
        MatterMilestone(
          date: 'DEC 04, 2023',
          title: 'Pre-trial hearing',
          body:
              'Review of procedural motions and final evidence admissibility.',
        ),
      ],
      team: <TeamMember>[
        TeamMember(
          initials: 'SW',
          name: 'Sarah Williams',
          role: 'Senior Counsel',
          status: 'Editing brief',
        ),
        TeamMember(
          initials: 'JD',
          name: 'John Davis',
          role: 'Associate',
          status: 'Away',
        ),
      ],
      activity: <ActivityEntry>[
        ActivityEntry(
          actor: 'Sarah W.',
          action: 'added a new motion to the filing folder.',
          when: '12 minutes ago',
        ),
        ActivityEntry(
          actor: 'John D.',
          action: 'updated the Research Brief on Patent Law.',
          when: '2 hours ago',
        ),
        ActivityEntry(
          actor: 'System',
          action: 'automatically archived meeting notes from Oct 22.',
          when: 'Yesterday',
        ),
        ActivityEntry(
          actor: 'Marcus T.',
          action: "joined the matter as 'Expert Consultant'.",
          when: 'Oct 24, 2023',
        ),
      ],
    );
  }
}
