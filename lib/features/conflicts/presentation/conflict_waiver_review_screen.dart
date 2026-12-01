import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:legalhub/app/legalhub_theme.dart';
import 'package:legalhub/app/service_locator.dart';
import 'package:legalhub/core/state/view_state.dart';
import 'package:legalhub/features/conflicts/domain/conflict_waiver.dart';
import 'package:legalhub/l10n/app_localizations.dart';
import 'package:legalhub/shared/formatting/date_formatting.dart';
import 'package:legalhub/shared/widgets/widgets.dart';
import 'package:material_ui/material_ui.dart';

import 'conflict_waiver_review_cubit.dart';
import 'waiver_status_badge.dart';

/// The Stitch "Waiver Approval Detail" screen (W1 of the Phase 10 gap plan).
///
/// Mobile adaptation of the review workstation: entity identity, attached
/// documents, executive summary, detected conflict, proposed safeguard,
/// justification, approval history, and the approve / request-info decision.
/// Sections whose demo fields are null are omitted (rows created through the
/// request form carry only the summary fields).
class ConflictWaiverReviewScreen extends StatelessWidget {
  const ConflictWaiverReviewScreen({required this.waiverId, super.key});

  final String waiverId;

  @override
  Widget build(BuildContext context) {
    return BlocProvider<ConflictWaiverReviewCubit>(
      create: (BuildContext context) =>
          ConflictWaiverReviewCubit(serviceLocator<ConflictWaiverGateway>())
            ..load(waiverId),
      child: _WaiverReviewSurface(waiverId: waiverId),
    );
  }
}

class _WaiverReviewSurface extends StatelessWidget {
  const _WaiverReviewSurface({required this.waiverId});

  final String waiverId;

