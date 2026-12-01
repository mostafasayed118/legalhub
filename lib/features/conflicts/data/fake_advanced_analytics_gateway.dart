import 'package:legalhub/features/conflicts/domain/advanced_analytics.dart';

/// In-memory analytics snapshot mirroring the Stitch sample (142-day
/// resolution, 94.8% realization, 1,204 active matters, $4.82M YTD).
class FakeAdvancedAnalyticsGateway implements AdvancedAnalyticsGateway {
  FakeAdvancedAnalyticsGateway();

  @override
  Future<AnalyticsOverview> load() async {
    return const AnalyticsOverview(
      resolutionDays: 142,
      resolutionDelta: '-4.2%',
      realization: '94.8%',
      realizationDelta: '+2.1%',
      activeMatters: 1204,
      activeAreas: 84,
      monthly: AnalyticsRevenue(
        growth: r'$4.82M',
        invoiced: r'$3.2M',
        retainer: r'$1.6M',
      ),
      quarterly: AnalyticsRevenue(
        growth: r'$1.46M',
        invoiced: r'$0.98M',
        retainer: r'$0.48M',
      ),
      practiceShares: <PracticeShare>[
        PracticeShare(name: 'Corporate law', percent: 42),
        PracticeShare(name: 'Litigation', percent: 28),
        PracticeShare(name: 'Probate', percent: 15),
        PracticeShare(name: 'Other', percent: 15),
      ],
      leads: <LeadEfficiency>[
        LeadEfficiency(
          name: 'Alexander Sterling',
          role: 'Senior Partner',
          score: '9.8',
        ),
        LeadEfficiency(
          name: 'Elena Rodriguez',
          role: 'Associate Director',
          score: '9.4',
        ),
        LeadEfficiency(
          name: 'Julian Thorne',
          role: 'Litigation Lead',
          score: '8.9',
        ),
      ],
    );
  }
}
