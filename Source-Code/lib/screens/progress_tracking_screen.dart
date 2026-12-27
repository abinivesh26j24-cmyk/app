import 'package:flutter/material.dart';

import '../data/progress_tracker_store.dart';
import '../theme/traceva_theme.dart';
import 'footprint_checklist_screen.dart';
import 'privacy_quiz_screen.dart';

/// Unified progress dashboard tracking completed lessons, privacy quizzes,
/// and digital footprint checklist tasks.
class ProgressTrackingScreen extends StatefulWidget {
  const ProgressTrackingScreen({super.key});

  @override
  State<ProgressTrackingScreen> createState() => _ProgressTrackingScreenState();
}

class _ProgressTrackingScreenState extends State<ProgressTrackingScreen> {
  final ProgressTrackerStore _store = ProgressTrackerStore.instance;

  @override
  void initState() {
    super.initState();
    _store.addListener(_onChanged);
  }

  @override
  void dispose() {
    _store.removeListener(_onChanged);
    super.dispose();
  }

  void _onChanged() {
    if (mounted) setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final inkColor = isDark ? TracevaColors.darkInk : TracevaColors.lightInk;
    final mutedInk =
        isDark ? TracevaColors.darkMutedInk : TracevaColors.lightMutedInk;
    final accentColor =
        isDark ? TracevaColors.softLavender : TracevaColors.primaryPurple;

    final pct = _store.overallPercent;
    final badgeTitle = pct >= 85
        ? 'Privacy Guardian'
        : pct >= 50
            ? 'Steady Explorer'
            : 'Getting Started';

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
            padding: const EdgeInsets.fromLTRB(20, 14, 20, 28),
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
                        'Progress Tracking',
                        style: TextStyle(
                          fontSize: 19,
                          fontWeight: FontWeight.w800,
                          letterSpacing: -0.3,
                          color: inkColor,
                        ),
                      ),
                    ),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 5,
                      ),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(99),
                        color: accentColor.withOpacity(isDark ? 0.18 : 0.10),
                      ),
                      child: Text(
                        '$pct% overall',
                        style: TextStyle(
                          fontSize: 11.5,
                          fontWeight: FontWeight.w800,
                          color: accentColor,
                        ),
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 18),

                // Overall progress hero banner
                Container(
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(26),
                    gradient: const LinearGradient(
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                      colors: [
                        TracevaColors.vividPurple,
                        TracevaColors.primaryPurple,
                        TracevaColors.deepPurple,
                      ],
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: TracevaColors.primaryPurple.withOpacity(0.32),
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
                              'OVERALL PROGRESS',
                              style: TextStyle(
                                fontSize: 10.5,
                                fontWeight: FontWeight.w800,
                                letterSpacing: 1.2,
                                color: Colors.white.withOpacity(0.84),
                              ),
                            ),
                            const SizedBox(height: 5),
                            Text(
                              badgeTitle,
                              style: const TextStyle(
                                fontSize: 21,
                                fontWeight: FontWeight.w800,
                                color: Colors.white,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              '${_store.completedLessonsCount} lessons · ${_store.quizzesCompletedCount} quizzes · ${_store.completedTasksCount} tasks',
                              style: TextStyle(
                                fontSize: 12.2,
                                color: Colors.white.withOpacity(0.88),
                              ),
                            ),
                            const SizedBox(height: 12),
                            ClipRRect(
                              borderRadius: BorderRadius.circular(99),
                              child: LinearProgressIndicator(
                                value: _store.overallProgress,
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
                        width: 64,
                        height: 64,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: Colors.white.withOpacity(0.18),
                          border: Border.all(
                            color: Colors.white.withOpacity(0.38),
                            width: 1.8,
                          ),
                        ),
                        child: Center(
                          child: Text(
                            '$pct%',
                            style: const TextStyle(
                              fontSize: 17,
                              fontWeight: FontWeight.w800,
                              color: Colors.white,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 16),

                // Three category cards: Lessons, Quizzes, Tasks
                Row(
                  children: [
                    Expanded(
                      child: _SummaryMetricCard(
                        icon: Icons.menu_book_rounded,
                        label: 'Lessons',
                        value:
                            '${_store.completedLessonsCount}/${_store.totalLessonsCount}',
                        color: accentColor,
                        isDark: isDark,
                      ),
                    ),
                    const SizedBox(width: 9),
                    Expanded(
                      child: _SummaryMetricCard(
                        icon: Icons.quiz_rounded,
                        label: 'Quizzes',
                        value: _store.quizzesCompletedCount == 0
                            ? '0 done'
                            : '${_store.bestQuizPercent}% best',
                        color: const Color(0xFFF59E0B),
                        isDark: isDark,
                        onTap: () {
                          Navigator.of(context).push(
                            MaterialPageRoute<void>(
                              builder: (_) => const PrivacyQuizScreen(),
                            ),
                          );
                        },
                      ),
                    ),
                    const SizedBox(width: 9),
                    Expanded(
                      child: _SummaryMetricCard(
                        icon: Icons.check_circle_rounded,
                        label: 'Tasks',
                        value:
                            '${_store.completedTasksCount}/${_store.totalTasksCount}',
                        color: const Color(0xFF10B981),
                        isDark: isDark,
                        onTap: () {
                          Navigator.of(context).push(
                            MaterialPageRoute<void>(
                              builder: (_) => const FootprintChecklistScreen(),
                            ),
                          );
                        },
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 22),

                // Completed Lessons section
                Row(
                  children: [
                    Text(
                      'Lessons',
                      style: TextStyle(
                        fontSize: 17,
                        fontWeight: FontWeight.w800,
                        letterSpacing: -0.3,
                        color: inkColor,
                      ),
                    ),
                    const Spacer(),
                    Text(
                      '${_store.completedLessonsCount} of ${_store.totalLessonsCount} done',
                      style: TextStyle(
                        fontSize: 12.5,
                        fontWeight: FontWeight.w600,
                        color: mutedInk,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 10),

                ..._store.lessons.map(
                  (lesson) => Padding(
                    padding: const EdgeInsets.only(bottom: 9),
                    child: InkWell(
                      onTap: () => _store.toggleLesson(lesson.id),
                      borderRadius: BorderRadius.circular(18),
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 14,
                          vertical: 12,
                        ),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(18),
                          color: isDark
                              ? Colors.white.withOpacity(0.06)
                              : Colors.white.withOpacity(0.92),
                          border: Border.all(
                            color: lesson.completed
                                ? const Color(0xFF10B981).withOpacity(0.38)
                                : (isDark
                                    ? TracevaColors.softLavender
                                        .withOpacity(0.14)
                                    : TracevaColors.accentViolet
                                        .withOpacity(0.14)),
                          ),
                        ),
                        child: Row(
                          children: [
                            Icon(
                              lesson.completed
                                  ? Icons.check_circle_rounded
                                  : Icons.radio_button_unchecked_rounded,
                              color: lesson.completed
                                  ? const Color(0xFF10B981)
                                  : mutedInk,
                              size: 22,
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    lesson.title,
                                    style: TextStyle(
                                      fontSize: 14,
                                      fontWeight: FontWeight.w700,
                                      color: inkColor,
                                    ),
                                  ),
                                  Text(
                                    '${lesson.category} · ${lesson.duration}',
                                    style: TextStyle(
                                      fontSize: 11.8,
                                      color: mutedInk,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),

                const SizedBox(height: 18),

                // Quiz History section
                Row(
                  children: [
                    Text(
                      'Quiz History',
                      style: TextStyle(
                        fontSize: 17,
                        fontWeight: FontWeight.w800,
                        letterSpacing: -0.3,
                        color: inkColor,
                      ),
                    ),
                    const Spacer(),
                    TextButton(
                      onPressed: () {
                        Navigator.of(context).push(
                          MaterialPageRoute<void>(
                            builder: (_) => const PrivacyQuizScreen(),
                          ),
                        );
                      },
                      child: Text(
                        'Take Quiz →',
                        style: TextStyle(
                          fontSize: 12.5,
                          fontWeight: FontWeight.w700,
                          color: accentColor,
                        ),
                      ),
                    ),
                  ],
                ),

                if (_store.quizAttempts.isEmpty)
                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(18),
                      color: isDark
                          ? Colors.white.withOpacity(0.05)
                          : Colors.white.withOpacity(0.84),
                      border: Border.all(
                        color: TracevaColors.accentViolet.withOpacity(0.14),
                      ),
                    ),
                    child: Text(
                      'No quizzes completed yet. Tap "Take Quiz →" to test your privacy knowledge.',
                      style: TextStyle(fontSize: 13, color: mutedInk),
                    ),
                  )
                else
                  ..._store.quizAttempts.map(
                    (attempt) => Padding(
                      padding: const EdgeInsets.only(bottom: 8),
                      child: Container(
                        padding: const EdgeInsets.all(13),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(16),
                          color: isDark
                              ? Colors.white.withOpacity(0.06)
                              : Colors.white.withOpacity(0.92),
                          border: Border.all(
                            color: TracevaColors.accentViolet.withOpacity(0.16),
                          ),
                        ),
                        child: Row(
                          children: [
                            Container(
                              width: 40,
                              height: 40,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(12),
                                color: accentColor
                                    .withOpacity(isDark ? 0.18 : 0.11),
                              ),
                              child: Center(
                                child: Text(
                                  '${attempt.percent}%',
                                  style: TextStyle(
                                    fontSize: 12.5,
                                    fontWeight: FontWeight.w800,
                                    color: accentColor,
                                  ),
                                ),
                              ),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Text(
                                'Privacy Quiz — ${attempt.score}/${attempt.total} correct',
                                style: TextStyle(
                                  fontSize: 13.8,
                                  fontWeight: FontWeight.w700,
                                  color: inkColor,
                                ),
                              ),
                            ),
                            Text(
                              ProgressTrackerStore.formatRelativeTime(
                                attempt.completedAt,
                              ),
                              style: TextStyle(
                                fontSize: 11.5,
                                color: mutedInk,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),

                const SizedBox(height: 18),

                // Recent activity timeline
                Text(
                  'Recent Activity',
                  style: TextStyle(
                    fontSize: 17,
                    fontWeight: FontWeight.w800,
                    letterSpacing: -0.3,
                    color: inkColor,
                  ),
                ),
                const SizedBox(height: 10),
                ..._store.recentActivities.map(
                  (act) => Padding(
                    padding: const EdgeInsets.only(bottom: 8),
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 13,
                        vertical: 11,
                      ),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(16),
                        color: isDark
                            ? Colors.white.withOpacity(0.05)
                            : Colors.white.withOpacity(0.86),
                        border: Border.all(
                          color: isDark
                              ? TracevaColors.softLavender.withOpacity(0.12)
                              : TracevaColors.accentViolet.withOpacity(0.12),
                        ),
                      ),
                      child: Row(
                        children: [
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 8,
                              vertical: 3,
                            ),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(99),
                              color:
                                  accentColor.withOpacity(isDark ? 0.16 : 0.10),
                            ),
                            child: Text(
                              act.type.toUpperCase(),
                              style: TextStyle(
                                fontSize: 9.5,
                                fontWeight: FontWeight.w800,
                                letterSpacing: 0.6,
                                color: accentColor,
                              ),
                            ),
                          ),
                          const SizedBox(width: 10),
                          Expanded(
                            child: Text(
                              act.title,
                              style: TextStyle(
                                fontSize: 13,
                                fontWeight: FontWeight.w600,
                                color: inkColor,
                              ),
                            ),
                          ),
                          Text(
                            ProgressTrackerStore.formatRelativeTime(
                              act.timestamp,
                            ),
                            style: TextStyle(fontSize: 11, color: mutedInk),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _SummaryMetricCard extends StatelessWidget {
  const _SummaryMetricCard({
    required this.icon,
    required this.label,
    required this.value,
    required this.color,
    required this.isDark,
    this.onTap,
  });

  final IconData icon;
  final String label;
  final String value;
  final Color color;
  final bool isDark;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(18),
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 13, horizontal: 8),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(18),
          color: isDark
              ? Colors.white.withOpacity(0.06)
              : Colors.white.withOpacity(0.92),
          border: Border.all(color: color.withOpacity(0.24)),
        ),
        child: Column(
          children: [
            Icon(icon, size: 20, color: color),
            const SizedBox(height: 6),
            Text(
              value,
              style: TextStyle(
                fontSize: 14.5,
                fontWeight: FontWeight.w800,
                color: isDark ? TracevaColors.darkInk : TracevaColors.lightInk,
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
      ),
    );
  }
}
