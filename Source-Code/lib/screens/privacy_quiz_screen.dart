import 'package:flutter/material.dart';

import '../data/progress_tracker_store.dart';
import '../theme/traceva_theme.dart';
import 'quiz_results_screen.dart';

/// Interactive multiple-choice quiz testing digital privacy awareness with
/// instant explanations, live score tracking, and a friendly results summary.
class PrivacyQuizScreen extends StatefulWidget {
  const PrivacyQuizScreen({super.key});

  @override
  State<PrivacyQuizScreen> createState() => _PrivacyQuizScreenState();
}

class _PrivacyQuizScreenState extends State<PrivacyQuizScreen> {
  final List<QuizQuestion> _questions = const [
    QuizQuestion(
      category: 'Footprints',
      prompt: 'Which of these is an example of a PASSIVE digital footprint?',
      options: [
        'Posting a photo on social media',
        'Browser cookies logging sites you visit',
        'Leaving a public product review',
        'Signing up for a newsletter',
      ],
      correctIndex: 1,
      explanation:
          'Cookies record browsing clues quietly in the background without you clicking "post" or "send."',
    ),
    QuizQuestion(
      category: 'Security',
      prompt: 'Which account should you protect with 2FA first?',
      options: [
        'A food delivery app',
        'Your primary email account',
        'A free weather app',
        'An old gaming forum',
      ],
      correctIndex: 1,
      explanation:
          'Your primary email handles password resets for almost every other account you own.',
    ),
    QuizQuestion(
      category: 'Scams',
      prompt:
          'You get a text saying "Account suspended! Click here now." What is safest?',
      options: [
        'Click the link quickly to check',
        'Reply asking if it is real',
        'Open the official app or website directly',
        'Forward it to a friend to click',
      ],
      correctIndex: 2,
      explanation:
          'Scammers create urgency to rush you. Always verify directly through the official app or site.',
    ),
    QuizQuestion(
      category: 'Data',
      prompt: 'What happens if you only uninstall an app without deleting your account?',
      options: [
        'Your account data is erased automatically',
        'Your stored data usually remains on their servers',
        'Your email address becomes anonymous',
        'All past payments are refunded',
      ],
      correctIndex: 1,
      explanation:
          'Uninstalling removes the app from your phone — use "Delete Account" to request data removal.',
    ),
    QuizQuestion(
      category: 'Wi-Fi',
      prompt: 'What is the smartest habit when using free public café Wi-Fi?',
      options: [
        'Do online banking without worry',
        'Turn on auto-join for all open hotspots',
        'Use mobile data or a VPN for sensitive logins',
        'Share your home address on web forms',
      ],
      correctIndex: 2,
      explanation:
          'Public hotspots are less secure. Switch to mobile data or a trusted VPN for sensitive accounts.',
    ),
    QuizQuestion(
      category: 'Rights',
      prompt: 'What does the "Right to Delete" let you ask a service to do?',
      options: [
        'Speed up your internet connection',
        'Erase your personal account data when you leave',
        'Hide your screen from nearby people',
        'Block every advertisement forever',
      ],
      correctIndex: 1,
      explanation:
          'Often called the "right to be forgotten," it lets you request deletion of personal data held by a service.',
    ),
  ];

  late final List<int?> _selectedAnswers =
      List<int?>.filled(_questions.length, null);

  int _currentIndex = 0;
  int? _selectedOption;
  int _score = 0;

  void _selectOption(int index) {
    if (_selectedOption != null) return;
    setState(() {
      _selectedOption = index;
      _selectedAnswers[_currentIndex] = index;
      if (index == _questions[_currentIndex].correctIndex) {
        _score++;
      }
    });
  }

  void _nextQuestion() {
    if (_currentIndex < _questions.length - 1) {
      setState(() {
        _currentIndex++;
        _selectedOption = null;
      });
    } else {
      ProgressTrackerStore.instance.recordQuizAttempt(
        score: _score,
        total: _questions.length,
      );
      Navigator.of(context).pushReplacement(
        MaterialPageRoute<void>(
          builder: (_) => QuizResultsScreen(
            questions: _questions,
            selectedAnswers: List<int?>.from(_selectedAnswers),
            onRetake: () {
              Navigator.of(context).pushReplacement(
                MaterialPageRoute<void>(
                  builder: (_) => const PrivacyQuizScreen(),
                ),
              );
            },
          ),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final inkColor = isDark ? TracevaColors.darkInk : TracevaColors.lightInk;
    final mutedInk =
        isDark ? TracevaColors.darkMutedInk : TracevaColors.lightMutedInk;
    final accentColor =
        isDark ? TracevaColors.softLavender : TracevaColors.primaryPurple;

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
          child: Padding(
            padding: const EdgeInsets.fromLTRB(20, 14, 20, 24),
            child: _buildQuestion(isDark, inkColor, mutedInk, accentColor),
          ),
        ),
      ),
    );
  }

