import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:legalhub/app/legalhub_theme.dart';
import 'package:legalhub/app/service_locator.dart';
import 'package:legalhub/core/errors/app_error.dart';
import 'package:legalhub/core/errors/result.dart';
import 'package:legalhub/features/auth/presentation/auth_cubit.dart';
import 'package:legalhub/features/discussions/domain/discussion.dart';
import 'package:legalhub/features/discussions/domain/discussion_gateway.dart';
import 'package:legalhub/features/discussions/domain/mention_parser.dart';
import 'package:legalhub/features/storage/domain/uri_opener.dart';
import 'package:legalhub/l10n/app_localizations.dart';
import 'package:legalhub/shared/formatting/date_formatting.dart';
import 'package:legalhub/shared/widgets/widgets.dart';
import 'package:material_ui/material_ui.dart';

import 'discussion_thread_cubit.dart';
import 'discussion_thread_state.dart';

/// The Stitch "Matter Discussion" transcript (Phase 10 §2.2 promotion; W1
/// promoted it onto the shipped messaging seam, 2026-12-04).
///
/// Renders the design's header (matter reference, participant count and
/// avatar stack), day divider, post cards with attachments, a cited
/// authority and a review flag, and the insert-only composer. The composer
/// sends through [DiscussionGateway.sendPost] — the Supabase gateway maps the
/// applied `messages` write, the env-less fake keeps the row in memory — and
/// the transcript listens on [DiscussionGateway.watchPosts] for live inserts.
/// The footer keeps the honest local-only note (never the design's
/// "End-to-end encrypt" claim) whenever the app runs on the credential-free
/// fakes.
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
      create: (BuildContext context) => DiscussionThreadCubit(
        serviceLocator<DiscussionGateway>(),
        reporter: registeredErrorReporter,
      ),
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
      final DiscussionThreadCubit cubit = context.read<DiscussionThreadCubit>();
      cubit.load(widget.threadId);
      // The subscription is a screen-lifetime concern — the cubit's close
      // cancels it.
      unawaited(cubit.subscribe(widget.threadId));
    });
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  /// Sends the draft through the cubit and keeps it in view on success. On
  /// failure the cubit surfaces `sendError` inline and the composer keeps
  /// the draft for a retry.
  Future<void> _send(String body) async {
    final String? authorName = serviceLocator.isRegistered<AuthCubit>()
        ? serviceLocator<AuthCubit>().state.session?.displayName
        : null;
    await context.read<DiscussionThreadCubit>().send(
      widget.threadId,
      body,
      authorDisplayName: authorName,
    );
    if (!mounted) {
      return;
    }
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted && _scrollController.hasClients) {
        _scrollController.jumpTo(_scrollController.position.maxScrollExtent);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l10n = AppLocalizations.of(context);
    final Widget body = SafeArea(
      child: BlocBuilder<DiscussionThreadCubit, DiscussionThreadState>(
        builder: _bodyFor,
      ),
    );
    final Widget composer = _Composer(threadId: widget.threadId, onSend: _send);
    if (widget.embedded) {
      return Column(
        children: <Widget>[
          Expanded(child: body),
          composer,
        ],
      );
    }
    // The composer sits inside the body column (not `bottomNavigationBar`):
    // the Scaffold's keyboard inset shrinks the body, so the software
    // keyboard can never cover it (device pass 2026-12-04 finding).
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.threadTitle ?? l10n.discussionsThreadTitle),
      ),
      body: Column(
        children: <Widget>[
          Expanded(child: body),
          composer,
        ],
      ),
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
        ..add(
          _PostCard(
            post: post,
            threadId: widget.threadId,
            participants: detail.thread.participants,
          ),
        );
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
  const _PostCard({
    required this.post,
    required this.threadId,
    required this.participants,
  });

  final DiscussionPost post;

  /// The open thread — a linked chip mints its signed URL through this id's
  /// matter (W2).
  final String threadId;

  /// The roster the W3 mention highlight is derived from.
  final List<String> participants;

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
            _postBody(post.body, participants, text.bodyMedium, scheme.primary),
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
                      onPressed: () =>
                          _openAttachment(context, threadId, attachment),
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
  const _Composer({required this.threadId, required this.onSend});

  final String threadId;

  /// Dispatches the trimmed draft; the parent keeps the transcript scrolled
  /// to the appended row.
  final Future<void> Function(String body) onSend;

  @override
  State<_Composer> createState() => _ComposerState();
}

