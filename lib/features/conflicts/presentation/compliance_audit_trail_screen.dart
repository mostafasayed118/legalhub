import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:legalhub/app/legalhub_theme.dart';
import 'package:legalhub/app/service_locator.dart';
import 'package:legalhub/core/state/view_state.dart';
import 'package:legalhub/features/conflicts/domain/compliance_audit_trail.dart';
import 'package:legalhub/l10n/app_localizations.dart';
import 'package:legalhub/shared/widgets/widgets.dart';
import 'package:material_ui/material_ui.dart';

import 'compliance_audit_trail_cubit.dart';

/// The Stitch "Compliance Audit Trail" adapted to mobile: the 24-hour
/// counters, the status filter, the immutable log rows, the integrity
/// spotlight and the regulatory notice. W5 of the Phase 10 gap plan; demo-only.
class ComplianceAuditTrailScreen extends StatelessWidget {
  const ComplianceAuditTrailScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider<ComplianceAuditTrailCubit>(
      create: (BuildContext context) => ComplianceAuditTrailCubit(
        serviceLocator<ComplianceAuditTrailGateway>(),
      )..load(),
      child: const _AuditSurface(),
    );
  }
}

class _AuditSurface extends StatelessWidget {
  const _AuditSurface();

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l10n = AppLocalizations.of(context);
    return Scaffold(
      appBar: AppBar(title: Text(l10n.conflictAuditTitle)),
      body: SafeArea(
        child:
            BlocBuilder<ComplianceAuditTrailCubit, ComplianceAuditTrailState>(
              builder: (BuildContext context, ComplianceAuditTrailState state) {
                final ViewState<ComplianceAuditTrail> view = state.view;
                if (view is ViewLoading<ComplianceAuditTrail>) {
                  return const Center(child: CircularProgressIndicator());
                }
                if (view is ViewEmpty<ComplianceAuditTrail>) {
                  return AppCenteredMessage(text: l10n.conflictAuditTitle);
                }
                if (view is ViewError<ComplianceAuditTrail> ||
                    view is ViewOffline<ComplianceAuditTrail> ||
                    view is ViewUnauthorized<ComplianceAuditTrail>) {
                  return AppCenteredRetry(
                    message: l10n.conflictAuditLoadError,
                    retryLabel: l10n.retry,
                    onRetry: context.read<ComplianceAuditTrailCubit>().load,
                  );
                }
                final ComplianceAuditTrail trail =
                    (view as ViewSuccess<ComplianceAuditTrail>).data;
                final ComplianceAuditTrailCubit cubit = context
                    .read<ComplianceAuditTrailCubit>();
                final TextTheme text = Theme.of(context).textTheme;
                final ColorScheme scheme = Theme.of(context).colorScheme;
                final List<AuditEntry> entries = state.entries;
                return ListView(
                  padding: const EdgeInsetsDirectional.all(
                    LegalHubTheme.marginMobile,
                  ),
                  children: <Widget>[
                    Text(
                      l10n.conflictAuditQuote,
                      style: text.bodySmall?.copyWith(
                        color: scheme.onSurfaceVariant,
                        fontStyle: FontStyle.italic,
                      ),
                    ),
                    const SizedBox(height: LegalHubTheme.space2xs),
                    Text(
                      l10n.conflictAuditQuoteSource,
                      style: text.bodySmall?.copyWith(
                        color: scheme.onSurfaceVariant,
                      ),
                    ),
                    const SizedBox(height: LegalHubTheme.spaceSm),
                    OutlinedButton.icon(
                      onPressed: () => _demo(context, l10n),
                      icon: const Icon(Icons.picture_as_pdf_outlined),
                      label: Text(l10n.conflictAuditExport),
                    ),
                    const SizedBox(height: LegalHubTheme.spaceMd),
                    Row(
                      children: <Widget>[
                        Expanded(
                          child: _CounterCard(
                            label: l10n.conflictAuditEvents,
                            value: _grouped(trail.eventsToday),
                          ),
                        ),
                        const SizedBox(width: LegalHubTheme.spaceSm),
                        Expanded(
                          child: _CounterCard(
                            label: l10n.conflictAuditWaivers,
                            value: '${trail.waiverApprovals}',
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: LegalHubTheme.spaceSm),
                    Row(
                      children: <Widget>[
                        Expanded(
                          child: _CounterCard(
                            label: l10n.conflictAuditFlagged,
                            value: trail.flaggedConflicts.toString().padLeft(
                              2,
                              '0',
                            ),
                          ),
                        ),
                        const SizedBox(width: LegalHubTheme.spaceSm),
                        Expanded(
                          child: _CounterCard(
                            label: l10n.conflictAuditOverrides,
                            value: trail.systemOverrides.toString().padLeft(
                              2,
                              '0',
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: LegalHubTheme.spaceMd),
                    Wrap(
                      spacing: LegalHubTheme.spaceXs,
                      runSpacing: LegalHubTheme.spaceXs,
                      children: <Widget>[
                        FilterChip(
                          label: Text(l10n.conflictAuditAll),
                          selected: state.status == null,
                          onSelected: (_) => cubit.setStatus(null),
                        ),
                        FilterChip(
                          label: Text(l10n.conflictAuditVerified),
                          selected: state.status == AuditStatus.verified,
                          onSelected: (bool selected) => cubit.setStatus(
                            selected ? AuditStatus.verified : null,
                          ),
                        ),
                        FilterChip(
                          label: Text(l10n.conflictAuditFlaggedStatus),
                          selected: state.status == AuditStatus.flagged,
                          onSelected: (bool selected) => cubit.setStatus(
                            selected ? AuditStatus.flagged : null,
                          ),
                        ),
                        FilterChip(
                          label: Text(l10n.conflictAuditOverridden),
                          selected: state.status == AuditStatus.overridden,
                          onSelected: (bool selected) => cubit.setStatus(
                            selected ? AuditStatus.overridden : null,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: LegalHubTheme.spaceSm),
                    for (final AuditEntry entry in entries)
                      Padding(
                        padding: const EdgeInsetsDirectional.only(
                          bottom: LegalHubTheme.spaceSm,
                        ),
                        child: _AuditRow(
                          entry: entry,
                          onOpen: () => _showEntry(context, l10n, entry),
                        ),
                      ),
                    if (entries.isEmpty)
                      Text(
                        l10n.conflictAuditEmpty,
                        style: text.bodySmall?.copyWith(
                          color: scheme.onSurfaceVariant,
                        ),
                      ),
                    const SizedBox(height: LegalHubTheme.spaceXs),
                    Text(
                      l10n.conflictAuditShowing(trail.totalEntries),
                      style: text.bodySmall?.copyWith(
                        color: scheme.onSurfaceVariant,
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
                          Text(
                            l10n.conflictAuditSpotlight,
                            style: text.titleSmall?.copyWith(
                              color: scheme.onTertiaryContainer,
                            ),
                          ),
                          const SizedBox(height: LegalHubTheme.space2xs),
                          Text(
                            trail.spotlight,
                            style: text.bodySmall?.copyWith(
                              color: scheme.onTertiaryContainer,
                            ),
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
                        color: scheme.surfaceContainerLowest,
                        borderRadius: const BorderRadius.all(
                          Radius.circular(LegalHubTheme.radiusLg),
                        ),
                        border: Border.all(color: scheme.outlineVariant),
                      ),
                      child: Row(
                        children: <Widget>[
                          Icon(
                            Icons.verified_user_outlined,
                            size: 20,
                            color: scheme.primary,
                          ),
                          const SizedBox(width: LegalHubTheme.spaceSm),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: <Widget>[
                                Text(
                                  l10n.conflictAuditSystemStatus,
                                  style: text.bodyMedium,
                                ),
                                Text(
                                  l10n.conflictAuditSync,
                                  style: text.bodySmall?.copyWith(
                                    color: scheme.onSurfaceVariant,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          LabelChip(
                            label: l10n.conflictAuditIso,
                            background: scheme.primaryContainer,
                            foreground: scheme.onPrimaryContainer,
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: LegalHubTheme.spaceSm),
                    Text(
                      l10n.conflictAuditNotice,
                      style: text.bodySmall?.copyWith(
                        color: scheme.onSurfaceVariant,
                      ),
                    ),
                  ],
                );
              },
            ),
      ),
    );
  }

  String _grouped(int value) {
    final String raw = value.toString();
    final StringBuffer buffer = StringBuffer();
    for (int i = 0; i < raw.length; i++) {
      if (i > 0 && (raw.length - i) % 3 == 0) {
        buffer.write(',');
      }
      buffer.write(raw[i]);
    }
    return buffer.toString();
  }

  void _demo(BuildContext context, AppLocalizations l10n) {
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text(l10n.conflictAuditDemo)));
  }

  void _showEntry(
    BuildContext context,
    AppLocalizations l10n,
    AuditEntry entry,
  ) {
    showModalBottomSheet<void>(
      context: context,
      showDragHandle: true,
      builder: (BuildContext context) {
        return SafeArea(
          child: Padding(
            padding: const EdgeInsetsDirectional.all(LegalHubTheme.spaceMd),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Text(
                  entry.action,
                  style: Theme.of(context).textTheme.titleMedium,
                ),
                const SizedBox(height: LegalHubTheme.spaceSm),
                Text(
                  '${entry.date} · ${entry.time}',
                  style: Theme.of(context).textTheme.bodySmall,
                ),
                Text(
                  '${entry.name} · ${entry.badge}',
                  style: Theme.of(context).textTheme.bodySmall,
                ),
                Text(
                  '${l10n.conflictAuditMatter}: ${entry.matter}',
                  style: Theme.of(context).textTheme.bodySmall,
                ),
                const SizedBox(height: LegalHubTheme.spaceSm),
                Text(l10n.conflictAuditImmutable),
              ],
            ),
          ),
        );
      },
    );
  }
}

class _CounterCard extends StatelessWidget {
  const _CounterCard({required this.label, required this.value});

  final String label;
  final String value;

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

class _AuditRow extends StatelessWidget {
  const _AuditRow({required this.entry, required this.onOpen});

  final AuditEntry entry;
  final VoidCallback onOpen;

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l10n = AppLocalizations.of(context);
    final ColorScheme scheme = Theme.of(context).colorScheme;
    final TextTheme text = Theme.of(context).textTheme;
    final (
      String label,
      Color background,
      Color foreground,
    ) = switch (entry.status) {
      AuditStatus.verified => (
        l10n.conflictAuditVerified,
        scheme.primaryContainer,
        scheme.onPrimaryContainer,
      ),
      AuditStatus.flagged => (
        l10n.conflictAuditFlaggedStatus,
        scheme.errorContainer,
        scheme.onErrorContainer,
      ),
      AuditStatus.overridden => (
        l10n.conflictAuditOverridden,
        scheme.tertiaryContainer,
        scheme.onTertiaryContainer,
      ),
    };
    return Container(
      padding: const EdgeInsetsDirectional.all(LegalHubTheme.spaceSm),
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
          CircleAvatar(
            radius: 16,
            backgroundColor: scheme.primaryContainer,
            foregroundColor: scheme.onPrimaryContainer,
            child: Text(entry.initials, style: text.bodySmall),
          ),
          const SizedBox(width: LegalHubTheme.spaceSm),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Text(
                  '${entry.date} · ${entry.time}',
                  style: text.bodySmall?.copyWith(
                    color: scheme.onSurfaceVariant,
                  ),
                ),
                Text(entry.action, style: text.bodyMedium),
                Text('${entry.name} · ${entry.badge}', style: text.bodySmall),
                Text(
                  '${l10n.conflictAuditMatter}: ${entry.matter}',
                  style: text.bodySmall?.copyWith(
                    color: scheme.onSurfaceVariant,
                  ),
                ),
                const SizedBox(height: LegalHubTheme.space2xs),
                LabelChip(
                  label: label,
                  background: background,
                  foreground: foreground,
                ),
              ],
            ),
          ),
          IconButton(
            onPressed: onOpen,
            icon: const Icon(Icons.open_in_new),
            tooltip: l10n.conflictAuditDetails,
          ),
        ],
      ),
    );
  }
}
