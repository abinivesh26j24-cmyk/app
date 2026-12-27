import 'package:flutter/foundation.dart';

/// Represents a single trackable digital footprint task.
class TrackedTask {
  TrackedTask({
    required this.id,
    required this.title,
    required this.subtitle,
    required this.category,
    this.completed = false,
    this.completedAt,
  });

  final String id;
  final String title;
  final String subtitle;
  final String category;
  bool completed;
  DateTime? completedAt;

  void setCompleted(bool value) {
    completed = value;
    completedAt = value ? DateTime.now() : null;
  }
}

/// Shared in-memory store for tracking task completion status, timestamps,
/// and summary statistics across Traceva screens.
class TaskTrackerStore extends ChangeNotifier {
  TaskTrackerStore._();

  static final TaskTrackerStore instance = TaskTrackerStore._();

  final List<TrackedTask> _tasks = [
    TrackedTask(
      id: 'search_name',
      title: 'Search your name online',
      subtitle: 'See what public info shows up in search results.',
      category: 'Accounts',
      completed: true,
      completedAt: DateTime.now().subtract(const Duration(minutes: 18)),
    ),
    TrackedTask(
      id: 'delete_unused',
      title: 'Delete 2 old apps or accounts',
      subtitle: 'Use "Delete Account" so stored data is removed too.',
      category: 'Accounts',
    ),
    TrackedTask(
      id: 'unsubscribe',
      title: 'Unsubscribe from unused newsletters',
      subtitle: 'Cut down email tracking and inbox clutter.',
      category: 'Accounts',
    ),
    TrackedTask(
      id: 'app_perms',
      title: 'Review location, mic & camera access',
      subtitle: 'Switch location to "While using" for non-map apps.',
      category: 'Privacy',
      completed: true,
      completedAt: DateTime.now().subtract(const Duration(minutes: 6)),
    ),
    TrackedTask(
      id: 'cookies',
      title: 'Block third-party cookies',
      subtitle: 'Stop cross-site ad trackers inside your browser.',
      category: 'Privacy',
    ),
    TrackedTask(
      id: 'social_priv',
      title: 'Tighten social media visibility',
      subtitle: 'Set old posts and profiles to Friends / Private.',
      category: 'Privacy',
    ),
    TrackedTask(
      id: 'enable_2fa',
      title: 'Turn on 2FA for primary email',
      subtitle: 'Protect the account linked to password resets.',
      category: 'Security',
    ),
    TrackedTask(
      id: 'update_os',
      title: 'Update device software & weak passwords',
      subtitle: 'Patch security flaws and replace reused logins.',
      category: 'Security',
    ),
  ];

  List<TrackedTask> get tasks => List.unmodifiable(_tasks);

  int get totalCount => _tasks.length;
  int get completedCount => _tasks.where((t) => t.completed).length;
  int get pendingCount => totalCount - completedCount;

  double get completionRatio =>
      totalCount == 0 ? 0.0 : completedCount / totalCount;

  int get completionPercent => (completionRatio * 100).round();

  int completedTodayCount() {
    final now = DateTime.now();
    return _tasks.where((t) {
      final at = t.completedAt;
      return t.completed &&
          at != null &&
          at.year == now.year &&
          at.month == now.month &&
          at.day == now.day;
    }).length;
  }

  /// Toggles completion for [taskId] and returns the updated task (or null).
  TrackedTask? toggleTask(String taskId) {
    final index = _tasks.indexWhere((t) => t.id == taskId);
    if (index == -1) return null;
    final task = _tasks[index];
    task.setCompleted(!task.completed);
    notifyListeners();
    return task;
  }

  /// Marks the next incomplete task as completed, returning it (or null if all done).
  TrackedTask? completeNextPending() {
    for (final task in _tasks) {
      if (!task.completed) {
        task.setCompleted(true);
        notifyListeners();
        return task;
      }
    }
    return null;
  }

  void addTask({
    required String title,
    required String subtitle,
    required String category,
  }) {
    _tasks.insert(
      0,
      TrackedTask(
        id: DateTime.now().millisecondsSinceEpoch.toString(),
        title: title,
        subtitle: subtitle,
        category: category,
      ),
    );
    notifyListeners();
  }

  void resetAll() {
    for (final task in _tasks) {
      task.setCompleted(false);
    }
    notifyListeners();
  }

  static String formatCompletedTime(DateTime? timestamp) {
    if (timestamp == null) return '';
    final diff = DateTime.now().difference(timestamp);
    if (diff.inSeconds < 60) return 'Completed just now';
    if (diff.inMinutes < 60) return 'Completed ${diff.inMinutes}m ago';
    if (diff.inHours < 24) return 'Completed ${diff.inHours}h ago';
    return 'Completed ${diff.inDays}d ago';
  }
}
