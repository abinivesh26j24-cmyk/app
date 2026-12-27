import 'package:flutter/material.dart';

import '../theme/traceva_theme.dart';

/// Step-by-step interactive privacy protection guide with progress tracking,
/// expandable action steps, and a completion summary banner.
class PrivacyGuideScreen extends StatefulWidget {
  const PrivacyGuideScreen({
    super.key,
    this.onComplete,
  });

  final VoidCallback? onComplete;

  @override
  State<PrivacyGuideScreen> createState() => _PrivacyGuideScreenState();
}

class _PrivacyGuideScreenState extends State<PrivacyGuideScreen> {
  int? _expandedIndex = 0;

  final List<_GuideStep> _steps = [
    _GuideStep(
      number: 1,
      title: 'Lock down app permissions',
      duration: '2 min',
      icon: Icons.tune_rounded,
      summary: 'Stop apps from accessing data they do not need.',
      instructions: const [
        'Open Settings → Apps → Permissions on your device.',
        'Change Location to "While using" or approximate.',
        'Revoke Camera, Mic, or Contacts access from unused apps.',
      ],
      proTip: 'Check permissions once a month right after installing new apps.',
    ),
    _GuideStep(
      number: 2,
      title: 'Block third-party cookies',
      duration: '2 min',
      icon: Icons.cookie_rounded,
      summary: 'Limit trackers from following you between sites.',
      instructions: const [
        'Open your browser Settings → Privacy & Security.',
        'Turn on "Block third-party cookies" or strict tracking protection.',
        'Tap "Reject non-essential" on website cookie pop-ups.',
      ],
      proTip: 'Essential cookies stay on, so logins and carts still work.',
    ),
    _GuideStep(
      number: 3,
      title: 'Use strong passwords & 2FA',
      duration: '5 min',
      icon: Icons.password_rounded,
      summary: 'Protect your most important accounts from takeovers.',
      instructions: const [
        'Give email, banking, and social accounts unique 12+ character passwords.',
        'Turn on Two-Factor Authentication (2FA) in security settings.',
        'Prefer an authenticator app over SMS codes when available.',
      ],
      proTip: 'A password manager makes unique passwords effortless.',
    ),
    _GuideStep(
      number: 4,
      title: 'Tighten social visibility',
      duration: '3 min',
      icon: Icons.visibility_off_rounded,
      summary: 'Decide who can view your posts and profile details.',
      instructions: const [
        'Switch your profile audience from Public to Friends / Private.',
        'Disable search engine indexing if you want less exposure.',
        'Avoid sharing live locations, tickets, or ID photos publicly.',
      ],
      proTip: 'Review tagged photos and turn on tag approval.',
    ),
    _GuideStep(
      number: 5,
      title: 'Clean up old accounts & apps',
      duration: '4 min',
      icon: Icons.cleaning_services_rounded,
      summary: 'Shrink your footprint by removing what you no longer use.',
      instructions: const [
        'Remove apps you have not opened in the last 3 months.',
        'Use "Delete Account" before uninstalling so stored data is erased.',
        'Unsubscribe from old newsletters you never read.',
      ],
      proTip: 'Start with 3 old accounts today — small wins add up fast.',
    ),
  ];

  int get _doneCount => _steps.where((s) => s.done).length;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final inkColor = isDark ? TracevaColors.darkInk : TracevaColors.lightInk;
    final mutedInk =
        isDark ? TracevaColors.darkMutedInk : TracevaColors.lightMutedInk;
    final accentColor =
        isDark ? TracevaColors.softLavender : TracevaColors.primaryPurple;

