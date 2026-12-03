import 'dart:math' as math;

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:legalhub/app/legalhub_theme.dart';
import 'package:legalhub/app/router.dart';
import 'package:legalhub/app/service_locator.dart';
import 'package:legalhub/core/state/view_state.dart';
import 'package:legalhub/features/conflicts/domain/conflict_dashboard.dart';
import 'package:legalhub/l10n/app_localizations.dart';
import 'package:legalhub/shared/widgets/widgets.dart';
import 'package:material_ui/material_ui.dart';

import 'resolution_dashboard_cubit.dart';

/// The Stitch "Conflict Resolution Dashboard" (executive overview) adapted to
/// mobile: four KPIs, the priority queue, recent ethical walls, department
/// risk, resolution velocity and the policy-update notice. Demo-only;
/// server-side actions render the honest demo note.
class ConflictResolutionDashboardScreen extends StatelessWidget {
  const ConflictResolutionDashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider<ResolutionDashboardCubit>(
      create: (BuildContext context) =>
          ResolutionDashboardCubit(serviceLocator<ResolutionDashboardGateway>())
            ..load(),
      child: const _DashboardSurface(),
    );
  }
}

class _DashboardSurface extends StatelessWidget {
  const _DashboardSurface();

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l10n = AppLocalizations.of(context);
    return Scaffold(
      appBar: AppBar(title: Text(l10n.conflictDashboardTitle)),
      body: SafeArea(
        child: BlocBuilder<ResolutionDashboardCubit, ResolutionDashboardState>(
          builder: (BuildContext context, ResolutionDashboardState state) {
            final ViewState<ResolutionDashboard> view = state.view;
            if (view is ViewLoading<ResolutionDashboard>) {
              return const Center(child: CircularProgressIndicator());
            }
            if (view is ViewEmpty<ResolutionDashboard>) {
              return AppCenteredMessage(text: l10n.conflictDashboardQueue);
            }
            if (view is ViewError<ResolutionDashboard> ||
                view is ViewOffline<ResolutionDashboard> ||
                view is ViewUnauthorized<ResolutionDashboard>) {
              return AppCenteredRetry(
                message: l10n.conflictDashboardLoadError,
                retryLabel: l10n.retry,
                onRetry: context.read<ResolutionDashboardCubit>().load,
              );
            }
            final ResolutionDashboard dashboard =
                (view as ViewSuccess<ResolutionDashboard>).data;
            return ListView(
              padding: const EdgeInsetsDirectional.all(
                LegalHubTheme.marginMobile,
              ),
              children: <Widget>[
                Text(
                  l10n.conflictDashboardSubtitle,
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: Theme.of(context).colorScheme.onSurfaceVariant,
                  ),
                ),
                const SizedBox(height: LegalHubTheme.spaceSm),
                Wrap(
                  spacing: LegalHubTheme.spaceSm,
                  runSpacing: LegalHubTheme.spaceSm,
                  children: <Widget>[
                    OutlinedButton(
                      onPressed: () =>
                          context.push(AppRoutes.conflictsAnalytics),
                      child: Text(l10n.conflictDashboardGenerateReport),
                    ),
                    OutlinedButton(
                      onPressed: () => _demoAction(context, l10n),
                      child: Text(l10n.conflictDashboardNewMatter),
                    ),
                  ],
                ),
                const SizedBox(height: LegalHubTheme.spaceMd),
                IntrinsicHeight(
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: <Widget>[
                      Expanded(
                        child: _KpiCard(
                          label: l10n.conflictDashboardActiveConflicts,
                          value: dashboard.kpis.activeConflicts.toString(),
                          caption: '+${dashboard.kpis.activeDelta}',
                        ),
                      ),
                      const SizedBox(width: LegalHubTheme.spaceSm),
                      Expanded(
                        child: _KpiCard(
                          label: l10n.conflictDashboardPendingWaivers,
                          value: dashboard.kpis.pendingWaivers.toString(),
                          caption: l10n.conflictDashboardPendingWaiversBody,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: LegalHubTheme.spaceSm),
                IntrinsicHeight(
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: <Widget>[
                      Expanded(
                        child: _KpiCard(
                          label: l10n.conflictDashboardEscalated,
                          value: dashboard.kpis.escalatedMatters.toString(),
                          caption: l10n.conflictDashboardEscalatedBody,
                        ),
                      ),
                      const SizedBox(width: LegalHubTheme.spaceSm),
                      Expanded(
                        child: _KpiCard(
                          label: l10n.conflictDashboardClearedToday,
                          value: dashboard.kpis.clearedToday.toString(),
                          caption: '+${dashboard.kpis.clearedDeltaPercent}%',
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: LegalHubTheme.spaceLg),
                Row(
                  children: <Widget>[
                    Expanded(
                      child: Text(
                        l10n.conflictDashboardQueue,
                        style: Theme.of(context).textTheme.titleMedium,
                      ),
                    ),
                    TextButton(
                      onPressed: () =>
                          context.push(AppRoutes.conflictsResolution),
                      child: Text(l10n.conflictDashboardViewAll),
                    ),
                  ],
                ),
                for (final DashboardQueueItem item in dashboard.queue)
                  Padding(
                    padding: const EdgeInsetsDirectional.only(
                      bottom: LegalHubTheme.spaceSm,
                    ),
                    child: _QueueCard(
                      item: item,
                      onReview: () => _showQueueSheet(context, l10n, item),
                    ),
                  ),
                const SizedBox(height: LegalHubTheme.spaceSm),
                Text(
                  l10n.conflictDashboardRecentWalls,
                  style: Theme.of(context).textTheme.titleMedium,
                ),
                const SizedBox(height: LegalHubTheme.space2xs),
                Text(
                  l10n.conflictDashboardWallsBody,
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: Theme.of(context).colorScheme.onSurfaceVariant,
                  ),
                ),
                const SizedBox(height: LegalHubTheme.spaceSm),
                for (final EthicalWallEntry wall in dashboard.walls)
                  Padding(
                    padding: const EdgeInsetsDirectional.only(
                      bottom: LegalHubTheme.spaceSm,
                    ),
                    child: _WallCard(wall: wall),
                  ),
                const SizedBox(height: LegalHubTheme.spaceSm),
                Text(
                  l10n.conflictDashboardRiskByDept,
                  style: Theme.of(context).textTheme.titleMedium,
                ),
                const SizedBox(height: LegalHubTheme.spaceSm),
                for (final DepartmentRisk risk in dashboard.departments)
                  _DepartmentRiskRow(risk: risk),
                const SizedBox(height: LegalHubTheme.spaceSm),
                _InfoCard(text: dashboard.riskNote),
                const SizedBox(height: LegalHubTheme.spaceLg),
                Text(
                  l10n.conflictDashboardVelocity,
                  style: Theme.of(context).textTheme.titleMedium,
                ),
                const SizedBox(height: LegalHubTheme.space2xs),
                Text(
                  l10n.conflictDashboardVelocityBody,
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: Theme.of(context).colorScheme.onSurfaceVariant,
                  ),
                ),
                const SizedBox(height: LegalHubTheme.spaceSm),
                _VelocityChart(points: dashboard.velocity),
                const SizedBox(height: LegalHubTheme.spaceSm),
                Row(
                  children: <Widget>[
                    Expanded(
                      child: Text(
                        l10n.conflictDashboardCurrentAvg,
                        style: Theme.of(context).textTheme.bodyMedium,
                      ),
                    ),
                    Text(
                      '${dashboard.currentAverage} ${l10n.conflictDashboardDays}',
                      style: Theme.of(context).textTheme.titleSmall,
                    ),
                  ],
                ),
                const SizedBox(height: LegalHubTheme.spaceLg),
                _PolicyCard(
                  text: dashboard.policyUpdate,
                  onReview: () => _demoAction(context, l10n),
                ),
              ],
            );
          },
        ),
      ),
    );
  }

  void _demoAction(BuildContext context, AppLocalizations l10n) {
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text(l10n.conflictDashboardActionDemo)));
  }

