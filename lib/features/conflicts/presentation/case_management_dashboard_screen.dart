import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:legalhub/app/legalhub_theme.dart';
import 'package:legalhub/app/router.dart';
import 'package:legalhub/app/service_locator.dart';
import 'package:legalhub/core/state/view_state.dart';
import 'package:legalhub/features/conflicts/domain/case_portfolio.dart';
import 'package:legalhub/l10n/app_localizations.dart';
import 'package:legalhub/shared/widgets/widgets.dart';
import 'package:material_ui/material_ui.dart';

import 'case_portfolio_cubit.dart';

/// The Stitch "Case Management Dashboard" adapted to mobile: the portfolio
/// counters, the priority tasks, the recent filings, the quick actions, the
/// library card and the next hearing. W5 of the Phase 10 gap plan; demo-only.
class CaseManagementDashboardScreen extends StatelessWidget {
  const CaseManagementDashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider<CasePortfolioCubit>(
      create: (BuildContext context) =>
          CasePortfolioCubit(serviceLocator<CasePortfolioGateway>())..load(),
      child: const _PortfolioSurface(),
    );
  }
}

class _PortfolioSurface extends StatelessWidget {
  const _PortfolioSurface();

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l10n = AppLocalizations.of(context);
    return Scaffold(
      appBar: AppBar(title: Text(l10n.conflictPortfolioTitle)),
      body: SafeArea(
        child: BlocBuilder<CasePortfolioCubit, CasePortfolioState>(
          builder: (BuildContext context, CasePortfolioState state) {
            final ViewState<CasePortfolio> view = state.view;
            if (view is ViewLoading<CasePortfolio>) {
              return const Center(child: CircularProgressIndicator());
            }
            if (view is ViewEmpty<CasePortfolio>) {
              return AppCenteredMessage(text: l10n.conflictPortfolioTitle);
            }
            if (view is ViewError<CasePortfolio> ||
                view is ViewOffline<CasePortfolio> ||
                view is ViewUnauthorized<CasePortfolio>) {
              return AppCenteredRetry(
                message: l10n.conflictPortfolioLoadError,
                retryLabel: l10n.retry,
                onRetry: context.read<CasePortfolioCubit>().load,
              );
            }
            final CasePortfolio portfolio =
                (view as ViewSuccess<CasePortfolio>).data;
            final TextTheme text = Theme.of(context).textTheme;
            final ColorScheme scheme = Theme.of(context).colorScheme;
            return ListView(
              padding: const EdgeInsetsDirectional.all(
                LegalHubTheme.marginMobile,
              ),
              children: <Widget>[
                Text(
                  l10n.conflictPortfolioSubtitle,
                  style: text.bodySmall?.copyWith(
                    color: scheme.onSurfaceVariant,
                  ),
                ),
                const SizedBox(height: LegalHubTheme.space2xs),
                Text(portfolio.date, style: text.bodySmall),
                const SizedBox(height: LegalHubTheme.spaceSm),
                IntrinsicHeight(
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: <Widget>[
                      Expanded(
                        child: _CounterCard(
                          icon: Icons.folder_shared_outlined,
                          value: '${portfolio.activeCases}',
                          label: l10n.conflictPortfolioActive,
                        ),
                      ),
                      const SizedBox(width: LegalHubTheme.spaceSm),
                      Expanded(
                        child: _CounterCard(
                          icon: Icons.pending_actions_outlined,
                          value: portfolio.pendingActions.toString().padLeft(
                            2,
                            '0',
                          ),
                          label: l10n.conflictPortfolioPending,
                        ),
                      ),
                      const SizedBox(width: LegalHubTheme.spaceSm),
                      Expanded(
                        child: _CounterCard(
                          icon: Icons.calendar_today_outlined,
                          value: portfolio.upcomingHearings.toString().padLeft(
                            2,
                            '0',
                          ),
                          label: l10n.conflictPortfolioHearings,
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
                        l10n.conflictPortfolioTasks,
                        style: text.titleMedium,
                      ),
                    ),
                    TextButton(
                      onPressed: () => _demo(context, l10n),
                      child: Text(l10n.conflictPortfolioViewAll),
                    ),
                  ],
                ),
                for (final CaseTask task in portfolio.tasks)
                  _TaskRow(task: task),
                const SizedBox(height: LegalHubTheme.spaceMd),
                Text(l10n.conflictPortfolioFilings, style: text.titleMedium),
                const SizedBox(height: LegalHubTheme.spaceXs),
                for (final RecentFiling filing in portfolio.filings)
                  _FilingRow(filing: filing),
                const SizedBox(height: LegalHubTheme.spaceMd),
                Text(l10n.conflictPortfolioQuick, style: text.titleMedium),
                const SizedBox(height: LegalHubTheme.spaceXs),
                Row(
                  children: <Widget>[
                    Expanded(
                      child: _QuickAction(
                        icon: Icons.add_circle_outline,
                        label: l10n.conflictPortfolioNewCase,
                        onTap: () => _demo(context, l10n),
                      ),
                    ),
                    const SizedBox(width: LegalHubTheme.spaceSm),
                    Expanded(
                      child: _QuickAction(
                        icon: Icons.upload_file_outlined,
                        label: l10n.conflictPortfolioUpload,
                        onTap: () => _demo(context, l10n),
                      ),
                    ),
                    const SizedBox(width: LegalHubTheme.spaceSm),
                    Expanded(
                      child: _QuickAction(
                        icon: Icons.event_outlined,
                        label: l10n.conflictPortfolioSchedule,
                        onTap: () => _demo(context, l10n),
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
                      Text(
                        l10n.conflictPortfolioLibrary,
                        style: text.titleSmall,
                      ),
                      const SizedBox(height: LegalHubTheme.space2xs),
                      Text(
                        l10n.conflictPortfolioLibraryBody,
                        style: text.bodySmall?.copyWith(
                          color: scheme.onSurfaceVariant,
                        ),
                      ),
                      const SizedBox(height: LegalHubTheme.spaceXs),
                      TextButton.icon(
                        onPressed: () =>
                            context.push(AppRoutes.conflictsResearchBrowser),
                        icon: const Icon(Icons.library_books_outlined),
                        label: Text(l10n.conflictPortfolioGoLibrary),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: LegalHubTheme.spaceMd),
                Container(
                  padding: const EdgeInsetsDirectional.all(
                    LegalHubTheme.spaceMd,
                  ),
                  decoration: BoxDecoration(
                    color: scheme.tertiaryContainer,
                    borderRadius: const BorderRadius.all(
                      Radius.circular(LegalHubTheme.radiusLg),
                    ),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: <Widget>[
                      Row(
                        children: <Widget>[
                          Icon(
                            Icons.warning_amber_outlined,
                            size: 20,
                            color: scheme.onTertiaryContainer,
                          ),
                          const SizedBox(width: LegalHubTheme.spaceXs),
                          Text(
                            l10n.conflictPortfolioNextHearing,
                            style: text.titleSmall?.copyWith(
                              color: scheme.onTertiaryContainer,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: LegalHubTheme.spaceXs),
                      Text(
                        portfolio.nextHearing.when,
                        style: text.bodyMedium?.copyWith(
                          color: scheme.onTertiaryContainer,
                        ),
                      ),
                      Text(
                        '${portfolio.nextHearing.venue} • '
                        '${portfolio.nextHearing.matter}',
                        style: text.bodySmall?.copyWith(
                          color: scheme.onTertiaryContainer,
                        ),
                      ),
                      const SizedBox(height: LegalHubTheme.spaceXs),
                      TextButton(
                        onPressed: () => _demo(context, l10n),
                        child: Text(l10n.conflictPortfolioPrepare),
                      ),
                    ],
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
    ).showSnackBar(SnackBar(content: Text(l10n.conflictPortfolioDemo)));
  }
}

class _CounterCard extends StatelessWidget {
  const _CounterCard({
    required this.icon,
    required this.value,
    required this.label,
  });

  final IconData icon;
  final String value;
  final String label;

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

class _TaskRow extends StatelessWidget {
  const _TaskRow({required this.task});

  final CaseTask task;

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l10n = AppLocalizations.of(context);
    final ColorScheme scheme = Theme.of(context).colorScheme;
    final TextTheme text = Theme.of(context).textTheme;
    final (
      String label,
      Color background,
      Color foreground,
    ) = switch (task.priority) {
      TaskPriority.urgent => (
        l10n.conflictPortfolioUrgent,
        scheme.errorContainer,
        scheme.onErrorContainer,
      ),
      TaskPriority.high => (
        l10n.conflictPortfolioHigh,
        scheme.tertiaryContainer,
        scheme.onTertiaryContainer,
      ),
      TaskPriority.medium => (
        l10n.conflictPortfolioMedium,
        scheme.secondaryContainer,
        scheme.onSecondaryContainer,
      ),
    };
    return Padding(
      padding: const EdgeInsetsDirectional.only(bottom: LegalHubTheme.spaceXs),
      child: Row(
        children: <Widget>[
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Text(task.title, style: text.bodyMedium),
                Text(
                  task.due,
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

class _FilingRow extends StatelessWidget {
  const _FilingRow({required this.filing});

  final RecentFiling filing;

  @override
  Widget build(BuildContext context) {
    final ColorScheme scheme = Theme.of(context).colorScheme;
    final TextTheme text = Theme.of(context).textTheme;
    return Padding(
      padding: const EdgeInsetsDirectional.only(bottom: LegalHubTheme.spaceSm),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Icon(
            filing.kind == 'Statutory filing'
                ? Icons.description_outlined
                : Icons.gavel_outlined,
            size: 20,
            color: scheme.onSurfaceVariant,
          ),
          const SizedBox(width: LegalHubTheme.spaceSm),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Text(
                  filing.kind,
                  style: text.bodySmall?.copyWith(color: scheme.primary),
                ),
                Text(filing.title, style: text.bodyMedium),
                Text(filing.matter, style: text.bodySmall),
                Text(
                  '${filing.filer} · ${filing.when}',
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

class _QuickAction extends StatelessWidget {
  const _QuickAction({
    required this.icon,
    required this.label,
    required this.onTap,
  });

  final IconData icon;
  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final ColorScheme scheme = Theme.of(context).colorScheme;
    final TextTheme text = Theme.of(context).textTheme;
    return InkWell(
      onTap: onTap,
      borderRadius: const BorderRadius.all(
        Radius.circular(LegalHubTheme.radiusLg),
      ),
      child: Container(
        padding: const EdgeInsetsDirectional.all(LegalHubTheme.spaceSm),
        decoration: BoxDecoration(
          color: scheme.surfaceContainerLowest,
          borderRadius: const BorderRadius.all(
            Radius.circular(LegalHubTheme.radiusLg),
          ),
          border: Border.all(color: scheme.outlineVariant),
        ),
        child: Column(
          children: <Widget>[
            Icon(icon, size: 22, color: scheme.primary),
            const SizedBox(height: LegalHubTheme.space2xs),
            Text(label, textAlign: TextAlign.center, style: text.bodySmall),
          ],
        ),
      ),
    );
  }
}
