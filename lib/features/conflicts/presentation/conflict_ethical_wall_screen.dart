import 'package:go_router/go_router.dart';
import 'package:legalhub/app/legalhub_theme.dart';
import 'package:legalhub/l10n/app_localizations.dart';
import 'package:legalhub/shared/widgets/widgets.dart';
import 'package:material_ui/material_ui.dart';

/// The Stitch "Resolution Action: Ethical Wall" configuration screen (W1 of
/// the Phase 10 gap plan): matter context, blocked practice areas, targeted
/// professional isolation, security protocols, the compliance quote, the
/// workflow status, and the deploy action (demo-only, confirm-gated).
class ConflictEthicalWallScreen extends StatefulWidget {
  const ConflictEthicalWallScreen({super.key});

  @override
  State<ConflictEthicalWallScreen> createState() =>
      _ConflictEthicalWallScreenState();
}

class _ConflictEthicalWallScreenState extends State<ConflictEthicalWallScreen> {
  static const String _matterRef = 'MTR-9921-ALPHA';
  static const String _entity = 'Standard Chartered FinTech Group';

  final Set<String> _areas = <String>{'mergers', 'litigation'};
  final Set<String> _blocked = <String>{};

  bool _restrictDocs = true;
  bool _disableCalendar = true;
  bool _emailMonitoring = false;
  bool _physicalSeparation = false;

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l10n = AppLocalizations.of(context);
    final ColorScheme scheme = Theme.of(context).colorScheme;
    final TextTheme text = Theme.of(context).textTheme;
    return Scaffold(
      appBar: AppBar(
        // Pass 3 Fix 3 follow-up: AppBar forces softWrap false on its
        // title subtree, so the earlier maxLines/overflow change never
        // wrapped on device. Opt back into wrapping and give the two
        // lines room (the 56dp default toolbar clips the second line).
        toolbarHeight: 72,
        title: Text(
          l10n.conflictWallTitle,
          maxLines: 2,
          overflow: TextOverflow.visible,
          softWrap: true,
        ),
      ),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsetsDirectional.all(LegalHubTheme.marginMobile),
          children: <Widget>[
            Text(l10n.conflictWallStep, style: text.titleMedium),
            const SizedBox(height: LegalHubTheme.spaceXs),
            Text(l10n.conflictWallBody, style: text.bodyMedium),
            const SizedBox(height: LegalHubTheme.spaceMd),
            _sectionCard(
              context,
              children: <Widget>[
                _sectionTitle(context, l10n.conflictWallMatter),
                const SizedBox(height: LegalHubTheme.spaceXs),
                Text(_matterRef, style: text.titleSmall),
                const SizedBox(height: LegalHubTheme.space2xs),
                Text(
                  '${l10n.conflictWallClientEntity}: $_entity',
                  style: text.bodySmall,
                ),
                const SizedBox(height: LegalHubTheme.space2xs),
                Text(
                  l10n.conflictWallActiveConflict,
                  style: text.bodySmall?.copyWith(color: scheme.error),
                ),
              ],
            ),
            const SizedBox(height: LegalHubTheme.spaceLg),
            Wrap(
              spacing: LegalHubTheme.spaceSm,
              runSpacing: LegalHubTheme.spaceXs,
              crossAxisAlignment: WrapCrossAlignment.center,
              children: <Widget>[
                Text(
                  l10n.conflictWallScope,
                  style: Theme.of(context).textTheme.titleMedium,
                ),
                LabelChip(
                  label: l10n.conflictWallAdminOverride,
                  background: scheme.tertiaryContainer,
                  foreground: scheme.onTertiaryContainer,
                ),
              ],
            ),
            const SizedBox(height: LegalHubTheme.space2xs),
            Text(l10n.conflictWallScopeBody, style: text.bodySmall),
            const SizedBox(height: LegalHubTheme.spaceSm),
            Text(l10n.conflictWallBlockedAreas, style: text.titleSmall),
            const SizedBox(height: LegalHubTheme.spaceXs),
            Wrap(
              spacing: LegalHubTheme.spaceSm,
              runSpacing: LegalHubTheme.spaceXs,
              children: <Widget>[
                _areaChip('mergers', l10n.conflictWallAreaMergers),
                _areaChip('litigation', l10n.conflictWallAreaLitigation),
                _areaChip('ip', l10n.conflictWallAreaIp),
                _areaChip('tax', l10n.conflictWallAreaTax),
              ],
            ),
            const SizedBox(height: LegalHubTheme.spaceMd),
            Text(l10n.conflictWallIsolation, style: text.titleSmall),
            const SizedBox(height: LegalHubTheme.spaceXs),
            _personRow(
              context,
              id: 'jonathan',
              name: 'Jonathan Thorne',
              role: 'Senior Partner | Corporate',
            ),
            _personRow(
              context,
              id: 'elena',
              name: 'Elena Rodriguez',
              role: 'Associate | Capital Markets',
            ),
            Align(
              alignment: AlignmentDirectional.centerStart,
              child: TextButton.icon(
                onPressed: () => _demo(context, l10n),
                icon: const Icon(Icons.person_add_alt_1_outlined),
                label: Text(l10n.conflictWallAddIndividual),
              ),
            ),
            const SizedBox(height: LegalHubTheme.spaceLg),
            Text(l10n.conflictWallProtocols, style: text.titleMedium),
            const SizedBox(height: LegalHubTheme.spaceXs),
            SwitchListTile(
              value: _restrictDocs,
              onChanged: (bool value) => setState(() => _restrictDocs = value),
              title: Text(l10n.conflictWallProtocolDocs),
              subtitle: Text(l10n.conflictWallProtocolDocsBody),
              contentPadding: EdgeInsets.zero,
            ),
            SwitchListTile(
              value: _disableCalendar,
              onChanged: (bool value) =>
                  setState(() => _disableCalendar = value),
              title: Text(l10n.conflictWallProtocolCalendar),
              subtitle: Text(l10n.conflictWallProtocolCalendarBody),
              contentPadding: EdgeInsets.zero,
            ),
            SwitchListTile(
              value: _emailMonitoring,
              onChanged: (bool value) =>
                  setState(() => _emailMonitoring = value),
              title: Text(l10n.conflictWallProtocolEmail),
              subtitle: Text(l10n.conflictWallProtocolEmailBody),
              contentPadding: EdgeInsets.zero,
            ),
            SwitchListTile(
              value: _physicalSeparation,
              onChanged: (bool value) =>
                  setState(() => _physicalSeparation = value),
              title: Text(l10n.conflictWallProtocolPhysical),
              subtitle: Text(l10n.conflictWallProtocolPhysicalBody),
              contentPadding: EdgeInsets.zero,
            ),
            const SizedBox(height: LegalHubTheme.spaceMd),
            _sectionCard(
              context,
              children: <Widget>[
                Text(
                  l10n.conflictWallQuote,
                  style: text.bodyMedium?.copyWith(fontStyle: FontStyle.italic),
                ),
                const SizedBox(height: LegalHubTheme.spaceXs),
                Text(
                  l10n.conflictWallQuoteBy,
                  style: text.bodySmall?.copyWith(
                    color: scheme.onSurfaceVariant,
                  ),
                ),
              ],
            ),
            const SizedBox(height: LegalHubTheme.spaceLg),
            Text(l10n.conflictWallWorkflow, style: text.titleMedium),
            const SizedBox(height: LegalHubTheme.spaceXs),
            _workflowRow(
              context,
              label: l10n.conflictWallWorkflowDetected,
              detail: 'Oct 12, 09:14',
              done: true,
            ),
            _workflowRow(
              context,
              label: l10n.conflictWallWorkflowReviewed,
              detail: 'Oct 12, 11:30',
              done: true,
            ),
            _workflowRow(
              context,
              label: l10n.conflictWallWorkflowConfig,
              detail: l10n.conflictWallWorkflowPending,
              done: false,
            ),
            const SizedBox(height: LegalHubTheme.spaceXs),
            Text(
              '${l10n.conflictWallConfigStatus}: ${l10n.conflictWallConfigValid}',
              style: text.bodySmall?.copyWith(color: scheme.primary),
            ),
            const SizedBox(height: LegalHubTheme.spaceLg),
            OutlinedButton(
              onPressed: () => _demo(context, l10n),
              child: Text(l10n.conflictWallSaveDraft),
            ),
            const SizedBox(height: LegalHubTheme.spaceXs),
            TextButton(
              onPressed: () => context.pop(),
              child: Text(l10n.conflictActionCancel),
            ),
            const SizedBox(height: LegalHubTheme.spaceXs),
            FilledButton(
              onPressed: () => _deploy(context, l10n),
              child: Text(l10n.conflictWallDeploy),
            ),
          ],
        ),
      ),
    );
  }

  Widget _areaChip(String id, String label) {
    return FilterChip(
      label: Text(label),
      selected: _areas.contains(id),
      onSelected: (bool selected) => setState(() {
        if (selected) {
          _areas.add(id);
        } else {
          _areas.remove(id);
        }
      }),
    );
  }

  Widget _personRow(
    BuildContext context, {
    required String id,
    required String name,
    required String role,
  }) {
    final AppLocalizations l10n = AppLocalizations.of(context);
    final TextTheme text = Theme.of(context).textTheme;
    final ColorScheme scheme = Theme.of(context).colorScheme;
    final bool blocked = _blocked.contains(id);
    return Padding(
      padding: const EdgeInsetsDirectional.only(bottom: LegalHubTheme.spaceXs),
      child: Row(
        children: <Widget>[
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Text(name, style: text.bodyMedium),
                Text(
                  role,
                  style: text.bodySmall?.copyWith(
                    color: scheme.onSurfaceVariant,
                  ),
                ),
              ],
            ),
          ),
          OutlinedButton(
            // The outlined button theme minimumSize is Size.fromHeight(48)
            // (infinite width), invalid inside this Row's unbounded width.
            style: OutlinedButton.styleFrom(minimumSize: const Size(88, 48)),
            onPressed: () => setState(() {
              if (blocked) {
                _blocked.remove(id);
              } else {
                _blocked.add(id);
              }
            }),
            child: Text(
              blocked ? l10n.conflictWallBlocked : l10n.conflictWallBlock,
            ),
          ),
        ],
      ),
    );
  }

  Widget _workflowRow(
    BuildContext context, {
    required String label,
    required String detail,
    required bool done,
  }) {
    final ColorScheme scheme = Theme.of(context).colorScheme;
    final TextTheme text = Theme.of(context).textTheme;
    return Padding(
      padding: const EdgeInsetsDirectional.only(bottom: LegalHubTheme.space2xs),
      child: Row(
        children: <Widget>[
          Icon(
            done ? Icons.check_circle_outline : Icons.radio_button_unchecked,
            size: 20,
            color: done ? scheme.primary : scheme.onSurfaceVariant,
          ),
          const SizedBox(width: LegalHubTheme.spaceSm),
          Expanded(child: Text(label, style: text.bodyMedium)),
          Text(
            detail,
            style: text.bodySmall?.copyWith(color: scheme.onSurfaceVariant),
          ),
        ],
      ),
    );
  }

  Widget _sectionTitle(BuildContext context, String title) {
    return Text(title, style: Theme.of(context).textTheme.titleSmall);
  }

  Widget _sectionCard(BuildContext context, {required List<Widget> children}) {
    final ColorScheme scheme = Theme.of(context).colorScheme;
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
        children: children,
      ),
    );
  }

  void _demo(BuildContext context, AppLocalizations l10n) {
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text(l10n.conflictWallDemo)));
  }

  Future<void> _deploy(BuildContext context, AppLocalizations l10n) async {
    final bool? confirmed = await showConfirmDialog(
      context: context,
      title: l10n.conflictWallDeployTitle,
      content: Text(l10n.conflictWallDeployBody),
      confirmLabel: l10n.conflictWallDeployConfirm,
    );
    if (confirmed != true || !context.mounted) {
      return;
    }
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text(l10n.conflictWallDeployed)));
    context.pop(true);
  }
}
