import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:legalhub/app/legalhub_theme.dart';
import 'package:legalhub/app/router.dart';
import 'package:legalhub/app/service_locator.dart';
import 'package:legalhub/core/state/view_state.dart';
import 'package:legalhub/features/conflicts/domain/conflict_waiver.dart';
import 'package:legalhub/l10n/app_localizations.dart';
import 'package:legalhub/shared/formatting/date_formatting.dart';
import 'package:legalhub/shared/widgets/widgets.dart';
import 'package:material_ui/material_ui.dart';

import 'conflict_waiver_status_cubit.dart';

/// The Stitch "Conflict Waiver Status" surface (W1 of the Phase 10 gap plan).
///
/// Demo-only: the list comes from [FakeConflictWaiverGateway] through the
/// service locator until a server surface exists. The design is a desktop
/// workstation screen; this is the phone adaptation — the shell owns the
/// navigation, the screen owns the filter chips and the waiver cards.
class ConflictWaiverStatusScreen extends StatelessWidget {
  const ConflictWaiverStatusScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider<ConflictWaiverStatusCubit>(
      create: (BuildContext context) =>
          ConflictWaiverStatusCubit(serviceLocator<ConflictWaiverGateway>())
            ..load(),
      child: const _WaiverStatusSurface(),
    );
  }
}

class _WaiverStatusSurface extends StatelessWidget {
  const _WaiverStatusSurface();

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l10n = AppLocalizations.of(context);
    return Scaffold(
      appBar: AppBar(title: Text(l10n.conflictWaiversTitle)),
      body: SafeArea(
        child:
            BlocBuilder<ConflictWaiverStatusCubit, ConflictWaiverStatusState>(
              builder: (BuildContext context, ConflictWaiverStatusState state) {
                return ListView(
                  padding: const EdgeInsetsDirectional.all(
                    LegalHubTheme.marginMobile,
                  ),
                  children: <Widget>[
                    Text(
                      l10n.conflictWaiversBody,
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        color: Theme.of(context).colorScheme.onSurfaceVariant,
                      ),
                    ),
                    const SizedBox(height: LegalHubTheme.spaceMd),
                    AppFilterChips<WaiverStatus>(
                      values: WaiverStatus.values,
                      selected: state.filter,
                      allLabel: l10n.conflictWaiversFilterAll,
                      labelOf: (WaiverStatus status) =>
                          _WaiverStatusLabel.of(l10n, status),
                      onSelected: context
                          .read<ConflictWaiverStatusCubit>()
                          .setFilter,
                    ),
                    const SizedBox(height: LegalHubTheme.spaceSm),
                    FilledButton.icon(
                      onPressed: () async {
                        final bool? created = await context.push<bool>(
                          AppRoutes.conflictsWaiverRequest,
                        );
                        if (created == true && context.mounted) {
                          await context
                              .read<ConflictWaiverStatusCubit>()
                              .load();
                        }
                      },
                      icon: const Icon(Icons.add),
                      label: Text(l10n.conflictWaiverNewRequest),
                    ),
                    const SizedBox(height: LegalHubTheme.spaceMd),
                    ..._buildBody(context, l10n, state),
                    if (backendIsLocalOnly) ...<Widget>[
                      const SizedBox(height: LegalHubTheme.spaceLg),
                      Text(
                        l10n.conflictWaiversDemoNote,
                        style: Theme.of(context).textTheme.bodySmall?.copyWith(
                          color: Theme.of(context).colorScheme.onSurfaceVariant,
                        ),
                      ),
                    ],
                  ],
                );
              },
            ),
      ),
    );
  }

  List<Widget> _buildBody(
    BuildContext context,
    AppLocalizations l10n,
    ConflictWaiverStatusState state,
  ) {
    final ViewState<List<ConflictWaiver>> view = state.view;
    if (view is ViewLoading<List<ConflictWaiver>>) {
      return const <Widget>[
        Padding(
          padding: EdgeInsetsDirectional.only(top: LegalHubTheme.spaceLg),
          child: Center(child: CircularProgressIndicator()),
        ),
      ];
    }
    if (view is ViewEmpty<List<ConflictWaiver>>) {
      return <Widget>[AppCenteredMessage(text: l10n.conflictWaiversEmpty)];
    }
    if (view is ViewError<List<ConflictWaiver>> ||
        view is ViewOffline<List<ConflictWaiver>> ||
        view is ViewUnauthorized<List<ConflictWaiver>>) {
      return <Widget>[
        AppCenteredRetry(
          message: l10n.conflictWaiversLoadError,
          retryLabel: l10n.retry,
          onRetry: context.read<ConflictWaiverStatusCubit>().load,
        ),
      ];
    }
    final List<ConflictWaiver> waivers = state.waivers;
    if (waivers.isEmpty) {
      return <Widget>[AppCenteredMessage(text: l10n.conflictWaiversEmpty)];
    }
    return <Widget>[
      Text(
        l10n.conflictWaiversShowing(waivers.length, state.total),
        style: Theme.of(context).textTheme.bodySmall?.copyWith(
          color: Theme.of(context).colorScheme.onSurfaceVariant,
        ),
      ),
      for (final ConflictWaiver waiver in waivers) ...<Widget>[
        const SizedBox(height: LegalHubTheme.spaceSm),
        _WaiverCard(waiver: waiver),
      ],
    ];
  }
}

