import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:legalhub/app/legalhub_theme.dart';
import 'package:legalhub/app/service_locator.dart';
import 'package:legalhub/core/state/view_state.dart';
import 'package:legalhub/features/conflicts/domain/risk_dashboard.dart';
import 'package:legalhub/l10n/app_localizations.dart';
import 'package:legalhub/shared/widgets/widgets.dart';
import 'package:material_ui/material_ui.dart';

import 'risk_dashboard_cubit.dart';

/// The Stitch "Risk Dashboard Overview" adapted to mobile: the risk KPIs,
/// practice-area volatility, the waiver pipeline, the priority alerts, the
/// quarterly review and the recent case documents. Demo-only.
class RiskDashboardScreen extends StatelessWidget {
  const RiskDashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider<RiskDashboardCubit>(
      create: (BuildContext context) =>
          RiskDashboardCubit(serviceLocator<RiskDashboardGateway>())..load(),
      child: const _RiskSurface(),
    );
  }
}

class _RiskSurface extends StatelessWidget {
  const _RiskSurface();

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l10n = AppLocalizations.of(context);
    return Scaffold(
      appBar: AppBar(title: Text(l10n.conflictRiskTitle)),
      body: SafeArea(
        child: BlocBuilder<RiskDashboardCubit, RiskDashboardState>(
          builder: (BuildContext context, RiskDashboardState state) {
            final ViewState<RiskDashboard> view = state.view;
            if (view is ViewLoading<RiskDashboard>) {
              return const Center(child: CircularProgressIndicator());
            }
            if (view is ViewEmpty<RiskDashboard>) {
              return AppCenteredMessage(text: l10n.conflictRiskTitle);
            }
            if (view is ViewError<RiskDashboard> ||
                view is ViewOffline<RiskDashboard> ||
                view is ViewUnauthorized<RiskDashboard>) {
              return AppCenteredRetry(
                message: l10n.conflictRiskLoadError,
                retryLabel: l10n.retry,
                onRetry: context.read<RiskDashboardCubit>().load,
              );
            }
            final RiskDashboard dashboard =
                (view as ViewSuccess<RiskDashboard>).data;
            final TextTheme text = Theme.of(context).textTheme;
            final ColorScheme scheme = Theme.of(context).colorScheme;
            return ListView(
              padding: const EdgeInsetsDirectional.all(
                LegalHubTheme.marginMobile,
              ),
              children: <Widget>[
                IntrinsicHeight(
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: <Widget>[
                      Expanded(
                        child: _KpiCard(
                          label: l10n.conflictRiskKpiWaivers,
                          value: dashboard.kpis.activeWaivers.toString(),
                          tone: scheme.secondary,
                        ),
                      ),
                      const SizedBox(width: LegalHubTheme.spaceSm),
                      Expanded(
                        child: _KpiCard(
                          label: l10n.conflictRiskKpiPending,
                          value: dashboard.kpis.pendingReviews
                              .toString()
                              .padLeft(2, '0'),
                          tone: scheme.tertiary,
                        ),
                      ),
                      const SizedBox(width: LegalHubTheme.spaceSm),
                      Expanded(
                        child: _KpiCard(
                          label: l10n.conflictRiskKpiConflicts,
                          value: dashboard.kpis.directConflicts
                              .toString()
                              .padLeft(2, '0'),
                          tone: scheme.error,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: LegalHubTheme.space2xs),
                Text(
                  l10n.conflictRiskImmediate,
                  style: text.bodySmall?.copyWith(color: scheme.error),
                ),
                const SizedBox(height: LegalHubTheme.spaceLg),
                Row(
                  children: <Widget>[
                    Expanded(
                      child: Text(
                        l10n.conflictRiskDistribution,
                        style: text.titleMedium,
                      ),
                    ),
                    TextButton(
                      onPressed: () => _demo(context, l10n),
                      child: Text(l10n.conflictRiskGenerate),
                    ),
                  ],
                ),
                Text(
                  l10n.conflictRiskDistributionBody,
                  style: text.bodySmall?.copyWith(
                    color: scheme.onSurfaceVariant,
                  ),
                ),
                const SizedBox(height: LegalHubTheme.spaceSm),
                for (final RiskDistribution row in dashboard.distribution)
                  _DistributionRow(row: row),
                const SizedBox(height: LegalHubTheme.spaceMd),
                Text(l10n.conflictRiskPipeline, style: text.titleMedium),
                const SizedBox(height: LegalHubTheme.spaceSm),
                // Two per row: four across a 327dp phone leaves ~56dp of text
                // box per stage, which broke "Signature" mid-word on device.
                for (int i = 0; i < dashboard.pipeline.length; i += 2)
                  Padding(
                    padding: EdgeInsetsDirectional.only(
                      top: i == 0 ? 0 : LegalHubTheme.spaceXs,
                    ),
                    child: IntrinsicHeight(
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: <Widget>[
                          Expanded(
                            child: _PipelineCard(entry: dashboard.pipeline[i]),
                          ),
                          if (i + 1 < dashboard.pipeline.length)
                            Expanded(
                              child: _PipelineCard(
                                entry: dashboard.pipeline[i + 1],
                              ),
                            )
                          else
                            const Spacer(),
                        ],
                      ),
                    ),
                  ),
                const SizedBox(height: LegalHubTheme.spaceMd),
                _QuoteCard(),
                const SizedBox(height: LegalHubTheme.spaceLg),
                Row(
                  children: <Widget>[
                    Expanded(
                      child: Text(
                        l10n.conflictRiskAlerts,
                        style: text.titleMedium,
                      ),
                    ),
                    TextButton(
                      onPressed: () => _demo(context, l10n),
                      child: Text(l10n.conflictRiskViewFeed),
                    ),
                  ],
                ),
                for (final RiskAlert alert in dashboard.alerts)
                  Padding(
                    padding: const EdgeInsetsDirectional.only(
                      bottom: LegalHubTheme.spaceSm,
                    ),
                    child: _AlertCard(alert: alert),
                  ),
                const SizedBox(height: LegalHubTheme.spaceSm),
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
                      Text(l10n.conflictRiskQuarterly, style: text.titleSmall),
                      const SizedBox(height: LegalHubTheme.space2xs),
                      Text(
                        l10n.conflictRiskQuarterlyBody,
                        style: text.bodySmall,
                      ),
                      Align(
                        alignment: AlignmentDirectional.centerEnd,
                        child: TextButton(
                          onPressed: () => _demo(context, l10n),
                          child: Text(l10n.conflictRiskOpenDossier),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: LegalHubTheme.spaceLg),
                Text(l10n.conflictRiskDocuments, style: text.titleMedium),
                const SizedBox(height: LegalHubTheme.spaceXs),
                for (final RiskDocument document in dashboard.documents)
                  ListTile(
                    contentPadding: EdgeInsets.zero,
                    leading: Icon(
                      Icons.description_outlined,
                      color: scheme.onSurfaceVariant,
                    ),
                    title: Text(document.name, style: text.bodyMedium),
                    subtitle: Text(document.meta, style: text.bodySmall),
                    trailing: IconButton(
                      onPressed: () => _demo(context, l10n),
                      icon: const Icon(Icons.download_outlined),
                    ),
                  ),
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
    ).showSnackBar(SnackBar(content: Text(l10n.conflictRiskDemo)));
  }
}

class _KpiCard extends StatelessWidget {
  const _KpiCard({
    required this.label,
    required this.value,
    required this.tone,
  });

  final String label;
  final String value;
  final Color tone;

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
          Text(value, style: text.headlineSmall?.copyWith(color: tone)),
          const SizedBox(height: LegalHubTheme.space2xs),
          Text(
            label,
            style: text.bodySmall?.copyWith(color: scheme.onSurfaceVariant),
          ),
        ],
      ),
    );
  }
}

class _DistributionRow extends StatelessWidget {
  const _DistributionRow({required this.row});

  final RiskDistribution row;

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l10n = AppLocalizations.of(context);
    final ColorScheme scheme = Theme.of(context).colorScheme;
    final TextTheme text = Theme.of(context).textTheme;
    return Padding(
      padding: const EdgeInsetsDirectional.only(bottom: LegalHubTheme.spaceSm),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Row(
            children: <Widget>[
              Expanded(child: Text(row.area, style: text.bodyMedium)),
              Text(
                l10n.conflictRiskVolatility(row.volatilityPercent),
                style: text.bodySmall,
              ),
            ],
          ),
          const SizedBox(height: LegalHubTheme.space2xs),
          ClipRRect(
            borderRadius: const BorderRadius.all(Radius.circular(3)),
            child: LinearProgressIndicator(
              value: row.volatilityPercent / 100,
              minHeight: 6,
              backgroundColor: scheme.surfaceContainerHighest,
              color: scheme.primary,
            ),
          ),
          const SizedBox(height: LegalHubTheme.space2xs),
          Text(
            row.band,
            style: text.bodySmall?.copyWith(color: scheme.onSurfaceVariant),
          ),
        ],
      ),
    );
  }
}

