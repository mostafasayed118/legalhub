import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:legalhub/app/legalhub_theme.dart';
import 'package:legalhub/app/router.dart';
import 'package:legalhub/app/service_locator.dart';
import 'package:legalhub/core/state/view_state.dart';
import 'package:legalhub/features/conflicts/domain/legal_draft.dart';
import 'package:legalhub/l10n/app_localizations.dart';
import 'package:legalhub/shared/widgets/widgets.dart';
import 'package:material_ui/material_ui.dart';

import 'legal_draft_cubit.dart';

/// The Stitch "Legal Draft Workspace" adapted to mobile: the filing preview,
/// the drafting field, the word/sync status and the AI citation suggestions.
/// W2 of the Phase 10 gap plan; demo-only.
class LegalDraftScreen extends StatelessWidget {
  const LegalDraftScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider<LegalDraftCubit>(
      create: (BuildContext context) =>
          LegalDraftCubit(serviceLocator<LegalDraftGateway>())..load(),
      child: const _DraftSurface(),
    );
  }
}

class _DraftSurface extends StatelessWidget {
  const _DraftSurface();

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l10n = AppLocalizations.of(context);
    return Scaffold(
      appBar: AppBar(title: Text(l10n.conflictDraftTitle)),
      body: SafeArea(
        child: BlocBuilder<LegalDraftCubit, LegalDraftState>(
          builder: (BuildContext context, LegalDraftState state) {
            final ViewState<LegalDraft> view = state.view;
            if (view is ViewLoading<LegalDraft>) {
              return const Center(child: CircularProgressIndicator());
            }
            if (view is ViewEmpty<LegalDraft>) {
              return AppCenteredMessage(text: l10n.conflictDraftTitle);
            }
            if (view is ViewError<LegalDraft> ||
                view is ViewOffline<LegalDraft> ||
                view is ViewUnauthorized<LegalDraft>) {
              return AppCenteredRetry(
                message: l10n.conflictDraftLoadError,
                retryLabel: l10n.retry,
                onRetry: context.read<LegalDraftCubit>().load,
              );
            }
            final LegalDraft draft = (view as ViewSuccess<LegalDraft>).data;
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
                    label: draft.project,
                    background: scheme.tertiaryContainer,
                    foreground: scheme.onTertiaryContainer,
                  ),
                ),
                const SizedBox(height: LegalHubTheme.spaceXs),
                Text(draft.heading, style: text.titleMedium),
                const SizedBox(height: LegalHubTheme.spaceSm),
                Row(
                  children: <Widget>[
                    Expanded(
                      child: OutlinedButton.icon(
                        onPressed: () => _demo(context, l10n),
                        icon: const Icon(Icons.rule),
                        label: Text(l10n.conflictDraftCheck),
                      ),
                    ),
                    const SizedBox(width: LegalHubTheme.spaceSm),
                    Expanded(
                      child: FilledButton.tonalIcon(
                        onPressed: () => _demo(context, l10n),
                        icon: const Icon(Icons.save_outlined),
                        label: Text(l10n.conflictDraftSave),
                      ),
                    ),
                  ],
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
                      Text(draft.court, style: text.bodySmall),
                      Text(draft.district, style: text.bodySmall),
                      const SizedBox(height: LegalHubTheme.spaceSm),
                      Text(draft.plaintiff, style: text.bodySmall),
                      Text(
                        l10n.conflictDraftPlaintiffLabel,
                        style: text.bodySmall,
                      ),
                      Text(l10n.conflictDraftVersus, style: text.bodySmall),
                      Text(draft.defendant, style: text.bodySmall),
                      Text(
                        l10n.conflictDraftDefendantLabel,
                        style: text.bodySmall,
                      ),
                      const SizedBox(height: LegalHubTheme.space2xs),
                      Text(
                        l10n.conflictDraftCaseNumber(draft.caseNo),
                        style: text.bodySmall,
                      ),
                      const SizedBox(height: LegalHubTheme.spaceMd),
                      Text(draft.documentTitle, style: text.titleSmall),
                      const SizedBox(height: LegalHubTheme.spaceMd),
                      for (final String paragraph in draft.paragraphs) ...[
                        Text(paragraph, style: text.bodyMedium),
                        const SizedBox(height: LegalHubTheme.spaceSm),
                      ],
                      TextField(
                        minLines: 4,
                        maxLines: 8,
                        decoration: InputDecoration(
                          hintText: l10n.conflictDraftPlaceholder,
                          border: const OutlineInputBorder(),
                        ),
                      ),
                      const SizedBox(height: LegalHubTheme.spaceSm),
                      Row(
                        children: <Widget>[
                          Expanded(
                            child: Text(
                              l10n.conflictDraftWordCount(draft.wordCount),
                              style: text.bodySmall?.copyWith(
                                color: scheme.onSurfaceVariant,
                              ),
                            ),
                          ),
                          Icon(
                            Icons.cloud_done_outlined,
                            size: 16,
                            color: scheme.primary,
                          ),
                          const SizedBox(width: LegalHubTheme.space2xs),
                          Text(l10n.conflictDraftSynced, style: text.bodySmall),
                        ],
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: LegalHubTheme.spaceLg),
                Text(l10n.conflictDraftAiResearch, style: text.titleMedium),
                const SizedBox(height: LegalHubTheme.spaceSm),
                for (final DraftSuggestion suggestion in draft.suggestions)
                  Padding(
                    padding: const EdgeInsetsDirectional.only(
                      bottom: LegalHubTheme.spaceSm,
                    ),
                    child: _SuggestionCard(suggestion: suggestion),
                  ),
                TextButton.icon(
                  onPressed: () => _demo(context, l10n),
                  icon: const Icon(Icons.search),
                  label: Text(l10n.conflictDraftManualSearch),
                ),
                OutlinedButton.icon(
                  onPressed: () => context.push(AppRoutes.conflictsSharedCase),
                  icon: const Icon(Icons.group_work_outlined),
                  label: Text(l10n.conflictSharedTitle),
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
    ).showSnackBar(SnackBar(content: Text(l10n.conflictDraftDemo)));
  }
}

class _SuggestionCard extends StatelessWidget {
  const _SuggestionCard({required this.suggestion});

  final DraftSuggestion suggestion;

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
              Expanded(
                child: Text(suggestion.caseName, style: text.titleSmall),
              ),
              IconButton(
                onPressed: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text(l10n.conflictDraftDemo)),
                  );
                },
                icon: const Icon(Icons.add_circle_outline),
                tooltip: l10n.conflictCitationAdd,
              ),
            ],
          ),
          Text(
            suggestion.citation,
            style: text.bodySmall?.copyWith(color: scheme.onSurfaceVariant),
          ),
          const SizedBox(height: LegalHubTheme.space2xs),
          Text(suggestion.note, style: text.bodySmall),
          const SizedBox(height: LegalHubTheme.spaceXs),
          LabelChip(
            label: suggestion.badge,
            background: scheme.secondaryContainer,
            foreground: scheme.onSecondaryContainer,
          ),
        ],
      ),
    );
  }
}
