import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:legalhub/app/legalhub_theme.dart';
import 'package:legalhub/app/router.dart';
import 'package:legalhub/app/service_locator.dart';
import 'package:legalhub/core/state/view_state.dart';
import 'package:legalhub/features/conflicts/domain/filing_workspace.dart';
import 'package:legalhub/l10n/app_localizations.dart';
import 'package:legalhub/shared/widgets/widgets.dart';
import 'package:material_ui/material_ui.dart';

import 'filing_workspace_cubit.dart';

/// The Stitch "Filing Submission Workspace" adapted to mobile: the target
/// agency, required attachments, comments, checklist and filing health. W3 of
/// the Phase 10 gap plan; demo-only.
class FilingWorkspaceScreen extends StatelessWidget {
  const FilingWorkspaceScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider<FilingWorkspaceCubit>(
      create: (BuildContext context) =>
          FilingWorkspaceCubit(serviceLocator<FilingWorkspaceGateway>())
            ..load(),
      child: const _FilingSurface(),
    );
  }
}

class _FilingSurface extends StatelessWidget {
  const _FilingSurface();

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l10n = AppLocalizations.of(context);
    return Scaffold(
      appBar: AppBar(title: Text(l10n.conflictFilingTitle)),
      body: SafeArea(
        child: BlocBuilder<FilingWorkspaceCubit, FilingWorkspaceState>(
          builder: (BuildContext context, FilingWorkspaceState state) {
            final ViewState<FilingWorkspace> view = state.view;
            if (view is ViewLoading<FilingWorkspace>) {
              return const Center(child: CircularProgressIndicator());
            }
            if (view is ViewEmpty<FilingWorkspace>) {
              return AppCenteredMessage(text: l10n.conflictFilingTitle);
            }
            if (view is ViewError<FilingWorkspace> ||
                view is ViewOffline<FilingWorkspace> ||
                view is ViewUnauthorized<FilingWorkspace>) {
              return AppCenteredRetry(
                message: l10n.conflictFilingLoadError,
                retryLabel: l10n.retry,
                onRetry: context.read<FilingWorkspaceCubit>().load,
              );
            }
            final FilingWorkspace filing =
                (view as ViewSuccess<FilingWorkspace>).data;
            final TextTheme text = Theme.of(context).textTheme;
            final ColorScheme scheme = Theme.of(context).colorScheme;
            final int uploaded = filing.attachments
                .where((FilingAttachment attachment) => attachment.uploaded)
                .length;
            return ListView(
              padding: const EdgeInsetsDirectional.all(
                LegalHubTheme.marginMobile,
              ),
              children: <Widget>[
                Row(
                  children: <Widget>[
                    LabelChip(
                      label: filing.reference,
                      background: scheme.tertiaryContainer,
                      foreground: scheme.onTertiaryContainer,
                    ),
                    const SizedBox(width: LegalHubTheme.spaceSm),
                    LabelChip(
                      label: filing.status,
                      background: scheme.surfaceContainerHigh,
                      foreground: scheme.onSurfaceVariant,
                    ),
                  ],
                ),
                const SizedBox(height: LegalHubTheme.spaceXs),
                Text(
                  '${l10n.conflictFilingTargetAgency}: ${filing.agency}',
                  style: text.bodySmall,
                ),
                const SizedBox(height: LegalHubTheme.spaceSm),
                Row(
                  children: <Widget>[
                    Expanded(
                      child: OutlinedButton(
                        onPressed: () => _demo(context, l10n),
                        child: Text(l10n.conflictFilingSaveDraft),
                      ),
                    ),
                    const SizedBox(width: LegalHubTheme.spaceSm),
                    Expanded(
                      child: FilledButton(
                        onPressed: () => _demo(context, l10n),
                        child: Text(l10n.conflictFilingSubmit),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: LegalHubTheme.spaceLg),
                Row(
                  children: <Widget>[
                    Expanded(
                      child: Text(
                        l10n.conflictFilingAttachments,
                        style: text.titleMedium,
                      ),
                    ),
                    Text(
                      l10n.conflictFilingUploaded(
                        uploaded,
                        filing.attachments.length,
                      ),
                      style: text.bodySmall?.copyWith(
                        color: scheme.onSurfaceVariant,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: LegalHubTheme.spaceXs),
                for (final FilingAttachment attachment in filing.attachments)
                  _AttachmentRow(attachment: attachment),
                TextButton.icon(
                  onPressed: () => _demo(context, l10n),
                  icon: const Icon(Icons.cloud_upload_outlined),
                  label: Text(l10n.conflictFilingUploadHint),
                ),
                const SizedBox(height: LegalHubTheme.spaceMd),
                Text(l10n.conflictFilingComments, style: text.titleMedium),
                const SizedBox(height: LegalHubTheme.spaceXs),
                TextField(
                  minLines: 3,
                  maxLines: 6,
                  decoration: const InputDecoration(
                    border: OutlineInputBorder(),
                  ),
                ),
                const SizedBox(height: LegalHubTheme.space2xs),
                Text(
                  l10n.conflictFilingCommentsNote,
                  style: text.bodySmall?.copyWith(
                    color: scheme.onSurfaceVariant,
                  ),
                ),
                const SizedBox(height: LegalHubTheme.spaceLg),
                Text(l10n.conflictFilingChecklist, style: text.titleMedium),
                const SizedBox(height: LegalHubTheme.spaceXs),
                for (final FilingChecklistItem item in filing.checklist)
                  _ChecklistRow(item: item),
                const SizedBox(height: LegalHubTheme.spaceLg),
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
                      Text(l10n.conflictFilingHealth, style: text.titleSmall),
                      const SizedBox(height: LegalHubTheme.space2xs),
                      Text(
                        '${filing.complianceScore}%',
                        style: text.headlineSmall,
                      ),
                      Text(
                        l10n.conflictFilingScore,
                        style: text.bodySmall?.copyWith(
                          color: scheme.onSurfaceVariant,
                        ),
                      ),
                      const SizedBox(height: LegalHubTheme.space2xs),
                      Text(
                        l10n.conflictFilingMissing,
                        style: text.bodySmall?.copyWith(color: scheme.error),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: LegalHubTheme.spaceMd),
                OutlinedButton.icon(
                  onPressed: () => context.push(AppRoutes.conflictsFilings),
                  icon: const Icon(Icons.list_alt_outlined),
                  label: Text(l10n.conflictFilingsTitle),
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
    ).showSnackBar(SnackBar(content: Text(l10n.conflictFilingDemo)));
  }
}

class _AttachmentRow extends StatelessWidget {
  const _AttachmentRow({required this.attachment});

  final FilingAttachment attachment;

  @override
  Widget build(BuildContext context) {
    final ColorScheme scheme = Theme.of(context).colorScheme;
    final TextTheme text = Theme.of(context).textTheme;
    return Padding(
      padding: const EdgeInsetsDirectional.only(bottom: LegalHubTheme.spaceXs),
      child: Row(
        children: <Widget>[
          Icon(
            attachment.uploaded
                ? Icons.check_circle_outline
                : Icons.cloud_upload_outlined,
            size: 20,
            color: attachment.uploaded
                ? scheme.primary
                : scheme.onSurfaceVariant,
          ),
          const SizedBox(width: LegalHubTheme.spaceSm),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Text(attachment.name, style: text.bodyMedium),
                Text(
                  attachment.meta,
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

class _ChecklistRow extends StatelessWidget {
  const _ChecklistRow({required this.item});

  final FilingChecklistItem item;

  @override
  Widget build(BuildContext context) {
    final ColorScheme scheme = Theme.of(context).colorScheme;
    final TextTheme text = Theme.of(context).textTheme;
    return Padding(
      padding: const EdgeInsetsDirectional.only(bottom: LegalHubTheme.spaceXs),
      child: Row(
        children: <Widget>[
          Icon(
            item.done
                ? Icons.check_circle_outline
                : Icons.radio_button_unchecked,
            size: 20,
            color: item.done ? scheme.primary : scheme.onSurfaceVariant,
          ),
          const SizedBox(width: LegalHubTheme.spaceSm),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Text(item.label, style: text.bodyMedium),
                Text(
                  item.detail,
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
