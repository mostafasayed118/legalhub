import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:legalhub/app/legalhub_theme.dart';
import 'package:legalhub/app/service_locator.dart';
import 'package:legalhub/core/state/view_state.dart';
import 'package:legalhub/features/conflicts/domain/ethical_wall_audit.dart';
import 'package:legalhub/l10n/app_localizations.dart';
import 'package:legalhub/shared/widgets/widgets.dart';
import 'package:material_ui/material_ui.dart';

import 'ethical_wall_audit_cubit.dart';

/// The Stitch "Ethical Wall Audit" adapted to mobile: the integrity score,
/// the active barriers, the live audit feed and the screened professionals.
/// Demo-only; export/registry render the honest demo note.
class EthicalWallAuditScreen extends StatelessWidget {
  const EthicalWallAuditScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider<EthicalWallAuditCubit>(
      create: (BuildContext context) =>
          EthicalWallAuditCubit(serviceLocator<EthicalWallAuditGateway>())
            ..load(),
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
      appBar: AppBar(title: Text(l10n.conflictWallAuditTitle)),
      body: SafeArea(
        child: BlocBuilder<EthicalWallAuditCubit, EthicalWallAuditState>(
          builder: (BuildContext context, EthicalWallAuditState state) {
            final ViewState<EthicalWallAudit> view = state.view;
            if (view is ViewLoading<EthicalWallAudit>) {
              return const Center(child: CircularProgressIndicator());
            }
            if (view is ViewEmpty<EthicalWallAudit>) {
              return AppCenteredMessage(text: l10n.conflictWallAuditTitle);
            }
            if (view is ViewError<EthicalWallAudit> ||
                view is ViewOffline<EthicalWallAudit> ||
                view is ViewUnauthorized<EthicalWallAudit>) {
              return AppCenteredRetry(
                message: l10n.conflictWallAuditLoadError,
                retryLabel: l10n.retry,
                onRetry: context.read<EthicalWallAuditCubit>().load,
              );
            }
            final EthicalWallAudit audit =
                (view as ViewSuccess<EthicalWallAudit>).data;
            final TextTheme text = Theme.of(context).textTheme;
            final ColorScheme scheme = Theme.of(context).colorScheme;
            return ListView(
              padding: const EdgeInsetsDirectional.all(
                LegalHubTheme.marginMobile,
              ),
              children: <Widget>[
                Wrap(
                  spacing: LegalHubTheme.spaceSm,
                  crossAxisAlignment: WrapCrossAlignment.center,
                  children: <Widget>[
                    LabelChip(
                      label: l10n.conflictWallAuditDetailed,
                      background: scheme.tertiaryContainer,
                      foreground: scheme.onTertiaryContainer,
                    ),
                    OutlinedButton.icon(
                      onPressed: () => _demo(context, l10n),
                      icon: const Icon(Icons.download_outlined),
                      label: Text(l10n.conflictWallAuditExport),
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
                        l10n.conflictWallAuditIntegrity,
                        style: text.bodySmall?.copyWith(
                          color: scheme.onSurfaceVariant,
                        ),
                      ),
                      const SizedBox(height: LegalHubTheme.space2xs),
                      Row(
                        children: <Widget>[
                          Text(
                            '${audit.integrityScore}%',
                            style: text.headlineMedium,
                          ),
                          const SizedBox(width: LegalHubTheme.spaceSm),
                          LabelChip(
                            label: l10n.conflictWallAuditCompliant,
                            background: scheme.secondaryContainer,
                            foreground: scheme.onSecondaryContainer,
                          ),
                        ],
                      ),
                      const SizedBox(height: LegalHubTheme.space2xs),
                      Text(
                        l10n.conflictWallAuditIntegrityBody,
                        style: text.bodySmall?.copyWith(
                          color: scheme.onSurfaceVariant,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: LegalHubTheme.spaceLg),
                Text(l10n.conflictWallAuditBarriers, style: text.titleMedium),
                const SizedBox(height: LegalHubTheme.spaceSm),
                for (final AuditBarrier barrier in audit.barriers)
                  Padding(
                    padding: const EdgeInsetsDirectional.only(
                      bottom: LegalHubTheme.spaceXs,
                    ),
                    child: _BarrierRow(barrier: barrier),
                  ),
                Align(
                  alignment: AlignmentDirectional.centerStart,
                  child: TextButton(
                    onPressed: () => _demo(context, l10n),
                    child: Text(l10n.conflictWallAuditViewAllWalls),
                  ),
                ),
                const SizedBox(height: LegalHubTheme.spaceSm),
                Text(l10n.conflictWallAuditFeed, style: text.titleMedium),
                const SizedBox(height: LegalHubTheme.spaceSm),
                for (final AuditEvent event in audit.events)
                  Padding(
                    padding: const EdgeInsetsDirectional.only(
                      bottom: LegalHubTheme.spaceSm,
                    ),
                    child: _EventRow(event: event),
                  ),
                const SizedBox(height: LegalHubTheme.spaceSm),
                Text(l10n.conflictWallAuditScreened, style: text.titleMedium),
                const SizedBox(height: LegalHubTheme.space2xs),
                Text(
                  l10n.conflictWallAuditScreenedBody,
                  style: text.bodySmall?.copyWith(
                    color: scheme.onSurfaceVariant,
                  ),
                ),
                const SizedBox(height: LegalHubTheme.spaceSm),
                for (final ScreenedProfessional person in audit.screened)
                  Padding(
                    padding: const EdgeInsetsDirectional.only(
                      bottom: LegalHubTheme.spaceXs,
                    ),
                    child: _ScreenedRow(person: person),
                  ),
                Align(
                  alignment: AlignmentDirectional.centerStart,
                  child: TextButton(
                    onPressed: () => _demo(context, l10n),
                    child: Text(l10n.conflictWallAuditRegistry),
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
    ).showSnackBar(SnackBar(content: Text(l10n.conflictWallAuditDemo)));
  }
}

class _BarrierRow extends StatelessWidget {
  const _BarrierRow({required this.barrier});

  final AuditBarrier barrier;

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l10n = AppLocalizations.of(context);
    final ColorScheme scheme = Theme.of(context).colorScheme;
    final TextTheme text = Theme.of(context).textTheme;
    final bool intact = barrier.state == BarrierState.intact;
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
              Expanded(child: Text(barrier.matter, style: text.titleSmall)),
              const SizedBox(width: LegalHubTheme.spaceSm),
              LabelChip(
                label: intact
                    ? l10n.conflictWallAuditIntactDays(barrier.days)
                    : l10n.conflictWallAuditReviewDays(barrier.days),
                background: intact
                    ? scheme.secondaryContainer
                    : scheme.tertiaryContainer,
                foreground: intact
                    ? scheme.onSecondaryContainer
                    : scheme.onTertiaryContainer,
              ),
            ],
          ),
          const SizedBox(height: LegalHubTheme.space2xs),
          Text(
            '${barrier.group} • ${barrier.lead}',
            style: text.bodySmall?.copyWith(color: scheme.onSurfaceVariant),
          ),
        ],
      ),
    );
  }
}

class _EventRow extends StatelessWidget {
  const _EventRow({required this.event});

  final AuditEvent event;

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l10n = AppLocalizations.of(context);
    final ColorScheme scheme = Theme.of(context).colorScheme;
    final TextTheme text = Theme.of(context).textTheme;
    final (IconData icon, Color tone, String title) = switch (event.kind) {
      AuditEventKind.scan => (
        Icons.check_circle_outline,
        scheme.primary,
        l10n.conflictWallAuditScan,
      ),
      AuditEventKind.denied => (
        Icons.warning_amber_outlined,
        scheme.error,
        l10n.conflictWallAuditDenied,
      ),
      AuditEventKind.onboard => (
        Icons.person_add_alt_1_outlined,
        scheme.primary,
        l10n.conflictWallAuditOnboard,
      ),
    };
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        Icon(icon, size: 20, color: tone),
        const SizedBox(width: LegalHubTheme.spaceSm),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              Row(
                children: <Widget>[
                  Expanded(child: Text(title, style: text.bodyMedium)),
                  Text(
                    event.when,
                    style: text.bodySmall?.copyWith(
                      color: scheme.onSurfaceVariant,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: LegalHubTheme.space2xs),
              Text(event.body, style: text.bodySmall),
              if (event.quote != null) ...<Widget>[
                const SizedBox(height: LegalHubTheme.space2xs),
                Text(
                  event.quote!,
                  style: text.bodySmall?.copyWith(
                    fontStyle: FontStyle.italic,
                    color: scheme.onSurfaceVariant,
                  ),
                ),
              ],
            ],
          ),
        ),
      ],
    );
  }
}

class _ScreenedRow extends StatelessWidget {
  const _ScreenedRow({required this.person});

  final ScreenedProfessional person;

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l10n = AppLocalizations.of(context);
    final ColorScheme scheme = Theme.of(context).colorScheme;
    final TextTheme text = Theme.of(context).textTheme;
    return Row(
      children: <Widget>[
        Icon(Icons.shield_outlined, size: 20, color: scheme.primary),
        const SizedBox(width: LegalHubTheme.spaceSm),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              Text(person.name, style: text.bodyMedium),
              Text(
                person.role,
                style: text.bodySmall?.copyWith(color: scheme.onSurfaceVariant),
              ),
            ],
          ),
        ),
        Text(
          l10n.conflictWallAuditActiveWalls(person.walls),
          style: text.bodySmall,
        ),
      ],
    );
  }
}