class _ComposerState extends State<_Composer> {
  final TextEditingController _controller = TextEditingController();
  final FocusNode _focusNode = FocusNode();

  @override
  void dispose() {
    _controller.dispose();
    _focusNode.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    final DiscussionThreadCubit cubit = context.read<DiscussionThreadCubit>();
    final String body = _controller.text.trim();
    if (body.isEmpty) {
      return;
    }
    await widget.onSend(body);
    if (!mounted) {
      return;
    }
    // Clear only on an accepted send: the cubit clears `sendError` at the
    // start of an attempt and sets it back on failure, so a non-null error
    // (or an in-flight send) means the draft must stay for a retry. W2's
    // pending chip follows the same rule — the cubit clears it on success and
    // keeps it on failure.
    final DiscussionThreadState current = cubit.state;
    if (!current.sending && current.sendError == null) {
      _controller.clear();
    }
  }

  /// Opens the W2 attachment picker over the thread matter's existing files.
  /// The load starts before the sheet so its first frame is the spinner; the
  /// sheet renders the cubit state (loading / error + retry / empty / list)
  /// and pops on a selection.
  Future<void> _openPicker() async {
    final DiscussionThreadCubit cubit = context.read<DiscussionThreadCubit>();
    unawaited(cubit.loadAttachments(widget.threadId));
    await showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      builder: (BuildContext sheetContext) =>
          BlocProvider<DiscussionThreadCubit>.value(
            value: cubit,
            child: _AttachmentPickerSheet(threadId: widget.threadId),
          ),
    );
  }

  /// Opens the W3 participant sheet from the loaded thread roster; the picked
  /// name is inserted as `@Name ` at the cursor. A thread whose roster is
  /// still loading (or empty) shows the honest empty copy.
  Future<void> _openMentionPicker() async {
    final List<String> participants = context
        .read<DiscussionThreadCubit>()
        .state
        .participants;
    final String? picked = await showModalBottomSheet<String>(
      context: context,
      builder: (BuildContext sheetContext) =>
          _MentionPickerSheet(participants: participants),
    );
    if (picked == null || !mounted) {
      return;
    }
    _insertMention(picked);
  }

  /// Inserts `@Name ` at the current selection (or appends when the field has
  /// no valid selection) and restores focus with the caret after it.
  void _insertMention(String name) {
    final String mention = '@$name ';
    final TextEditingValue value = _controller.value;
    final String text = value.text;
    final TextSelection selection = value.selection;
    final int start =
        selection.isValid &&
            selection.start >= 0 &&
            selection.start <= text.length
        ? selection.start
        : text.length;
    final int end =
        selection.isValid &&
            selection.end >= start &&
            selection.end <= text.length
        ? selection.end
        : text.length;
    _controller.value = TextEditingValue(
      text: text.replaceRange(start, end, mention),
      selection: TextSelection.collapsed(offset: start + mention.length),
    );
    _focusNode.requestFocus();
  }

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l10n = AppLocalizations.of(context);
    final ColorScheme scheme = Theme.of(context).colorScheme;
    final TextTheme text = Theme.of(context).textTheme;
    final bool localOnly = backendIsLocalOnly;
    return BlocBuilder<DiscussionThreadCubit, DiscussionThreadState>(
      // Only the send lifecycle and the pending attachment rebuild the
      // composer chrome; typing is scoped to the send button via
      // ValueListenableBuilder.
      buildWhen:
          (DiscussionThreadState previous, DiscussionThreadState current) {
            return previous.sending != current.sending ||
                previous.sendError != current.sendError ||
                previous.pendingAttachment != current.pendingAttachment;
          },
      builder: (BuildContext context, DiscussionThreadState state) {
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
                  if (state.pendingAttachment != null) ...<Widget>[
                    _PendingAttachmentChip(
                      attachment: state.pendingAttachment!,
                      onRemove: () => context
                          .read<DiscussionThreadCubit>()
                          .clearAttachment(),
                    ),
                    const SizedBox(height: LegalHubTheme.spaceXs),
                  ],
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: <Widget>[
                      IconButton(
                        icon: const Icon(Icons.attach_file),
                        tooltip: l10n.discussionsAttach,
                        onPressed: _openPicker,
                      ),
                      IconButton(
                        icon: const Icon(Icons.sell_outlined),
                        tooltip: l10n.discussionsTag,
                        onPressed: _openMentionPicker,
                      ),
                      Expanded(
                        child: TextField(
                          controller: _controller,
                          focusNode: _focusNode,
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
                      ValueListenableBuilder<TextEditingValue>(
                        valueListenable: _controller,
                        builder:
                            (
                              BuildContext context,
                              TextEditingValue value,
                              Widget? child,
                            ) {
                              final bool canSend =
                                  value.text.trim().isNotEmpty &&
                                  !state.sending;
                              return IconButton(
                                icon: state.sending
                                    ? const SizedBox(
                                        width: 18,
                                        height: 18,
                                        child: CircularProgressIndicator(
                                          strokeWidth: 2,
                                        ),
                                      )
                                    : const Icon(Icons.send),
                                tooltip: l10n.discussionsSend,
                                onPressed: canSend ? () => _submit() : null,
                              );
                            },
                      ),
                    ],
                  ),
                  if (state.sendError != null) ...<Widget>[
                    const SizedBox(height: LegalHubTheme.spaceXs),
                    Align(
                      alignment: AlignmentDirectional.centerStart,
                      child: Text(
                        _sendErrorMessage(l10n, state.sendError!),
                        style: text.bodySmall?.copyWith(color: scheme.error),
                      ),
                    ),
                  ],
                  if (localOnly) ...<Widget>[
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
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}

/// The selected-but-not-yet-sent attachment chip above the composer (W2).
/// The remove button clears it without sending.
class _PendingAttachmentChip extends StatelessWidget {
  const _PendingAttachmentChip({
    required this.attachment,
    required this.onRemove,
  });

  final DiscussionAttachment attachment;
  final VoidCallback onRemove;

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l10n = AppLocalizations.of(context);
    final ColorScheme scheme = Theme.of(context).colorScheme;
    final TextTheme text = Theme.of(context).textTheme;
    return Container(
      padding: const EdgeInsetsDirectional.only(
        start: LegalHubTheme.spaceSm,
        end: LegalHubTheme.space2xs,
      ),
      decoration: BoxDecoration(
        color: scheme.surfaceContainerHigh,
        borderRadius: const BorderRadius.all(
          Radius.circular(LegalHubTheme.radiusSm),
        ),
        border: Border.all(color: scheme.outlineVariant),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: <Widget>[
          Icon(Icons.attach_file, size: 16, color: scheme.primary),
          const SizedBox(width: LegalHubTheme.space2xs),
          Flexible(
            child: Text(
              attachment.fileName,
              overflow: TextOverflow.ellipsis,
              style: text.bodySmall,
            ),
          ),
          IconButton(
            icon: const Icon(Icons.close, size: 18),
            tooltip: l10n.discussionsAttachmentRemove,
            visualDensity: VisualDensity.compact,
            onPressed: onRemove,
          ),
        ],
      ),
    );
  }
}

/// The W2 attachment picker: the thread matter's existing files, listed from
/// the cubit state (loading / error + retry / empty / list). Tapping a file
/// stages it on the composer and closes the sheet.
class _AttachmentPickerSheet extends StatelessWidget {
  const _AttachmentPickerSheet({required this.threadId});

  final String threadId;

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l10n = AppLocalizations.of(context);
    final TextTheme text = Theme.of(context).textTheme;
    final ColorScheme scheme = Theme.of(context).colorScheme;
    return SafeArea(
      top: false,
      child: BlocBuilder<DiscussionThreadCubit, DiscussionThreadState>(
        buildWhen:
            (DiscussionThreadState previous, DiscussionThreadState current) {
              return previous.attachmentsLoading !=
                      current.attachmentsLoading ||
                  previous.attachmentsError != current.attachmentsError ||
                  previous.attachments != current.attachments;
            },
        builder: (BuildContext context, DiscussionThreadState state) {
          final Widget content;
          if (state.attachmentsLoading) {
            content = const Padding(
              padding: EdgeInsetsDirectional.all(LegalHubTheme.spaceLg),
              child: Center(child: CircularProgressIndicator()),
            );
          } else if (state.attachmentsError != null) {
            content = Padding(
              padding: const EdgeInsetsDirectional.fromSTEB(
                LegalHubTheme.spaceMd,
                0,
                LegalHubTheme.spaceMd,
                LegalHubTheme.spaceMd,
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: <Widget>[
                  Text(
                    l10n.discussionsAttachError,
                    style: text.bodyMedium,
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: LegalHubTheme.spaceSm),
                  TextButton(
                    onPressed: () => context
                        .read<DiscussionThreadCubit>()
                        .loadAttachments(threadId),
                    child: Text(l10n.retry),
                  ),
                ],
              ),
            );
          } else if (state.attachments.isEmpty) {
            content = Padding(
              padding: const EdgeInsetsDirectional.fromSTEB(
                LegalHubTheme.spaceMd,
                0,
                LegalHubTheme.spaceMd,
                LegalHubTheme.spaceLg,
              ),
              child: Text(
                l10n.discussionsAttachEmpty,
                style: text.bodyMedium?.copyWith(
                  color: scheme.onSurfaceVariant,
                ),
                textAlign: TextAlign.center,
              ),
            );
          } else {
            content = Flexible(
              child: ListView(
                shrinkWrap: true,
                children: <Widget>[
                  for (final DiscussionAttachment file in state.attachments)
                    ListTile(
                      leading: Icon(Icons.attach_file, color: scheme.primary),
                      title: Text(file.fileName),
                      subtitle: file.sizeBytes == null
                          ? null
                          : Text(_fileSizeLabel(l10n, file.sizeBytes!)),
                      onTap: () {
                        context.read<DiscussionThreadCubit>().selectAttachment(
                          file,
                        );
                        Navigator.of(context).pop();
                      },
                    ),
                ],
              ),
            );
          }
          return Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: <Widget>[
              Padding(
                padding: const EdgeInsetsDirectional.fromSTEB(
                  LegalHubTheme.spaceMd,
                  LegalHubTheme.spaceMd,
                  LegalHubTheme.spaceMd,
                  LegalHubTheme.spaceSm,
                ),
                child: Text(
                  l10n.discussionsAttachSheetTitle,
                  style: text.titleMedium,
                ),
              ),
              content,
              const SizedBox(height: LegalHubTheme.spaceSm),
            ],
          );
        },
      ),
    );
  }
}