class _PipelineCard extends StatelessWidget {
  const _PipelineCard({required this.entry});

  final PipelineEntry entry;

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l10n = AppLocalizations.of(context);
    final ColorScheme scheme = Theme.of(context).colorScheme;
    final TextTheme text = Theme.of(context).textTheme;
    final String label = switch (entry.stage) {
      PipelineStage.drafting => l10n.conflictRiskDrafting,
      PipelineStage.legalReview => l10n.conflictRiskLegalReview,
      PipelineStage.signature => l10n.conflictRiskSignature,
      PipelineStage.filed => l10n.conflictRiskFiled,
    };
    return Container(
      margin: const EdgeInsetsDirectional.only(end: LegalHubTheme.spaceXs),
      padding: const EdgeInsetsDirectional.all(LegalHubTheme.spaceXs),
      decoration: BoxDecoration(
        color: scheme.surfaceContainerLowest,
        borderRadius: const BorderRadius.all(
          Radius.circular(LegalHubTheme.radiusSm),
        ),
        border: Border.all(color: scheme.outlineVariant),
      ),
      child: Column(
        children: <Widget>[
          Text(entry.count.toString().padLeft(2, '0'), style: text.titleMedium),
          const SizedBox(height: LegalHubTheme.space2xs),
          FittedBox(
            fit: BoxFit.scaleDown,
            child: Text(
              label,
              maxLines: 1,
              textAlign: TextAlign.center,
              style: text.bodySmall?.copyWith(color: scheme.onSurfaceVariant),
            ),
          ),
        ],
      ),
    );
  }
}

