import 'package:dropdown_button2/dropdown_button2.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../l10n/app_localizations.dart';
import '../models/task_item.dart';
import '../models/timer_mode.dart';
import '../viewmodels/task_viewmodel.dart';
import '../viewmodels/timer_viewmodel.dart';
import '../widgets/control_buttons.dart';
import '../widgets/progress_ring.dart';
import '../widgets/session_dots.dart';

String _formatClock(Duration duration) {
  final totalSeconds = duration.inSeconds;
  final minutes = totalSeconds ~/ 60;
  final seconds = totalSeconds % 60;
  return '${minutes.toString().padLeft(2, '0')}:'
      '${seconds.toString().padLeft(2, '0')}';
}

class TimerView extends StatelessWidget {
  const TimerView({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final l10n = AppLocalizations.of(context);
    final scheme = theme.colorScheme;
    final vm = context.watch<TimerViewModel>();
    final taskVm = context.watch<TaskViewModel>();
    final activeTasks = taskVm.activeTasks;
    final selectedTaskId = activeTasks.any((t) => t.id == vm.selectedTaskId)
        ? vm.selectedTaskId
        : null;
    final modeColor = vm.mode.color;
    final locked =
        vm.phase == TimerPhase.running || vm.phase == TimerPhase.paused;

    return Container(
      decoration: BoxDecoration(
        gradient: RadialGradient(
          center: const Alignment(0, -0.55),
          radius: 1.25,
          colors: [modeColor.withValues(alpha: 0.20), Colors.transparent],
        ),
      ),
      child: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(24, 8, 24, 32),
          children: [
            SegmentedButton<TimerMode>(
              segments: [
                ButtonSegment(value: TimerMode.focus, label: Text(l10n.modeFocus)),
                ButtonSegment(
                  value: TimerMode.shortBreak,
                  label: Text(l10n.segmentShortBreak),
                ),
                ButtonSegment(
                  value: TimerMode.longBreak,
                  label: Text(l10n.segmentLongBreak),
                ),
              ],
              selected: {vm.mode},
              onSelectionChanged: locked
                  ? null
                  : (selection) => vm.selectMode(selection.first),
              showSelectedIcon: false,
            ),
            const SizedBox(height: 16),
            _TaskSelector(
              tasks: activeTasks,
              selectedTaskId: selectedTaskId,
              enabled: !locked,
              onChanged: vm.selectTask,
            ),
            if (activeTasks.isEmpty)
              Padding(
                padding: const EdgeInsets.only(top: 8),
                child: Text(
                  l10n.createTaskHint,
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: theme.colorScheme.onSurfaceVariant,
                  ),
                ),
              ),
            const SizedBox(height: 28),
            Center(
              child: TweenAnimationBuilder<double>(
                tween: Tween<double>(begin: vm.progress, end: vm.progress),
                duration: const Duration(milliseconds: 220),
                curve: Curves.linear,
                builder: (context, animatedProgress, child) {
                  return SizedBox(
                    width: 300,
                    height: 300,
                    child: Stack(
                      alignment: Alignment.center,
                      children: [
                        CustomPaint(
                          size: const Size(300, 300),
                          painter: ProgressRingPainter(
                            progress: animatedProgress,
                            color: modeColor,
                            trackColor: scheme.surfaceContainerHighest,
                            strokeWidth: 14,
                          ),
                        ),
                        Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            AnimatedSwitcher(
                              duration: const Duration(milliseconds: 300),
                              child: Text(
                                vm.mode.labelFor(l10n).toUpperCase(),
                                key: ValueKey(vm.mode),
                                style: theme.textTheme.labelLarge?.copyWith(
                                  color: modeColor,
                                  fontWeight: FontWeight.w800,
                                  letterSpacing: 2.2,
                                ),
                              ),
                            ),
                            const SizedBox(height: 6),
                            Text(
                              _formatClock(vm.remaining),
                              style: theme.textTheme.displayLarge?.copyWith(
                                fontSize: 76,
                                fontWeight: FontWeight.w800,
                                letterSpacing: -1,
                              ),
                            ),
                            const SizedBox(height: 4),
                            AnimatedSwitcher(
                              duration: const Duration(milliseconds: 250),
                              child: Text(
                                switch (vm.phase) {
                                  TimerPhase.running =>
                                    vm.finishLabel ?? l10n.timerStatusRunning,
                                  TimerPhase.paused => l10n.timerStatusPaused,
                                  TimerPhase.finished =>
                                    l10n.timerStatusFinished,
                                  TimerPhase.idle => l10n.timerStatusIdle,
                                },
                                key: ValueKey(vm.phase),
                                style: theme.textTheme.bodyMedium?.copyWith(
                                  color: scheme.onSurfaceVariant,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),
            const SizedBox(height: 26),
            SessionDots(
              completed: vm.completedPomodoros,
              total: vm.settings.longBreakInterval,
            ),
            const SizedBox(height: 30),
            AnimatedScale(
              scale: vm.isFinished ? 1.06 : 1.0,
              duration: const Duration(milliseconds: 450),
              curve: Curves.elasticOut,
              child: ControlButtons(
                phase: vm.phase,
                onIntent: (intent) {
                  switch (intent) {
                    case 'start':
                      if (vm.isPaused) {
                        vm.resume();
                      } else {
                        vm.start();
                      }
                    case 'pause':
                      vm.pause();
                    case 'reset':
                      vm.reset();
                    case 'skip':
                      vm.skip();
                  }
                },
              ),
            ),
            const SizedBox(height: 18),
            if (vm.notice != null)
              Center(
                child: Text(
                  vm.notice!,
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: scheme.secondary,
                    fontWeight: FontWeight.w600,
                  ),
                  textAlign: TextAlign.center,
                ),
              ),
          ],
        ),
      ),
    );
  }
}

/// Task picker styled with dropdown_button2, themed to match the app's
/// filled inputs. Holds a [ValueNotifier] because DropdownButton2 v3
/// drives its selection from one; it is synced from [selectedTaskId].
class _TaskSelector extends StatefulWidget {
  const _TaskSelector({
    required this.tasks,
    required this.selectedTaskId,
    required this.enabled,
    required this.onChanged,
  });

  final List<TaskItem> tasks;
  final String? selectedTaskId;
  final bool enabled;
  final ValueChanged<String?> onChanged;

  @override
  State<_TaskSelector> createState() => _TaskSelectorState();
}

class _TaskSelectorState extends State<_TaskSelector> {
  late final ValueNotifier<String?> _value;

  @override
  void initState() {
    super.initState();
    _value = ValueNotifier<String?>(widget.selectedTaskId);
  }

  @override
  void didUpdateWidget(_TaskSelector oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.selectedTaskId != oldWidget.selectedTaskId) {
      _value.value = widget.selectedTaskId;
    }
  }

  @override
  void dispose() {
    _value.dispose();
    super.dispose();
  }

  Widget _itemRow(String title, String? subtitle) {
    final theme = Theme.of(context);
    return Row(
      children: [
        Expanded(
          child: Text(
            title,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: theme.textTheme.bodyMedium,
          ),
        ),
        if (subtitle != null) ...[
          const SizedBox(width: 12),
          Text(
            subtitle,
            maxLines: 1,
            style: theme.textTheme.labelSmall?.copyWith(
              color: theme.colorScheme.onSurfaceVariant,
            ),
          ),
        ],
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final l10n = AppLocalizations.of(context);

    return DropdownButtonFormField2<String?>(
      isExpanded: true,
      valueListenable: _value,
      decoration: InputDecoration(
        labelText: l10n.taskSelectorLabel,
        prefixIcon: Icon(Icons.task_alt_outlined),
      ),
      items: [
        DropdownItem<String?>(
          value: null,
          height: 48,
          child: _itemRow(l10n.noTask, null),
        ),
        for (final task in widget.tasks)
          DropdownItem<String?>(
            value: task.id,
            height: 48,
            child: _itemRow(
              task.title,
              '${task.completedPomodoros}/${task.estimatedPomodoros} sesi',
            ),
          ),
      ],
      onChanged: !widget.enabled
          ? null
          : (value) {
              _value.value = value;
              widget.onChanged(value);
            },
      iconStyleData: IconStyleData(
        icon: Icon(Icons.expand_more_rounded, color: scheme.onSurfaceVariant),
        openMenuIcon: Icon(
          Icons.expand_less_rounded,
          color: scheme.onSurfaceVariant,
        ),
        iconSize: 24,
      ),
      dropdownStyleData: DropdownStyleData(
        maxHeight: 320,
        width: MediaQuery.sizeOf(context).width - 48,
        offset: const Offset(0, 8),
        decoration: BoxDecoration(
          color: scheme.surfaceContainerHighest,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: scheme.outlineVariant),
        ),
        scrollbarTheme: ScrollbarThemeData(
          radius: const Radius.circular(8),
          thickness: WidgetStateProperty.all(4),
          thumbVisibility: WidgetStateProperty.all(true),
        ),
      ),
      menuItemStyleData: const MenuItemStyleData(
        padding: EdgeInsets.symmetric(horizontal: 16),
      ),
    );
  }
}