/// The W3 participant sheet: the loaded thread's roster, or the honest empty
/// copy when it has none. Pops the picked name so the composer can insert it.
class _MentionPickerSheet extends StatelessWidget {
  const _MentionPickerSheet({required this.participants});

  final List<String> participants;

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l10n = AppLocalizations.of(context);
    final TextTheme text = Theme.of(context).textTheme;
    final ColorScheme scheme = Theme.of(context).colorScheme;
    return SafeArea(
      top: false,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: <Widget>[
          Padding(
            padding: const EdgeInsetsDirectional.fromSTEB(
              LegalHubTheme.spaceMd,
              LegalHubTheme.spaceMd,
              LegalHubTheme.spaceMd,
              LegalHubTheme.spaceSm,
            ),
            child: Text(
              l10n.discussionsMentionSheetTitle,
              style: text.titleMedium,
            ),
          ),
          if (participants.isEmpty)
            Padding(
              padding: const EdgeInsetsDirectional.fromSTEB(
                LegalHubTheme.spaceMd,
                0,
                LegalHubTheme.spaceMd,
                LegalHubTheme.spaceLg,
              ),
              child: Text(
                l10n.discussionsMentionEmpty,
                style: text.bodyMedium?.copyWith(
                  color: scheme.onSurfaceVariant,
                ),
                textAlign: TextAlign.center,
              ),
            )
          else
            Flexible(
              child: ListView(
                shrinkWrap: true,
                children: <Widget>[
                  for (final String name in participants)
                    ListTile(
                      leading: _InitialsAvatar(name: name, radius: 16),
                      title: Text(name),
                      onTap: () => Navigator.of(context).pop(name),
                    ),
                ],
              ),
            ),
          const SizedBox(height: LegalHubTheme.spaceSm),
        ],
      ),
    );
  }
}

