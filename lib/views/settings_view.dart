import 'package:flutter/material.dart';
import '../l10n/app_localizations.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:provider/provider.dart';

import '../core/constants/app_constants.dart';
import '../viewmodels/settings_viewmodel.dart';

class SettingsView extends StatefulWidget {
  const SettingsView({super.key});

  @override
  State<SettingsView> createState() => _SettingsViewState();
}

class _SettingsViewState extends State<SettingsView> {
  late final Future<PackageInfo> _packageInfo;

  @override
  void initState() {
    super.initState();
    _packageInfo = PackageInfo.fromPlatform();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final vm = context.watch<SettingsViewModel>();
    final settings = vm.settings;
    final l10n = AppLocalizations.of(context);

    return ListView(
      padding: const EdgeInsets.fromLTRB(20, 16, 20, 32),
      children: [
        _SectionTitle(l10n.settingsDurationTitle),
        _DurationSlider(
          label: l10n.modeFocus,
          value: settings.focusMinutes,
          min: 1,
          max: 90,
          onChanged: (value) =>
              vm.update(settings.copyWith(focusMinutes: value.round())),
        ),
        _DurationSlider(
          label: l10n.settingsShortBreak,
          value: settings.shortBreakMinutes,
          min: 1,
          max: 30,
          onChanged: (value) =>
              vm.update(settings.copyWith(shortBreakMinutes: value.round())),
        ),
        _DurationSlider(
          label: l10n.settingsLongBreak,
          value: settings.longBreakMinutes,
          min: 1,
          max: 60,
          onChanged: (value) =>
              vm.update(settings.copyWith(longBreakMinutes: value.round())),
        ),
        _DurationSlider(
          label: l10n.longBreakIntervalLabel,
          value: settings.longBreakInterval,
          min: 2,
          max: 8,
          divisions: 6,
          onChanged: (value) =>
              vm.update(settings.copyWith(longBreakInterval: value.round())),
        ),
        const SizedBox(height: 8),
        _SectionTitle(l10n.settingsAutomationTitle),
        _SwitchTile(
          title: l10n.autoStartBreaksTitle,
          subtitle: l10n.autoStartBreaksSubtitle,
          value: settings.autoStartBreaks,
          onChanged: (value) =>
              vm.update(settings.copyWith(autoStartBreaks: value)),
        ),
        _SwitchTile(
          title: l10n.autoStartFocusTitle,
          subtitle: l10n.autoStartFocusSubtitle,
          value: settings.autoStartPomodoros,
          onChanged: (value) =>
              vm.update(settings.copyWith(autoStartPomodoros: value)),
        ),
        const SizedBox(height: 8),
        _SectionTitle(l10n.settingsSessionEndTitle),
        _SwitchTile(
          title: l10n.soundOnFinishTitle,
          subtitle: l10n.soundOnFinishSubtitle,
          value: settings.soundOnFinish,
          onChanged: (value) =>
              vm.update(settings.copyWith(soundOnFinish: value)),
        ),
        const SizedBox(height: 8),
        _SectionTitle(l10n.languageTitle),
        Card(
          child: ListTile(
            title: Text(l10n.languageTitle),
            trailing: DropdownButton<String>(
              value: vm.localeCode,
              underline: const SizedBox.shrink(),
              items: [
                DropdownMenuItem(
                  value: 'en',
                  child: Text(l10n.languageEnglish),
                ),
                DropdownMenuItem(
                  value: 'id',
                  child: Text(l10n.languageIndonesian),
                ),
              ],
              onChanged: (code) {
                if (code != null) vm.setLocaleCode(code);
              },
            ),
          ),
        ),
        const SizedBox(height: 8),
        _SectionTitle(l10n.settingsDataTitle),
        Card(
          child: Column(
            children: [
              ListTile(
                leading: Icon(
                  Icons.info_outline_rounded,
                  color: theme.colorScheme.primary,
                ),
                title: Text(l10n.aboutRitme),
                subtitle: Text(l10n.aboutSubtitle),
                trailing: const Icon(Icons.chevron_right_rounded),
                onTap: _showAbout,
              ),
              const Divider(height: 1),
              ListTile(
                leading: Icon(
                  Icons.delete_forever_outlined,
                  color: theme.colorScheme.error,
                ),
                title: Text(
                  l10n.deleteAllData,
                  style: TextStyle(color: theme.colorScheme.error),
                ),
                subtitle: Text(
                  l10n.deleteAllDataSubtitle,
                ),
                onTap: _confirmClearAll,
              ),
            ],
          ),
        ),
        const SizedBox(height: 12),
        Card(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Text(
              l10n.settingsNote,
              style: theme.textTheme.bodySmall?.copyWith(
                color: theme.colorScheme.onSurfaceVariant,
              ),
            ),
          ),
        ),
      ],
    );
  }

  Future<void> _showAbout() async {
    PackageInfo? info;
    try {
      info = await _packageInfo;
    } catch (_) {
      info = null;
    }
    if (!mounted) return;

    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final l10n = AppLocalizations.of(context);
    final versionLabel = info == null
        ? l10n.versionUnavailable
        : l10n.versionLabel(info.version, info.buildNumber);

    await showDialog<void>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text(l10n.aboutRitme),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              AppConstants.appName,
              style: theme.textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.w800,
              ),
            ),
            const SizedBox(height: 2),
            Text(
              versionLabel,
              style: theme.textTheme.bodySmall?.copyWith(
                color: scheme.onSurfaceVariant,
              ),
            ),
            const SizedBox(height: 12),
            Text(
              AppConstants.appTagline,
              style: theme.textTheme.bodyMedium,
            ),
            const SizedBox(height: 16),
            Text(
              'Dikembangkan oleh',
              style: theme.textTheme.labelMedium?.copyWith(
                color: scheme.onSurfaceVariant,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              AppConstants.developerName,
              style: theme.textTheme.bodyLarge?.copyWith(
                fontWeight: FontWeight.w700,
              ),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext),
            child: Text(l10n.close),
          ),
        ],
      ),
    );
  }

  Future<void> _confirmClearAll() async {
    final l10n = AppLocalizations.of(context);
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text(l10n.deleteAllConfirmTitle),
        content: Text(
          l10n.deleteAllConfirmBody,
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext, false),
            child: Text(l10n.cancel),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(dialogContext, true),
            style: FilledButton.styleFrom(
              backgroundColor: Theme.of(dialogContext).colorScheme.error,
              foregroundColor: Theme.of(dialogContext).colorScheme.onError,
            ),
            child: Text(l10n.delete),
          ),
        ],
      ),
    );
    if (confirmed != true || !mounted) return;

    await context.read<SettingsViewModel>().clearAllData();
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(l10n.dataDeleted)),
    );
  }
}

