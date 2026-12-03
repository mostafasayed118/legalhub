import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:legalhub/app/legalhub_theme.dart';
import 'package:legalhub/app/service_locator.dart';
import 'package:legalhub/core/state/view_state.dart';
import 'package:legalhub/features/conflicts/domain/regulatory_filings.dart';
import 'package:legalhub/l10n/app_localizations.dart';
import 'package:legalhub/shared/widgets/widgets.dart';
import 'package:material_ui/material_ui.dart';

import 'regulatory_filings_cubit.dart';

/// The Stitch "Regulatory Filings Dashboard" adapted to mobile: the counters,
/// the agency filter, the sort switch and the filing queue. W3 of the Phase 10
/// gap plan; demo-only.
class RegulatoryFilingsScreen extends StatelessWidget {
  const RegulatoryFilingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider<RegulatoryFilingsCubit>(
      create: (BuildContext context) =>
          RegulatoryFilingsCubit(serviceLocator<RegulatoryFilingsGateway>())
            ..load(),
      child: const _FilingsSurface(),
    );
  }
}

class _FilingsSurface extends StatelessWidget {
  const _FilingsSurface();

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l10n = AppLocalizations.of(context);
    return Scaffold(
      appBar: AppBar(title: Text(l10n.conflictFilingsTitle)),
      body: SafeArea(
        child: BlocBuilder<RegulatoryFilingsCubit, RegulatoryFilingsState>(
          builder: (BuildContext context, RegulatoryFilingsState state) {
            final ViewState<RegulatoryFilings> view = state.view;
            if (view is ViewLoading<RegulatoryFilings>) {
              return const Center(child: CircularProgressIndicator());
            }
            if (view is ViewEmpty<RegulatoryFilings>) {
              return AppCenteredMessage(text: l10n.conflictFilingsTitle);
            }
            if (view is ViewError<RegulatoryFilings> ||
                view is ViewOffline<RegulatoryFilings> ||
                view is ViewUnauthorized<RegulatoryFilings>) {
              return AppCenteredRetry(
                message: l10n.conflictFilingsLoadError,
                retryLabel: l10n.retry,
                onRetry: context.read<RegulatoryFilingsCubit>().load,
              );
            }
            final RegulatoryFilings filings =
                (view as ViewSuccess<RegulatoryFilings>).data;
            final TextTheme text = Theme.of(context).textTheme;
            final ColorScheme scheme = Theme.of(context).colorScheme;
            final List<RegulatoryFiling> entries = state.entries;
            final RegulatoryFilingsCubit cubit = context
                .read<RegulatoryFilingsCubit>();
            return ListView(
              padding: const EdgeInsetsDirectional.all(
                LegalHubTheme.marginMobile,
              ),
              children: <Widget>[
                Text(
                  l10n.conflictFilingsSubtitle,
                  style: text.bodySmall?.copyWith(
                    color: scheme.onSurfaceVariant,
                  ),
                ),
                const SizedBox(height: LegalHubTheme.spaceSm),
                FilledButton.icon(
                  onPressed: () => _demo(context, l10n),
                  icon: const Icon(Icons.add),
                  label: Text(l10n.conflictFilingsNew),
                ),
                const SizedBox(height: LegalHubTheme.spaceMd),
                IntrinsicHeight(
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: <Widget>[
                      Expanded(
                        child: _KpiCard(
                          label: l10n.conflictFilingsPending,
                          value: _formatted(filings.pending),
                          icon: Icons.pending_actions_outlined,
                        ),
                      ),
                      const SizedBox(width: LegalHubTheme.spaceSm),
                      Expanded(
                        child: _KpiCard(
                          label: l10n.conflictFilingsActionRequired,
                          value: _formatted(filings.actionRequired),
                          icon: Icons.flag_outlined,
                        ),
                      ),
                      const SizedBox(width: LegalHubTheme.spaceSm),
                      Expanded(
                        child: _KpiCard(
                          label: l10n.conflictFilingsCompleted,
                          value: _formatted(filings.completedMonthly),
                          icon: Icons.check_circle_outline,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: LegalHubTheme.spaceMd),
                Wrap(
                  spacing: LegalHubTheme.spaceXs,
                  runSpacing: LegalHubTheme.spaceXs,
                  children: <Widget>[
                    FilterChip(
                      label: Text(l10n.conflictFilingsAllAgencies),
                      selected: state.agency == null,
                      onSelected: (_) => cubit.setAgency(null),
                    ),
                    for (final String agency in const <String>[
                      'SEC',
                      'FINRA',
                      'AML/KYC',
                      'GDPR',
                    ])
                      FilterChip(
                        label: Text(agency),
                        selected: state.agency == agency,
                        onSelected: (bool selected) =>
                            cubit.setAgency(selected ? agency : null),
                      ),
                  ],
                ),
                const SizedBox(height: LegalHubTheme.spaceSm),
                Wrap(
                  spacing: LegalHubTheme.spaceXs,
                  children: <Widget>[
                    ChoiceChip(
                      label: Text(l10n.conflictFilingsLatest),
                      selected: state.sort == FilingsSort.latest,
                      onSelected: (_) => cubit.setSort(FilingsSort.latest),
                    ),
                    ChoiceChip(
                      label: Text(l10n.conflictFilingsDueSoonest),
                      selected: state.sort == FilingsSort.dueSoonest,
                      onSelected: (_) => cubit.setSort(FilingsSort.dueSoonest),
                    ),
                    ChoiceChip(
                      label: Text(l10n.conflictFilingsUrgent),
                      selected: state.sort == FilingsSort.urgentOnly,
                      onSelected: (_) => cubit.setSort(FilingsSort.urgentOnly),
                    ),
                  ],
                ),
                const SizedBox(height: LegalHubTheme.spaceMd),
                for (final RegulatoryFiling filing in entries)
                  Padding(
                    padding: const EdgeInsetsDirectional.only(
                      bottom: LegalHubTheme.spaceSm,
                    ),
                    child: _FilingCard(filing: filing),
                  ),
                if (entries.isEmpty)
                  Padding(
                    padding: const EdgeInsetsDirectional.only(
                      top: LegalHubTheme.spaceSm,
                    ),
                    child: Text(
                      l10n.conflictFilingsEmpty,
                      style: text.bodySmall?.copyWith(
                        color: scheme.onSurfaceVariant,
                      ),
                    ),
                  ),
                const SizedBox(height: LegalHubTheme.spaceXs),
                Row(
                  children: <Widget>[
                    Expanded(
                      child: Text(
                        l10n.conflictFilingsShowing(
                          entries.length,
                          filings.totalCount,
                        ),
                        style: text.bodySmall?.copyWith(
                          color: scheme.onSurfaceVariant,
                        ),
                      ),
                    ),
                    IconButton(
                      onPressed: () => _demo(context, l10n),
                      icon: const Icon(Icons.chevron_left),
                      tooltip: l10n.conflictFilingsPrevious,
                    ),
                    IconButton(
                      onPressed: () => _demo(context, l10n),
                      icon: const Icon(Icons.chevron_right),
                      tooltip: l10n.conflictFilingsNext,
                    ),
                  ],
                ),
              ],
            );
          },
        ),
      ),
    );
  }

  String _formatted(int value) =>
      value < 10 ? value.toString().padLeft(2, '0') : value.toString();

  void _demo(BuildContext context, AppLocalizations l10n) {
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text(l10n.conflictFilingsDemo)));
  }
}

