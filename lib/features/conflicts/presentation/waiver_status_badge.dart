import 'package:legalhub/features/conflicts/domain/conflict_waiver.dart';
import 'package:legalhub/l10n/app_localizations.dart';
import 'package:legalhub/shared/widgets/widgets.dart';
import 'package:material_ui/material_ui.dart';

/// The localized label for a waiver status (shared by the list, the request
/// summary and the review screen).
String waiverStatusLabel(AppLocalizations l10n, WaiverStatus status) {
  return switch (status) {
    WaiverStatus.approved => l10n.conflictWaiverApproved,
    WaiverStatus.underReview => l10n.conflictWaiverUnderReview,
    WaiverStatus.actionRequired => l10n.conflictWaiverActionRequired,
  };
}

/// The status chip with the design's tone mapping: approved = secondary,
/// under review = tertiary, action required = error.
class WaiverStatusBadge extends StatelessWidget {
  const WaiverStatusBadge({required this.status, super.key});

  final WaiverStatus status;

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l10n = AppLocalizations.of(context);
    final ColorScheme scheme = Theme.of(context).colorScheme;
    final (Color background, Color foreground) = switch (status) {
      WaiverStatus.approved => (
        scheme.secondaryContainer,
        scheme.onSecondaryContainer,
      ),
      WaiverStatus.underReview => (
        scheme.tertiaryContainer,
        scheme.onTertiaryContainer,
      ),
      WaiverStatus.actionRequired => (
        scheme.errorContainer,
        scheme.onErrorContainer,
      ),
    };
    return LabelChip(
      label: waiverStatusLabel(l10n, status),
      background: background,
      foreground: foreground,
    );
  }
}
