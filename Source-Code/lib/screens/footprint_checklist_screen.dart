import 'package:flutter/material.dart';

import '../data/task_tracker_store.dart';
import '../theme/traceva_theme.dart';

/// Interactive checklist and task tracker allowing users to mark digital
/// footprint tasks as completed with timestamps, undo support, and live stats.
class FootprintChecklistScreen extends StatefulWidget {
  const FootprintChecklistScreen({super.key});

  @override
  State<FootprintChecklistScreen> createState() =>
      _FootprintChecklistScreenState();
}

class _FootprintChecklistScreenState extends State<FootprintChecklistScreen> {
  final TaskTrackerStore _store = TaskTrackerStore.instance;
  String _filter = 'All';

  @override
  void initState() {
    super.initState();
    _store.addListener(_onStoreChanged);
  }

  @override
  void dispose() {
    _store.removeListener(_onStoreChanged);
    super.dispose();
  }

  void _onStoreChanged() {
    if (mounted) setState(() {});
  }

  String get _statusLabel {
    final pct = _store.completionPercent;
    if (pct == 100) return 'Well protected!';
    if (pct >= 65) return 'Almost there';
    if (pct >= 30) return 'Good progress';
    return 'Getting started';
  }

  List<TrackedTask> get _filteredTasks {
    return _store.tasks.where((task) {
      switch (_filter) {
        case 'To Do':
          return !task.completed;
        case 'Completed':
          return task.completed;
        case 'Accounts':
        case 'Privacy':
        case 'Security':
          return task.category == _filter;
        case 'All':
        default:
          return true;
      }
    }).toList();
  }

