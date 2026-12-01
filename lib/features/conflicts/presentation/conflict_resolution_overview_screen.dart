import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:legalhub/app/legalhub_theme.dart';
import 'package:legalhub/app/router.dart';
import 'package:legalhub/app/service_locator.dart';
import 'package:legalhub/core/state/view_state.dart';
import 'package:legalhub/features/conflicts/domain/conflict_resolution.dart';
import 'package:legalhub/l10n/app_localizations.dart';
import 'package:legalhub/shared/widgets/widgets.dart';
import 'package:material_ui/material_ui.dart';

import 'conflict_resolution_cubit.dart';

/// The Stitch "Conflict Resolution Overview" surface (W1 of the Phase 10 gap
/// plan): three KPIs, the resolution queue, and the recent resolution history.
/// Demo-only; ticket actions that need a server surface render the demo note.
class ConflictResolutionOverviewScreen extends StatelessWidget {
  const ConflictResolutionOverviewScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider<ConflictResolutionCubit>(
      create: (BuildContext context) =>
          ConflictResolutionCubit(serviceLocator<ConflictResolutionGateway>())
            ..load(),
      child: const _ResolutionSurface(),
    );
  }
}

class _ResolutionSurface extends StatelessWidget {
  const _ResolutionSurface();

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l10n = AppLocalizations.of(context);
    return Scaffold(
      appBar: AppBar(title: Text(l10n.conflictResolutionTitle)),
      body: SafeArea(
        child: BlocBuilder<ConflictResolutionCubit, ConflictResolutionState>(
          builder: (BuildContext context, ConflictResolutionState state) {
            final ViewState<ConflictResolutionOverview> view = state.view;
            if (view is ViewLoading<ConflictResolutionOverview>) {
              return const Center(child: CircularProgressIndicator());
            }
            if (view is ViewEmpty<ConflictResolutionOverview>) {
              return AppCenteredMessage(text: l10n.conflictResolutionQueue);
            }
            if (view is ViewError<ConflictResolutionOverview> ||
                view is ViewOffline<ConflictResolutionOverview> ||
                view is ViewUnauthorized<ConflictResolutionOverview>) {
              return AppCenteredRetry(
                message: l10n.conflictResolutionLoadError,
                retryLabel: l10n.retry,
                onRetry: context.read<ConflictResolutionCubit>().load,
              );
            }
            final ConflictResolutionOverview overview =
                (view as ViewSuccess<ConflictResolutionOverview>).data;
            return ListView(
              padding: const EdgeInsetsDirectional.all(
                LegalHubTheme.marginMobile,
              ),
              children: <Widget>[
                FilledButton.icon(
                  onPressed: () => context.push(AppRoutes.conflictsCheck),
                  icon: const Icon(Icons.search),
                  label: Text(l10n.conflictResolutionNewSearch),
                ),
                const SizedBox(height: LegalHubTheme.spaceXs),
                OutlinedButton.icon(
                  onPressed: () => context.push(AppRoutes.conflictsDashboard),
                  icon: const Icon(Icons.dashboard_outlined),
                  label: Text(l10n.conflictDashboardTitle),
                ),
                const SizedBox(height: LegalHubTheme.spaceMd),
                _KpiCard(
                  icon: Icons.warning_amber_outlined,
                  tone: Theme.of(context).colorScheme.error,
                  count: overview.highRisk,
                  title: l10n.conflictResolutionHighRisk,
                  body: l10n.conflictResolutionHighRiskBody,
                ),
                const SizedBox(height: LegalHubTheme.spaceSm),
                _KpiCard(
                  icon: Icons.error_outline,
                  tone: Theme.of(context).colorScheme.tertiary,
                  count: overview.activeInvestigations,
                  title: l10n.conflictResolutionInvestigations,
                  body: l10n.conflictResolutionInvestigationsBody,
                ),
                const SizedBox(height: LegalHubTheme.spaceSm),
                _KpiCard(
                  icon: Icons.check_circle_outline,
                  tone: Theme.of(context).colorScheme.primary,
                  count: overview.administrativeClearance,
                  title: l10n.conflictResolutionClearance,
                  body: l10n.conflictResolutionClearanceBody,
                ),
                const SizedBox(height: LegalHubTheme.spaceLg),
                Text(
                  l10n.conflictResolutionQueue,
                  style: Theme.of(context).textTheme.titleMedium,
                ),
                const SizedBox(height: LegalHubTheme.spaceSm),
                for (final ConflictResolutionItem item in overview.queue) ...[
                  _QueueCard(
                    item: item,
                    onInitiateWaiver: () =>
                        context.push(AppRoutes.conflictsWaiverRequest),
                    onAction: () => _demoAction(context, l10n),
                    onDetails: () => _showDetails(context, l10n, item),
                  ),
                  const SizedBox(height: LegalHubTheme.spaceSm),
                ],
                const SizedBox(height: LegalHubTheme.spaceSm),
                Text(
                  l10n.conflictResolutionHistory,
                  style: Theme.of(context).textTheme.titleMedium,
                ),
                const SizedBox(height: LegalHubTheme.spaceSm),
                for (final ResolutionHistoryEntry entry in overview.history)
                  _HistoryRow(entry: entry),
                TextButton(
                  onPressed: () => _demoAction(context, l10n),
                  child: Text(l10n.conflictResolutionViewArchive),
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
    ).showSnackBar(SnackBar(content: Text(l10n.conflictResolutionActionDemo)));
  }

  void _showDetails(
    BuildContext context,
    AppLocalizations l10n,
    ConflictResolutionItem item,
  ) {
    showModalBottomSheet<void>(
      context: context,
      showDragHandle: true,
      builder: (BuildContext sheetContext) {
        final TextTheme text = Theme.of(sheetContext).textTheme;
        final ColorScheme scheme = Theme.of(sheetContext).colorScheme;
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
                const SizedBox(height: LegalHubTheme.spaceSm),
                Text(item.summary, style: text.bodyMedium),
                const SizedBox(height: LegalHubTheme.spaceMd),
                _DetailLine(
                  label: l10n.conflictResolutionAssignedTo,
                  value: item.assignedTo,
                ),
                if (item.deadline != null)
                  _DetailLine(
                    label: l10n.conflictResolutionDeadline,
                    value: item.deadline!,
                  ),
                if (item.materiality != null)
                  _DetailLine(
                    label: l10n.conflictResolutionMateriality,
                    value: item.materiality!,
                  ),
                if (item.statusNote != null)
                  _DetailLine(
                    label: l10n.conflictResolutionStatus,
                    value: item.statusNote!,
                  ),
                if (item.riskLevel != null)
                  _DetailLine(
                    label: l10n.conflictResolutionRisk,
                    value: item.riskLevel!,
                  ),
                const SizedBox(height: LegalHubTheme.spaceSm),
                Text(
                  l10n.conflictResolutionActionDemo,
                  style: text.bodySmall?.copyWith(
                    color: scheme.onSurfaceVariant,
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
    required this.icon,
    required this.tone,
    required this.count,
    required this.title,
    required this.body,
  });

  final IconData icon;
  final Color tone;
  final int count;
  final String title;
  final String body;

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
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Icon(icon, size: 22, color: tone),
          const SizedBox(width: LegalHubTheme.spaceSm),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Row(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: <Widget>[
                    Text(
                      count.toString().padLeft(2, '0'),
                      style: text.headlineSmall,
                    ),
                    const SizedBox(width: LegalHubTheme.spaceSm),
                    Expanded(child: Text(title, style: text.titleSmall)),
                  ],
                ),
                const SizedBox(height: LegalHubTheme.space2xs),
                Text(
                  body,
                  style: text.bodySmall?.copyWith(
                    color: scheme.onSurfaceVariant,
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

class _QueueCard extends StatelessWidget {
  const _QueueCard({
    required this.item,
    required this.onInitiateWaiver,
    required this.onAction,
    required this.onDetails,
  });

  final ConflictResolutionItem item;
  final VoidCallback onInitiateWaiver;
  final VoidCallback onAction;
  final VoidCallback onDetails;

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l10n = AppLocalizations.of(context);
    final ColorScheme scheme = Theme.of(context).colorScheme;
    final TextTheme text = Theme.of(context).textTheme;
    final (
      String label,
      Color background,
      Color foreground,
    ) = switch (item.priority) {
      ResolutionPriority.needsWaiver => (
        l10n.conflictResolutionPriorityNeedsWaiver,
        scheme.errorContainer,
        scheme.onErrorContainer,
      ),
      ResolutionPriority.investigationRequired => (
        l10n.conflictResolutionPriorityInvestigation,
        scheme.tertiaryContainer,
        scheme.onTertiaryContainer,
      ),
      ResolutionPriority.ethicalWallPending => (
        l10n.conflictResolutionPriorityEthicalWall,
        scheme.secondaryContainer,
        scheme.onSecondaryContainer,
      ),
    };
    final String actionLabel = switch (item.priority) {
      ResolutionPriority.needsWaiver => l10n.conflictResolutionInitiateWaiver,
      ResolutionPriority.investigationRequired =>
        l10n.conflictResolutionAssignInvestigator,
      ResolutionPriority.ethicalWallPending =>
        l10n.conflictResolutionMarkCleared,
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
                label: label,
                background: background,
                foreground: foreground,
              ),
            ],
          ),
          const SizedBox(height: LegalHubTheme.spaceXs),
          Text(
            item.summary,
            style: text.bodySmall?.copyWith(color: scheme.onSurfaceVariant),
          ),
          const SizedBox(height: LegalHubTheme.spaceSm),
          _DetailLine(
            label: l10n.conflictResolutionAssignedTo,
            value: item.assignedTo,
          ),
          if (item.deadline != null)
            _DetailLine(
              label: l10n.conflictResolutionDeadline,
              value: item.deadline!,
            ),
          if (item.materiality != null)
            _DetailLine(
              label: l10n.conflictResolutionMateriality,
              value: item.materiality!,
            ),
          if (item.statusNote != null)
            _DetailLine(
              label: l10n.conflictResolutionStatus,
              value: item.statusNote!,
            ),
          if (item.riskLevel != null)
            _DetailLine(
              label: l10n.conflictResolutionRisk,
              value: item.riskLevel!,
            ),
          const SizedBox(height: LegalHubTheme.spaceSm),
          Wrap(
            spacing: LegalHubTheme.spaceSm,
            runSpacing: LegalHubTheme.spaceXs,
            children: <Widget>[
              FilledButton.tonal(
                onPressed: item.priority == ResolutionPriority.needsWaiver
                    ? onInitiateWaiver
                    : onAction,
                child: Text(actionLabel),
              ),
              TextButton(
                onPressed: onDetails,
                child: Text(l10n.conflictResolutionDetails),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _HistoryRow extends StatelessWidget {
  const _HistoryRow({required this.entry});

  final ResolutionHistoryEntry entry;

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l10n = AppLocalizations.of(context);
    final ColorScheme scheme = Theme.of(context).colorScheme;
    final TextTheme text = Theme.of(context).textTheme;
    final String statusLabel = switch (entry.status) {
      ResolutionHistoryStatus.cleared => l10n.conflictResolutionClearedAgo,
      ResolutionHistoryStatus.wallActive => l10n.conflictResolutionWallAgo,
      ResolutionHistoryStatus.withdrawn => l10n.conflictResolutionWithdrawnAgo,
    };
    return Padding(
      padding: const EdgeInsetsDirectional.only(bottom: LegalHubTheme.spaceSm),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Icon(
            switch (entry.status) {
              ResolutionHistoryStatus.cleared => Icons.check_circle_outline,
              ResolutionHistoryStatus.wallActive => Icons.shield_outlined,
              ResolutionHistoryStatus.withdrawn => Icons.cancel_outlined,
            },
            size: 20,
            color: scheme.primary,
          ),
          const SizedBox(width: LegalHubTheme.spaceSm),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Text(entry.title, style: text.bodyMedium),
                Text(
                  statusLabel,
                  style: text.bodySmall?.copyWith(
                    color: scheme.onSurfaceVariant,
                  ),
                ),
                const SizedBox(height: LegalHubTheme.space2xs),
                Text(
                  entry.detail,
                  style: text.bodySmall?.copyWith(
                    color: scheme.onSurfaceVariant,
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

class _DetailLine extends StatelessWidget {
  const _DetailLine({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    final TextTheme text = Theme.of(context).textTheme;
    final ColorScheme scheme = Theme.of(context).colorScheme;
    return Padding(
      padding: const EdgeInsetsDirectional.only(top: LegalHubTheme.space2xs),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          SizedBox(
            width: 132,
            child: Text(
              label,
              style: text.bodySmall?.copyWith(color: scheme.onSurfaceVariant),
            ),
          ),
          Expanded(child: Text(value, style: text.bodyMedium)),
        ],
      ),
    );
  }
}
