import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:legalhub/app/legalhub_theme.dart';
import 'package:legalhub/app/service_locator.dart';
import 'package:legalhub/core/state/view_state.dart';
import 'package:legalhub/features/conflicts/domain/advanced_analytics.dart';
import 'package:legalhub/l10n/app_localizations.dart';
import 'package:legalhub/shared/widgets/widgets.dart';
import 'package:material_ui/material_ui.dart';

import 'advanced_analytics_cubit.dart';

/// The Stitch "Advanced Analytics" adapted to mobile: the performance KPIs, the
/// revenue card, the practice-area distribution and the lead-efficiency board.
/// W4 of the Phase 10 gap plan; demo-only.
class AdvancedAnalyticsScreen extends StatelessWidget {
  const AdvancedAnalyticsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider<AdvancedAnalyticsCubit>(
      create: (BuildContext context) =>
          AdvancedAnalyticsCubit(serviceLocator<AdvancedAnalyticsGateway>())
            ..load(),
      child: const _AnalyticsSurface(),
    );
  }
}

class _AnalyticsSurface extends StatelessWidget {
  const _AnalyticsSurface();

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l10n = AppLocalizations.of(context);
    return Scaffold(
      appBar: AppBar(title: Text(l10n.conflictAdvTitle)),
      body: SafeArea(
        child: BlocBuilder<AdvancedAnalyticsCubit, AdvancedAnalyticsState>(
          builder: (BuildContext context, AdvancedAnalyticsState state) {
            final ViewState<AnalyticsOverview> view = state.view;
            if (view is ViewLoading<AnalyticsOverview>) {
              return const Center(child: CircularProgressIndicator());
            }
            if (view is ViewEmpty<AnalyticsOverview>) {
              return AppCenteredMessage(text: l10n.conflictAdvTitle);
            }
            if (view is ViewError<AnalyticsOverview> ||
                view is ViewOffline<AnalyticsOverview> ||
                view is ViewUnauthorized<AnalyticsOverview>) {
              return AppCenteredRetry(
                message: l10n.conflictAdvLoadError,
                retryLabel: l10n.retry,
                onRetry: context.read<AdvancedAnalyticsCubit>().load,
              );
            }
            final AnalyticsOverview overview =
                (view as ViewSuccess<AnalyticsOverview>).data;
            final AdvancedAnalyticsCubit cubit = context
                .read<AdvancedAnalyticsCubit>();
            final AnalyticsRevenue revenue = overview.revenueFor(state.period);
            final TextTheme text = Theme.of(context).textTheme;
            final ColorScheme scheme = Theme.of(context).colorScheme;
            return ListView(
              padding: const EdgeInsetsDirectional.all(
                LegalHubTheme.marginMobile,
              ),
              children: <Widget>[
                Text(
                  l10n.conflictAdvSubtitle,
                  style: text.bodySmall?.copyWith(
                    color: scheme.onSurfaceVariant,
                  ),
                ),
                const SizedBox(height: LegalHubTheme.spaceSm),
                SegmentedButton<AnalyticsPeriod>(
                  segments: <ButtonSegment<AnalyticsPeriod>>[
                    ButtonSegment<AnalyticsPeriod>(
                      value: AnalyticsPeriod.monthly,
                      label: Text(l10n.conflictAdvMonthly),
                    ),
                    ButtonSegment<AnalyticsPeriod>(
                      value: AnalyticsPeriod.quarterly,
                      label: Text(l10n.conflictAdvQuarterly),
                    ),
                  ],
                  selected: <AnalyticsPeriod>{state.period},
                  onSelectionChanged: (Set<AnalyticsPeriod> selection) =>
                      cubit.setPeriod(selection.single),
                ),
                const SizedBox(height: LegalHubTheme.spaceMd),
                IntrinsicHeight(
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: <Widget>[
                      Expanded(
                        child: _KpiCard(
                          label: l10n.conflictAdvResolution,
                          value: l10n.conflictAdvDays(overview.resolutionDays),
                          delta: overview.resolutionDelta,
                          icon: Icons.timer_outlined,
                          good: true,
                        ),
                      ),
                      const SizedBox(width: LegalHubTheme.spaceSm),
                      Expanded(
                        child: _KpiCard(
                          label: l10n.conflictAdvRealization,
                          value: overview.realization,
                          delta: overview.realizationDelta,
                          icon: Icons.payments_outlined,
                          good: true,
                        ),
                      ),
                      const SizedBox(width: LegalHubTheme.spaceSm),
                      Expanded(
                        child: _KpiCard(
                          label: l10n.conflictAdvMatters,
                          value: _grouped(overview.activeMatters),
                          delta: l10n.conflictAdvStable,
                          icon: Icons.work_outline,
                          good: true,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: LegalHubTheme.spaceMd),
                Container(
                  padding: const EdgeInsetsDirectional.all(
                    LegalHubTheme.spaceMd,
                  ),
                  decoration: BoxDecoration(
                    color: scheme.surfaceContainerLowest,
                    borderRadius: const BorderRadius.all(
                      Radius.circular(LegalHubTheme.radiusLg),
                    ),
                    border: Border.all(color: scheme.outlineVariant),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: <Widget>[
                      Text(
                        state.period == AnalyticsPeriod.monthly
                            ? l10n.conflictAdvRevenueYtd
                            : l10n.conflictAdvRevenueQuarter,
                        style: text.titleSmall,
                      ),
                      const SizedBox(height: LegalHubTheme.space2xs),
                      Text(revenue.growth, style: text.headlineMedium),
                      const SizedBox(height: LegalHubTheme.spaceXs),
                      Text(
                        '${l10n.conflictAdvInvoiced}: ${revenue.invoiced}',
                        style: text.bodySmall,
                      ),
                      Text(
                        '${l10n.conflictAdvRetainer}: ${revenue.retainer}',
                        style: text.bodySmall,
                      ),
                      const SizedBox(height: LegalHubTheme.spaceSm),
                      OutlinedButton.icon(
                        onPressed: () => _demo(context, l10n),
                        icon: const Icon(Icons.download_outlined),
                        label: Text(l10n.conflictAdvDownload),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: LegalHubTheme.spaceLg),
                Row(
                  children: <Widget>[
                    Expanded(
                      child: Text(
                        l10n.conflictAdvDistribution,
                        style: text.titleMedium,
                      ),
                    ),
                    Text(
                      l10n.conflictAdvActiveAreas(overview.activeAreas),
                      style: text.bodySmall?.copyWith(
                        color: scheme.onSurfaceVariant,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: LegalHubTheme.spaceXs),
                for (final PracticeShare share in overview.practiceShares)
                  Padding(
                    padding: const EdgeInsetsDirectional.only(
                      bottom: LegalHubTheme.spaceSm,
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: <Widget>[
                        Row(
                          children: <Widget>[
                            Expanded(
                              child: Text(share.name, style: text.bodyMedium),
                            ),
                            Text('${share.percent}%', style: text.bodyMedium),
                          ],
                        ),
                        const SizedBox(height: LegalHubTheme.space2xs),
                        LinearProgressIndicator(value: share.percent / 100),
                      ],
                    ),
                  ),
                const SizedBox(height: LegalHubTheme.spaceMd),
                Row(
                  children: <Widget>[
                    Expanded(
                      child: Text(
                        l10n.conflictAdvLead,
                        style: text.titleMedium,
                      ),
                    ),
                    TextButton(
                      onPressed: () => _demo(context, l10n),
                      child: Text(l10n.conflictAdvViewReport),
                    ),
                  ],
                ),
                for (final LeadEfficiency lead in overview.leads)
                  _LeadRow(lead: lead),
              ],
            );
          },
        ),
      ),
    );
  }

  void _demo(BuildContext context, AppLocalizations l10n) {
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text(l10n.conflictAdvDemo)));
  }

  String _grouped(int value) {
    final String raw = value.toString();
    final StringBuffer buffer = StringBuffer();
    for (int i = 0; i < raw.length; i++) {
      if (i > 0 && (raw.length - i) % 3 == 0) {
        buffer.write(',');
      }
      buffer.write(raw[i]);
    }
    return buffer.toString();
  }
}

class _KpiCard extends StatelessWidget {
  const _KpiCard({
    required this.label,
    required this.value,
    required this.delta,
    required this.icon,
    required this.good,
  });

  final String label;
  final String value;
  final String delta;
  final IconData icon;
  final bool good;

  @override
  Widget build(BuildContext context) {
    final ColorScheme scheme = Theme.of(context).colorScheme;
    final TextTheme text = Theme.of(context).textTheme;
    return Container(
      padding: const EdgeInsetsDirectional.all(LegalHubTheme.spaceSm),
      decoration: BoxDecoration(
        color: scheme.surfaceContainerLowest,
        borderRadius: const BorderRadius.all(
          Radius.circular(LegalHubTheme.radiusLg),
        ),
        border: Border.all(color: scheme.outlineVariant),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Icon(icon, size: 20, color: scheme.primary),
          const SizedBox(height: LegalHubTheme.space2xs),
          Text(value, style: text.titleMedium),
          Text(
            label,
            style: text.bodySmall?.copyWith(color: scheme.onSurfaceVariant),
          ),
          const SizedBox(height: LegalHubTheme.space2xs),
          Row(
            children: <Widget>[
              Icon(
                good ? Icons.trending_up : Icons.trending_down,
                size: 14,
                color: good ? scheme.primary : scheme.error,
              ),
              const SizedBox(width: LegalHubTheme.space2xs),
              Flexible(
                child: Text(
                  delta,
                  style: text.bodySmall?.copyWith(
                    color: good ? scheme.primary : scheme.error,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _LeadRow extends StatelessWidget {
  const _LeadRow({required this.lead});

  final LeadEfficiency lead;

  @override
  Widget build(BuildContext context) {
    final ColorScheme scheme = Theme.of(context).colorScheme;
    final TextTheme text = Theme.of(context).textTheme;
    return Padding(
      padding: const EdgeInsetsDirectional.only(bottom: LegalHubTheme.spaceXs),
      child: Row(
        children: <Widget>[
          CircleAvatar(
            radius: 16,
            backgroundColor: scheme.primaryContainer,
            foregroundColor: scheme.onPrimaryContainer,
            child: Text(lead.name.substring(0, 1), style: text.bodySmall),
          ),
          const SizedBox(width: LegalHubTheme.spaceSm),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Text(lead.name, style: text.bodyMedium),
                Text(
                  lead.role,
                  style: text.bodySmall?.copyWith(
                    color: scheme.onSurfaceVariant,
                  ),
                ),
              ],
            ),
          ),
          LabelChip(
            label: lead.score,
            background: scheme.primaryContainer,
            foreground: scheme.onPrimaryContainer,
          ),
        ],
      ),
    );
  }
}