  void _toggleTask(TrackedTask task) {
    final updated = _store.toggleTask(task.id);
    if (updated == null) return;

    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Text(
            updated.completed
                ? 'Completed: "${updated.title}"'
                : 'Moved back to To Do: "${updated.title}"',
          ),
          action: SnackBarAction(
            label: 'Undo',
            onPressed: () => _store.toggleTask(updated.id),
          ),
          behavior: SnackBarBehavior.floating,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(14),
          ),
        ),
      );
  }

  void _completeNext() {
    final next = _store.completeNextPending();
    if (next == null) return;

    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Text('Marked "${next.title}" completed!'),
          action: SnackBarAction(
            label: 'Undo',
            onPressed: () => _store.toggleTask(next.id),
          ),
          behavior: SnackBarBehavior.floating,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(14),
          ),
        ),
      );
  }

  void _resetChecklist() {
    _store.resetAll();
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: const Text('All tasks reset to To Do.'),
          behavior: SnackBarBehavior.floating,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(14),
          ),
        ),
      );
  }

  void _openAddTaskSheet() {
    final titleController = TextEditingController();
    final subController = TextEditingController();
    String category = 'Privacy';

    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) {
        final isDark = Theme.of(context).brightness == Brightness.dark;
        final inkColor =
            isDark ? TracevaColors.darkInk : TracevaColors.lightInk;
        final mutedInk =
            isDark ? TracevaColors.darkMutedInk : TracevaColors.lightMutedInk;

        return StatefulBuilder(
          builder: (context, setSheetState) {
            return Padding(
              padding: EdgeInsets.only(
                bottom: MediaQuery.of(context).viewInsets.bottom,
              ),
              child: Container(
                padding: const EdgeInsets.fromLTRB(22, 12, 22, 26),
                decoration: BoxDecoration(
                  borderRadius:
                      const BorderRadius.vertical(top: Radius.circular(28)),
                  color: isDark ? TracevaColors.darkBgMid : Colors.white,
                  border: Border.all(
                    color: TracevaColors.accentViolet.withOpacity(0.18),
                  ),
                ),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Center(
                      child: Container(
                        width: 40,
                        height: 4,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(99),
                          color: mutedInk.withOpacity(0.35),
                        ),
                      ),
                    ),
                    const SizedBox(height: 16),
                    Text(
                      'Add custom task',
                      style: TextStyle(
                        fontSize: 18.5,
                        fontWeight: FontWeight.w800,
                        color: inkColor,
                      ),
                    ),
                    const SizedBox(height: 14),
                    TextField(
                      controller: titleController,
                      style: TextStyle(color: inkColor),
                      decoration: InputDecoration(
                        hintText: 'e.g. Delete old forum account',
                        filled: true,
                        fillColor: isDark
                            ? TracevaColors.darkBgTop.withOpacity(0.6)
                            : TracevaColors.lightBgTop,
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(14),
                        ),
                      ),
                    ),
                    const SizedBox(height: 10),
                    TextField(
                      controller: subController,
                      style: TextStyle(color: inkColor),
                      decoration: InputDecoration(
                        hintText: 'Short note (optional)',
                        filled: true,
                        fillColor: isDark
                            ? TracevaColors.darkBgTop.withOpacity(0.6)
                            : TracevaColors.lightBgTop,
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(14),
                        ),
                      ),
                    ),
                    const SizedBox(height: 12),
                    Row(
                      children: ['Accounts', 'Privacy', 'Security'].map((cat) {
                        final selected = category == cat;
                        return Padding(
                          padding: const EdgeInsets.only(right: 8),
                          child: ChoiceChip(
                            label: Text(cat),
                            selected: selected,
                            onSelected: (_) =>
                                setSheetState(() => category = cat),
                            selectedColor: TracevaColors.primaryPurple,
                            labelStyle: TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.w700,
                              color: selected ? Colors.white : inkColor,
                            ),
                          ),
                        );
                      }).toList(),
                    ),
                    const SizedBox(height: 16),
                    DecoratedBox(
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(16),
                        gradient: const LinearGradient(
                          colors: [
                            TracevaColors.vividPurple,
                            TracevaColors.primaryPurple,
                            TracevaColors.deepPurple,
                          ],
                        ),
                      ),
                      child: ElevatedButton(
                        onPressed: () {
                          final title = titleController.text.trim();
                          if (title.isEmpty) return;
                          _store.addTask(
                            title: title,
                            subtitle: subController.text.trim().isEmpty
                                ? 'Personal footprint goal.'
                                : subController.text.trim(),
                            category: category,
                          );
                          Navigator.of(context).pop();
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.transparent,
                          shadowColor: Colors.transparent,
                          foregroundColor: Colors.white,
                          padding: const EdgeInsets.symmetric(vertical: 14),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(16),
                          ),
                        ),
                        child: const Text(
                          'Add Task',
                          style: TextStyle(
                            fontSize: 15,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final inkColor = isDark ? TracevaColors.darkInk : TracevaColors.lightInk;
    final mutedInk =
        isDark ? TracevaColors.darkMutedInk : TracevaColors.lightMutedInk;
    final accentColor =
        isDark ? TracevaColors.softLavender : TracevaColors.primaryPurple;

    final progress = _store.completionRatio;
    final percent = _store.completionPercent;
    final allDone = _store.totalCount > 0 && _store.pendingCount == 0;
    final filtered = _filteredTasks;

    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: isDark
                ? const [
                    TracevaColors.darkBgTop,
                    TracevaColors.darkBgMid,
                    TracevaColors.darkBgBottom,
                  ]
                : const [
                    TracevaColors.lightBgTop,
                    TracevaColors.lightBgMid,
                    TracevaColors.lightBgBottom,
                  ],
          ),
        ),
        child: SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.fromLTRB(20, 14, 20, 96),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                // Header
                Row(
                  children: [
                    InkWell(
                      onTap: () => Navigator.of(context).maybePop(),
                      borderRadius: BorderRadius.circular(14),
                      child: Container(
                        width: 42,
                        height: 42,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(14),
                          color: isDark
                              ? Colors.white.withOpacity(0.08)
                              : Colors.white.withOpacity(0.86),
                          border: Border.all(
                            color: isDark
                                ? TracevaColors.softLavender.withOpacity(0.18)
                                : TracevaColors.accentViolet.withOpacity(0.16),
                          ),
                        ),
                        child: Icon(
                          Icons.arrow_back_rounded,
                          size: 20,
                          color: inkColor,
                        ),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Text(
                        'Footprint Checklist',
                        style: TextStyle(
                          fontSize: 19,
                          fontWeight: FontWeight.w800,
                          letterSpacing: -0.3,
                          color: inkColor,
                        ),
                      ),
                    ),
                    IconButton(
                      onPressed: _resetChecklist,
                      tooltip: 'Reset all tasks',
                      icon: Icon(Icons.refresh_rounded, color: mutedInk),
                    ),
                  ],
                ),

                const SizedBox(height: 16),

                // Live score banner
                Container(
                  padding: const EdgeInsets.all(18),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(24),
                    gradient: LinearGradient(
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                      colors: allDone
                          ? const [Color(0xFF059669), Color(0xFF10B981)]
                          : const [
                              TracevaColors.vividPurple,
                              TracevaColors.primaryPurple,
                              TracevaColors.deepPurple,
                            ],
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: (allDone
                                ? const Color(0xFF10B981)
                                : TracevaColors.primaryPurple)
                            .withOpacity(0.32),
                        blurRadius: 22,
                        offset: const Offset(0, 10),
                        spreadRadius: -4,
                      ),
                    ],
                  ),
                  child: Row(
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'TASK TRACKING',
                              style: TextStyle(
                                fontSize: 10.5,
                                fontWeight: FontWeight.w800,
                                letterSpacing: 1.2,
                                color: Colors.white.withOpacity(0.84),
                              ),
                            ),
                            const SizedBox(height: 5),
                            Text(
                              _statusLabel,
                              style: const TextStyle(
                                fontSize: 20,
                                fontWeight: FontWeight.w800,
                                color: Colors.white,
                              ),
                            ),
                            const SizedBox(height: 2),
                            Text(
                              '${_store.completedCount} of ${_store.totalCount} tasks completed',
                              style: TextStyle(
                                fontSize: 13,
                                color: Colors.white.withOpacity(0.88),
                              ),
                            ),
                            const SizedBox(height: 12),
                            ClipRRect(
                              borderRadius: BorderRadius.circular(99),
                              child: LinearProgressIndicator(
                                value: progress,
                                minHeight: 7,
                                backgroundColor: Colors.white.withOpacity(0.24),
                                valueColor: const AlwaysStoppedAnimation<Color>(
                                  Colors.white,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(width: 14),
                      Container(
                        width: 58,
                        height: 58,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: Colors.white.withOpacity(0.18),
                          border: Border.all(
                            color: Colors.white.withOpacity(0.36),
                            width: 1.5,
                          ),
                        ),
                        child: Center(
                          child: Text(
                            '$percent%',
                            style: const TextStyle(
                              fontSize: 15,
                              fontWeight: FontWeight.w800,
                              color: Colors.white,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 14),

                // Quick task tracking stat pills
                Row(
                  children: [
                    Expanded(
                      child: _StatPill(
                        label: 'Today',
                        value: '${_store.completedTodayCount()}',
                        color: const Color(0xFF10B981),
                        isDark: isDark,
                      ),
                    ),
                    const SizedBox(width: 9),
                    Expanded(
                      child: _StatPill(
                        label: 'Completed',
                        value: '${_store.completedCount}',
                        color: accentColor,
                        isDark: isDark,
                      ),
                    ),
                    const SizedBox(width: 9),
                    Expanded(
                      child: _StatPill(
                        label: 'Remaining',
                        value: '${_store.pendingCount}',
                        color: const Color(0xFFF59E0B),
                        isDark: isDark,
                      ),
                    ),
                  ],
                ),

                if (!allDone) ...[
                  const SizedBox(height: 12),
                  OutlinedButton.icon(
                    onPressed: _completeNext,
                    icon: const Icon(Icons.bolt_rounded, size: 18),
                    label: const Text(
                      'Mark Next Task Completed',
                      style: TextStyle(fontWeight: FontWeight.w700),
                    ),
                    style: OutlinedButton.styleFrom(
                      foregroundColor: accentColor,
                      padding: const EdgeInsets.symmetric(vertical: 12),
                      side: BorderSide(color: accentColor.withOpacity(0.32)),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(15),
                      ),
                    ),
                  ),
                ],

                const SizedBox(height: 16),

                // Filter chips
                SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(
                    children: [
                      'All',
                      'To Do',
                      'Completed',
                      'Accounts',
                      'Privacy',
                      'Security',
                    ].map((chip) {
                      final selected = _filter == chip;
                      return Padding(
                        padding: const EdgeInsets.only(right: 8),
                        child: ChoiceChip(
                          label: Text(chip),
                          selected: selected,
                          onSelected: (_) => setState(() => _filter = chip),
                          selectedColor: TracevaColors.primaryPurple,
                          backgroundColor: isDark
                              ? Colors.white.withOpacity(0.06)
                              : Colors.white.withOpacity(0.86),
                          labelStyle: TextStyle(
                            fontSize: 12.5,
                            fontWeight: FontWeight.w700,
                            color: selected ? Colors.white : inkColor,
                          ),
                          side: BorderSide(
                            color: selected
                                ? TracevaColors.primaryPurple
                                : TracevaColors.accentViolet.withOpacity(0.18),
                          ),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(99),
                          ),
                        ),
                      );
                    }).toList(),
                  ),
                ),

                const SizedBox(height: 14),

                if (filtered.isEmpty)
                  Container(
                    padding: const EdgeInsets.all(26),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(20),
                      color: isDark
                          ? Colors.white.withOpacity(0.05)
                          : Colors.white.withOpacity(0.82),
                      border: Border.all(
                        color: TracevaColors.accentViolet.withOpacity(0.16),
                      ),
                    ),
                    child: Column(
                      children: [
                        Icon(
                          Icons.task_alt_rounded,
                          size: 36,
                          color: accentColor,
                        ),
                        const SizedBox(height: 8),
                        Text(
                          'No tasks in this view',
                          style: TextStyle(
                            fontSize: 15,
                            fontWeight: FontWeight.w800,
                            color: inkColor,
                          ),
                        ),
                        const SizedBox(height: 3),
                        Text(
                          'Switch filters or add your own custom task.',
                          style: TextStyle(fontSize: 12.5, color: mutedInk),
                        ),
                      ],
                    ),
                  )
                else
                  ...filtered.map(
                    (task) => Padding(
                      padding: const EdgeInsets.only(bottom: 10),
                      child: _TaskCard(
                        task: task,
                        isDark: isDark,
                        onToggle: () => _toggleTask(task),
                      ),
                    ),
                  ),
              ],
            ),
          ),
        ),
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: _openAddTaskSheet,
        backgroundColor: TracevaColors.primaryPurple,
        foregroundColor: Colors.white,
        icon: const Icon(Icons.add_rounded),
        label: const Text(
          'Add task',
          style: TextStyle(fontWeight: FontWeight.w700),
        ),
      ),
    );
  }
}