class _KpiCard extends StatelessWidget {
  const _KpiCard({
    required this.label,
    required this.value,
    required this.icon,
  });

  final String label;
  final String value;
  final IconData icon;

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
          Text(value, style: text.headlineSmall),
          Text(
            label,
            style: text.bodySmall?.copyWith(color: scheme.onSurfaceVariant),
          ),
        ],
      ),
    );
  }
}

class _FilingCard extends StatelessWidget {
  const _FilingCard({required this.filing});

  final RegulatoryFiling filing;

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l10n = AppLocalizations.of(context);
    final ColorScheme scheme = Theme.of(context).colorScheme;
    final TextTheme text = Theme.of(context).textTheme;
    final (
      String label,
      Color background,
      Color foreground,
    ) = switch (filing.status) {
      FilingStatus.flagged => (
        l10n.conflictFilingsFlagged,
        scheme.errorContainer,
        scheme.onErrorContainer,
      ),
      FilingStatus.inProgress => (
        l10n.conflictFilingsInProgress,
        scheme.tertiaryContainer,
        scheme.onTertiaryContainer,
      ),
      FilingStatus.submitted => (
        l10n.conflictFilingsSubmitted,
        scheme.primaryContainer,
        scheme.onPrimaryContainer,
      ),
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
              Expanded(
                child: Text(
                  '${filing.id} · ${filing.agency}',
                  style: text.bodySmall?.copyWith(
                    color: scheme.onSurfaceVariant,
                  ),
                ),
              ),
              LabelChip(
                label: label,
                background: background,
                foreground: foreground,
              ),
              IconButton(
                onPressed: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text(l10n.conflictFilingsDemo)),
                  );
                },
                icon: const Icon(Icons.more_vert),
                tooltip: l10n.conflictFilingsMore,
              ),
            ],
          ),
          Text(filing.description, style: text.bodyMedium),
          const SizedBox(height: LegalHubTheme.space2xs),
          Text(
            '${l10n.conflictFilingsDue}: ${filing.due}',
            style: text.bodySmall?.copyWith(color: scheme.onSurfaceVariant),
          ),
        ],
      ),
    );
  }
}
