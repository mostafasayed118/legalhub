import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';
import 'package:legalhub/app/legalhub_theme.dart';
import 'package:legalhub/app/service_locator.dart';
import 'package:legalhub/core/state/view_state.dart';
import 'package:legalhub/features/conflicts/domain/conflict_executive_summary.dart';
import 'package:legalhub/l10n/app_localizations.dart';
import 'package:legalhub/shared/widgets/widgets.dart';
import 'package:material_ui/material_ui.dart';

import 'conflict_executive_summary_cubit.dart';

/// The Stitch "Conflict Analytics Report: Executive Summary" adapted to
/// mobile: the quarterly KPIs, the executive narrative, practice-area risk
/// scores and the global conflict density. Demo-only.
class ConflictExecutiveSummaryScreen extends StatelessWidget {
  const ConflictExecutiveSummaryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider<ConflictExecutiveSummaryCubit>(
      create: (BuildContext context) => ConflictExecutiveSummaryCubit(
        serviceLocator<ConflictExecutiveSummaryGateway>(),
      )..load(),
      child: const _SummarySurface(),
    );
  }
}

class _SummarySurface extends StatelessWidget {
  const _SummarySurface();

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l10n = AppLocalizations.of(context);
    return Scaffold(
      appBar: AppBar(title: Text(l10n.conflictSummaryTitle)),
      body: SafeArea(
        child: BlocBuilder<ConflictExecutiveSummaryCubit, ConflictExecutiveSummaryState>(
          builder: (BuildContext context, ConflictExecutiveSummaryState state) {
            final ViewState<ConflictExecutiveSummary> view = state.view;
            if (view is ViewLoading<ConflictExecutiveSummary>) {
              return const Center(child: CircularProgressIndicator());
            }
            if (view is ViewEmpty<ConflictExecutiveSummary>) {
              return AppCenteredMessage(text: l10n.conflictSummaryTitle);
            }
            if (view is ViewError<ConflictExecutiveSummary> ||
                view is ViewOffline<ConflictExecutiveSummary> ||
                view is ViewUnauthorized<ConflictExecutiveSummary>) {
              return AppCenteredRetry(
                message: l10n.conflictSummaryLoadError,
                retryLabel: l10n.retry,
                onRetry: context.read<ConflictExecutiveSummaryCubit>().load,
              );
            }
            final ConflictExecutiveSummary summary =
                (view as ViewSuccess<ConflictExecutiveSummary>).data;
            final TextTheme text = Theme.of(context).textTheme;
            final ColorScheme scheme = Theme.of(context).colorScheme;
            return ListView(
              padding: const EdgeInsetsDirectional.all(
                LegalHubTheme.marginMobile,
              ),
              children: <Widget>[
                Text(l10n.conflictSummaryPeriod, style: text.titleMedium),
                const SizedBox(height: LegalHubTheme.spaceMd),
                _KpiCard(
                  label: l10n.conflictSummaryTotalChecked,
                  value: NumberFormat.decimalPattern(
                    l10n.localeName,
                  ).format(summary.kpis.totalChecked),
                  caption:
                      '+${summary.kpis.checkedDeltaPercent.toStringAsFixed(1)}%',
                ),
                const SizedBox(height: LegalHubTheme.spaceSm),
                _KpiCard(
                  label: l10n.conflictSummaryAvgRisk,
                  value: '${summary.kpis.averageRiskScore} / 100',
                  caption: l10n.conflictSummaryRiskModerate,
                ),
                const SizedBox(height: LegalHubTheme.spaceSm),
                _KpiCard(
                  label: l10n.conflictSummaryWaiverRate,
                  value:
                      '${summary.kpis.waiverApprovalRate.toStringAsFixed(1)}%',
                  caption:
                      '-${summary.kpis.waiverDeltaPercent.toStringAsFixed(1)}%',
                ),
                const SizedBox(height: LegalHubTheme.spaceLg),
                Text(l10n.conflictSummaryNarrative, style: text.titleMedium),
                const SizedBox(height: LegalHubTheme.spaceXs),
                Text(l10n.conflictSummaryNarrativeBody, style: text.bodyMedium),
                const SizedBox(height: LegalHubTheme.spaceSm),
                Container(
                  padding: const EdgeInsetsDirectional.all(
                    LegalHubTheme.spaceMd,
                  ),
                  decoration: BoxDecoration(
                    color: scheme.surfaceContainerHigh,
                    borderRadius: const BorderRadius.all(
                      Radius.circular(LegalHubTheme.radiusLg),
                    ),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: <Widget>[
                      Text(
                        l10n.conflictSummaryQuote,
                        style: text.bodyMedium?.copyWith(
                          fontStyle: FontStyle.italic,
                        ),
                      ),
                      const SizedBox(height: LegalHubTheme.spaceXs),
                      Text(
                        l10n.conflictSummaryQuoteBy,
                        style: text.bodySmall?.copyWith(
                          color: scheme.onSurfaceVariant,
                        ),
                      ),
                    ],
                  ),
                ),
                Align(
                  alignment: AlignmentDirectional.centerStart,
                  child: TextButton(
                    onPressed: () => _demo(context, l10n),
                    child: Text(l10n.conflictSummaryBriefing),
                  ),
                ),
                const SizedBox(height: LegalHubTheme.spaceSm),
                Text(l10n.conflictSummaryRiskByArea, style: text.titleMedium),
                const SizedBox(height: LegalHubTheme.spaceSm),
                for (final SummaryAreaRisk area in summary.areas)
                  _AreaRow(area: area),
                const SizedBox(height: LegalHubTheme.spaceMd),
                Text(l10n.conflictSummaryDensity, style: text.titleMedium),
                const SizedBox(height: LegalHubTheme.spaceSm),
                for (final DensityEntry entry in summary.density)
                  _DensityRow(entry: entry, max: _maxDensity(summary)),
                const SizedBox(height: LegalHubTheme.spaceLg),
                OutlinedButton.icon(
                  onPressed: () => _demo(context, l10n),
                  icon: const Icon(Icons.download_outlined),
                  label: Text(l10n.conflictSummaryExport),
                ),
              ],
            );
          },
        ),
      ),
    );
  }

  static int _maxDensity(ConflictExecutiveSummary summary) {
    int max = 1;
    for (final DensityEntry entry in summary.density) {
      if (entry.count > max) {
        max = entry.count;
      }
    }
    return max;
  }

  void _demo(BuildContext context, AppLocalizations l10n) {
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text(l10n.conflictSummaryDemo)));
  }
}

