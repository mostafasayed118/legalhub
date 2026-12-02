import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:legalhub/app/legalhub_theme.dart';
import 'package:legalhub/app/service_locator.dart';
import 'package:legalhub/core/state/view_state.dart';
import 'package:legalhub/features/conflicts/domain/partner_notification_settings.dart';
import 'package:legalhub/l10n/app_localizations.dart';
import 'package:legalhub/shared/widgets/widgets.dart';
import 'package:material_ui/material_ui.dart';

import 'partner_notification_settings_cubit.dart';

/// The Stitch "Partner Notification Settings" adapted to mobile: the quiet
/// mode, the three channel groups with their schedules, and the save/reset
/// actions. W5 of the Phase 10 gap plan; demo-only.
class PartnerNotificationSettingsScreen extends StatelessWidget {
  const PartnerNotificationSettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider<PartnerNotificationSettingsCubit>(
      create: (BuildContext context) => PartnerNotificationSettingsCubit(
        serviceLocator<PartnerNotificationSettingsGateway>(),
      )..load(),
      child: const _SettingsSurface(),
    );
  }
}

class _SettingsSurface extends StatelessWidget {
  const _SettingsSurface();

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l10n = AppLocalizations.of(context);
    return Scaffold(
      appBar: AppBar(title: Text(l10n.conflictNotifyTitle)),
      body: SafeArea(
        child:
            BlocBuilder<
              PartnerNotificationSettingsCubit,
              PartnerNotificationSettingsState
            >(
              builder:
                  (
                    BuildContext context,
                    PartnerNotificationSettingsState state,
                  ) {
                    final ViewState<PartnerNotificationSettings> view =
                        state.view;
                    if (view is ViewLoading<PartnerNotificationSettings>) {
                      return const Center(child: CircularProgressIndicator());
                    }
                    if (view is ViewEmpty<PartnerNotificationSettings>) {
                      return AppCenteredMessage(text: l10n.conflictNotifyTitle);
                    }
                    if (view is ViewError<PartnerNotificationSettings> ||
                        view is ViewOffline<PartnerNotificationSettings> ||
                        view is ViewUnauthorized<PartnerNotificationSettings>) {
                      return AppCenteredRetry(
                        message: l10n.conflictNotifyLoadError,
                        retryLabel: l10n.retry,
                        onRetry: context
                            .read<PartnerNotificationSettingsCubit>()
                            .load,
                      );
                    }
                    final PartnerNotificationSettings settings =
                        (view as ViewSuccess<PartnerNotificationSettings>).data;
                    final PartnerNotificationSettingsCubit cubit = context
                        .read<PartnerNotificationSettingsCubit>();
                    final TextTheme text = Theme.of(context).textTheme;
                    final ColorScheme scheme = Theme.of(context).colorScheme;
                    return ListView(
                      padding: const EdgeInsetsDirectional.all(
                        LegalHubTheme.marginMobile,
                      ),
                      children: <Widget>[
                        Text(
                          l10n.conflictNotifySubtitle,
                          style: text.bodySmall?.copyWith(
                            color: scheme.onSurfaceVariant,
                          ),
                        ),
                        const SizedBox(height: LegalHubTheme.spaceMd),
                        _QuietCard(
                          quietMode: state.quietMode,
                          onChanged: cubit.setQuietMode,
                        ),
                        for (final NotificationGroup group
                            in NotificationGroup.values) ...<Widget>[
                          const SizedBox(height: LegalHubTheme.spaceLg),
                          Text(
                            _groupLabel(group, l10n),
                            style: text.titleMedium,
                          ),
                          const SizedBox(height: LegalHubTheme.spaceXs),
                          for (final NotificationChannel channel
                              in settings.channels)
                            if (channel.group == group)
                              _ChannelRow(
                                channel: channel,
                                enabled: state.isEnabled(channel.id),
                                quietMode: state.quietMode,
                                onChanged: (_) => cubit.toggle(channel.id),
                              ),
                        ],
                        const SizedBox(height: LegalHubTheme.spaceLg),
                        FilledButton.icon(
                          onPressed: () {
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(content: Text(l10n.conflictNotifyDemo)),
                            );
                          },
                          icon: const Icon(Icons.save_outlined),
                          label: Text(l10n.conflictNotifySave),
                        ),
                        const SizedBox(height: LegalHubTheme.spaceXs),
                        OutlinedButton.icon(
                          onPressed: cubit.reset,
                          icon: const Icon(Icons.restart_alt),
                          label: Text(l10n.conflictNotifyReset),
                        ),
                      ],
                    );
                  },
            ),
      ),
    );
  }
}

