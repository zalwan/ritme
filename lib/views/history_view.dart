import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../models/pomodoro_session.dart';
import '../l10n/app_localizations.dart';
import '../viewmodels/history_viewmodel.dart';
import '../widgets/session_tile.dart';
import '../widgets/statistics_panel.dart';

class HistoryView extends StatelessWidget {
  const HistoryView({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final vm = context.watch<HistoryViewModel>();
    final sessions = vm.sessions;
    final l10n = AppLocalizations.of(context);

    return CustomScrollView(
      slivers: [
        SliverPadding(
          padding: const EdgeInsets.fromLTRB(20, 16, 20, 0),
          sliver: SliverToBoxAdapter(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                const StatisticsPanel(),
                const SizedBox(height: 24),
                Text(
                  l10n.historyTitle,
                  style: theme.textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w800,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  sessions.isEmpty
                      ? l10n.historyEmptyCount
                      : l10n.historyCount(sessions.length),
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: scheme.onSurfaceVariant,
                  ),
                ),
              ],
            ),
          ),
        ),
        if (sessions.isEmpty)
          SliverFillRemaining(
            hasScrollBody: false,
            child: Padding(
              padding: const EdgeInsets.fromLTRB(32, 24, 32, 48),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.history_toggle_off_rounded,
                    size: 72,
                    color: scheme.outline,
                  ),
                  const SizedBox(height: 16),
                  Text(
                    l10n.historyEmptyTitle,
                    style: theme.textTheme.titleLarge?.copyWith(
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    l10n.historyEmptyBody,
                    textAlign: TextAlign.center,
                    style: theme.textTheme.bodyMedium?.copyWith(
                      color: scheme.onSurfaceVariant,
                    ),
                  ),
                ],
              ),
            ),
          )
        else
          SliverPadding(
            padding: const EdgeInsets.only(top: 8, bottom: 24),
            sliver: SliverList(
              delegate: SliverChildBuilderDelegate((context, index) {
                final session = sessions[index];
                return SessionTile(
                  session: session,
                  onDelete: () => _confirmDelete(context, vm, session),
                  onTap: () => _showDetail(context, session),
                );
              }, childCount: sessions.length),
            ),
          ),
      ],
    );
  }

  Future<void> _confirmDelete(
    BuildContext context,
    HistoryViewModel vm,
    PomodoroSession session,
  ) async {
    final l10n = AppLocalizations.of(context);
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text(l10n.deleteSessionTitle),
        content: Text(
          l10n.deleteSessionBody(
            session.mode.labelFor(AppLocalizations.of(dialogContext)),
            '${session.finishedAt.hour.toString().padLeft(2, '0')}:${session.finishedAt.minute.toString().padLeft(2, '0')}',
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext, false),
            child: Text(l10n.cancel),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(dialogContext, true),
            child: Text(l10n.delete),
          ),
        ],
      ),
    );

    if (confirmed != true || !context.mounted) return;
    await vm.deleteSession(session);
    if (!context.mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(l10n.sessionDeleted),
        action: SnackBarAction(
          label: l10n.undo,
          onPressed: () => vm.restoreSession(session),
        ),
      ),
    );
  }

  void _showDetail(BuildContext context, PomodoroSession session) {
    final l10n = AppLocalizations.of(context);
    showDialog<void>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text(session.mode.labelFor(AppLocalizations.of(dialogContext))),
        content: Text(
          '${l10n.sessionDetailPlanned(session.plannedDurationSeconds ~/ 60)}\n'
          '${l10n.sessionDetailActual(formatDurationShort(Duration(seconds: session.actualDurationSeconds)))}\n'
          '${session.completed ? l10n.sessionDetailStatusCompleted : l10n.sessionDetailStatusSkipped}'
          '${session.taskTitle == null ? '' : '\n${l10n.sessionTaskLabel(session.taskTitle!)}'}',
        ),
        actions: [
          FilledButton(
            onPressed: () => Navigator.pop(dialogContext),
            child: Text(l10n.close),
          ),
        ],
      ),
    );
  }
}
