import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:legalhub/app/legalhub_theme.dart';
import 'package:legalhub/app/router.dart';
import 'package:legalhub/app/service_locator.dart';
import 'package:legalhub/core/state/view_state.dart';
import 'package:legalhub/features/conflicts/domain/citation_manager.dart';
import 'package:legalhub/l10n/app_localizations.dart';
import 'package:legalhub/shared/widgets/widgets.dart';
import 'package:material_ui/material_ui.dart';

import 'citation_manager_cubit.dart';

/// The Stitch "Citation Manager" adapted to mobile: the matter's citations
/// grouped by court level, with functional search/authority/signal filters and
/// the demo export/add/view actions. W2 of the Phase 10 gap plan.
class CitationManagerScreen extends StatelessWidget {
  const CitationManagerScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider<CitationManagerCubit>(
      create: (BuildContext context) =>
          CitationManagerCubit(serviceLocator<CitationManagerGateway>())
            ..load(),
      child: const _CitationSurface(),
    );
  }
}

class _CitationSurface extends StatefulWidget {
  const _CitationSurface();

  @override
  State<_CitationSurface> createState() => _CitationSurfaceState();
}

class _CitationSurfaceState extends State<_CitationSurface> {
  final TextEditingController _query = TextEditingController();

  @override
  void dispose() {
    _query.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l10n = AppLocalizations.of(context);
    return Scaffold(
      appBar: AppBar(title: Text(l10n.conflictCitationTitle)),
      body: SafeArea(
        child: BlocBuilder<CitationManagerCubit, CitationManagerState>(
          builder: (BuildContext context, CitationManagerState state) {
            final ViewState<CitationManager> view = state.view;
            if (view is ViewLoading<CitationManager>) {
              return const Center(child: CircularProgressIndicator());
            }
            if (view is ViewEmpty<CitationManager>) {
              return AppCenteredMessage(text: l10n.conflictCitationTitle);
            }
            if (view is ViewError<CitationManager> ||
                view is ViewOffline<CitationManager> ||
                view is ViewUnauthorized<CitationManager>) {
              return AppCenteredRetry(
                message: l10n.conflictCitationLoadError,
                retryLabel: l10n.retry,
                onRetry: context.read<CitationManagerCubit>().load,
              );
            }
            final CitationManager manager =
                (view as ViewSuccess<CitationManager>).data;
            final List<CitationEntry> entries = state.entries;
            final TextTheme text = Theme.of(context).textTheme;
            final ColorScheme scheme = Theme.of(context).colorScheme;
            return ListView(
              padding: const EdgeInsetsDirectional.all(
                LegalHubTheme.marginMobile,
              ),
              children: <Widget>[
                Align(
                  alignment: AlignmentDirectional.centerStart,
                  child: LabelChip(
                    label: manager.matterName,
                    background: scheme.tertiaryContainer,
                    foreground: scheme.onTertiaryContainer,
                  ),
                ),
                const SizedBox(height: LegalHubTheme.spaceSm),
                Row(
                  children: <Widget>[
                    Expanded(
                      child: OutlinedButton.icon(
                        onPressed: () => _demo(context, l10n),
                        icon: const Icon(Icons.download_outlined),
                        label: Text(l10n.conflictCitationExport),
                      ),
                    ),
                    const SizedBox(width: LegalHubTheme.spaceSm),
                    Expanded(
                      child: FilledButton.tonalIcon(
                        onPressed: () => _demo(context, l10n),
                        icon: const Icon(Icons.add),
                        label: Text(l10n.conflictCitationAdd),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: LegalHubTheme.spaceXs),
                OutlinedButton.icon(
                  onPressed: () => context.push(AppRoutes.conflictsDraft),
                  icon: const Icon(Icons.edit_document),
                  label: Text(l10n.conflictDraftTitle),
                ),
                const SizedBox(height: LegalHubTheme.spaceMd),
                TextField(
                  controller: _query,
                  decoration: InputDecoration(
                    hintText: l10n.conflictCitationSearchHint,
                    prefixIcon: const Icon(Icons.search),
                    border: const OutlineInputBorder(),
                  ),
                  onChanged: context.read<CitationManagerCubit>().search,
                ),
                const SizedBox(height: LegalHubTheme.spaceSm),
                AppFilterChips<CitationAuthority>(
                  values: CitationAuthority.values,
                  selected: state.authority,
                  allLabel: l10n.conflictCitationAllAuthority,
                  labelOf: (CitationAuthority authority) =>
                      _authorityLabel(l10n, authority),
                  onSelected: context.read<CitationManagerCubit>().setAuthority,
                ),
                const SizedBox(height: LegalHubTheme.spaceXs),
                AppFilterChips<CitationSignal>(
                  values: CitationSignal.values,
                  selected: state.signal,
                  allLabel: l10n.conflictCitationAllSignals,
                  labelOf: (CitationSignal signal) =>
                      _signalLabel(l10n, signal),
                  onSelected: context.read<CitationManagerCubit>().setSignal,
                ),
                const SizedBox(height: LegalHubTheme.spaceMd),
                if (entries.isEmpty)
                  AppCenteredMessage(text: l10n.conflictCitationNoResults)
                else
                  for (final CitationAuthority authority
                      in CitationAuthority.values)
                    ..._buildGroup(context, l10n, authority, entries),
                const SizedBox(height: LegalHubTheme.spaceSm),
                Text(
                  l10n.conflictCitationShowing(
                    entries.length,
                    state.total,
                    manager.matterName,
                  ),
                  style: text.bodySmall?.copyWith(
                    color: scheme.onSurfaceVariant,
                  ),
                ),
                const SizedBox(height: LegalHubTheme.spaceSm),
                Wrap(
                  spacing: LegalHubTheme.spaceSm,
                  children: <Widget>[
                    TextButton(
                      onPressed: () => _demo(context, l10n),
                      child: Text(l10n.conflictResearchHistory),
                    ),
                    TextButton(
                      onPressed: () => _demo(context, l10n),
                      child: Text(l10n.conflictResearchSavedItems),
                    ),
                    TextButton(
                      onPressed: () => _demo(context, l10n),
                      child: Text(l10n.conflictResearchProjects),
                    ),
                    TextButton(
                      onPressed: () => _demo(context, l10n),
                      child: Text(l10n.conflictResearchDrafts),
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

  List<Widget> _buildGroup(
    BuildContext context,
    AppLocalizations l10n,
    CitationAuthority authority,
    List<CitationEntry> entries,
  ) {
    final List<CitationEntry> group = entries
        .where((CitationEntry entry) => entry.authority == authority)
        .toList(growable: false);
    if (group.isEmpty) {
      return const <Widget>[];
    }
    final TextTheme text = Theme.of(context).textTheme;
    return <Widget>[
      const SizedBox(height: LegalHubTheme.spaceSm),
      Row(
        children: <Widget>[
          Expanded(
            child: Text(
              _authorityLabel(l10n, authority),
              style: text.titleSmall,
            ),
          ),
          LabelChip(
            label: l10n.conflictCitationEntries(group.length),
            background: Theme.of(context).colorScheme.surfaceContainerHigh,
            foreground: Theme.of(context).colorScheme.onSurfaceVariant,
          ),
        ],
      ),
      const SizedBox(height: LegalHubTheme.spaceXs),
      for (final CitationEntry entry in group)
        Padding(
          padding: const EdgeInsetsDirectional.only(
            bottom: LegalHubTheme.spaceXs,
          ),
          child: _CitationRow(entry: entry),
        ),
    ];
  }

  static String _authorityLabel(
    AppLocalizations l10n,
    CitationAuthority authority,
  ) {
    return switch (authority) {
      CitationAuthority.supreme => l10n.conflictCitationSupreme,
      CitationAuthority.appellate => l10n.conflictCitationAppellate,
      CitationAuthority.district => l10n.conflictCitationDistrict,
    };
  }

  static String _signalLabel(AppLocalizations l10n, CitationSignal signal) {
    return switch (signal) {
      CitationSignal.positive => l10n.conflictCitationPositive,
      CitationSignal.warning => l10n.conflictCitationWarning,
      CitationSignal.negative => l10n.conflictCitationNegative,
    };
  }

  void _demo(BuildContext context, AppLocalizations l10n) {
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text(l10n.conflictCitationDemo)));
  }
}

class _CitationRow extends StatelessWidget {
  const _CitationRow({required this.entry});

  final CitationEntry entry;

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l10n = AppLocalizations.of(context);
    final ColorScheme scheme = Theme.of(context).colorScheme;
    final TextTheme text = Theme.of(context).textTheme;
    final (IconData icon, Color tone) = switch (entry.signal) {
      CitationSignal.positive => (Icons.check_circle_outline, scheme.primary),
      CitationSignal.warning => (Icons.warning_amber_outlined, scheme.tertiary),
      CitationSignal.negative => (Icons.cancel_outlined, scheme.error),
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
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              Icon(icon, size: 20, color: tone),
              const SizedBox(width: LegalHubTheme.spaceSm),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    Text(entry.caseName, style: text.bodyMedium),
                    Text(
                      entry.citation,
                      style: text.bodySmall?.copyWith(
                        color: scheme.onSurfaceVariant,
                      ),
                    ),
                    Text(
                      entry.dateLabel,
                      style: text.bodySmall?.copyWith(
                        color: scheme.onSurfaceVariant,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          Align(
            alignment: AlignmentDirectional.centerEnd,
            child: TextButton(
              onPressed: () => _demo(context, l10n),
              child: Text(l10n.conflictCitationViewText),
            ),
          ),
        ],
      ),
    );
  }

  void _demo(BuildContext context, AppLocalizations l10n) {
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text(l10n.conflictCitationDemo)));
  }
}