  Widget _buildQuestion(
    bool isDark,
    Color inkColor,
    Color mutedInk,
    Color accentColor,
  ) {
    final question = _questions[_currentIndex];
    final answered = _selectedOption != null;
    final progress = (_currentIndex + (answered ? 1 : 0)) / _questions.length;

    return Column(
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
                'Privacy Quiz',
                style: TextStyle(
                  fontSize: 19,
                  fontWeight: FontWeight.w800,
                  letterSpacing: -0.3,
                  color: inkColor,
                ),
              ),
            ),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(99),
                color: accentColor.withOpacity(isDark ? 0.18 : 0.10),
              ),
              child: Text(
                'Score: $_score',
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w800,
                  color: accentColor,
                ),
              ),
            ),
          ],
        ),

        const SizedBox(height: 16),

        // Progress bar
        Row(
          children: [
            Text(
              'Question ${_currentIndex + 1} of ${_questions.length}',
              style: TextStyle(
                fontSize: 12.5,
                fontWeight: FontWeight.w700,
                color: mutedInk,
              ),
            ),
            const Spacer(),
            Text(
              question.category.toUpperCase(),
              style: TextStyle(
                fontSize: 10.5,
                fontWeight: FontWeight.w800,
                letterSpacing: 1.0,
                color: accentColor,
              ),
            ),
          ],
        ),
        const SizedBox(height: 8),
        ClipRRect(
          borderRadius: BorderRadius.circular(99),
          child: LinearProgressIndicator(
            value: progress,
            minHeight: 7,
            backgroundColor: accentColor.withOpacity(0.16),
            valueColor: AlwaysStoppedAnimation<Color>(accentColor),
          ),
        ),

        const SizedBox(height: 20),

        Expanded(
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                // Question card
                Container(
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(24),
                    color: isDark
                        ? Colors.white.withOpacity(0.06)
                        : Colors.white.withOpacity(0.92),
                    border: Border.all(
                      color: isDark
                          ? TracevaColors.softLavender.withOpacity(0.18)
                          : TracevaColors.accentViolet.withOpacity(0.18),
                    ),
                  ),
                  child: Text(
                    question.prompt,
                    style: TextStyle(
                      fontSize: 19,
                      fontWeight: FontWeight.w800,
                      height: 1.32,
                      color: inkColor,
                    ),
                  ),
                ),

                const SizedBox(height: 14),

                // Options
                ...List.generate(question.options.length, (i) {
                  final isSelected = _selectedOption == i;
                  final isCorrect = i == question.correctIndex;

                  Color borderColor = isDark
                      ? TracevaColors.softLavender.withOpacity(0.16)
                      : TracevaColors.accentViolet.withOpacity(0.16);
                  Color bgColor = isDark
                      ? Colors.white.withOpacity(0.05)
                      : Colors.white.withOpacity(0.88);
                  IconData? trailingIcon;
                  Color trailingColor = mutedInk;

                  if (answered) {
                    if (isCorrect) {
                      borderColor = const Color(0xFF10B981);
                      bgColor = const Color(0xFF10B981)
                          .withOpacity(isDark ? 0.18 : 0.12);
                      trailingIcon = Icons.check_circle_rounded;
                      trailingColor = const Color(0xFF10B981);
                    } else if (isSelected && !isCorrect) {
                      borderColor = const Color(0xFFEF4444);
                      bgColor = const Color(0xFFEF4444)
                          .withOpacity(isDark ? 0.18 : 0.10);
                      trailingIcon = Icons.cancel_rounded;
                      trailingColor = const Color(0xFFEF4444);
                    }
                  }

                  return Padding(
                    padding: const EdgeInsets.only(bottom: 10),
                    child: InkWell(
                      onTap: () => _selectOption(i),
                      borderRadius: BorderRadius.circular(18),
                      child: AnimatedContainer(
                        duration: const Duration(milliseconds: 200),
                        padding: const EdgeInsets.symmetric(
                          horizontal: 15,
                          vertical: 14,
                        ),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(18),
                          color: bgColor,
                          border: Border.all(
                            color: borderColor,
                            width: (answered && (isCorrect || isSelected))
                                ? 1.6
                                : 1.0,
                          ),
                        ),
                        child: Row(
                          children: [
                            Expanded(
                              child: Text(
                                question.options[i],
                                style: TextStyle(
                                  fontSize: 14.5,
                                  fontWeight: FontWeight.w600,
                                  color: inkColor,
                                ),
                              ),
                            ),
                            if (trailingIcon != null) ...[
                              const SizedBox(width: 8),
                              Icon(trailingIcon, color: trailingColor, size: 22),
                            ],
                          ],
                        ),
                      ),
                    ),
                  );
                }),

                // Explanation callout
                if (answered) ...[
                  const SizedBox(height: 6),
                  Container(
                    padding: const EdgeInsets.all(14),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(18),
                      color: accentColor.withOpacity(isDark ? 0.16 : 0.09),
                      border: Border.all(
                        color: accentColor.withOpacity(0.24),
                      ),
                    ),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Icon(
                          Icons.lightbulb_outline_rounded,
                          size: 18,
                          color: accentColor,
                        ),
                        const SizedBox(width: 9),
                        Expanded(
                          child: Text(
                            question.explanation,
                            style: TextStyle(
                              fontSize: 13.2,
                              height: 1.4,
                              fontWeight: FontWeight.w600,
                              color: inkColor,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ],
            ),
          ),
        ),

        const SizedBox(height: 12),

        DecoratedBox(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(18),
            gradient: answered
                ? const LinearGradient(
                    colors: [
                      TracevaColors.vividPurple,
                      TracevaColors.primaryPurple,
                      TracevaColors.deepPurple,
                    ],
                  )
                : null,
            color: answered ? null : mutedInk.withOpacity(0.20),
          ),
          child: ElevatedButton(
            onPressed: answered ? _nextQuestion : null,
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.transparent,
              shadowColor: Colors.transparent,
              disabledBackgroundColor: Colors.transparent,
              foregroundColor: Colors.white,
              padding: const EdgeInsets.symmetric(vertical: 15),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(18),
              ),
            ),
            child: Text(
              _currentIndex < _questions.length - 1
                  ? 'Next Question →'
                  : 'See Results →',
              style: const TextStyle(
                fontSize: 15.5,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
        ),
      ],
    );
  }
}
