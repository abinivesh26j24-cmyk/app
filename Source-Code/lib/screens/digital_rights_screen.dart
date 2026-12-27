import 'package:flutter/material.dart';

import '../theme/traceva_theme.dart';

/// Educational screen covering core online user rights with tap-to-expand
/// plain-language explanations and practical steps to use each right.
class DigitalRightsScreen extends StatefulWidget {
  const DigitalRightsScreen({
    super.key,
    this.onComplete,
  });

  final VoidCallback? onComplete;

  @override
  State<DigitalRightsScreen> createState() => _DigitalRightsScreenState();
}

class _DigitalRightsScreenState extends State<DigitalRightsScreen> {
  String? _expandedId = 'know';

  final List<_UserRight> _rights = const [
    _UserRight(
      id: 'know',
      icon: Icons.visibility_rounded,
      title: 'Right to Know',
      summary: 'See what data companies collect and why.',
      explanation:
          'Services should clearly explain which details they gather, how they use them, and whether they share them with third parties.',
      actionStep:
          'Check the "Privacy" or "Data Summary" section inside any app before agreeing to optional tracking.',
    ),
    _UserRight(
      id: 'access',
      icon: Icons.folder_shared_rounded,
      title: 'Right to Access',
      summary: 'Request a copy of your stored data.',
      explanation:
          'Many platforms let you view or download the exact information linked to your account — from profile details to saved activity.',
      actionStep:
          'Look for "Download your data" or "Privacy Center" in your account settings.',
    ),
    _UserRight(
      id: 'correct',
      icon: Icons.edit_note_rounded,
      title: 'Right to Correct',
      summary: 'Fix outdated or inaccurate information.',
      explanation:
          'If a website or service stores wrong details about you, you can ask them to update or correct the record.',
      actionStep:
          'Edit your profile info directly, or contact support when a locked record looks inaccurate.',
    ),
    _UserRight(
      id: 'delete',
      icon: Icons.delete_sweep_rounded,
      title: 'Right to Delete',
      summary: 'Ask services to erase your personal data.',
      explanation:
          'Often called the "right to be forgotten," this lets you permanently delete old accounts and stored records when you leave a service.',
      actionStep:
          'Prefer "Delete account" over simply uninstalling an app so your stored data is removed too.',
    ),
    _UserRight(
      id: 'opt_out',
      icon: Icons.block_rounded,
      title: 'Right to Opt Out',
      summary: 'Say no to targeted ads and extra tracking.',
      explanation:
          'You can decline marketing emails, non-essential cookies, and personalized ad profiling without losing core features.',
      actionStep:
          'Tap "Reject non-essential" on cookie banners and turn off ad personalization in device settings.',
    ),
    _UserRight(
      id: 'portability',
      icon: Icons.download_rounded,
      title: 'Right to Portability',
      summary: 'Take your data with you anywhere.',
      explanation:
          'You should be able to export your photos, messages, or lists in a standard format so you can switch services freely.',
      actionStep:
          'Use built-in export tools before closing an old email, cloud, or social account.',
    ),
  ];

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
                        'Digital Rights',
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
                        '5 min read',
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