class _SectionTitle extends StatelessWidget {
  const _SectionTitle(this.text);

  final String text;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 8, bottom: 10),
      child: Text(
        text,
        style: Theme.of(
          context,
        ).textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w800),
      ),
    );
  }
}

class _DurationSlider extends StatelessWidget {
  const _DurationSlider({
    required this.label,
    required this.value,
    required this.min,
    required this.max,
    required this.onChanged,
    this.divisions,
  });

  final String label;
  final int value;
  final int min;
  final int max;
  final int? divisions;
  final ValueChanged<double> onChanged;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final l10n = AppLocalizations.of(context);
    return Card(
      margin: const EdgeInsets.only(bottom: 10),
      child: Padding(
        padding: const EdgeInsets.fromLTRB(16, 10, 16, 6),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              children: [
                Expanded(
                  child: Text(
                    label,
                    style: theme.textTheme.bodyMedium?.copyWith(
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
                Text(
                  l10n.minutesShort(value),
                  style: theme.textTheme.titleSmall?.copyWith(
                    fontWeight: FontWeight.w800,
                    color: theme.colorScheme.primary,
                  ),
                ),
              ],
            ),
            Slider(
              value: value.toDouble().clamp(min.toDouble(), max.toDouble()),
              min: min.toDouble(),
              max: max.toDouble(),
              divisions: divisions ?? (max - min),
              label: '$value',
              onChanged: onChanged,
            ),
          ],
        ),
      ),
    );
  }
}

class _SwitchTile extends StatelessWidget {
  const _SwitchTile({
    required this.title,
    required this.subtitle,
    required this.value,
    required this.onChanged,
  });

  final String title;
  final String subtitle;
  final bool value;
  final ValueChanged<bool> onChanged;

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 10),
      child: SwitchListTile(
        title: Text(title),
        subtitle: Text(subtitle),
        value: value,
        onChanged: onChanged,
      ),
    );
  }
}
