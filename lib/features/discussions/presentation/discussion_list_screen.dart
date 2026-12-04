import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import 'package:legalhub/app/legalhub_theme.dart';
import 'package:legalhub/app/router.dart';
import 'package:legalhub/app/service_locator.dart';
import 'package:legalhub/core/state/view_state.dart';
import 'package:legalhub/features/discussions/domain/discussion.dart';
import 'package:legalhub/features/discussions/domain/discussion_gateway.dart';
import 'package:legalhub/l10n/app_localizations.dart';
import 'package:legalhub/shared/formatting/date_formatting.dart';
import 'package:legalhub/shared/responsive/breakpoints.dart';
import 'package:legalhub/shared/widgets/search_action.dart';
import 'package:legalhub/shared/widgets/widgets.dart';
import 'package:material_ui/material_ui.dart';

import 'discussion_cubit.dart';
import 'discussion_state.dart';
import 'discussion_thread_screen.dart';

/// The Stitch "Matter Discussion" list surface (Phase 10 §2.2 promotion; W1
/// promoted it onto the shipped messaging seam, 2026-12-04).
///
/// Renders the assignment-scoped discussions — matter reference, title,
/// last-message preview (only when the wire carries one) and activity date —
/// and opens one transcript on tap. The transcript owns the insert-only
/// composer and the live subscription; this screen is read-only.
///
/// On expanded windows (≥840dp) the screen is a two-pane master/detail: the
/// discussion list stays on the left and the selected transcript renders on
/// the right (the first thread auto-selects once loaded). Compact/medium
/// windows keep push navigation, matching the messaging list.
class DiscussionListScreen extends StatefulWidget {
  const DiscussionListScreen({
    this.initialSelectedThreadId,
    this.initialSelectedThreadTitle,
    super.key,
  });

  /// Deep-link projection: `/discussions/:threadId` on an expanded window
  /// opens the two-pane with this thread selected.
  final String? initialSelectedThreadId;

  /// The deep-linked thread's title (route `extra` when present).
  final String? initialSelectedThreadTitle;

  @override
  State<DiscussionListScreen> createState() => _DiscussionListScreenState();
}

class _DiscussionListScreenState extends State<DiscussionListScreen> {
  String? _selectedThreadId;
  String? _selectedThreadTitle;

  @override
  void initState() {
    super.initState();
    _selectedThreadId = widget.initialSelectedThreadId;
    _selectedThreadTitle = widget.initialSelectedThreadTitle;
  }

  @override
  void didUpdateWidget(DiscussionListScreen oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.initialSelectedThreadId != oldWidget.initialSelectedThreadId) {
      _selectedThreadId = widget.initialSelectedThreadId;
      _selectedThreadTitle = widget.initialSelectedThreadTitle;
    }
  }

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l10n = AppLocalizations.of(context);
    // Device-class decision on the WINDOW width, not the capped content
    // width: at 1024 with a text-scaled rail the content column is ~812,
    // which would otherwise flip the two-pane off on a desktop window.
    final bool twoPane =
        MediaQuery.sizeOf(context).width >= AppBreakpoints.expanded;
    return BlocProvider<DiscussionCubit>(
      create: (BuildContext context) =>
          DiscussionCubit(serviceLocator<DiscussionGateway>()),
      child: twoPane ? _twoPane(context, l10n) : const _ListSurface(),
    );
  }

  Widget _twoPane(BuildContext context, AppLocalizations l10n) {
    final String? selectedId = _selectedThreadId;
    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.discussionsTitle),
        actions: <Widget>[
          IconButton(
            icon: const Icon(Icons.add_comment_outlined),
            tooltip: l10n.discussionsNew,
            onPressed: () => _demo(context, l10n),
          ),
          SearchAction(label: l10n.searchTitle),
        ],
      ),
      body: SafeArea(
        child: TwoPane(
          list: _ListSurface(
            embedded: true,
            selectedThreadId: selectedId,
            onSelectThread: (String id, String title) => setState(() {
              _selectedThreadId = id;
              _selectedThreadTitle = title;
            }),
          ),
          detail: selectedId == null
              ? AppCenteredMessage(text: l10n.discussionsThreadTitle)
              : DiscussionThreadScreen(
                  key: ValueKey<String>(selectedId),
                  threadId: selectedId,
                  threadTitle: _selectedThreadTitle,
                  embedded: true,
                ),
        ),
      ),
    );
  }
}

class _ListSurface extends StatefulWidget {
  const _ListSurface({
    this.embedded = false,
    this.selectedThreadId,
    this.onSelectThread,
  });

  /// True inside the two-pane: the pane owns no Scaffold/AppBar.
  final bool embedded;

  /// The thread rendered by the detail pane (two-pane only).
  final String? selectedThreadId;

  /// Selection callback for two-pane. Null restores push navigation.
  final void Function(String id, String title)? onSelectThread;

  @override
  State<_ListSurface> createState() => _ListSurfaceState();
}

class _ListSurfaceState extends State<_ListSurface> {
  /// Guards the one-time auto-selection of the first loaded thread.
  bool _autoSelected = false;

