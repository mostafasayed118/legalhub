import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:legalhub/app/legalhub_theme.dart';
import 'package:legalhub/app/service_locator.dart';
import 'package:legalhub/features/conflicts/domain/conflict_waiver.dart';
import 'package:legalhub/l10n/app_localizations.dart';
import 'package:legalhub/shared/formatting/date_formatting.dart';
import 'package:legalhub/shared/widgets/widgets.dart';
import 'package:material_ui/material_ui.dart';

import 'conflict_waiver_request_cubit.dart';

/// The Stitch "Request Conflict Waiver" form (W1 of the Phase 10 gap plan).
///
/// Demo-only: the context card mirrors the design's detected conflict, the
/// justification is submitted through [ConflictWaiverGateway.request], and
/// the screen pops with `true` so the status surface reloads. Document
/// upload is represented by the design's attached report; the picker lands
/// with a server slice.
class ConflictWaiverRequestScreen extends StatelessWidget {
  const ConflictWaiverRequestScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider<ConflictWaiverRequestCubit>(
      create: (BuildContext context) =>
          ConflictWaiverRequestCubit(serviceLocator<ConflictWaiverGateway>()),
      child: const _WaiverRequestSurface(),
    );
  }
}

class _WaiverRequestSurface extends StatefulWidget {
  const _WaiverRequestSurface();

  @override
  State<_WaiverRequestSurface> createState() => _WaiverRequestSurfaceState();
}

class _WaiverRequestSurfaceState extends State<_WaiverRequestSurface> {
  static const String _entity = 'Vanguard Logistics Corp';
  static const String _reference = 'VLC-2024-EXP-08';
  static const String _practiceArea = 'Corporate Litigation';
  static const String _partner = 'Eleanor Thorne';
  static final DateTime _detectedAt = DateTime.utc(2023, 10, 24);

  final TextEditingController _justification = TextEditingController();
  bool _urgent = false;
  String? _justificationError;

  @override
  void dispose() {
    _justification.dispose();
    super.dispose();
  }

  Future<void> _submit(BuildContext context) async {
    final AppLocalizations l10n = AppLocalizations.of(context);
    final String text = _justification.text.trim();
    if (text.length < 50) {
      setState(() {
        _justificationError = l10n.conflictWaiverJustificationTooShort;
      });
      return;
    }
    setState(() => _justificationError = null);
    final ConflictWaiver? created = await context
        .read<ConflictWaiverRequestCubit>()
        .submit(
          ConflictWaiverDraft(
            entityName: _entity,
            reference: _reference,
            practiceArea: _practiceArea,
            justification: text,
            urgent: _urgent,
          ),
        );
    if (!context.mounted) {
      return;
    }
    if (created != null) {
      context.pop(true);
      return;
    }
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text(l10n.conflictWaiverSubmitFailed)));
  }

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l10n = AppLocalizations.of(context);
    final ColorScheme scheme = Theme.of(context).colorScheme;
    final TextTheme text = Theme.of(context).textTheme;
    return Scaffold(
      appBar: AppBar(title: Text(l10n.conflictWaiverRequestTitle)),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsetsDirectional.all(LegalHubTheme.marginMobile),
          children: <Widget>[
            Text(l10n.conflictWaiverRequestBody, style: text.bodyMedium),
            const SizedBox(height: LegalHubTheme.spaceMd),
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
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  Row(
                    children: <Widget>[
                      Expanded(
                        child: Text(
                          l10n.conflictWaiverEntityLabel,
                          style: text.bodySmall?.copyWith(
                            color: scheme.onSurfaceVariant,
                          ),
                        ),
                      ),
                      const SizedBox(width: LegalHubTheme.spaceSm),
                      LabelChip(
                        label: l10n.conflictWaiverConflictDetected,
                        background: scheme.errorContainer,
                        foreground: scheme.onErrorContainer,
                      ),
                    ],
                  ),
                  const SizedBox(height: LegalHubTheme.space2xs),
                  Text(_entity, style: text.titleMedium),
                  const SizedBox(height: LegalHubTheme.spaceSm),
                  _ContextRow(
                    label: l10n.conflictWaiverMatterRef,
                    value: _reference,
                  ),
                  _ContextRow(
                    label: l10n.conflictWaiverAssignedPartner,
                    value: _partner,
                  ),
                  _ContextRow(
                    label: l10n.conflictWaiverDetectionDate,
                    value: formatMediumDate(l10n, _detectedAt.toLocal()),
                  ),
                ],
              ),
            ),
            const SizedBox(height: LegalHubTheme.spaceLg),
            Text(l10n.conflictWaiverJustificationLabel, style: text.titleSmall),
            const SizedBox(height: LegalHubTheme.spaceXs),
            TextField(
              controller: _justification,
              minLines: 5,
              maxLines: 10,
              maxLength: 5000,
              textCapitalization: TextCapitalization.sentences,
              decoration: InputDecoration(
                hintText: l10n.conflictWaiverJustificationHint,
                errorText: _justificationError,
                border: const OutlineInputBorder(),
                alignLabelWithHint: true,
              ),
              onChanged: (_) {
                if (_justificationError != null) {
                  setState(() => _justificationError = null);
                }
              },
            ),
            const SizedBox(height: LegalHubTheme.spaceSm),
            SwitchListTile(
              value: _urgent,
              onChanged: (bool value) => setState(() => _urgent = value),
              title: Text(l10n.conflictWaiverUrgentTitle),
              subtitle: Text(l10n.conflictWaiverUrgentBody),
              contentPadding: EdgeInsets.zero,
            ),
            const SizedBox(height: LegalHubTheme.spaceSm),
            Text(l10n.conflictWaiverDocumentsTitle, style: text.titleSmall),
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
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  Row(
                    children: <Widget>[
                      Icon(
                        Icons.description_outlined,
                        size: 20,
                        color: scheme.onSurfaceVariant,
                      ),
                      const SizedBox(width: LegalHubTheme.spaceSm),
                      Expanded(
                        child: Text(
                          'Conflict_Analysis_Report.pdf',
                          style: text.bodyMedium,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: LegalHubTheme.spaceXs),
                  Text(
                    l10n.conflictWaiverDocumentsDemo,
                    style: text.bodySmall?.copyWith(
                      color: scheme.onSurfaceVariant,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: LegalHubTheme.spaceLg),
            BlocBuilder<ConflictWaiverRequestCubit, ConflictWaiverRequestState>(
              builder:
                  (BuildContext context, ConflictWaiverRequestState state) {
                    return FilledButton(
                      onPressed: state.submitting
                          ? null
                          : () => _submit(context),
                      child: state.submitting
                          ? const SizedBox.square(
                              dimension: 18,
                              child: CircularProgressIndicator(strokeWidth: 2),
                            )
                          : Text(l10n.conflictWaiverSubmit),
                    );
                  },
            ),
            const SizedBox(height: LegalHubTheme.spaceSm),
            Text(
              l10n.conflictWaiverAffirmation,
              style: text.bodySmall?.copyWith(color: scheme.onSurfaceVariant),
            ),
          ],
        ),
      ),
    );
  }
}

class _ContextRow extends StatelessWidget {
  const _ContextRow({required this.label, required this.value});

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