    final progress = _steps.isEmpty ? 0.0 : _doneCount / _steps.length;
    final percent = (progress * 100).round();
    final allDone = _doneCount == _steps.length;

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
                        'Privacy Guide',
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
                        '$_doneCount/${_steps.length} done',
                        style: TextStyle(
                          fontSize: 11.5,
                          fontWeight: FontWeight.w700,
                          color: accentColor,
                        ),
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 18),

                // Progress hero banner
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
                              allDone
                                  ? 'PRIVACY PROTECTED'
                                  : 'STEP-BY-STEP PROTECTION',
                              style: TextStyle(
                                fontSize: 10.5,
                                fontWeight: FontWeight.w800,
                                letterSpacing: 1.2,
                                color: Colors.white.withOpacity(0.84),
                              ),
                            ),
                            const SizedBox(height: 5),
                            Text(
                              allDone
                                  ? 'All 5 steps complete!'
                                  : 'Protect your privacy in 5 simple steps',
                              style: const TextStyle(
                                fontSize: 17.5,
                                fontWeight: FontWeight.w800,
                                color: Colors.white,
                                height: 1.25,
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
                        width: 54,
                        height: 54,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: Colors.white.withOpacity(0.18),
                          border: Border.all(
                            color: Colors.white.withOpacity(0.34),
                            width: 1.5,
                          ),
                        ),
                        child: Center(
                          child: Text(
                            '$percent%',
                            style: const TextStyle(
                              fontSize: 14.5,
                              fontWeight: FontWeight.w800,
                              color: Colors.white,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 18),

                Text(
                  'Follow each step at your own pace',
                  style: TextStyle(
                    fontSize: 13.5,
                    fontWeight: FontWeight.w600,
                    color: mutedInk,
                  ),
                ),

                const SizedBox(height: 12),

                // Step cards
                ...List.generate(_steps.length, (index) {
                  final step = _steps[index];
                  final expanded = _expandedIndex == index;
                  return Padding(
                    padding: const EdgeInsets.only(bottom: 11),
                    child: _StepCard(
                      step: step,
                      expanded: expanded,
                      isDark: isDark,
                      onToggleExpand: () => setState(() {
                        _expandedIndex = expanded ? null : index;
                      }),
                      onToggleDone: () => setState(() {
                        step.done = !step.done;
                      }),
                    ),
                  );
                }),

                const SizedBox(height: 12),

                // Back/Finish CTA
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
                        color: TracevaColors.primaryPurple.withOpacity(0.32),
                        blurRadius: 18,
                        offset: const Offset(0, 8),
                        spreadRadius: -3,
                      ),
                    ],
                  ),
                  child: ElevatedButton(
                    onPressed: () {
                      widget.onComplete?.call();
                      Navigator.of(context).maybePop();
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.transparent,
                      shadowColor: Colors.transparent,
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(vertical: 16),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(18),
                      ),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          allDone
                              ? Icons.celebration_rounded
                              : Icons.check_rounded,
                          size: 20,
                        ),
                        const SizedBox(width: 8),
                        Text(
                          allDone ? 'Finish & Return Home' : 'Save & Return Home',
                          style: const TextStyle(
                            fontSize: 15.5,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ],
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

class _GuideStep {
  _GuideStep({
    required this.number,
    required this.title,
    required this.duration,
    required this.icon,
    required this.summary,
    required this.instructions,
    required this.proTip,
  });

  final int number;
  final String title;
  final String duration;
  final IconData icon;
  final String summary;
  final List<String> instructions;
  final String proTip;
  bool done = false;
}

class _StepCard extends StatelessWidget {
  const _StepCard({
    required this.step,
    required this.expanded,
    required this.isDark,
    required this.onToggleExpand,
    required this.onToggleDone,
  });

  final _GuideStep step;
  final bool expanded;
  final bool isDark;
  final VoidCallback onToggleExpand;
  final VoidCallback onToggleDone;

  @override
  Widget build(BuildContext context) {
    final inkColor = isDark ? TracevaColors.darkInk : TracevaColors.lightInk;
    final mutedInk =
        isDark ? TracevaColors.darkMutedInk : TracevaColors.lightMutedInk;
    final accentColor =
        isDark ? TracevaColors.softLavender : TracevaColors.primaryPurple;

    return AnimatedContainer(
      duration: const Duration(milliseconds: 220),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        color: isDark
            ? Colors.white.withOpacity(0.06)
            : Colors.white.withOpacity(0.92),
        border: Border.all(
          color: step.done
              ? const Color(0xFF10B981).withOpacity(0.45)
              : expanded
                  ? accentColor.withOpacity(0.44)
                  : (isDark
                      ? TracevaColors.softLavender.withOpacity(0.14)
                      : TracevaColors.accentViolet.withOpacity(0.14)),
          width: (step.done || expanded) ? 1.4 : 1.0,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          InkWell(
            onTap: onToggleExpand,
            borderRadius: BorderRadius.circular(14),
            child: Row(
              children: [
                GestureDetector(
                  onTap: onToggleDone,
                  child: Container(
                    width: 34,
                    height: 34,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: step.done
                          ? const Color(0xFF10B981)
                          : accentColor.withOpacity(isDark ? 0.20 : 0.12),
                    ),
                    child: Center(
                      child: step.done
                          ? const Icon(
                              Icons.check_rounded,
                              size: 18,
                              color: Colors.white,
                            )
                          : Text(
                              '${step.number}',
                              style: TextStyle(
                                fontSize: 13.5,
                                fontWeight: FontWeight.w800,
                                color: accentColor,
                              ),
                            ),
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Icon(step.icon, size: 14, color: accentColor),
                          const SizedBox(width: 5),
                          Text(
                            'STEP ${step.number} · ${step.duration}',
                            style: TextStyle(
                              fontSize: 10.5,
                              fontWeight: FontWeight.w800,
                              letterSpacing: 0.9,
                              color: accentColor,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 3),
                      Text(
                        step.title,
                        style: TextStyle(
                          fontSize: 14.5,
                          fontWeight: FontWeight.w800,
                          decoration:
                              step.done ? TextDecoration.lineThrough : null,
                          color: inkColor,
                        ),
                      ),
                      const SizedBox(height: 1),
                      Text(
                        step.summary,
                        style: TextStyle(fontSize: 12.2, color: mutedInk),
                      ),
                    ],
                  ),
                ),
                Icon(
                  expanded
                      ? Icons.keyboard_arrow_up_rounded
                      : Icons.keyboard_arrow_down_rounded,
                  color: mutedInk,
                ),
              ],
            ),
          ),
          if (expanded) ...[
            const SizedBox(height: 12),
            ...step.instructions.map(
              (line) => Padding(
                padding: const EdgeInsets.only(bottom: 7),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      margin: const EdgeInsets.only(top: 6),
                      width: 6,
                      height: 6,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: accentColor,
                      ),
                    ),
                    const SizedBox(width: 9),
                    Expanded(
                      child: Text(
                        line,
                        style: TextStyle(
                          fontSize: 13,
                          height: 1.38,
                          color: inkColor,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 4),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(12),
                color: accentColor.withOpacity(isDark ? 0.14 : 0.08),
              ),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Icon(
                    Icons.lightbulb_outline_rounded,
                    size: 16,
                    color: accentColor,
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      step.proTip,
                      style: TextStyle(
                        fontSize: 12.2,
                        fontWeight: FontWeight.w600,
                        color: inkColor,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 10),
            Align(
              alignment: Alignment.centerRight,
              child: TextButton.icon(
                onPressed: onToggleDone,
                icon: Icon(
                  step.done
                      ? Icons.undo_rounded
                      : Icons.check_circle_outline_rounded,
                  size: 17,
                ),
                label: Text(
                  step.done ? 'Mark incomplete' : 'Mark step done',
                  style: const TextStyle(fontWeight: FontWeight.w700),
                ),
                style: TextButton.styleFrom(
                  foregroundColor:
                      step.done ? mutedInk : const Color(0xFF10B981),
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }
}
