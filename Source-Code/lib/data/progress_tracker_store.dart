import 'package:flutter/material.dart';

import 'task_tracker_store.dart';

/// Represents a trackable Traceva lesson module.
class TrackedLesson {
  TrackedLesson({
    required this.id,
    required this.title,
    required this.category,
    required this.duration,
    required this.icon,
    this.completed = false,
  });

  final String id;
  final String title;
  final String category;
  final String duration;
  final IconData icon;
  bool completed;
}

/// Represents a completed privacy quiz attempt.
class QuizAttempt {
  const QuizAttempt({
    required this.score,
    required this.total,
    required this.completedAt,
  });

  final int score;
  final int total;
  final DateTime completedAt;

  int get percent => total == 0 ? 0 : ((score / total) * 100).round();
}

/// Entry in the user's recent progress activity feed.
class ProgressActivity {
  const ProgressActivity({
    required this.title,
    required this.type,
    required this.timestamp,
  });

  final String title;
  final String type; // 'Lesson', 'Quiz', 'Task'
  final DateTime timestamp;
}

/// Unified reactive progress store tracking completed lessons, quizzes,
/// and checklist tasks across Traceva.
class ProgressTrackerStore extends ChangeNotifier {
  ProgressTrackerStore._() {
    TaskTrackerStore.instance.addListener(_onTasksChanged);
  }

  static final ProgressTrackerStore instance = ProgressTrackerStore._();

  final List<TrackedLesson> _lessons = [
    TrackedLesson(
      id: 'footprints',
      title: 'Digital Footprints 101',
      category: 'Know',
      duration: '4 min',
      icon: Icons.directions_walk_rounded,
      completed: true,
    ),
    TrackedLesson(
      id: 'collection',
      title: 'How Data Is Collected',
      category: 'Know',
      duration: '5 min',
      icon: Icons.hub_rounded,
      completed: true,
    ),
    TrackedLesson(
      id: 'permissions',
      title: 'Lock Down App Permissions',
      category: 'Control',
      duration: '6 min',
      icon: Icons.tune_rounded,
    ),
    TrackedLesson(
      id: 'passwords',
      title: 'Strong Passwords & 2FA',
      category: 'Protect',
      duration: '5 min',
      icon: Icons.password_rounded,
    ),
    TrackedLesson(
      id: 'phishing',
      title: 'Spotting Phishing & Scams',
      category: 'Protect',
      duration: '4 min',
      icon: Icons.phishing_rounded,
    ),
    TrackedLesson(
      id: 'rights',
      title: 'Your Digital Rights',
      category: 'Control',
      duration: '5 min',
      icon: Icons.verified_user_rounded,
    ),
  ];

  final List<QuizAttempt> _quizAttempts = [];

  final List<ProgressActivity> _activities = [
    ProgressActivity(
      title: 'Completed "How Data Is Collected"',
      type: 'Lesson',
      timestamp: DateTime.now().subtract(const Duration(minutes: 24)),
    ),
    ProgressActivity(
      title: 'Completed "Digital Footprints 101"',
      type: 'Lesson',
      timestamp: DateTime.now().subtract(const Duration(minutes: 42)),
    ),
  ];

  void _onTasksChanged() => notifyListeners();

  List<TrackedLesson> get lessons => List.unmodifiable(_lessons);
  List<QuizAttempt> get quizAttempts => List.unmodifiable(_quizAttempts);
  List<ProgressActivity> get recentActivities =>
      List.unmodifiable(_activities.take(8));

  int get completedLessonsCount => _lessons.where((l) => l.completed).length;
  int get totalLessonsCount => _lessons.length;

  int get quizzesCompletedCount => _quizAttempts.length;
  int get bestQuizPercent {
    if (_quizAttempts.isEmpty) return 0;
    var best = 0;
    for (final q in _quizAttempts) {
      if (q.percent > best) best = q.percent;
    }
    return best;
  }

  int get completedTasksCount => TaskTrackerStore.instance.completedCount;
  int get totalTasksCount => TaskTrackerStore.instance.totalCount;

  bool isLessonCompleted(String id) {
    final idx = _lessons.indexWhere((l) => l.id == id);
    return idx != -1 && _lessons[idx].completed;
  }

  void setLessonCompleted(String id, bool completed) {
    final idx = _lessons.indexWhere((l) => l.id == id);
    if (idx == -1) return;
    if (_lessons[idx].completed == completed) return;
    _lessons[idx].completed = completed;
    if (completed) {
      _activities.insert(
        0,
        ProgressActivity(
          title: 'Completed "${_lessons[idx].title}"',
          type: 'Lesson',
          timestamp: DateTime.now(),
        ),
      );
    }
    notifyListeners();
  }

  void toggleLesson(String id) {
    setLessonCompleted(id, !isLessonCompleted(id));
  }

  void recordQuizAttempt({required int score, required int total}) {
    final attempt = QuizAttempt(
      score: score,
      total: total,
      completedAt: DateTime.now(),
    );
    _quizAttempts.insert(0, attempt);
    _activities.insert(
      0,
      ProgressActivity(
        title: 'Scored $score/$total (${attempt.percent}%) on Privacy Quiz',
        type: 'Quiz',
        timestamp: attempt.completedAt,
      ),
    );
    notifyListeners();
  }

  /// Overall progress ratio (0..1) weighting lessons, checklist tasks, and
  /// completing at least one quiz.
  double get overallProgress {
    final lessonPart =
        totalLessonsCount == 0 ? 0.0 : completedLessonsCount / totalLessonsCount;
    final taskPart =
        totalTasksCount == 0 ? 0.0 : completedTasksCount / totalTasksCount;
    final quizPart = _quizAttempts.isEmpty ? 0.0 : 1.0;
    return ((lessonPart * 0.45) + (taskPart * 0.40) + (quizPart * 0.15))
        .clamp(0.0, 1.0);
  }

  int get overallPercent => (overallProgress * 100).round();

  static String formatRelativeTime(DateTime timestamp) {
    final diff = DateTime.now().difference(timestamp);
    if (diff.inSeconds < 60) return 'Just now';
    if (diff.inMinutes < 60) return '${diff.inMinutes}m ago';
    if (diff.inHours < 24) return '${diff.inHours}h ago';
    return '${diff.inDays}d ago';
  }
}
