import 'package:go_router/go_router.dart';
import 'package:legalhub/app/legalhub_theme.dart';
import 'package:legalhub/app/router.dart';
import 'package:legalhub/l10n/app_localizations.dart';
import 'package:legalhub/shared/widgets/widgets.dart';
import 'package:material_ui/material_ui.dart';

/// The Stitch "Take Action: Conflict Resolution" procedure selector (W1 of
/// the Phase 10 gap plan).
///
/// Four procedures with their estimates; Request Waiver opens the real request
/// form, the server-side procedures render the honest demo note, and Cancel
/// pops back.
class ConflictTakeActionScreen extends StatelessWidget {
  const ConflictTakeActionScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l10n = AppLocalizations.of(context);
    final ColorScheme scheme = Theme.of(context).colorScheme;
    final TextTheme text = Theme.of(context).textTheme;
    return Scaffold(
      appBar: AppBar(title: Text(l10n.conflictActionTitle)),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsetsDirectional.all(LegalHubTheme.marginMobile),
          children: <Widget>[
            Align(
              alignment: AlignmentDirectional.centerStart,
              child: LabelChip(
                label: l10n.conflictActionRequired,
                background: scheme.errorContainer,
                foreground: scheme.onErrorContainer,
              ),
            ),
            const SizedBox(height: LegalHubTheme.spaceSm),
            Text(l10n.conflictActionBody, style: text.bodyMedium),
            const SizedBox(height: LegalHubTheme.spaceMd),
            _ProcedureCard(
              icon: Icons.security_outlined,
              title: l10n.conflictActionEthicalWall,
              eta: l10n.conflictActionEthicalWallEta,
              body: l10n.conflictActionEthicalWallBody,
              onSelect: () => context.push(AppRoutes.conflictsEthicalWall),
            ),
            const SizedBox(height: LegalHubTheme.spaceSm),
            _ProcedureCard(
              icon: Icons.assignment_outlined,
              title: l10n.conflictActionWaiver,
              eta: l10n.conflictActionWaiverEta,
              body: l10n.conflictActionWaiverBody,
              onSelect: () => context.push(AppRoutes.conflictsWaiverRequest),
            ),
            const SizedBox(height: LegalHubTheme.spaceSm),
            _ProcedureCard(
              icon: Icons.gavel_outlined,
              title: l10n.conflictActionEscalate,
              eta: l10n.conflictActionEscalateEta,
              body: l10n.conflictActionEscalateBody,
              onSelect: () => _demo(context, l10n),
            ),
            const SizedBox(height: LegalHubTheme.spaceSm),
            _ProcedureCard(
              icon: Icons.policy_outlined,
              title: l10n.conflictActionDisclosure,
              eta: l10n.conflictActionDisclosureEta,
              body: l10n.conflictActionDisclosureBody,
              onSelect: () => _demo(context, l10n),
            ),
            const SizedBox(height: LegalHubTheme.spaceSm),
            TextButton(
              onPressed: () => context.pop(),
              child: Text(l10n.conflictActionCancel),
            ),
          ],
        ),
      ),
    );
  }

  void _demo(BuildContext context, AppLocalizations l10n) {
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text(l10n.conflictActionDemo)));
  }
}

class _ProcedureCard extends StatelessWidget {
  const _ProcedureCard({
    required this.icon,
    required this.title,
    required this.eta,
    required this.body,
    required this.onSelect,
  });

  final IconData icon;
  final String title;
  final String eta;
  final String body;
  final VoidCallback onSelect;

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
              Icon(icon, size: 22, color: scheme.primary),
              const SizedBox(width: LegalHubTheme.spaceSm),
              Expanded(child: Text(title, style: text.titleSmall)),
            ],
          ),
          const SizedBox(height: LegalHubTheme.spaceXs),
          Row(
            children: <Widget>[
              Icon(Icons.schedule, size: 16, color: scheme.onSurfaceVariant),
              const SizedBox(width: LegalHubTheme.space2xs),
              Text(
                eta,
                style: text.bodySmall?.copyWith(color: scheme.onSurfaceVariant),
              ),
            ],
          ),
          const SizedBox(height: LegalHubTheme.spaceXs),
          Text(body, style: text.bodySmall),
          const SizedBox(height: LegalHubTheme.spaceXs),
          Align(
            alignment: AlignmentDirectional.centerEnd,
            child: TextButton.icon(
              onPressed: onSelect,
              iconAlignment: IconAlignment.end,
              icon: const Icon(Icons.arrow_forward, size: 18),
              label: Text(l10n.conflictActionSelect),
            ),
          ),
        ],
      ),
    );
  }
}