class _StatPill extends StatelessWidget {
  const _StatPill({
    required this.label,
    required this.value,
    required this.color,
    required this.isDark,
  });

  final String label;
  final String value;
  final Color color;
  final bool isDark;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 11, horizontal: 10),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        color: isDark
            ? Colors.white.withOpacity(0.06)
            : Colors.white.withOpacity(0.90),
        border: Border.all(color: color.withOpacity(0.24)),
      ),
      child: Column(
        children: [
          Text(
            value,
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w800,
              color: color,
            ),
          ),
          const SizedBox(height: 2),
          Text(
            label,
            style: TextStyle(
              fontSize: 11,
              fontWeight: FontWeight.w600,
              color: isDark
                  ? TracevaColors.darkMutedInk
                  : TracevaColors.lightMutedInk,
            ),
          ),
        ],
      ),
    );
  }
}

class _TaskCard extends StatelessWidget {
  const _TaskCard({
    required this.task,
    required this.isDark,
    required this.onToggle,
  });

  final TrackedTask task;
  final bool isDark;
  final VoidCallback onToggle;

  @override
  Widget build(BuildContext context) {
    final inkColor = isDark ? TracevaColors.darkInk : TracevaColors.lightInk;
    final mutedInk =
        isDark ? TracevaColors.darkMutedInk : TracevaColors.lightMutedInk;
    final accentColor =
        isDark ? TracevaColors.softLavender : TracevaColors.primaryPurple;
    final timestamp = TaskTrackerStore.formatCompletedTime(task.completedAt);

    return InkWell(
      onTap: onToggle,
      borderRadius: BorderRadius.circular(18),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(18),
          color: isDark
              ? Colors.white.withOpacity(0.06)
              : Colors.white.withOpacity(0.92),
          border: Border.all(
            color: task.completed
                ? const Color(0xFF10B981).withOpacity(0.45)
                : (isDark
                    ? TracevaColors.softLavender.withOpacity(0.14)
                    : TracevaColors.accentViolet.withOpacity(0.14)),
            width: task.completed ? 1.3 : 1.0,
          ),
        ),
        child: Row(
          children: [
            Icon(
              task.completed
                  ? Icons.check_circle_rounded
                  : Icons.radio_button_unchecked_rounded,
              color: task.completed ? const Color(0xFF10B981) : mutedInk,
              size: 24,
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    task.title,
                    style: TextStyle(
                      fontSize: 14.2,
                      fontWeight: FontWeight.w700,
                      decoration:
                          task.completed ? TextDecoration.lineThrough : null,
                      color: task.completed ? mutedInk : inkColor,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    task.subtitle,
                    style: TextStyle(
                      fontSize: 12.2,
                      color: mutedInk,
                      height: 1.3,
                    ),
                  ),
                  if (timestamp.isNotEmpty) ...[
                    const SizedBox(height: 5),
                    Row(
                      children: [
                        const Icon(
                          Icons.schedule_rounded,
                          size: 12,
                          color: Color(0xFF10B981),
                        ),
                        const SizedBox(width: 4),
                        Text(
                          timestamp,
                          style: const TextStyle(
                            fontSize: 11,
                            fontWeight: FontWeight.w700,
                            color: Color(0xFF10B981),
                          ),
                        ),
                      ],
                    ),
                  ],
                ],
              ),
            ),
            const SizedBox(width: 8),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(99),
                color: accentColor.withOpacity(isDark ? 0.16 : 0.10),
              ),
              child: Text(
                task.category,
                style: TextStyle(
                  fontSize: 10.5,
                  fontWeight: FontWeight.w700,
                  color: accentColor,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
