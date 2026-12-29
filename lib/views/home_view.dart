import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../core/constants/app_constants.dart';
import '../viewmodels/task_viewmodel.dart';
import '../viewmodels/timer_viewmodel.dart';
import 'history_view.dart';
import 'settings_view.dart';
import 'tasks_view.dart';
import 'timer_view.dart';

class HomeView extends StatefulWidget {
  const HomeView({super.key});

  @override
  State<HomeView> createState() => _HomeViewState();
}

class _HomeViewState extends State<HomeView> {
  int _index = 0;
  int _previousIndex = 0;

  static const List<({String label, IconData icon, IconData selectedIcon})>
  _destinations = [
    (
      label: 'Fokus',
      icon: Icons.timer_outlined,
      selectedIcon: Icons.timer_rounded,
    ),
    (
      label: 'Riwayat',
      icon: Icons.history_rounded,
      selectedIcon: Icons.history_rounded,
    ),
    (
      label: 'Tugas',
      icon: Icons.task_alt_outlined,
      selectedIcon: Icons.task_alt_rounded,
    ),
    (
      label: 'Setelan',
      icon: Icons.settings_outlined,
      selectedIcon: Icons.settings_rounded,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final timerVm = context.watch<TimerViewModel>();
    final taskVm = context.watch<TaskViewModel>();
    final activeTaskCount = taskVm.activeTasks.length;

    const titles = ['Fokus', 'Riwayat', 'Tugas', 'Pengaturan'];
    const pages = <Widget>[
      TimerView(),
      HistoryView(),
      TasksView(),
      SettingsView(),
    ];

    return Scaffold(
      appBar: AppBar(
        title: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              titles[_index],
              style: theme.textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.w800,
              ),
            ),
            Text(
              AppConstants.appShortName,
              style: theme.textTheme.labelSmall?.copyWith(
                color: theme.colorScheme.onSurfaceVariant,
              ),
            ),
          ],
        ),
        actions: [
          if (timerVm.isRunning)
            Padding(
              padding: const EdgeInsets.only(right: 16),
              child: Center(
                child: Chip(
                  avatar: const Icon(Icons.play_circle_fill, size: 18),
                  label: Text(
                    _clock(timerVm.remaining),
                    style: theme.textTheme.labelMedium?.copyWith(
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                ),
              ),
            ),
        ],
      ),
      body: AnimatedSwitcher(
        duration: const Duration(milliseconds: 260),
        reverseDuration: const Duration(milliseconds: 200),
        transitionBuilder: (child, animation) {
          final direction = _index >= _previousIndex ? 1.0 : -1.0;
          final curved = CurvedAnimation(
            parent: animation,
            curve: Curves.easeOutCubic,
            reverseCurve: Curves.easeInCubic,
          );
          return FadeTransition(
            opacity: curved,
            child: SlideTransition(
              position: Tween<Offset>(
                begin: Offset(0.06 * direction, 0),
                end: Offset.zero,
              ).animate(curved),
              child: child,
            ),
          );
        },
        child: KeyedSubtree(key: ValueKey<int>(_index), child: pages[_index]),
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _index,
        onDestinationSelected: (value) {
          if (value == _index) return;
          setState(() {
            _previousIndex = _index;
            _index = value;
          });
        },
        destinations: _destinations.asMap().entries.map((entry) {
          final i = entry.key;
          final dest = entry.value;
          final isSelected = i == _index;
          return NavigationDestination(
            icon: _withBadge(
              icon: dest.icon,
              count: i == 2 ? activeTaskCount : 0,
              selected: isSelected,
            ),
            selectedIcon: _withBadge(
              icon: dest.selectedIcon,
              count: i == 2 ? activeTaskCount : 0,
              selected: true,
            ),
            label: dest.label,
            tooltip: dest.label,
          );
        }).toList(),
      ),
    );
  }

  Widget _withBadge({
    required IconData icon,
    required int count,
    required bool selected,
  }) {
    final badge = count > 0
        ? Badge(label: Text('$count'), child: Icon(icon))
        : Icon(icon);
    return badge;
  }

  String _clock(Duration duration) {
    final m = duration.inMinutes.toString().padLeft(2, '0');
    final s = (duration.inSeconds % 60).toString().padLeft(2, '0');
    return '$m:$s';
  }
}