class _QuietCard extends StatelessWidget {
  const _QuietCard({required this.quietMode, required this.onChanged});

  final bool quietMode;
  final ValueChanged<bool> onChanged;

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
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Text(l10n.conflictNotifyQuiet, style: text.titleSmall),
                const SizedBox(height: LegalHubTheme.space2xs),
                Text(
                  l10n.conflictNotifyQuietBody,
                  style: text.bodySmall?.copyWith(
                    color: scheme.onSurfaceVariant,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: LegalHubTheme.spaceSm),
          Switch(value: quietMode, onChanged: onChanged),
        ],
      ),
    );
  }
}

class _ChannelRow extends StatelessWidget {
  const _ChannelRow({
    required this.channel,
    required this.enabled,
    required this.quietMode,
    required this.onChanged,
  });

  final NotificationChannel channel;
  final bool enabled;
  final bool quietMode;
  final ValueChanged<bool> onChanged;

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l10n = AppLocalizations.of(context);
    final ColorScheme scheme = Theme.of(context).colorScheme;
    final TextTheme text = Theme.of(context).textTheme;
    final _ChannelCopy copy = _ChannelRow._copy(channel.id, l10n);
    return Padding(
      padding: const EdgeInsetsDirectional.only(bottom: LegalHubTheme.spaceSm),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Text(copy.title, style: text.bodyMedium),
                Text(
                  copy.body,
                  style: text.bodySmall?.copyWith(
                    color: scheme.onSurfaceVariant,
                  ),
                ),
                const SizedBox(height: LegalHubTheme.space2xs),
                LabelChip(
                  label: copy.schedule,
                  background: scheme.secondaryContainer,
                  foreground: scheme.onSecondaryContainer,
                ),
              ],
            ),
          ),
          const SizedBox(width: LegalHubTheme.spaceSm),
          Switch(value: enabled, onChanged: quietMode ? null : onChanged),
        ],
      ),
    );
  }

  static _ChannelCopy _copy(String id, AppLocalizations l10n) {
    return switch (id) {
      'conflict-alerts' => (
        title: l10n.conflictNotifyConflictAlerts,
        body: l10n.conflictNotifyConflictAlertsBody,
        schedule: l10n.conflictNotifyImmediate,
      ),
      'wall-breaches' => (
        title: l10n.conflictNotifyWallBreaches,
        body: l10n.conflictNotifyWallBreachesBody,
        schedule: l10n.conflictNotifyImmediate,
      ),
      'statutory-updates' => (
        title: l10n.conflictNotifyStatutoryUpdates,
        body: l10n.conflictNotifyStatutoryUpdatesBody,
        schedule: l10n.conflictNotifyDailyDigest,
      ),
      'new-filings' => (
        title: l10n.conflictNotifyNewFilings,
        body: l10n.conflictNotifyNewFilingsBody,
        schedule: l10n.conflictNotifyImmediate,
      ),
      'court-rulings' => (
        title: l10n.conflictNotifyCourtRulings,
        body: l10n.conflictNotifyCourtRulingsBody,
        schedule: l10n.conflictNotifyImmediate,
      ),
      'deposition-alerts' => (
        title: l10n.conflictNotifyDepositions,
        body: l10n.conflictNotifyDepositionsBody,
        schedule: l10n.conflictNotifyDailyDigest,
      ),
      'billing-milestones' => (
        title: l10n.conflictNotifyBilling,
        body: l10n.conflictNotifyBillingBody,
        schedule: l10n.conflictNotifyImmediate,
      ),
      'invoice-approvals' => (
        title: l10n.conflictNotifyInvoices,
        body: l10n.conflictNotifyInvoicesBody,
        schedule: l10n.conflictNotifyWeekly,
      ),
      'referral-inquiries' => (
        title: l10n.conflictNotifyReferrals,
        body: l10n.conflictNotifyReferralsBody,
        schedule: l10n.conflictNotifyDailyDigest,
      ),
      _ => (
        title: id,
        body: l10n.conflictNotifySubtitle,
        schedule: l10n.conflictNotifyImmediate,
      ),
    };
  }
}

typedef _ChannelCopy = ({String title, String body, String schedule});

String _groupLabel(NotificationGroup group, AppLocalizations l10n) {
  return switch (group) {
    NotificationGroup.compliance => l10n.conflictNotifyGroupCompliance,
    NotificationGroup.caseIntelligence => l10n.conflictNotifyGroupCase,
    NotificationGroup.practiceManagement => l10n.conflictNotifyGroupPractice,
  };
}
