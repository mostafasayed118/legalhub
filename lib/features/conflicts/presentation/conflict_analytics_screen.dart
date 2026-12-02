import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:legalhub/app/legalhub_theme.dart';
import 'package:legalhub/app/router.dart';
import 'package:legalhub/app/service_locator.dart';
import 'package:legalhub/core/state/view_state.dart';
import 'package:legalhub/features/conflicts/domain/conflict_analytics.dart';
import 'package:legalhub/l10n/app_localizations.dart';
import 'package:legalhub/shared/widgets/widgets.dart';
import 'package:material_ui/material_ui.dart';

import 'conflict_analytics_cubit.dart';

/// The Stitch "Conflict Analytics Report" (Q3 clearance overview) adapted to
/// mobile: three KPIs, the practice-area risk shares, the global-risk card and
/// the recent flagged entities. Demo-only.
class ConflictAnalyticsScreen extends StatelessWidget {
  const ConflictAnalyticsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider<ConflictAnalyticsCubit>(
      create: (BuildContext context) =>
          ConflictAnalyticsCubit(serviceLocator<ConflictAnalyticsGateway>())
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
      appBar: AppBar(title: Text(l10n.conflictAnalyticsTitle)),
      body: SafeArea(
        child: BlocBuilder<ConflictAnalyticsCubit, ConflictAnalyticsState>(
          builder: (BuildContext context, ConflictAnalyticsState state) {
            final ViewState<ConflictAnalytics> view = state.view;
            if (view is ViewLoading<ConflictAnalytics>) {
              return const Center(child: CircularProgressIndicator());
            }
            if (view is ViewEmpty<ConflictAnalytics>) {
              return AppCenteredMessage(text: l10n.conflictAnalyticsTitle);
            }
            if (view is ViewError<ConflictAnalytics> ||
                view is ViewOffline<ConflictAnalytics> ||
                view is ViewUnauthorized<ConflictAnalytics>) {
              return AppCenteredRetry(
                message: l10n.conflictAnalyticsLoadError,
                retryLabel: l10n.retry,
                onRetry: context.read<ConflictAnalyticsCubit>().load,
              );
            }
            final ConflictAnalytics analytics =
                (view as ViewSuccess<ConflictAnalytics>).data;
            final TextTheme text = Theme.of(context).textTheme;
            final ColorScheme scheme = Theme.of(context).colorScheme;
            return ListView(
              padding: const EdgeInsetsDirectional.all(
                LegalHubTheme.marginMobile,
              ),
              children: <Widget>[
                Text(l10n.conflictAnalyticsOverview, style: text.titleMedium),
                const SizedBox(height: LegalHubTheme.spaceXs),
                Wrap(
                  spacing: LegalHubTheme.spaceSm,
                  runSpacing: LegalHubTheme.spaceXs,
                  children: <Widget>[
                    OutlinedButton.icon(
                      onPressed: () => context.push(AppRoutes.conflictsSummary),
                      icon: const Icon(Icons.summarize_outlined),
                      label: Text(l10n.conflictSummaryTitle),
                    ),
                    OutlinedButton.icon(
                      onPressed: () =>
                          context.push(AppRoutes.conflictsWallAudit),
                      icon: const Icon(Icons.fact_check_outlined),
                      label: Text(l10n.conflictWallAuditTitle),
                    ),
                    OutlinedButton.icon(
                      onPressed: () => context.push(AppRoutes.conflictsRisk),
                      icon: const Icon(Icons.monitor_heart_outlined),
                      label: Text(l10n.conflictRiskTitle),
                    ),
                    OutlinedButton.icon(
                      onPressed: () =>
                          context.push(AppRoutes.conflictsResearchBrowser),
                      icon: const Icon(Icons.menu_book_outlined),
                      label: Text(l10n.conflictResearchTitle),
                    ),
                  ],
                ),
                const SizedBox(height: LegalHubTheme.spaceMd),
                _KpiCard(
                  label: l10n.conflictAnalyticsCritical,
                  value: analytics.kpis.criticalConflicts.toString(),
                  caption:
                      '+${analytics.kpis.criticalDelta} '
                      '${l10n.conflictAnalyticsFromLastWeek}',
                ),
                const SizedBox(height: LegalHubTheme.spaceSm),
                _KpiCard(
                  label: l10n.conflictAnalyticsPending,
                  value: analytics.kpis.pendingClearance.toString(),
                  caption: l10n.conflictAnalyticsTurnaround,
                ),
                const SizedBox(height: LegalHubTheme.spaceSm),
                _KpiCard(
                  label: l10n.conflictAnalyticsCleared,
                  value: analytics.kpis.clearedMatters.toString(),
                  caption:
                      '+${analytics.kpis.clearedDeltaPercent}% '
                      '${l10n.conflictAnalyticsVsLastQuarter}',
                ),
                const SizedBox(height: LegalHubTheme.spaceLg),
                Text(l10n.conflictAnalyticsRiskByArea, style: text.titleMedium),
                const SizedBox(height: LegalHubTheme.spaceSm),
                for (final PracticeAreaShare share in analytics.shares)
                  _ShareRow(share: share),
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
                  child: Row(
                    children: <Widget>[
                      Expanded(
                        child: Text(
                          l10n.conflictAnalyticsGlobalRisk,
                          style: text.titleSmall,
                        ),
                      ),
                      TextButton(
                        onPressed: () =>
                            context.push(AppRoutes.conflictsComplianceMap),
                        child: Text(l10n.conflictAnalyticsViewMap),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: LegalHubTheme.spaceSm),
                OutlinedButton.icon(
                  onPressed: () =>
                      context.push(AppRoutes.conflictsAdvancedAnalytics),
                  icon: const Icon(Icons.insights_outlined),
                  label: Text(l10n.conflictAdvTitle),
                ),
                const SizedBox(height: LegalHubTheme.spaceXs),
                OutlinedButton.icon(
                  onPressed: () =>
                      context.push(AppRoutes.conflictsPartnerNotifications),
                  icon: const Icon(Icons.notifications_outlined),
                  label: Text(l10n.conflictNotifyTitle),
                ),
                const SizedBox(height: LegalHubTheme.spaceLg),
                Text(l10n.conflictAnalyticsFlagged, style: text.titleMedium),
                const SizedBox(height: LegalHubTheme.spaceSm),
                for (final FlaggedEntity entity in analytics.flagged)
                  Padding(
                    padding: const EdgeInsetsDirectional.only(
                      bottom: LegalHubTheme.spaceSm,
                    ),
                    child: _FlaggedCard(
                      entity: entity,
                      onAction: () => _showEntity(context, l10n, entity),
                    ),
                  ),
              ],
            );
          },
        ),
      ),
    );
  }

  void _showEntity(
    BuildContext context,
    AppLocalizations l10n,
    FlaggedEntity entity,
  ) {
    showModalBottomSheet<void>(
      context: context,
      showDragHandle: true,
      builder: (BuildContext sheetContext) {
        final TextTheme text = Theme.of(sheetContext).textTheme;
        return SafeArea(
          child: Padding(
            padding: const EdgeInsetsDirectional.fromSTEB(
              LegalHubTheme.marginMobile,
              0,
              LegalHubTheme.marginMobile,
              LegalHubTheme.marginMobile,
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Text(entity.name, style: text.titleMedium),
                const SizedBox(height: LegalHubTheme.spaceXs),
                Text(entity.partner, style: text.bodySmall),
                const SizedBox(height: LegalHubTheme.spaceSm),
                Text(
                  l10n.conflictAnalyticsDemo,
                  style: text.bodySmall?.copyWith(
                    color: Theme.of(sheetContext).colorScheme.onSurfaceVariant,
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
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

class _ShareRow extends StatelessWidget {
  const _ShareRow({required this.share});

  final PracticeAreaShare share;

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
              Expanded(child: Text(share.label, style: text.bodyMedium)),
              Text('${share.percent}%', style: text.bodySmall),
            ],
          ),
          const SizedBox(height: LegalHubTheme.space2xs),
          ClipRRect(
            borderRadius: const BorderRadius.all(Radius.circular(3)),
            child: LinearProgressIndicator(
              value: share.percent / 100,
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

class _FlaggedCard extends StatelessWidget {
  const _FlaggedCard({required this.entity, required this.onAction});

  final FlaggedEntity entity;
  final VoidCallback onAction;

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l10n = AppLocalizations.of(context);
    final ColorScheme scheme = Theme.of(context).colorScheme;
    final TextTheme text = Theme.of(context).textTheme;
    final (Color background, Color foreground) = switch (entity.risk) {
      FlaggedRisk.critical => (scheme.errorContainer, scheme.onErrorContainer),
      FlaggedRisk.elevated => (
        scheme.tertiaryContainer,
        scheme.onTertiaryContainer,
      ),
      FlaggedRisk.standard => (
        scheme.secondaryContainer,
        scheme.onSecondaryContainer,
      ),
    };
    final String riskLabel = switch (entity.risk) {
      FlaggedRisk.critical => l10n.conflictAnalyticsRiskCritical,
      FlaggedRisk.elevated => l10n.conflictAnalyticsRiskElevated,
      FlaggedRisk.standard => l10n.conflictAnalyticsRiskStandard,
    };
    final String statusLabel = switch (entity.status) {
      FlaggedStatus.waiverPending => l10n.conflictAnalyticsStatusWaiverPending,
      FlaggedStatus.underReview => l10n.conflictAnalyticsStatusUnderReview,
      FlaggedStatus.cleared => l10n.conflictAnalyticsStatusCleared,
    };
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
          Row(
            children: <Widget>[
              Expanded(child: Text(entity.name, style: text.titleSmall)),
              const SizedBox(width: LegalHubTheme.spaceSm),
              LabelChip(
                label: riskLabel,
                background: background,
                foreground: foreground,
              ),
            ],
          ),
          const SizedBox(height: LegalHubTheme.space2xs),
          Text(
            entity.partner,
            style: text.bodySmall?.copyWith(color: scheme.onSurfaceVariant),
          ),
          const SizedBox(height: LegalHubTheme.spaceXs),
          Row(
            children: <Widget>[
              Expanded(child: Text(statusLabel, style: text.bodySmall)),
              TextButton(
                onPressed: onAction,
                child: Text(l10n.conflictAnalyticsDetails),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
