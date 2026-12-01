import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:legalhub/app/legalhub_theme.dart';
import 'package:legalhub/app/router.dart';
import 'package:legalhub/app/service_locator.dart';
import 'package:legalhub/core/state/view_state.dart';
import 'package:legalhub/features/conflicts/domain/statutory_research.dart';
import 'package:legalhub/l10n/app_localizations.dart';
import 'package:legalhub/shared/widgets/widgets.dart';
import 'package:material_ui/material_ui.dart';

import 'statutory_research_cubit.dart';

/// The Stitch "Statutory Research Browser" adapted to mobile: a functional
/// search over the demo case-law set, display-only source/jurisdiction facets,
/// the result cards and the demo actions. W2 of the Phase 10 gap plan.
class StatutoryResearchScreen extends StatelessWidget {
  const StatutoryResearchScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider<StatutoryResearchCubit>(
      create: (BuildContext context) =>
          StatutoryResearchCubit(serviceLocator<StatutoryResearchGateway>())
            ..load(),
      child: const _ResearchSurface(),
    );
  }
}

class _ResearchSurface extends StatefulWidget {
  const _ResearchSurface();

  @override
  State<_ResearchSurface> createState() => _ResearchSurfaceState();
}

class _ResearchSurfaceState extends State<_ResearchSurface> {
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
      appBar: AppBar(title: Text(l10n.conflictResearchTitle)),
      body: SafeArea(
        child: BlocBuilder<StatutoryResearchCubit, StatutoryResearchState>(
          builder: (BuildContext context, StatutoryResearchState state) {
            final ViewState<StatutoryResearch> view = state.view;
            if (view is ViewLoading<StatutoryResearch>) {
              return const Center(child: CircularProgressIndicator());
            }
            if (view is ViewEmpty<StatutoryResearch>) {
              return AppCenteredMessage(text: l10n.conflictResearchNoResults);
            }
            if (view is ViewError<StatutoryResearch> ||
                view is ViewOffline<StatutoryResearch> ||
                view is ViewUnauthorized<StatutoryResearch>) {
              return AppCenteredRetry(
                message: l10n.conflictResearchLoadError,
                retryLabel: l10n.retry,
                onRetry: context.read<StatutoryResearchCubit>().load,
              );
            }
            final StatutoryResearch research =
                (view as ViewSuccess<StatutoryResearch>).data;
            final List<ResearchResult> results = state.results;
            final TextTheme text = Theme.of(context).textTheme;
            final ColorScheme scheme = Theme.of(context).colorScheme;
            return ListView(
              padding: const EdgeInsetsDirectional.all(
                LegalHubTheme.marginMobile,
              ),
              children: <Widget>[
                Text(l10n.conflictResearchSubtitle, style: text.bodyMedium),
                const SizedBox(height: LegalHubTheme.spaceSm),
                Row(
                  children: <Widget>[
                    Expanded(
                      child: OutlinedButton.icon(
                        onPressed: () => _demo(context, l10n),
                        icon: const Icon(Icons.download_outlined),
                        label: Text(l10n.conflictResearchExport),
                      ),
                    ),
                    const SizedBox(width: LegalHubTheme.spaceSm),
                    Expanded(
                      child: OutlinedButton.icon(
                        onPressed: () => _demo(context, l10n),
                        icon: const Icon(Icons.bookmark_border),
                        label: Text(l10n.conflictResearchSaved),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: LegalHubTheme.spaceXs),
                OutlinedButton.icon(
                  onPressed: () => context.push(AppRoutes.conflictsCitations),
                  icon: const Icon(Icons.bookmarks_outlined),
                  label: Text(l10n.conflictCitationTitle),
                ),
                const SizedBox(height: LegalHubTheme.spaceMd),
                TextField(
                  controller: _query,
                  decoration: InputDecoration(
                    hintText: l10n.conflictResearchSearchHint,
                    prefixIcon: const Icon(Icons.search),
                    border: const OutlineInputBorder(),
                  ),
                  onChanged: context.read<StatutoryResearchCubit>().search,
                ),
                const SizedBox(height: LegalHubTheme.spaceMd),
                Wrap(
                  spacing: LegalHubTheme.spaceSm,
                  runSpacing: LegalHubTheme.spaceXs,
                  children: <Widget>[
                    Chip(label: Text(l10n.conflictResearchFederal)),
                    Chip(label: Text(l10n.conflictResearchState)),
                    Chip(label: Text(l10n.conflictResearchSecondary)),
                  ],
                ),
                const SizedBox(height: LegalHubTheme.spaceSm),
                Text(
                  '${l10n.conflictResearchDateRange}: '
                  '${l10n.conflictResearchLast12}',
                  style: text.bodySmall?.copyWith(
                    color: scheme.onSurfaceVariant,
                  ),
                ),
                const SizedBox(height: LegalHubTheme.spaceMd),
                Text(l10n.conflictResearchJurisdiction, style: text.titleSmall),
                const SizedBox(height: LegalHubTheme.spaceXs),
                for (final JurisdictionFacet facet in research.jurisdictions)
                  Padding(
                    padding: const EdgeInsetsDirectional.only(
                      bottom: LegalHubTheme.space2xs,
                    ),
                    child: Row(
                      children: <Widget>[
                        Expanded(
                          child: Text(facet.label, style: text.bodyMedium),
                        ),
                        Text('${facet.count}', style: text.bodySmall),
                      ],
                    ),
                  ),
                const SizedBox(height: LegalHubTheme.spaceMd),
                if (results.isEmpty)
                  AppCenteredMessage(text: l10n.conflictResearchNoResults)
                else
                  for (final ResearchResult result in results)
                    Padding(
                      padding: const EdgeInsetsDirectional.only(
                        bottom: LegalHubTheme.spaceSm,
                      ),
                      child: _ResultCard(result: result),
                    ),
                if (results.isNotEmpty) ...<Widget>[
                  Text(
                    l10n.conflictResearchPage(1, 12),
                    textAlign: TextAlign.center,
                    style: text.bodySmall?.copyWith(
                      color: scheme.onSurfaceVariant,
                    ),
                  ),
                  const SizedBox(height: LegalHubTheme.spaceSm),
                ],
                FilledButton.tonalIcon(
                  onPressed: () => _demo(context, l10n),
                  icon: const Icon(Icons.auto_awesome),
                  label: Text(l10n.conflictResearchSummarize),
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

  void _demo(BuildContext context, AppLocalizations l10n) {
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text(l10n.conflictResearchDemo)));
  }
}

class _ResultCard extends StatelessWidget {
  const _ResultCard({required this.result});

  final ResearchResult result;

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
              Expanded(child: Text(result.caseName, style: text.titleSmall)),
              const SizedBox(width: LegalHubTheme.spaceSm),
              LabelChip(
                label: l10n.conflictResearchMatch(result.matchPercent),
                background: scheme.secondaryContainer,
                foreground: scheme.onSecondaryContainer,
              ),
            ],
          ),
          const SizedBox(height: LegalHubTheme.space2xs),
          Text(
            '${result.citation} • ${result.court}',
            style: text.bodySmall?.copyWith(color: scheme.onSurfaceVariant),
          ),
          const SizedBox(height: LegalHubTheme.spaceXs),
          Text(result.quote, style: text.bodySmall),
        ],
      ),
    );
  }
}
