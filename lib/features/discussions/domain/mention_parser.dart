import 'package:equatable/equatable.dart';

/// One `@Name` mention range inside a post body (W3, 2026-12-05).
///
/// [start] points at the leading `@`, [end] is exclusive — just past the last
/// character of [name]. The renderer slices the body by these offsets; nothing
/// is stored, so a highlight survives a reload without a schema.
class MentionSpan extends Equatable {
  const MentionSpan({
    required this.start,
    required this.end,
    required this.name,
  });

  /// Index of the leading `@`.
  final int start;

  /// Exclusive end index, just past the last character of [name].
  final int end;

  /// The matched participant's canonical display name (the roster spelling,
  /// not the body casing).
  final String name;

  @override
  List<Object?> get props => <Object?>[start, end, name];
}

/// A character that can continue a word for the mention boundary rule.
/// Unicode-aware: letters and digits in any script plus `_`, so `@Ann` never
/// matches inside `@Anna` and `@أحمد` never matches inside `@أحمدي`.
final RegExp _wordChar = RegExp(r'[\p{L}\p{N}_]', unicode: true);

/// Finds the non-overlapping `@Name` mentions in [body].
///
/// * Longest participant name first, so `@Ann Lee` wins over `@Ann`.
/// * Case-insensitive; [MentionSpan.name] keeps the roster's canonical name.
/// * Boundaries: neither the character before the `@` nor the one after the
///   name may be a word character, so `mail@Ann.com` and `@Anna` (when only
///   `Ann` is on the roster) are not mentions.
/// * Non-overlapping: scanning resumes after each accepted span.
List<MentionSpan> findMentionSpans(String body, List<String> participants) {
  if (body.isEmpty || participants.isEmpty) {
    return const <MentionSpan>[];
  }
  final List<String> names =
      participants
          .where((String name) => name.trim().isNotEmpty)
          .toSet()
          .toList()
        ..sort((String a, String b) {
          final int byLength = b.length.compareTo(a.length);
          return byLength != 0 ? byLength : a.compareTo(b);
        });
  final List<MentionSpan> spans = <MentionSpan>[];
  int index = 0;
  while (index < body.length) {
    if (body[index] != '@' ||
        (index > 0 && _wordChar.hasMatch(body[index - 1]))) {
      index++;
      continue;
    }
    MentionSpan? match;
    for (final String name in names) {
      final int end = index + 1 + name.length;
      if (end > body.length) {
        continue;
      }
      if (body.substring(index + 1, end).toLowerCase() != name.toLowerCase()) {
        continue;
      }
      if (end < body.length && _wordChar.hasMatch(body[end])) {
        continue;
      }
      match = MentionSpan(start: index, end: end, name: name);
      break;
    }
    if (match == null) {
      index++;
      continue;
    }
    spans.add(match);
    index = match.end;
  }
  return spans;
}