                // Hero card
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
                        blurRadius: 24,
                        offset: const Offset(0, 12),
                        spreadRadius: -4,
                      ),
                    ],
                  ),
                  child: Row(
                    children: [
                      Container(
                        width: 60,
                        height: 60,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(18),
                          color: Colors.white.withOpacity(0.16),
                          border: Border.all(
                            color: Colors.white.withOpacity(0.28),
                          ),
                        ),
                        child: const Icon(
                          Icons.verified_user_rounded,
                          size: 30,
                          color: Colors.white,
                        ),
                      ),
                      const SizedBox(width: 15),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'YOUR ONLINE RIGHTS',
                              style: TextStyle(
                                fontSize: 10.5,
                                fontWeight: FontWeight.w800,
                                letterSpacing: 1.3,
                                color: Colors.white.withOpacity(0.82),
                              ),
                            ),
                            const SizedBox(height: 5),
                            const Text(
                              'Your personal data belongs to you — know, choose, and protect it.',
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.w800,
                                height: 1.3,
                                color: Colors.white,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 20),

                Row(
                  children: [
                    Text(
                      '6 core user rights',
                      style: TextStyle(
                        fontSize: 17.5,
                        fontWeight: FontWeight.w800,
                        letterSpacing: -0.3,
                        color: inkColor,
                      ),
                    ),
                    const Spacer(),
                    Text(
                      'Tap to expand',
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                        color: mutedInk,
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 12),

                ..._rights.map((right) {
                  final expanded = _expandedId == right.id;
                  return Padding(
                    padding: const EdgeInsets.only(bottom: 10),
                    child: _RightCard(
                      right: right,
                      expanded: expanded,
                      isDark: isDark,
                      onTap: () => setState(() {
                        _expandedId = expanded ? null : right.id;
                      }),
                    ),
                  );
                }),

                const SizedBox(height: 14),

                // Regional reminder note
                Container(
                  padding: const EdgeInsets.all(14),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(18),
                    color: accentColor.withOpacity(isDark ? 0.14 : 0.08),
                    border: Border.all(
                      color: accentColor.withOpacity(0.24),
                    ),
                  ),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Icon(
                        Icons.public_rounded,
                        size: 19,
                        color: accentColor,
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: Text(
                          'Exact protections vary by country (such as GDPR in Europe, CCPA in California, and similar privacy laws worldwide).',
                          style: TextStyle(
                            fontSize: 12.5,
                            height: 1.4,
                            color: mutedInk,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 18),

                // Complete CTA
                DecoratedBox(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(18),
                    gradient: const LinearGradient(
                      begin: Alignment.centerLeft,
                      end: Alignment.centerRight,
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
                    child: const Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Icons.check_rounded, size: 20),
                        SizedBox(width: 8),
                        Text(
                          'Got it — Back to Home',
                          style: TextStyle(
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

class _UserRight {
  const _UserRight({
    required this.id,
    required this.icon,
    required this.title,
    required this.summary,
    required this.explanation,
    required this.actionStep,
  });

  final String id;
  final IconData icon;
  final String title;
  final String summary;
  final String explanation;
  final String actionStep;
}

class _RightCard extends StatelessWidget {
  const _RightCard({
    required this.right,
    required this.expanded,
    required this.isDark,
    required this.onTap,
  });

  final _UserRight right;
  final bool expanded;
  final bool isDark;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final inkColor = isDark ? TracevaColors.darkInk : TracevaColors.lightInk;
    final mutedInk =
        isDark ? TracevaColors.darkMutedInk : TracevaColors.lightMutedInk;
    final accentColor =
        isDark ? TracevaColors.softLavender : TracevaColors.primaryPurple;

    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(20),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 220),
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(20),
          color: isDark
              ? Colors.white.withOpacity(0.06)
              : Colors.white.withOpacity(0.90),
          border: Border.all(
            color: expanded
                ? accentColor.withOpacity(0.45)
                : (isDark
                    ? TracevaColors.softLavender.withOpacity(0.14)
                    : TracevaColors.accentViolet.withOpacity(0.14)),
            width: expanded ? 1.4 : 1.0,
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  width: 42,
                  height: 42,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(13),
                    color: accentColor.withOpacity(isDark ? 0.18 : 0.11),
                  ),
                  child: Icon(right.icon, size: 21, color: accentColor),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        right.title,
                        style: TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.w800,
                          color: inkColor,
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        right.summary,
                        style: TextStyle(fontSize: 12.5, color: mutedInk),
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
            if (expanded) ...[
              const SizedBox(height: 12),
              Text(
                right.explanation,
                style: TextStyle(
                  fontSize: 13.2,
                  height: 1.42,
                  color: mutedInk,
                ),
              ),
              const SizedBox(height: 10),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(11),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(13),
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
                        right.actionStep,
                        style: TextStyle(
                          fontSize: 12.5,
                          fontWeight: FontWeight.w600,
                          height: 1.35,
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
    );
  }
}