class _KpiCard extends StatelessWidget {
  const _KpiCard({
    required this.label,
    required this.value,
    required this.caption,
  });

  final String label;
  final String value;
  final String caption;

  @override
  Widget build(BuildContext context) {
    final ColorScheme scheme = Theme.of(context).colorScheme;
    final TextTheme text = Theme.of(context).textTheme;
    return Container(
      padding: const EdgeInsetsDirectional.all(LegalHubTheme.spaceMd),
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
            label,
            style: text.bodySmall?.copyWith(color: scheme.onSurfaceVariant),
          ),
          const SizedBox(height: LegalHubTheme.space2xs),
          Text(value, style: text.headlineSmall),
          const SizedBox(height: LegalHubTheme.space2xs),
          Text(caption, style: text.bodySmall?.copyWith(color: scheme.primary)),
        ],
      ),
    );
  }
}

class _AreaRow extends StatelessWidget {
  const _AreaRow({required this.area});

  final SummaryAreaRisk area;

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l10n = AppLocalizations.of(context);
    final ColorScheme scheme = Theme.of(context).colorScheme;
    final TextTheme text = Theme.of(context).textTheme;
    final (Color tone, String label) = switch (area.risk) {
      SummaryRisk.high => (scheme.error, l10n.conflictSummaryRiskHigh),
      SummaryRisk.elevated => (
        scheme.tertiary,
        l10n.conflictSummaryRiskElevated,
      ),
      SummaryRisk.moderate => (
        scheme.secondary,
        l10n.conflictSummaryRiskModerate,
      ),
      SummaryRisk.low => (scheme.primary, l10n.conflictSummaryRiskLow),
    };
    return Padding(
      padding: const EdgeInsetsDirectional.only(bottom: LegalHubTheme.spaceSm),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Row(
            children: <Widget>[
              Expanded(child: Text(area.label, style: text.bodyMedium)),
              Text('$label (${area.score})', style: text.bodySmall),
            ],
          ),
          const SizedBox(height: LegalHubTheme.space2xs),
          ClipRRect(
            borderRadius: const BorderRadius.all(Radius.circular(3)),
            child: LinearProgressIndicator(
              value: area.score / 100,
              minHeight: 6,
              backgroundColor: scheme.surfaceContainerHighest,
              color: tone,
            ),
          ),
        ],
      ),
    );
  }
}

class _DensityRow extends StatelessWidget {
  const _DensityRow({required this.entry, required this.max});

  final DensityEntry entry;
  final int max;

  @override
  Widget build(BuildContext context) {
    final ColorScheme scheme = Theme.of(context).colorScheme;
    final TextTheme text = Theme.of(context).textTheme;
    return Padding(
      padding: const EdgeInsetsDirectional.only(bottom: LegalHubTheme.spaceSm),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Row(
            children: <Widget>[
              Expanded(child: Text(entry.region, style: text.bodyMedium)),
              Text('${entry.count}', style: text.bodySmall),
            ],
          ),
          const SizedBox(height: LegalHubTheme.space2xs),
          ClipRRect(
            borderRadius: const BorderRadius.all(Radius.circular(3)),
            child: LinearProgressIndicator(
              value: entry.count / max,
              minHeight: 6,
              backgroundColor: scheme.surfaceContainerHighest,
              color: scheme.primary,
            ),
          ),
        ],
      ),
    );
  }
}
