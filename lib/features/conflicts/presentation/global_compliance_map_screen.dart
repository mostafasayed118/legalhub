import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:legalhub/app/legalhub_theme.dart';
import 'package:legalhub/app/router.dart';
import 'package:legalhub/app/service_locator.dart';
import 'package:legalhub/core/state/view_state.dart';
import 'package:legalhub/features/conflicts/domain/global_compliance_map.dart';
import 'package:legalhub/l10n/app_localizations.dart';
import 'package:legalhub/shared/widgets/widgets.dart';
import 'package:material_ui/material_ui.dart';

import 'global_compliance_map_cubit.dart';

/// The Stitch "Global Compliance Map" adapted to mobile: the risk legend, the
/// jurisdiction cards, the active global matters and the export action. W3 of
/// the Phase 10 gap plan; demo-only.
class GlobalComplianceMapScreen extends StatelessWidget {
  const GlobalComplianceMapScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider<GlobalComplianceMapCubit>(
      create: (BuildContext context) =>
          GlobalComplianceMapCubit(serviceLocator<GlobalComplianceMapGateway>())
            ..load(),
      child: const _MapSurface(),
    );
  }
}

class _MapSurface extends StatelessWidget {
  const _MapSurface();

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l10n = AppLocalizations.of(context);
    return Scaffold(
      appBar: AppBar(title: Text(l10n.conflictMapTitle)),
      body: SafeArea(
        child: BlocBuilder<GlobalComplianceMapCubit, GlobalComplianceMapState>(
          builder: (BuildContext context, GlobalComplianceMapState state) {
            final ViewState<GlobalComplianceMap> view = state.view;
            if (view is ViewLoading<GlobalComplianceMap>) {
              return const Center(child: CircularProgressIndicator());
            }
            if (view is ViewEmpty<GlobalComplianceMap>) {
              return AppCenteredMessage(text: l10n.conflictMapTitle);
            }
            if (view is ViewError<GlobalComplianceMap> ||
                view is ViewOffline<GlobalComplianceMap> ||
                view is ViewUnauthorized<GlobalComplianceMap>) {
              return AppCenteredRetry(
                message: l10n.conflictMapLoadError,
                retryLabel: l10n.retry,
                onRetry: context.read<GlobalComplianceMapCubit>().load,
              );
            }
            final GlobalComplianceMap map =
                (view as ViewSuccess<GlobalComplianceMap>).data;
            final TextTheme text = Theme.of(context).textTheme;
            final ColorScheme scheme = Theme.of(context).colorScheme;
            return ListView(
              padding: const EdgeInsetsDirectional.all(
                LegalHubTheme.marginMobile,
              ),
              children: <Widget>[
                Wrap(
                  spacing: LegalHubTheme.spaceSm,
                  children: <Widget>[
                    LabelChip(
                      label: l10n.conflictMapRiskElevated,
                      background: scheme.errorContainer,
                      foreground: scheme.onErrorContainer,
                    ),
                    LabelChip(
                      label: l10n.conflictMapRiskModerate,
                      background: scheme.tertiaryContainer,
                      foreground: scheme.onTertiaryContainer,
                    ),
                    LabelChip(
                      label: l10n.conflictMapRiskStandard,
                      background: scheme.secondaryContainer,
                      foreground: scheme.onSecondaryContainer,
                    ),
                  ],
                ),
                const SizedBox(height: LegalHubTheme.spaceMd),
                for (final ComplianceJurisdiction jurisdiction
                    in map.jurisdictions)
                  _JurisdictionCard(jurisdiction: jurisdiction),
                const SizedBox(height: LegalHubTheme.spaceLg),
                Row(
                  children: <Widget>[
                    Expanded(
                      child: Text(
                        l10n.conflictMapMatters,
                        style: text.titleMedium,
                      ),
                    ),
                    TextButton(
                      onPressed: () => _demo(context, l10n),
                      child: Text(l10n.conflictMapViewAll),
                    ),
                  ],
                ),
                for (final GlobalMatter matter in map.matters)
                  Padding(
                    padding: const EdgeInsetsDirectional.only(
                      bottom: LegalHubTheme.spaceSm,
                    ),
                    child: _MatterCard(matter: matter),
                  ),
                const SizedBox(height: LegalHubTheme.spaceSm),
                OutlinedButton.icon(
                  onPressed: () => _demo(context, l10n),
                  icon: const Icon(Icons.download_outlined),
                  label: Text(l10n.conflictMapExport),
                ),
                const SizedBox(height: LegalHubTheme.spaceXs),
                OutlinedButton.icon(
                  onPressed: () => context.push(AppRoutes.conflictsFiling),
                  icon: const Icon(Icons.upload_file_outlined),
                  label: Text(l10n.conflictFilingTitle),
                ),
                const SizedBox(height: LegalHubTheme.spaceXs),
                OutlinedButton.icon(
                  onPressed: () => context.push(AppRoutes.conflictsAuditTrail),
                  icon: const Icon(Icons.receipt_long_outlined),
                  label: Text(l10n.conflictAuditTitle),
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
    ).showSnackBar(SnackBar(content: Text(l10n.conflictMapDemo)));
  }
}

class _JurisdictionCard extends StatelessWidget {
  const _JurisdictionCard({required this.jurisdiction});

  final ComplianceJurisdiction jurisdiction;

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l10n = AppLocalizations.of(context);
    final ColorScheme scheme = Theme.of(context).colorScheme;
    final TextTheme text = Theme.of(context).textTheme;
    final (
      String label,
      Color background,
      Color foreground,
    ) = switch (jurisdiction.risk) {
      MapRisk.elevated => (
        l10n.conflictMapRiskElevated,
        scheme.errorContainer,
        scheme.onErrorContainer,
      ),
      MapRisk.moderate => (
        l10n.conflictMapRiskModerate,
        scheme.tertiaryContainer,
        scheme.onTertiaryContainer,
      ),
      MapRisk.standard => (
        l10n.conflictMapRiskStandard,
        scheme.secondaryContainer,
        scheme.onSecondaryContainer,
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
                child: Text(jurisdiction.country, style: text.titleSmall),
              ),
              LabelChip(
                label: label,
                background: background,
                foreground: foreground,
              ),
            ],
          ),
          const SizedBox(height: LegalHubTheme.spaceXs),
          Text(
            '${l10n.conflictMapRegulator}: ${jurisdiction.regulator}',
            style: text.bodySmall,
          ),
          Text(
            '${l10n.conflictMapStatute}: ${jurisdiction.statute}',
            style: text.bodySmall,
          ),
        ],
      ),
    );
  }
}

class _MatterCard extends StatelessWidget {
  const _MatterCard({required this.matter});

  final GlobalMatter matter;

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l10n = AppLocalizations.of(context);
    final ColorScheme scheme = Theme.of(context).colorScheme;
    final TextTheme text = Theme.of(context).textTheme;
    final bool action = matter.status == GlobalMatterStatus.actionRequired;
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
              Expanded(child: Text(matter.title, style: text.titleSmall)),
              LabelChip(
                label: action
                    ? l10n.conflictMapActionReq
                    : l10n.conflictMapInReview,
                background: action
                    ? scheme.errorContainer
                    : scheme.tertiaryContainer,
                foreground: action
                    ? scheme.onErrorContainer
                    : scheme.onTertiaryContainer,
              ),
            ],
          ),
          const SizedBox(height: LegalHubTheme.space2xs),
          Text(matter.description, style: text.bodySmall),
          const SizedBox(height: LegalHubTheme.space2xs),
          Text(
            matter.region,
            style: text.bodySmall?.copyWith(color: scheme.onSurfaceVariant),
          ),
        ],
      ),
    );
  }
}
