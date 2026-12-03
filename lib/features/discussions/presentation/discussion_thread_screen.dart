import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:legalhub/app/legalhub_theme.dart';
import 'package:legalhub/app/service_locator.dart';
import 'package:legalhub/features/discussions/domain/discussion.dart';
import 'package:legalhub/features/discussions/domain/discussion_gateway.dart';
import 'package:legalhub/l10n/app_localizations.dart';
import 'package:legalhub/shared/formatting/date_formatting.dart';
import 'package:legalhub/shared/widgets/widgets.dart';
import 'package:material_ui/material_ui.dart';

import 'discussion_thread_cubit.dart';
import 'discussion_thread_state.dart';

/// The Stitch "Matter Discussion" transcript (Phase 10 §2.2 promotion,
/// demo-only).
///
/// Renders the design's header (matter reference, participant count and
/// avatar stack), day divider, post cards with attachments, a cited
/// authority and a review flag, and a composer. The composer appends
/// **locally only** — no gateway call and no persistence; the footer states
/// that truth instead of the design's "End-to-end encrypt" claim, which a
/// surface that stores nothing must not make.
class DiscussionThreadScreen extends StatelessWidget {
  const DiscussionThreadScreen({
    required this.threadId,
    this.threadTitle,
    this.embedded = false,
    super.key,
  });

  final String threadId;

  /// The tapped row's title travels as the route `extra`; a deep link
  /// without it falls back to the localized generic title.
  final String? threadTitle;

  /// True inside the two-pane detail slot: the pane owns no Scaffold/AppBar
  /// (the parent two-pane Scaffold owns the chrome) but keeps the composer.
  final bool embedded;

  @override
  Widget build(BuildContext context) {
    return BlocProvider<DiscussionThreadCubit>(
      create: (BuildContext context) =>
          DiscussionThreadCubit(serviceLocator<DiscussionGateway>()),
      child: _ThreadSurface(
        threadId: threadId,
        threadTitle: threadTitle,
        embedded: embedded,
      ),
    );
  }
}

class _ThreadSurface extends StatefulWidget {
  const _ThreadSurface({
    required this.threadId,
    this.threadTitle,
    required this.embedded,
  });

  final String threadId;
  final String? threadTitle;
  final bool embedded;

  @override
  State<_ThreadSurface> createState() => _ThreadSurfaceState();
}

class _ThreadSurfaceState extends State<_ThreadSurface> {
  final ScrollController _scrollController = ScrollController();

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) {
        return;
      }
      context.read<DiscussionThreadCubit>().load(widget.threadId);
    });
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  /// Appends the draft locally and keeps it in view. Returns false when the
  /// transcript is not loaded (the composer keeps the draft then).
  bool _appendPost(String body) {
    final bool appended = context.read<DiscussionThreadCubit>().addPost(body);
    if (!appended) {
      return false;
    }
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted && _scrollController.hasClients) {
        _scrollController.jumpTo(_scrollController.position.maxScrollExtent);
      }
    });
    return true;
  }

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l10n = AppLocalizations.of(context);
    final Widget body = SafeArea(
      child: BlocBuilder<DiscussionThreadCubit, DiscussionThreadState>(
        builder: _bodyFor,
      ),
    );
    final Widget composer = _Composer(onSend: _appendPost);
    if (widget.embedded) {
      return Column(
        children: <Widget>[
          Expanded(child: body),
          composer,
        ],
      );
    }
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.threadTitle ?? l10n.discussionsThreadTitle),
      ),
      body: body,
      bottomNavigationBar: composer,
    );
  }

  Widget _bodyFor(BuildContext context, DiscussionThreadState state) {
    final AppLocalizations l10n = AppLocalizations.of(context);
    final DiscussionThreadCubit cubit = context.read<DiscussionThreadCubit>();
    return ViewStateSwitch<DiscussionThreadDetail>(
      state: state.view,
      onRetry: () => cubit.load(widget.threadId),
      builder: (BuildContext context, DiscussionThreadDetail detail) =>
          _transcript(context, detail, l10n),
      empty: AppCenteredMessage(text: l10n.discussionsEmpty),
      errorCopy: l10n.discussionsThreadLoadError,
    );
  }

  Widget _transcript(
    BuildContext context,
    DiscussionThreadDetail detail,
    AppLocalizations l10n,
  ) {
    final TextTheme text = Theme.of(context).textTheme;
    final ColorScheme scheme = Theme.of(context).colorScheme;
    final bool localOnly = backendIsLocalOnly;
    final List<Widget> children = <Widget>[
      _ThreadHeader(thread: detail.thread),
    ];
    if (localOnly) {
      children.add(
        Padding(
          padding: const EdgeInsetsDirectional.only(top: LegalHubTheme.spaceSm),
          child: Text(
            l10n.discussionsLocalOnlyNote,
            style: text.bodySmall?.copyWith(color: scheme.onSurfaceVariant),
          ),
        ),
      );
    }
    DateTime? previousDay;
    for (final DiscussionPost post in detail.posts) {
      final bool newDay =
          previousDay == null || !DateUtils.isSameDay(previousDay, post.sentAt);
      if (newDay) {
        previousDay = post.sentAt;
        children
          ..add(const SizedBox(height: LegalHubTheme.spaceMd))
          ..add(
            Center(
              child: Text(
                formatMediumDate(l10n, post.sentAt),
                style: text.bodySmall?.copyWith(color: scheme.onSurfaceVariant),
              ),
            ),
          );
      }
      children
        ..add(const SizedBox(height: LegalHubTheme.spaceSm))
        ..add(_PostCard(post: post));
    }
    return ListView(
      controller: _scrollController,
      padding: const EdgeInsetsDirectional.all(LegalHubTheme.marginMobile),
      children: children,
    );
  }
}