  @override
  void initState() {
    super.initState();
    // The cubit's initial state is already loading and the fake resolves
    // immediately, so the first frame settles straight into the list.
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) {
        return;
      }
      context.read<DiscussionCubit>().load();
    });
  }

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l10n = AppLocalizations.of(context);
    final bool localOnly = backendIsLocalOnly;
    final Widget body = SafeArea(
      child: BlocBuilder<DiscussionCubit, DiscussionState>(
        builder: (BuildContext context, DiscussionState state) {
          _maybeAutoSelect(state);
          return ViewStateList<DiscussionThread>(
            state: state.threads,
            onRetry: context.read<DiscussionCubit>().load,
            tileBuilder: (BuildContext context, DiscussionThread thread) =>
                _ThreadCard(
                  thread: thread,
                  // Two-pane: select in place. Compact/medium: forward
                  // navigation away from the list (E2E BUG-1).
                  onTap: widget.onSelectThread == null
                      ? () => context.push(
                          AppRoutes.discussionThreadFor(thread.id),
                          extra: thread.title,
                        )
                      : () => widget.onSelectThread!(thread.id, thread.title),
                ),
            empty: Padding(
              padding: const EdgeInsetsDirectional.only(
                top: LegalHubTheme.spaceMd,
              ),
              child: Text(
                l10n.discussionsEmpty,
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: Theme.of(context).colorScheme.onSurfaceVariant,
                ),
              ),
            ),
            errorCopy: l10n.discussionsError,
            localOnlyNote: localOnly ? l10n.discussionsLocalOnlyNote : '',
          );
        },
      ),
    );
    if (widget.embedded) {
      return body;
    }
    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.discussionsTitle),
        actions: <Widget>[
          IconButton(
            icon: const Icon(Icons.add_comment_outlined),
            tooltip: l10n.discussionsNew,
            onPressed: () => _demo(context, l10n),
          ),
          SearchAction(label: l10n.searchTitle),
        ],
      ),
      body: body,
    );
  }

  /// Auto-selects the first loaded thread once per list mount.
  void _maybeAutoSelect(DiscussionState state) {
    if (_autoSelected ||
        widget.onSelectThread == null ||
        widget.selectedThreadId != null) {
      return;
    }
    if (state.threads case ViewSuccess<List<DiscussionThread>>(
      data: final List<DiscussionThread> threads,
    ) when threads.isNotEmpty) {
      _autoSelected = true;
      final DiscussionThread first = threads.first;
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) {
          widget.onSelectThread!(first.id, first.title);
        }
      });
    }
  }
}

class _ThreadCard extends StatelessWidget {
  const _ThreadCard({required this.thread, required this.onTap});

  final DiscussionThread thread;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l10n = AppLocalizations.of(context);
    final ColorScheme scheme = Theme.of(context).colorScheme;
    final TextTheme text = Theme.of(context).textTheme;
    return Material(
      color: scheme.surfaceContainerLowest,
      shape: RoundedRectangleBorder(
        borderRadius: const BorderRadius.all(
          Radius.circular(LegalHubTheme.radiusLg),
        ),
        side: BorderSide(color: scheme.outlineVariant),
      ),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        mouseCursor: SystemMouseCursors.click,
        child: Padding(
          padding: const EdgeInsetsDirectional.all(LegalHubTheme.spaceMd),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              // Wrap (not a fixed Row): at the 2.0 text ceiling the
              // localized date drops under the reference instead of
              // overflowing the card.
              Wrap(
                alignment: WrapAlignment.spaceBetween,
                crossAxisAlignment: WrapCrossAlignment.center,
                spacing: LegalHubTheme.spaceSm,
                runSpacing: LegalHubTheme.space2xs,
                children: <Widget>[
                  Text(
                    l10n.discussionsMatterRef(thread.matterRef),
                    style: text.labelSmall?.copyWith(
                      color: scheme.primary,
                      fontWeight: FontWeight.w700,
                      letterSpacing: 0.6,
                    ),
                  ),
                  Text(
                    formatMediumDate(l10n, thread.lastActivityAt),
                    style: text.bodySmall?.copyWith(
                      color: scheme.onSurfaceVariant,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: LegalHubTheme.spaceXs),
              Text(
                thread.title,
                style: text.titleSmall?.copyWith(
                  color: scheme.onSurface,
                  fontWeight: FontWeight.w600,
                ),
              ),
              // The messaging wire carries no preview (D-MSG1): real rows
              // render title + date only instead of a fabricated excerpt.
              if (thread.preview.isNotEmpty) ...<Widget>[
                const SizedBox(height: LegalHubTheme.space2xs),
                Text(
                  thread.preview,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: text.bodySmall?.copyWith(
                    color: scheme.onSurfaceVariant,
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}

/// The demo-action snackbar shared by the "New discussion" affordance.
void _demo(BuildContext context, AppLocalizations l10n) {
  ScaffoldMessenger.of(
    context,
  ).showSnackBar(SnackBar(content: Text(l10n.discussionsDemo)));
}