  Future<void> _decide(BuildContext context, {required bool approve}) async {
    final AppLocalizations l10n = AppLocalizations.of(context);
    final ConflictWaiver? decided = await context
        .read<ConflictWaiverReviewCubit>()
        .decide(approve: approve);
    if (!context.mounted) {
      return;
    }
    if (decided != null) {
      context.pop(true);
      return;
    }
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text(l10n.conflictWaiverDecisionFailed)));
  }

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l10n = AppLocalizations.of(context);
    return Scaffold(
      appBar: AppBar(title: Text(l10n.conflictWaiverReviewTitle)),
      body: SafeArea(
        child:
            BlocBuilder<ConflictWaiverReviewCubit, ConflictWaiverReviewState>(
              builder: (BuildContext context, ConflictWaiverReviewState state) {
                final ViewState<ConflictWaiver> view = state.view;
                if (view is ViewLoading<ConflictWaiver>) {
                  return const Center(child: CircularProgressIndicator());
                }
                if (view is ViewEmpty<ConflictWaiver>) {
                  return AppCenteredMessage(text: l10n.conflictWaiverNotFound);
                }
                if (view is ViewError<ConflictWaiver> ||
                    view is ViewOffline<ConflictWaiver> ||
                    view is ViewUnauthorized<ConflictWaiver>) {
                  return AppCenteredRetry(
                    message: l10n.conflictWaiverReviewLoadError,
                    retryLabel: l10n.retry,
                    onRetry: () => context
                        .read<ConflictWaiverReviewCubit>()
                        .load(waiverId),
                  );
                }
                final ConflictWaiver waiver =
                    (view as ViewSuccess<ConflictWaiver>).data;
                return ListView(
                  padding: const EdgeInsetsDirectional.all(
                    LegalHubTheme.marginMobile,
                  ),
                  children: <Widget>[
                    _identityCard(context, l10n, waiver),
                    ..._documents(context, l10n, waiver),
                    ..._summary(context, l10n, waiver),
                    ..._conflictCard(context, l10n, waiver),
                    ..._safeguard(context, l10n, waiver),
                    ..._justification(context, l10n, waiver),
                    ..._history(context, l10n, waiver),
                    const SizedBox(height: LegalHubTheme.spaceLg),
                    FilledButton(
                      onPressed: state.submitting
                          ? null
                          : () => _decide(context, approve: true),
                      child: state.submitting
                          ? const SizedBox.square(
                              dimension: 18,
                              child: CircularProgressIndicator(strokeWidth: 2),
                            )
                          : Text(l10n.conflictWaiverApprove),
                    ),
                    const SizedBox(height: LegalHubTheme.spaceSm),
                    OutlinedButton(
                      onPressed: state.submitting
                          ? null
                          : () => _decide(context, approve: false),
                      child: Text(l10n.conflictWaiverRequestInfo),
                    ),
                  ],
                );
              },
            ),
      ),
    );
  }

  Widget _identityCard(
    BuildContext context,
    AppLocalizations l10n,
    ConflictWaiver waiver,
  ) {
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
          Text(l10n.conflictWaiverEntityIdentity, style: text.titleSmall),
          const SizedBox(height: LegalHubTheme.spaceXs),
          Row(
            children: <Widget>[
              Expanded(child: Text(waiver.entityName, style: text.titleMedium)),
              const SizedBox(width: LegalHubTheme.spaceSm),
              WaiverStatusBadge(status: waiver.status),
            ],
          ),
          const SizedBox(height: LegalHubTheme.spaceXs),
          if (waiver.clientId != null)
            _DetailRow(
              label: l10n.conflictWaiverClientId,
              value: waiver.clientId!,
            ),
          if (waiver.industry != null)
            _DetailRow(
              label: l10n.conflictWaiverIndustry,
              value: waiver.industry!,
            ),
          if (waiver.jurisdiction != null)
            _DetailRow(
              label: l10n.conflictWaiverJurisdiction,
              value: waiver.jurisdiction!,
            ),
          _DetailRow(
            label: l10n.conflictWaiverCurrentStatus,
            value: waiverStatusLabel(l10n, waiver.status),
          ),
          _DetailRow(
            label: l10n.conflictWaiverDetectionDate,
            value: formatMediumDate(l10n, waiver.submittedAt.toLocal()),
          ),
        ],
      ),
    );
  }

  List<Widget> _documents(
    BuildContext context,
    AppLocalizations l10n,
    ConflictWaiver waiver,
  ) {
    if (waiver.documents.isEmpty) {
      return const <Widget>[];
    }
    final ColorScheme scheme = Theme.of(context).colorScheme;
    final TextTheme text = Theme.of(context).textTheme;
    return <Widget>[
      const SizedBox(height: LegalHubTheme.spaceLg),
      Text(l10n.conflictWaiverAttachedDocs, style: text.titleSmall),
      const SizedBox(height: LegalHubTheme.spaceXs),
      Container(
        padding: const EdgeInsetsDirectional.all(LegalHubTheme.spaceMd),
        decoration: BoxDecoration(
          color: scheme.surfaceContainerLowest,
          borderRadius: const BorderRadius.all(
            Radius.circular(LegalHubTheme.radiusLg),
          ),
          border: Border.all(color: scheme.outlineVariant),
        ),
        child: Column(
          children: <Widget>[
            for (final ConflictWaiverDocument document in waiver.documents)
              Padding(
                padding: const EdgeInsetsDirectional.only(
                  bottom: LegalHubTheme.spaceXs,
                ),
                child: Row(
                  children: <Widget>[
                    Icon(
                      Icons.picture_as_pdf_outlined,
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
                            document.meta,
                            style: text.bodySmall?.copyWith(
                              color: scheme.onSurfaceVariant,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
          ],
        ),
      ),
    ];
  }

  List<Widget> _summary(
    BuildContext context,
    AppLocalizations l10n,
    ConflictWaiver waiver,
  ) {
    final TextTheme text = Theme.of(context).textTheme;
    return <Widget>[
      const SizedBox(height: LegalHubTheme.spaceLg),
      Text(l10n.conflictWaiverExecutiveSummary, style: text.titleSmall),
      const SizedBox(height: LegalHubTheme.spaceXs),
      if (waiver.requestId != null)
        _DetailRow(
          label: l10n.conflictWaiverRequestId,
          value: waiver.requestId!,
        ),
      if (waiver.submittedBy != null)
        _DetailRow(
          label: l10n.conflictWaiverSubmittedBy,
          value: waiver.submittedBy!,
        ),
      _DetailRow(label: l10n.conflictWaiverMatterRef, value: waiver.reference),
    ];
  }

  List<Widget> _conflictCard(
    BuildContext context,
    AppLocalizations l10n,
    ConflictWaiver waiver,
  ) {
    if (waiver.adverseMatter == null && waiver.adverseSummary == null) {
      return const <Widget>[];
    }
    final ColorScheme scheme = Theme.of(context).colorScheme;
    final TextTheme text = Theme.of(context).textTheme;
    return <Widget>[
      const SizedBox(height: LegalHubTheme.spaceLg),
      Container(
        padding: const EdgeInsetsDirectional.all(LegalHubTheme.spaceMd),
        decoration: BoxDecoration(
          color: scheme.errorContainer,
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
                  color: scheme.onErrorContainer,
                ),
                const SizedBox(width: LegalHubTheme.spaceXs),
                Text(
                  l10n.conflictWaiverConflictDetectedTitle,
                  style: text.titleSmall?.copyWith(
                    color: scheme.onErrorContainer,
                  ),
                ),
              ],
            ),
            if (waiver.adverseMatter != null) ...<Widget>[
              const SizedBox(height: LegalHubTheme.spaceXs),
              Text(
                waiver.adverseMatter!,
                style: text.titleSmall?.copyWith(
                  color: scheme.onErrorContainer,
                ),
              ),
            ],
            if (waiver.adverseSummary != null) ...<Widget>[
              const SizedBox(height: LegalHubTheme.spaceXs),
              Text(
                waiver.adverseSummary!,
                style: text.bodySmall?.copyWith(color: scheme.onErrorContainer),
              ),
            ],
          ],
        ),
      ),
    ];
  }

  List<Widget> _safeguard(
    BuildContext context,
    AppLocalizations l10n,
    ConflictWaiver waiver,
  ) {
    if (waiver.safeguardTitle == null && waiver.safeguardSummary == null) {
      return const <Widget>[];
    }
    final TextTheme text = Theme.of(context).textTheme;
    return <Widget>[
      const SizedBox(height: LegalHubTheme.spaceLg),
      Text(l10n.conflictWaiverProposedSafeguard, style: text.titleSmall),
      const SizedBox(height: LegalHubTheme.spaceXs),
      if (waiver.safeguardTitle != null)
        Text(waiver.safeguardTitle!, style: text.titleSmall),
      if (waiver.safeguardSummary != null)
        Text(waiver.safeguardSummary!, style: text.bodyMedium),
    ];
  }

  List<Widget> _justification(
    BuildContext context,
    AppLocalizations l10n,
    ConflictWaiver waiver,
  ) {
    if (waiver.justification == null) {
      return const <Widget>[];
    }
    final TextTheme text = Theme.of(context).textTheme;
    return <Widget>[
      const SizedBox(height: LegalHubTheme.spaceLg),
      Text(l10n.conflictWaiverJustificationSection, style: text.titleSmall),
      const SizedBox(height: LegalHubTheme.spaceXs),
      Text(waiver.justification!, style: text.bodyMedium),
    ];
  }

  List<Widget> _history(
    BuildContext context,
    AppLocalizations l10n,
    ConflictWaiver waiver,
  ) {
    if (waiver.history.isEmpty) {
      return const <Widget>[];
    }
    final ColorScheme scheme = Theme.of(context).colorScheme;
    final TextTheme text = Theme.of(context).textTheme;
    return <Widget>[
      const SizedBox(height: LegalHubTheme.spaceLg),
      Text(l10n.conflictWaiverApprovalHistory, style: text.titleSmall),
      const SizedBox(height: LegalHubTheme.spaceXs),
      for (final ConflictWaiverHistoryEntry entry in waiver.history)
        Padding(
          padding: const EdgeInsetsDirectional.only(
            bottom: LegalHubTheme.spaceXs,
          ),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              Icon(
                entry.done
                    ? Icons.check_circle_outline
                    : Icons.radio_button_unchecked,
                size: 20,
                color: entry.done ? scheme.primary : scheme.onSurfaceVariant,
              ),
              const SizedBox(width: LegalHubTheme.spaceSm),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    Text(entry.label, style: text.bodyMedium),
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
        ),
    ];
  }
}

class _DetailRow extends StatelessWidget {
  const _DetailRow({required this.label, required this.value});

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