class _ThreadHeader extends StatelessWidget {
  const _ThreadHeader({required this.thread});

  final DiscussionThread thread;

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l10n = AppLocalizations.of(context);
    final TextTheme text = Theme.of(context).textTheme;
    final ColorScheme scheme = Theme.of(context).colorScheme;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        Text(
          thread.title,
          style: text.headlineSmall?.copyWith(
            color: scheme.onSurface,
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(height: LegalHubTheme.spaceXs),
        Row(
          children: <Widget>[
            Expanded(
              child: Text(
                '${l10n.discussionsMatterRef(thread.matterRef)} · '
                '${l10n.discussionsParticipants(thread.participantCount)}',
                style: text.bodySmall?.copyWith(color: scheme.onSurfaceVariant),
              ),
            ),
            const SizedBox(width: LegalHubTheme.spaceSm),
            _AvatarStack(names: thread.participants),
          ],
        ),
      ],
    );
  }
}

class _AvatarStack extends StatelessWidget {
  const _AvatarStack({required this.names});

  final List<String> names;

  /// The design shows two visible faces plus a `+N` overflow chip.
  static const int visibleCount = 2;

  @override
  Widget build(BuildContext context) {
    final ColorScheme scheme = Theme.of(context).colorScheme;
    final int hidden = names.length - visibleCount;
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: <Widget>[
        for (int i = 0; i < names.length && i < visibleCount; i++)
          Padding(
            padding: EdgeInsetsDirectional.only(
              start: i == 0 ? 0 : LegalHubTheme.spaceXs,
            ),
            child: _InitialsAvatar(name: names[i], radius: 14),
          ),
        if (hidden > 0) ...<Widget>[
          const SizedBox(width: LegalHubTheme.spaceXs),
          CircleAvatar(
            radius: 14,
            backgroundColor: scheme.surfaceContainerHighest,
            child: Text(
              '+$hidden',
              style: Theme.of(context).textTheme.labelSmall?.copyWith(
                color: scheme.onSurfaceVariant,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ],
    );
  }
}

class _InitialsAvatar extends StatelessWidget {
  const _InitialsAvatar({required this.name, required this.radius});

  final String name;
  final double radius;

  String get _initials {
    final List<String> parts = name
        .trim()
        .split(RegExp(r'\s+'))
        .where((String part) => part.isNotEmpty)
        .toList();
    if (parts.isEmpty) {
      return '?';
    }
    if (parts.length == 1) {
      return parts.first.substring(0, 1).toUpperCase();
    }
    return '${parts.first.substring(0, 1)}${parts.last.substring(0, 1)}'
        .toUpperCase();
  }

  @override
  Widget build(BuildContext context) {
    final ColorScheme scheme = Theme.of(context).colorScheme;
    return CircleAvatar(
      radius: radius,
      backgroundColor: scheme.primaryContainer,
      child: Text(
        _initials,
        style: Theme.of(context).textTheme.labelSmall?.copyWith(
          color: scheme.onPrimaryContainer,
          fontWeight: FontWeight.w700,
        ),
      ),
    );
  }
}

class _PostCard extends StatelessWidget {
  const _PostCard({required this.post});

  final DiscussionPost post;

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l10n = AppLocalizations.of(context);
    final TextTheme text = Theme.of(context).textTheme;
    final ColorScheme scheme = Theme.of(context).colorScheme;
    final String author = post.isOwnPost
        ? l10n.discussionsYou
        : post.authorName;
    final String time = MaterialLocalizations.of(context).formatTimeOfDay(
      TimeOfDay.fromDateTime(post.sentAt),
      alwaysUse24HourFormat: MediaQuery.alwaysUse24HourFormatOf(context),
    );
    final DiscussionCitation? citation = post.citation;
    return Material(
      color: scheme.surfaceContainerLowest,
      shape: RoundedRectangleBorder(
        borderRadius: const BorderRadius.all(
          Radius.circular(LegalHubTheme.radiusLg),
        ),
        side: BorderSide(color: scheme.outlineVariant),
      ),
      child: Padding(
        padding: const EdgeInsetsDirectional.all(LegalHubTheme.spaceMd),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            Row(
              children: <Widget>[
                _InitialsAvatar(name: author, radius: 16),
                const SizedBox(width: LegalHubTheme.spaceSm),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: <Widget>[
                      Text(
                        author,
                        style: text.bodySmall?.copyWith(
                          color: scheme.primary,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      Text(
                        time,
                        style: text.bodySmall?.copyWith(
                          color: scheme.onSurfaceVariant,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: LegalHubTheme.spaceSm),
            Text(post.body, style: text.bodyMedium),
            if (post.attachments.isNotEmpty) ...<Widget>[
              const SizedBox(height: LegalHubTheme.spaceSm),
              Wrap(
                spacing: LegalHubTheme.spaceXs,
                runSpacing: LegalHubTheme.spaceXs,
                children: <Widget>[
                  for (final DiscussionAttachment attachment
                      in post.attachments)
                    ActionChip(
                      avatar: Icon(
                        Icons.attach_file,
                        size: 16,
                        color: scheme.primary,
                      ),
                      label: Text(attachment.fileName),
                      onPressed: () => _demo(context, l10n),
                    ),
                ],
              ),
            ],
            if (citation != null) ...<Widget>[
              const SizedBox(height: LegalHubTheme.spaceSm),
              _CitationCard(citation: citation),
            ],
            if (post.flagged) ...<Widget>[
              const SizedBox(height: LegalHubTheme.spaceSm),
              Align(
                alignment: AlignmentDirectional.centerStart,
                child: _FlagChip(label: l10n.discussionsFlagged),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

class _CitationCard extends StatelessWidget {
  const _CitationCard({required this.citation});

  final DiscussionCitation citation;

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l10n = AppLocalizations.of(context);
    final TextTheme text = Theme.of(context).textTheme;
    final ColorScheme scheme = Theme.of(context).colorScheme;
    return Container(
      padding: const EdgeInsetsDirectional.all(LegalHubTheme.spaceSm),
      decoration: BoxDecoration(
        color: scheme.surfaceContainerHigh,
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
              Icon(Icons.gavel_outlined, size: 18, color: scheme.primary),
              const SizedBox(width: LegalHubTheme.spaceXs),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    Text(
                      citation.label,
                      style: text.bodySmall?.copyWith(
                        color: scheme.onSurface,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    Text(
                      citation.source,
                      style: text.bodySmall?.copyWith(
                        color: scheme.onSurfaceVariant,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: LegalHubTheme.spaceXs),
          Text(
            citation.quote,
            style: text.bodySmall?.copyWith(
              color: scheme.onSurfaceVariant,
              fontStyle: FontStyle.italic,
            ),
          ),
          Align(
            alignment: AlignmentDirectional.centerEnd,
            child: TextButton(
              onPressed: () => _demo(context, l10n),
              child: Text(l10n.discussionsViewFullText),
            ),
          ),
        ],
      ),
    );
  }
}

class _FlagChip extends StatelessWidget {
  const _FlagChip({required this.label});

  final String label;

  @override
  Widget build(BuildContext context) {
    final ColorScheme scheme = Theme.of(context).colorScheme;
    final TextTheme text = Theme.of(context).textTheme;
    return Container(
      padding: const EdgeInsetsDirectional.symmetric(
        horizontal: LegalHubTheme.spaceSm,
        vertical: LegalHubTheme.space2xs,
      ),
      decoration: BoxDecoration(
        color: scheme.tertiaryContainer,
        borderRadius: const BorderRadius.all(
          Radius.circular(LegalHubTheme.radiusSm),
        ),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: <Widget>[
          Icon(Icons.schedule, size: 14, color: scheme.onTertiaryContainer),
          const SizedBox(width: LegalHubTheme.space2xs),
          Flexible(
            child: Text(
              label,
              style: text.labelSmall?.copyWith(
                color: scheme.onTertiaryContainer,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _Composer extends StatefulWidget {
  const _Composer({required this.onSend});

  /// Appends the draft; false keeps the draft in the field.
  final bool Function(String body) onSend;

  @override
  State<_Composer> createState() => _ComposerState();
}

class _ComposerState extends State<_Composer> {
  final TextEditingController _controller = TextEditingController();
  bool _hasText = false;

  @override
  void initState() {
    super.initState();
    _controller.addListener(_onChanged);
  }

  @override
  void dispose() {
    _controller.removeListener(_onChanged);
    _controller.dispose();
    super.dispose();
  }

  void _onChanged() {
    final bool hasText = _controller.text.trim().isNotEmpty;
    if (hasText != _hasText) {
      setState(() => _hasText = hasText);
    }
  }

  void _submit() {
    if (_controller.text.trim().isEmpty) {
      return;
    }
    if (widget.onSend(_controller.text)) {
      _controller.clear();
    }
  }

  void _showDemo() {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(AppLocalizations.of(context).discussionsDemo)),
    );
  }

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l10n = AppLocalizations.of(context);
    final ColorScheme scheme = Theme.of(context).colorScheme;
    final TextTheme text = Theme.of(context).textTheme;
    return Container(
      decoration: BoxDecoration(
        color: scheme.surface,
        border: Border(top: BorderSide(color: scheme.outlineVariant)),
      ),
      child: SafeArea(
        top: false,
        child: Padding(
          padding: const EdgeInsetsDirectional.fromSTEB(
            LegalHubTheme.spaceSm,
            LegalHubTheme.spaceXs,
            LegalHubTheme.spaceSm,
            LegalHubTheme.spaceXs,
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: <Widget>[
              Row(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: <Widget>[
                  IconButton(
                    icon: const Icon(Icons.attach_file),
                    tooltip: l10n.discussionsAttach,
                    onPressed: _showDemo,
                  ),
                  IconButton(
                    icon: const Icon(Icons.sell_outlined),
                    tooltip: l10n.discussionsTag,
                    onPressed: _showDemo,
                  ),
                  Expanded(
                    child: TextField(
                      controller: _controller,
                      minLines: 1,
                      maxLines: 4,
                      textInputAction: TextInputAction.send,
                      onSubmitted: (_) => _submit(),
                      decoration: InputDecoration(
                        hintText: l10n.discussionsComposerHint,
                        isDense: true,
                        border: const OutlineInputBorder(),
                      ),
                    ),
                  ),
                  IconButton(
                    icon: const Icon(Icons.send),
                    tooltip: l10n.discussionsSend,
                    onPressed: _hasText ? _submit : null,
                  ),
                ],
              ),
              Row(
                children: <Widget>[
                  Icon(
                    Icons.lock_outline,
                    size: 14,
                    color: scheme.onSurfaceVariant,
                  ),
                  const SizedBox(width: LegalHubTheme.space2xs),
                  Expanded(
                    child: Text(
                      l10n.discussionsComposerLocalNote,
                      style: text.bodySmall?.copyWith(
                        color: scheme.onSurfaceVariant,
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// The demo-action snackbar shared by the attachment, citation and composer
/// affordances (the same copy the W1–W5 surfaces use).
void _demo(BuildContext context, AppLocalizations l10n) {
  ScaffoldMessenger.of(
    context,
  ).showSnackBar(SnackBar(content: Text(l10n.discussionsDemo)));
}