  void _showQueueSheet(
    BuildContext context,
    AppLocalizations l10n,
    DashboardQueueItem item,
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
                Text(item.title, style: text.titleMedium),
                const SizedBox(height: LegalHubTheme.spaceXs),
                Text(
                  '${l10n.conflictDashboardMatter} ${item.matterRef}',
                  style: text.bodySmall,
                ),
                Text(
                  l10n.conflictDashboardDaysPending(item.daysPending),
                  style: text.bodySmall,
                ),
                const SizedBox(height: LegalHubTheme.spaceMd),
                Text(
                  l10n.conflictDashboardActionDemo,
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

class _QueueCard extends StatelessWidget {
  const _QueueCard({required this.item, required this.onReview});

  final DashboardQueueItem item;
  final VoidCallback onReview;

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l10n = AppLocalizations.of(context);
    final ColorScheme scheme = Theme.of(context).colorScheme;
    final TextTheme text = Theme.of(context).textTheme;
    final (Color background, Color foreground) = switch (item.risk) {
      RiskLevel.high => (scheme.errorContainer, scheme.onErrorContainer),
      RiskLevel.medium => (
        scheme.tertiaryContainer,
        scheme.onTertiaryContainer,
      ),
      RiskLevel.low => (scheme.secondaryContainer, scheme.onSecondaryContainer),
    };
    final String riskLabel = switch (item.risk) {
      RiskLevel.high => l10n.conflictDashboardRiskHigh,
      RiskLevel.medium => l10n.conflictDashboardRiskMedium,
      RiskLevel.low => l10n.conflictDashboardRiskLow,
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
              Expanded(child: Text(item.title, style: text.titleSmall)),
              const SizedBox(width: LegalHubTheme.spaceSm),
              LabelChip(
                label: riskLabel,
                background: background,
                foreground: foreground,
              ),
            ],
          ),
          const SizedBox(height: LegalHubTheme.spaceXs),
          Text(
            '${l10n.conflictDashboardMatter} ${item.matterRef} • '
            '${l10n.conflictDashboardDaysPending(item.daysPending)}',
            style: text.bodySmall?.copyWith(color: scheme.onSurfaceVariant),
          ),
          const SizedBox(height: LegalHubTheme.spaceXs),
          Align(
            alignment: AlignmentDirectional.centerEnd,
            child: TextButton(
              onPressed: onReview,
              child: Text(l10n.conflictDashboardReview),
            ),
          ),
        ],
      ),
    );
  }
}