class _QuoteCard extends StatelessWidget {
  const _QuoteCard();

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l10n = AppLocalizations.of(context);
    final ColorScheme scheme = Theme.of(context).colorScheme;
    final TextTheme text = Theme.of(context).textTheme;
    return Container(
      padding: const EdgeInsetsDirectional.all(LegalHubTheme.spaceMd),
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
            l10n.conflictRiskQuote,
            style: text.bodyMedium?.copyWith(fontStyle: FontStyle.italic),
          ),
          const SizedBox(height: LegalHubTheme.spaceXs),
          Text(
            l10n.conflictRiskQuoteBy,
            style: text.bodySmall?.copyWith(color: scheme.onSurfaceVariant),
          ),
        ],
      ),
    );
  }
}

class _AlertCard extends StatelessWidget {
  const _AlertCard({required this.alert});

  final RiskAlert alert;

  @override
  Widget build(BuildContext context) {
    final ColorScheme scheme = Theme.of(context).colorScheme;
    final TextTheme text = Theme.of(context).textTheme;
    final (IconData icon, Color tone) = switch (alert.kind) {
      RiskAlertKind.critical => (Icons.warning_amber_outlined, scheme.error),
      RiskAlertKind.advisory => (Icons.info_outline, scheme.tertiary),
      RiskAlertKind.update => (Icons.system_update_alt, scheme.primary),
    };
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        Icon(icon, size: 20, color: tone),
        const SizedBox(width: LegalHubTheme.spaceSm),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              Row(
                children: <Widget>[
                  Expanded(child: Text(alert.title, style: text.bodyMedium)),
                  Text(
                    alert.when,
                    style: text.bodySmall?.copyWith(
                      color: scheme.onSurfaceVariant,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: LegalHubTheme.space2xs),
              Text(alert.body, style: text.bodySmall),
            ],
          ),
        ),
      ],
    );
  }
}