class _WaiverCard extends StatelessWidget {
  const _WaiverCard({required this.waiver});

  final ConflictWaiver waiver;

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l10n = AppLocalizations.of(context);
    final ColorScheme scheme = Theme.of(context).colorScheme;
    final TextTheme text = Theme.of(context).textTheme;
    final (
      Color chipBackground,
      Color chipForeground,
    ) = switch (waiver.status) {
      WaiverStatus.approved => (
        scheme.secondaryContainer,
        scheme.onSecondaryContainer,
      ),
      WaiverStatus.underReview => (
        scheme.tertiaryContainer,
        scheme.onTertiaryContainer,
      ),
      WaiverStatus.actionRequired => (
        scheme.errorContainer,
        scheme.onErrorContainer,
      ),
    };
    final DateTime? actionAt = waiver.lastActionAt;
    final String dateLine = actionAt != null
        ? '${l10n.conflictWaiverLastAction}: '
              '${formatMediumDate(l10n, actionAt.toLocal())}'
        : '${l10n.conflictWaiverSubmitted}: '
              '${formatMediumDate(l10n, waiver.submittedAt.toLocal())}';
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
              Expanded(child: Text(waiver.entityName, style: text.titleMedium)),
              const SizedBox(width: LegalHubTheme.spaceSm),
              LabelChip(
                label: _WaiverStatusLabel.of(l10n, waiver.status),
                background: chipBackground,
                foreground: chipForeground,
              ),
            ],
          ),
          const SizedBox(height: LegalHubTheme.spaceXs),
          Text(
            '${waiver.reference} • ${waiver.practiceArea}',
            style: text.bodySmall?.copyWith(color: scheme.onSurfaceVariant),
          ),
          const SizedBox(height: LegalHubTheme.spaceXs),
          Text(dateLine, style: text.bodySmall),
        ],
      ),
    );
  }
}

/// Literal wrapper so the chip label stays centralized with the filter
/// labels (both map the same enum).
class _WaiverStatusLabel {
  const _WaiverStatusLabel._();

  static String of(AppLocalizations l10n, WaiverStatus status) {
    return switch (status) {
      WaiverStatus.approved => l10n.conflictWaiverApproved,
      WaiverStatus.underReview => l10n.conflictWaiverUnderReview,
      WaiverStatus.actionRequired => l10n.conflictWaiverActionRequired,
    };
  }
}