/// Renders a post body with the roster's `@Name` mentions highlighted (W3).
///
/// The pure parser returns the non-overlapping ranges; this only slices the
/// body at those offsets. A body without mentions renders the exact same
/// single-style [Text] as before, so plain posts keep their layout.
Text _postBody(
  String body,
  List<String> participants,
  TextStyle? style,
  Color mentionColor,
) {
  final List<MentionSpan> spans = findMentionSpans(body, participants);
  if (spans.isEmpty) {
    return Text(body, style: style);
  }
  final List<InlineSpan> children = <InlineSpan>[];
  int cursor = 0;
  for (final MentionSpan span in spans) {
    if (span.start > cursor) {
      children.add(TextSpan(text: body.substring(cursor, span.start)));
    }
    children.add(
      TextSpan(
        text: body.substring(span.start, span.end),
        style: TextStyle(color: mentionColor, fontWeight: FontWeight.w600),
      ),
    );
    cursor = span.end;
  }
  if (cursor < body.length) {
    children.add(TextSpan(text: body.substring(cursor)));
  }
  return Text.rich(TextSpan(children: children), style: style);
}

/// Opens one linked matter file through the registered [UriOpener] (W2).
///
/// The 2026-12-03 synthetic chip has no file id — it keeps the honest demo
/// snackbar because there is no object behind it. A denied or expired file
/// surfaces the localized open error instead of a dead tap.
Future<void> _openAttachment(
  BuildContext context,
  String threadId,
  DiscussionAttachment attachment,
) async {
  final AppLocalizations l10n = AppLocalizations.of(context);
  final ScaffoldMessengerState messenger = ScaffoldMessenger.of(context);
  final String? fileId = attachment.fileId;
  if (fileId == null) {
    messenger.showSnackBar(SnackBar(content: Text(l10n.discussionsDemo)));
    return;
  }
  final DiscussionThreadCubit cubit = context.read<DiscussionThreadCubit>();
  final UriOpener opener = serviceLocator<UriOpener>();
  final Result<Uri> result = await cubit.attachmentUrl(threadId, fileId);
  switch (result) {
    case Success<Uri>(value: final uri):
      final bool opened = await opener.open(uri);
      if (!opened) {
        messenger.showSnackBar(
          SnackBar(content: Text(l10n.discussionsAttachmentOpenError)),
        );
      }
    case Failure<Uri>():
      messenger.showSnackBar(
        SnackBar(content: Text(l10n.discussionsAttachmentOpenError)),
      );
  }
}

