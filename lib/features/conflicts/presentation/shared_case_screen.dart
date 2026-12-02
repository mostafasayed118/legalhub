import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:legalhub/app/legalhub_theme.dart';
import 'package:legalhub/app/router.dart';
import 'package:legalhub/app/service_locator.dart';
import 'package:legalhub/core/state/view_state.dart';
import 'package:legalhub/features/conflicts/domain/shared_case.dart';
import 'package:legalhub/l10n/app_localizations.dart';
import 'package:legalhub/shared/widgets/widgets.dart';
import 'package:material_ui/material_ui.dart';

import 'shared_case_cubit.dart';

/// The Stitch "Shared Case Workspace" adapted to mobile: the matter header,
/// shared documents, progression, team presence and the activity feed. W2 of
/// the Phase 10 gap plan; demo-only.
class SharedCaseScreen extends StatelessWidget {
  const SharedCaseScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider<SharedCaseCubit>(
      create: (BuildContext context) =>
          SharedCaseCubit(serviceLocator<SharedCaseGateway>())..load(),
      child: const _SharedCaseSurface(),
    );
  }
}

class _SharedCaseSurface extends StatelessWidget {
  const _SharedCaseSurface();

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l10n = AppLocalizations.of(context);
    return Scaffold(
      appBar: AppBar(title: Text(l10n.conflictSharedTitle)),
      body: SafeArea(
        child: BlocBuilder<SharedCaseCubit, SharedCaseState>(
          builder: (BuildContext context, SharedCaseState state) {
            final ViewState<SharedCase> view = state.view;
            if (view is ViewLoading<SharedCase>) {
              return const Center(child: CircularProgressIndicator());
            }
            if (view is ViewEmpty<SharedCase>) {
              return AppCenteredMessage(text: l10n.conflictSharedTitle);
            }
            if (view is ViewError<SharedCase> ||
                view is ViewOffline<SharedCase> ||
                view is ViewUnauthorized<SharedCase>) {
              return AppCenteredRetry(
                message: l10n.conflictSharedLoadError,
                retryLabel: l10n.retry,
                onRetry: context.read<SharedCaseCubit>().load,
              );
            }
            final SharedCase workspace = (view as ViewSuccess<SharedCase>).data;
            final TextTheme text = Theme.of(context).textTheme;
            final ColorScheme scheme = Theme.of(context).colorScheme;
            return ListView(
              padding: const EdgeInsetsDirectional.all(
                LegalHubTheme.marginMobile,
              ),
              children: <Widget>[
                Text(workspace.matter, style: text.titleMedium),
                const SizedBox(height: LegalHubTheme.space2xs),
                Text(
                  workspace.description,
                  style: text.bodySmall?.copyWith(
                    color: scheme.onSurfaceVariant,
                  ),
                ),
                const SizedBox(height: LegalHubTheme.spaceSm),
                Row(
                  children: <Widget>[
                    Expanded(
                      child: FilledButton.tonalIcon(
                        onPressed: () => _demo(context, l10n),
                        icon: const Icon(Icons.add_circle_outline),
                        label: Text(l10n.conflictSharedNewFiling),
                      ),
                    ),
                    const SizedBox(width: LegalHubTheme.spaceSm),
                    Expanded(
                      child: OutlinedButton.icon(
                        onPressed: () => _demo(context, l10n),
                        icon: const Icon(Icons.settings_outlined),
                        label: Text(l10n.conflictSharedSettings),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: LegalHubTheme.spaceLg),
                Row(
                  children: <Widget>[
                    Expanded(
                      child: Text(
                        l10n.conflictSharedDocuments,
                        style: text.titleMedium,
                      ),
                    ),
                    TextButton(
                      onPressed: () => _demo(context, l10n),
                      child: Text(l10n.conflictSharedViewAll),
                    ),
                  ],
                ),
                for (final SharedDoc document in workspace.documents)
                  _DocumentRow(document: document),
                const SizedBox(height: LegalHubTheme.spaceLg),
                Text(l10n.conflictSharedProgression, style: text.titleMedium),
                const SizedBox(height: LegalHubTheme.spaceXs),
                for (final MatterMilestone milestone in workspace.milestones)
                  _MilestoneRow(milestone: milestone),
                const SizedBox(height: LegalHubTheme.spaceLg),
                Text(l10n.conflictSharedTeam, style: text.titleMedium),
                const SizedBox(height: LegalHubTheme.spaceXs),
                for (final TeamMember member in workspace.team)
                  _MemberRow(member: member),
                const SizedBox(height: LegalHubTheme.spaceLg),
                Text(l10n.conflictSharedActivity, style: text.titleMedium),
                const SizedBox(height: LegalHubTheme.spaceXs),
                for (final ActivityEntry entry in workspace.activity)
                  _ActivityRow(entry: entry),
                const SizedBox(height: LegalHubTheme.spaceMd),
                OutlinedButton.icon(
                  onPressed: () =>
                      context.push(AppRoutes.conflictsCaseDashboard),
                  icon: const Icon(Icons.dashboard_outlined),
                  label: Text(l10n.conflictPortfolioTitle),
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
    ).showSnackBar(SnackBar(content: Text(l10n.conflictSharedDemo)));
  }
}

class _DocumentRow extends StatelessWidget {
  const _DocumentRow({required this.document});

  final SharedDoc document;

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l10n = AppLocalizations.of(context);
    final ColorScheme scheme = Theme.of(context).colorScheme;
    final TextTheme text = Theme.of(context).textTheme;
    final (
      String label,
      Color background,
      Color foreground,
    ) = switch (document.status) {
      SharedDocStatus.drafting => (
        l10n.conflictSharedStatusDrafting,
        scheme.tertiaryContainer,
        scheme.onTertiaryContainer,
      ),
      SharedDocStatus.review => (
        l10n.conflictSharedStatusReview,
        scheme.secondaryContainer,
        scheme.onSecondaryContainer,
      ),
      SharedDocStatus.filed => (
        l10n.conflictSharedStatusFiled,
        scheme.primaryContainer,
        scheme.onPrimaryContainer,
      ),
    };
    return Padding(
      padding: const EdgeInsetsDirectional.only(bottom: LegalHubTheme.spaceXs),
      child: Row(
        children: <Widget>[
          Icon(
            Icons.description_outlined,
            size: 20,
            color: scheme.onSurfaceVariant,
          ),
          const SizedBox(width: LegalHubTheme.spaceSm),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Text(document.name, style: text.bodyMedium),
                Text(
                  document.modified,
                  style: text.bodySmall?.copyWith(
                    color: scheme.onSurfaceVariant,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: LegalHubTheme.spaceSm),
          LabelChip(
            label: label,
            background: background,
            foreground: foreground,
          ),
        ],
      ),
    );
  }
}

class _MilestoneRow extends StatelessWidget {
  const _MilestoneRow({required this.milestone});

  final MatterMilestone milestone;

  @override
  Widget build(BuildContext context) {
    final ColorScheme scheme = Theme.of(context).colorScheme;
    final TextTheme text = Theme.of(context).textTheme;
    return Padding(
      padding: const EdgeInsetsDirectional.only(bottom: LegalHubTheme.spaceSm),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Icon(Icons.flag_outlined, size: 20, color: scheme.primary),
          const SizedBox(width: LegalHubTheme.spaceSm),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Text(
                  milestone.date,
                  style: text.bodySmall?.copyWith(color: scheme.primary),
                ),
                Text(milestone.title, style: text.bodyMedium),
                Text(
                  milestone.body,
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

class _MemberRow extends StatelessWidget {
  const _MemberRow({required this.member});

  final TeamMember member;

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
            child: Text(member.initials, style: text.bodySmall),
          ),
          const SizedBox(width: LegalHubTheme.spaceSm),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Text(member.name, style: text.bodyMedium),
                Text(
                  member.role,
                  style: text.bodySmall?.copyWith(
                    color: scheme.onSurfaceVariant,
                  ),
                ),
              ],
            ),
          ),
          Text(member.status, style: text.bodySmall),
        ],
      ),
    );
  }
}

class _ActivityRow extends StatelessWidget {
  const _ActivityRow({required this.entry});

  final ActivityEntry entry;

  @override
  Widget build(BuildContext context) {
    final ColorScheme scheme = Theme.of(context).colorScheme;
    final TextTheme text = Theme.of(context).textTheme;
    return Padding(
      padding: const EdgeInsetsDirectional.only(bottom: LegalHubTheme.spaceXs),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Icon(Icons.circle, size: 8, color: scheme.primary),
          const SizedBox(width: LegalHubTheme.spaceSm),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Text('${entry.actor} ${entry.action}', style: text.bodySmall),
                Text(
                  entry.when,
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
