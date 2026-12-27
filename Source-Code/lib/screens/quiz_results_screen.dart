import 'package:flutter/material.dart';

import '../theme/traceva_theme.dart';

/// Shared quiz question model used by [PrivacyQuizScreen] and [QuizResultsScreen].
class QuizQuestion {
  const QuizQuestion({
    required this.category,
    required this.prompt,
    required this.options,
    required this.correctIndex,
    required this.explanation,
  });

  final String category;
  final String prompt;
  final List<String> options;
  final int correctIndex;
  final String explanation;
}

/// Dedicated quiz results screen displaying overall score, accuracy stats,
/// and a filterable question-by-question review with correct answers.
class QuizResultsScreen extends StatefulWidget {
  const QuizResultsScreen({
    super.key,
    required this.questions,
    required this.selectedAnswers,
    this.onRetake,
  });

  final List<QuizQuestion> questions;
  final List<int?> selectedAnswers;
  final VoidCallback? onRetake;

  @override
  State<QuizResultsScreen> createState() => _QuizResultsScreenState();
}

class _QuizResultsScreenState extends State<QuizResultsScreen> {
  String _filter = 'All';

  int get _score {
    var count = 0;
    for (var i = 0; i < widget.questions.length; i++) {
      if (i < widget.selectedAnswers.length &&
          widget.selectedAnswers[i] == widget.questions[i].correctIndex) {
        count++;
      }
    }
    return count;
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final inkColor = isDark ? TracevaColors.darkInk : TracevaColors.lightInk;
    final mutedInk =
        isDark ? TracevaColors.darkMutedInk : TracevaColors.lightMutedInk;
    final accentColor =
        isDark ? TracevaColors.softLavender : TracevaColors.primaryPurple;

    final total = widget.questions.length;
    final score = _score;
    final missed = total - score;
    final pct = total == 0 ? 0 : ((score / total) * 100).round();
    final headline = pct >= 80
        ? 'Privacy Pro!'
        : pct >= 50
            ? 'Solid Awareness!'
            : 'Great Warm-Up!';

    final reviewIndices = List.generate(total, (i) => i).where((i) {
      final isCorrect = i < widget.selectedAnswers.length &&
          widget.selectedAnswers[i] == widget.questions[i].correctIndex;
      if (_filter == 'Correct') return isCorrect;
      if (_filter == 'Missed') return !isCorrect;
      return true;
    }).toList();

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
                          Icons.close_rounded,
                          size: 20,
                          color: inkColor,
                        ),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Text(
                        'Quiz Results',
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
                        '$score / $total',
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w800,
                          color: accentColor,
                        ),
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 18),

                // Score hero card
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
                      Container(
                        width: 78,
                        height: 78,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: Colors.white.withOpacity(0.18),
                          border: Border.all(
                            color: Colors.white.withOpacity(0.38),
                            width: 2,
                          ),
                        ),
                        child: Center(
                          child: Text(
                            '$pct%',
                            style: const TextStyle(
                              fontSize: 22,
                              fontWeight: FontWeight.w800,
                              color: Colors.white,
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'QUIZ COMPLETE',
                              style: TextStyle(
                                fontSize: 10.5,
                                fontWeight: FontWeight.w800,
                                letterSpacing: 1.2,
                                color: Colors.white.withOpacity(0.84),
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              headline,
                              style: const TextStyle(
                                fontSize: 22,
                                fontWeight: FontWeight.w800,
                                color: Colors.white,
                              ),
                            ),
                            const SizedBox(height: 3),
                            Text(
                              'You answered $score of $total questions correctly.',
                              style: TextStyle(
                                fontSize: 13,
                                color: Colors.white.withOpacity(0.88),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 14),

                // Stat breakdown
                Row(
                  children: [
                    Expanded(
                      child: _ResultStat(
                        label: 'Correct',
                        value: '$score',
                        color: const Color(0xFF10B981),
                        isDark: isDark,
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: _ResultStat(
                        label: 'Missed',
                        value: '$missed',
                        color: const Color(0xFFEF4444),
                        isDark: isDark,
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: _ResultStat(
                        label: 'Accuracy',
                        value: '$pct%',
                        color: accentColor,
                        isDark: isDark,
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 22),

                // Review section header + filter chips
                Text(
                  'Answer Review',
                  style: TextStyle(
                    fontSize: 17.5,
                    fontWeight: FontWeight.w800,
                    letterSpacing: -0.3,
                    color: inkColor,
                  ),
                ),
                const SizedBox(height: 10),
                Row(
                  children: ['All', 'Correct', 'Missed'].map((tab) {
                    final selected = _filter == tab;
                    return Padding(
                      padding: const EdgeInsets.only(right: 8),
                      child: ChoiceChip(
                        label: Text(tab),
                        selected: selected,
                        onSelected: (_) => setState(() => _filter = tab),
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

                const SizedBox(height: 12),

                if (reviewIndices.isEmpty)
                  Container(
                    padding: const EdgeInsets.all(24),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(20),
                      color: isDark
                          ? Colors.white.withOpacity(0.05)
                          : Colors.white.withOpacity(0.84),
                      border: Border.all(
                        color: TracevaColors.accentViolet.withOpacity(0.16),
                      ),
                    ),
                    child: Text(
                      _filter == 'Missed'
                          ? 'Zero missed questions — great job!'
                          : 'No questions in this filter.',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 13.5,
                        fontWeight: FontWeight.w600,
                        color: mutedInk,
                      ),
                    ),
                  )
                else
                  ...reviewIndices.map((i) {
                    final q = widget.questions[i];
                    final selected = i < widget.selectedAnswers.length
                        ? widget.selectedAnswers[i]
                        : null;
                    return Padding(
                      padding: const EdgeInsets.only(bottom: 12),
                      child: _AnswerReviewCard(
                        number: i + 1,
                        question: q,
                        selectedIndex: selected,
                        isDark: isDark,
                      ),
                    );
                  }),

                const SizedBox(height: 10),

                // Actions
                DecoratedBox(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(18),
                    gradient: const LinearGradient(
                      colors: [
                        TracevaColors.vividPurple,
                        TracevaColors.primaryPurple,
                        TracevaColors.deepPurple,
                      ],
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: TracevaColors.primaryPurple.withOpacity(0.30),
                        blurRadius: 18,
                        offset: const Offset(0, 8),
                        spreadRadius: -3,
                      ),
                    ],
                  ),
                  child: ElevatedButton(
                    onPressed: () => Navigator.of(context).maybePop(),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.transparent,
                      shadowColor: Colors.transparent,
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(vertical: 15),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(18),
                      ),
                    ),
                    child: const Text(
                      'Back to Home',
                      style: TextStyle(
                        fontSize: 15.5,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                ),
                if (widget.onRetake != null) ...[
                  const SizedBox(height: 8),
                  TextButton(
                    onPressed: widget.onRetake,
                    child: Text(
                      'Retake Quiz',
                      style: TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w700,
                        color: accentColor,
                      ),
                    ),
                  ),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _ResultStat extends StatelessWidget {
  const _ResultStat({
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
      padding: const EdgeInsets.symmetric(vertical: 14),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(18),
        color: isDark
            ? Colors.white.withOpacity(0.06)
            : Colors.white.withOpacity(0.92),
        border: Border.all(color: color.withOpacity(0.26)),
      ),
      child: Column(
        children: [
          Text(
            value,
            style: TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.w800,
              color: color,
            ),
          ),
          const SizedBox(height: 2),
          Text(
            label,
            style: TextStyle(
              fontSize: 12,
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

class _AnswerReviewCard extends StatelessWidget {
  const _AnswerReviewCard({
    required this.number,
    required this.question,
    required this.selectedIndex,
    required this.isDark,
  });

  final int number;
  final QuizQuestion question;
  final int? selectedIndex;
  final bool isDark;

  @override
  Widget build(BuildContext context) {
    final inkColor = isDark ? TracevaColors.darkInk : TracevaColors.lightInk;
    final mutedInk =
        isDark ? TracevaColors.darkMutedInk : TracevaColors.lightMutedInk;
    final accentColor =
        isDark ? TracevaColors.softLavender : TracevaColors.primaryPurple;

    final isCorrect = selectedIndex == question.correctIndex;
    const green = Color(0xFF10B981);
    const red = Color(0xFFEF4444);
    final statusColor = isCorrect ? green : red;

    return Container(
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        color: isDark
            ? Colors.white.withOpacity(0.06)
            : Colors.white.withOpacity(0.92),
        border: Border.all(color: statusColor.withOpacity(0.32)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(99),
                  color: statusColor.withOpacity(isDark ? 0.18 : 0.11),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      isCorrect
                          ? Icons.check_circle_rounded
                          : Icons.cancel_rounded,
                      size: 13,
                      color: statusColor,
                    ),
                    const SizedBox(width: 4),
                    Text(
                      isCorrect ? 'Q$number · CORRECT' : 'Q$number · MISSED',
                      style: TextStyle(
                        fontSize: 10,
                        fontWeight: FontWeight.w800,
                        letterSpacing: 0.7,
                        color: statusColor,
                      ),
                    ),
                  ],
                ),
              ),
              const Spacer(),
              Text(
                question.category,
                style: TextStyle(
                  fontSize: 11.5,
                  fontWeight: FontWeight.w600,
                  color: mutedInk,
                ),
              ),
            ],
          ),
          const SizedBox(height: 9),
          Text(
            question.prompt,
            style: TextStyle(
              fontSize: 14.5,
              fontWeight: FontWeight.w800,
              height: 1.32,
              color: inkColor,
            ),
          ),
          const SizedBox(height: 10),
          if (!isCorrect && selectedIndex != null) ...[
            _AnswerLine(
              label: 'Your answer',
              text: question.options[selectedIndex!],
              color: red,
              icon: Icons.close_rounded,
              isDark: isDark,
            ),
            const SizedBox(height: 6),
          ],
          _AnswerLine(
            label: 'Correct answer',
            text: question.options[question.correctIndex],
            color: green,
            icon: Icons.check_rounded,
            isDark: isDark,
          ),
          const SizedBox(height: 9),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(12),
              color: accentColor.withOpacity(isDark ? 0.14 : 0.08),
            ),
            child: Text(
              question.explanation,
              style: TextStyle(
                fontSize: 12.2,
                height: 1.38,
                color: inkColor,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _AnswerLine extends StatelessWidget {
  const _AnswerLine({
    required this.label,
    required this.text,
    required this.color,
    required this.icon,
    required this.isDark,
  });

  final String label;
  final String text;
  final Color color;
  final IconData icon;
  final bool isDark;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        color: color.withOpacity(isDark ? 0.14 : 0.09),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, size: 16, color: color),
          const SizedBox(width: 7),
          Expanded(
            child: RichText(
              text: TextSpan(
                style: TextStyle(
                  fontSize: 12.5,
                  height: 1.32,
                  color: isDark ? TracevaColors.darkInk : TracevaColors.lightInk,
                ),
                children: [
                  TextSpan(
                    text: '$label: ',
                    style: TextStyle(fontWeight: FontWeight.w800, color: color),
                  ),
                  TextSpan(
                    text: text,
                    style: const TextStyle(fontWeight: FontWeight.w600),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