/// The size line the picker shows (the same three l10n units the Files
/// section renders). Kept local so the discussion surface does not depend on
/// another feature's presentation file.
String _fileSizeLabel(AppLocalizations l10n, int bytes) {
  if (bytes >= 1048576) {
    return l10n.fileSizeMb(_trimOne(bytes / 1048576));
  }
  if (bytes >= 1024) {
    return l10n.fileSizeKb(_trimOne(bytes / 1024));
  }
  return l10n.fileSizeBytes('$bytes');
}

/// Renders [value] with one decimal, dropping a trailing `.0`.
String _trimOne(double value) {
  final String fixed = value.toStringAsFixed(1);
  return fixed.endsWith('.0') ? fixed.substring(0, fixed.length - 2) : fixed;
}

/// Localized copy for a discussion-send failure.
///
/// The gateway's [AppError.userMessage] is English by design (the data layer
/// has no l10n); the composer renders this presentation-level mapping instead.
/// The typed [AppError.kind] carries denial/outage, while the client-side
/// length guard uses the `message_too_long` code — the same RPC cap the
/// messaging composer surfaces.
String _sendErrorMessage(AppLocalizations l10n, AppError error) {
  if (error.code == 'message_too_long') {
    return l10n.messageErrorTooLong(DiscussionThreadCubit.maxPostLength);
  }
  if (error.kind == AppErrorKind.denied) {
    return l10n.messageErrorDenied;
  }
  if (error.kind == AppErrorKind.unavailable) {
    return l10n.messageErrorUnavailable;
  }
  return l10n.messageErrorFailed;
}

/// The demo-action snackbar shared by the attachment and tag affordances
/// (the same copy the W1–W5 surfaces use).
void _demo(BuildContext context, AppLocalizations l10n) {
  ScaffoldMessenger.of(
    context,
  ).showSnackBar(SnackBar(content: Text(l10n.discussionsDemo)));
}