class _WallCard extends StatelessWidget {
  const _WallCard({required this.wall});

  final EthicalWallEntry wall;

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l10n = AppLocalizations.of(context);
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
          Row(
            children: <Widget>[
              Icon(Icons.shield_outlined, size: 20, color: scheme.primary),
              const SizedBox(width: LegalHubTheme.spaceSm),
              Expanded(
                child: Text(
                  '${l10n.conflictDashboardBarrier} ${wall.barrier}',
                  style: text.titleSmall,
                ),
              ),
            ],
          ),
          const SizedBox(height: LegalHubTheme.space2xs),
          Text(
            wall.when,
            style: text.bodySmall?.copyWith(color: scheme.onSurfaceVariant),
          ),
          const SizedBox(height: LegalHubTheme.spaceXs),
          Text(wall.detail, style: text.bodySmall),
          const SizedBox(height: LegalHubTheme.spaceXs),
          Text(
            '${l10n.conflictDashboardLead}: ${wall.lead}',
            style: text.bodySmall?.copyWith(color: scheme.onSurfaceVariant),
          ),
        ],
      ),
    );
  }
}

class _DepartmentRiskRow extends StatelessWidget {
  const _DepartmentRiskRow({required this.risk});

  final DepartmentRisk risk;

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l10n = AppLocalizations.of(context);
    final ColorScheme scheme = Theme.of(context).colorScheme;
    final TextTheme text = Theme.of(context).textTheme;
    final (Color tone, String label) = switch (risk.risk) {
      RiskLevel.high => (scheme.error, l10n.conflictDashboardRiskHigh),
      RiskLevel.medium => (scheme.tertiary, l10n.conflictDashboardRiskMedium),
      RiskLevel.low => (scheme.primary, l10n.conflictDashboardRiskLow),
    };
    return Padding(
      padding: const EdgeInsetsDirectional.only(bottom: LegalHubTheme.spaceSm),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Row(
            children: <Widget>[
              Expanded(child: Text(risk.department, style: text.bodyMedium)),
              Text('${risk.percent}% ($label)', style: text.bodySmall),
            ],
          ),
          const SizedBox(height: LegalHubTheme.space2xs),
          ClipRRect(
            borderRadius: const BorderRadius.all(Radius.circular(3)),
            child: LinearProgressIndicator(
              value: risk.percent / 100,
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

class _InfoCard extends StatelessWidget {
  const _InfoCard({required this.text});

  final String text;

  @override
  Widget build(BuildContext context) {
    final ColorScheme scheme = Theme.of(context).colorScheme;
    return Container(
      padding: const EdgeInsetsDirectional.all(LegalHubTheme.spaceMd),
      decoration: BoxDecoration(
        color: scheme.surfaceContainerHigh,
        borderRadius: const BorderRadius.all(
          Radius.circular(LegalHubTheme.radiusLg),
        ),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Icon(Icons.info_outline, size: 20, color: scheme.onSurfaceVariant),
          const SizedBox(width: LegalHubTheme.spaceSm),
          Expanded(
            child: Text(text, style: Theme.of(context).textTheme.bodySmall),
          ),
        ],
      ),
    );
  }
}

class _VelocityChart extends StatelessWidget {
  const _VelocityChart({required this.points});

  final List<VelocityPoint> points;

  @override
  Widget build(BuildContext context) {
    final ColorScheme scheme = Theme.of(context).colorScheme;
    final TextTheme text = Theme.of(context).textTheme;
    final double maxDays = points.isEmpty
        ? 1
        : points.map((VelocityPoint point) => point.days).reduce(math.max);
    return SizedBox(
      height: 120,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: <Widget>[
          for (final VelocityPoint point in points)
            Expanded(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.end,
                children: <Widget>[
                  Text('${point.days}', style: text.bodySmall),
                  const SizedBox(height: LegalHubTheme.space2xs),
                  Container(
                    height: 70 * (point.days / maxDays),
                    width: 26,
                    decoration: BoxDecoration(
                      color: scheme.primary,
                      borderRadius: const BorderRadius.vertical(
                        top: Radius.circular(4),
                      ),
                    ),
                  ),
                  const SizedBox(height: LegalHubTheme.space2xs),
                  Text(point.quarter, style: text.bodySmall),
                ],
              ),
            ),
        ],
      ),
    );
  }
}

class _PolicyCard extends StatelessWidget {
  const _PolicyCard({required this.text, required this.onReview});

  final String text;
  final VoidCallback onReview;

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l10n = AppLocalizations.of(context);
    final ColorScheme scheme = Theme.of(context).colorScheme;
    return Container(
      padding: const EdgeInsetsDirectional.all(LegalHubTheme.spaceMd),
      decoration: BoxDecoration(
        color: scheme.surfaceContainerLowest,
        borderRadius: const BorderRadius.all(
          Radius.circular(LegalHubTheme.radiusLg),
        ),
        border: Border.all(color: scheme.outlineVariant),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Icon(Icons.policy_outlined, size: 20, color: scheme.primary),
          const SizedBox(width: LegalHubTheme.spaceSm),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Text(
                  l10n.conflictDashboardPolicy,
                  style: Theme.of(context).textTheme.titleSmall,
                ),
                const SizedBox(height: LegalHubTheme.space2xs),
                Text(text, style: Theme.of(context).textTheme.bodySmall),
                Align(
                  alignment: AlignmentDirectional.centerEnd,
                  child: TextButton(
                    onPressed: onReview,
                    child: Text(l10n.conflictDashboardReviewChanges),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
