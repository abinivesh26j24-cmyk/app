import 'package:flutter/material.dart';

import '../theme/traceva_theme.dart';
import '../widgets/traceva_footprint_logo.dart';
import 'footprint_types_screen.dart';

/// Learning screen explaining digital footprints in simple, everyday language.
class DigitalFootprintScreen extends StatefulWidget {
  const DigitalFootprintScreen({
    super.key,
    this.onComplete,
  });

  final VoidCallback? onComplete;

  @override
  State<DigitalFootprintScreen> createState() => _DigitalFootprintScreenState();
}

class _DigitalFootprintScreenState extends State<DigitalFootprintScreen> {
  final List<_ChecklistItem> _checklist = [
    _ChecklistItem(
      title: 'Search your own name once',
      subtitle: 'See what anyone else can find about you online.',
    ),
    _ChecklistItem(
      title: 'Check social post privacy',
      subtitle: 'Switch old public posts to friends-only if you prefer.',
    ),
    _ChecklistItem(
      title: 'Delete one unused app',
      subtitle: 'Fewer apps means fewer accounts holding your info.',
    ),
  ];

  int get _checkedCount => _checklist.where((item) => item.done).length;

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
                        'Digital Footprint',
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
                        '4 min read',
                        style: TextStyle(
                          fontSize: 11.5,
                          fontWeight: FontWeight.w700,
                          color: accentColor,
                        ),
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 20),

                // Hero analogy card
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
                        width: 66,
                        height: 66,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(20),
                          color: Colors.white.withOpacity(0.16),
                          border: Border.all(
                            color: Colors.white.withOpacity(0.28),
                          ),
                        ),
                        child: const Center(
                          child: TracevaFootprintLogo(
                            size: 46,
                            isDark: true,
                          ),
                        ),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'IN SIMPLE WORDS',
                              style: TextStyle(
                                fontSize: 10.5,
                                fontWeight: FontWeight.w800,
                                letterSpacing: 1.3,
                                color: Colors.white.withOpacity(0.82),
                              ),
                            ),
                            const SizedBox(height: 5),
                            const Text(
                              'Just like footprints in sand, everything you do online leaves a trail.',
                              style: TextStyle(
                                fontSize: 16.5,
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

                const SizedBox(height: 22),

                // Two types section
                Text(
                  'Two kinds of footprints',
                  style: TextStyle(
                    fontSize: 17.5,
                    fontWeight: FontWeight.w800,
                    letterSpacing: -0.3,
                    color: inkColor,
                  ),
                ),
                const SizedBox(height: 10),

                _FootprintKindCard(
                  icon: Icons.touch_app_rounded,
                  badge: 'ACTIVE',
                  title: 'Things you share on purpose',
                  description:
                      'Whenever you post a photo, send a message, leave a comment, or create an account, you add to your trail.',
                  examples: const ['Posts', 'Photos', 'Comments', 'Sign-ups'],
                  isDark: isDark,
                ),
                const SizedBox(height: 12),
                _FootprintKindCard(
                  icon: Icons.radar_rounded,
                  badge: 'PASSIVE',
                  title: 'Things saved automatically',
                  description:
                      'Websites and apps also record small background clues without you clicking "post" or "send."',
                  examples: const ['Visits', 'Location', 'Cookies', 'Device'],
                  isDark: isDark,
                ),

                const SizedBox(height: 12),
                OutlinedButton.icon(
                  onPressed: () {
                    Navigator.of(context).push(
                      MaterialPageRoute<void>(
                        builder: (_) => const FootprintTypesScreen(),
                      ),
                    );
                  },
                  icon: const Icon(Icons.grid_view_rounded, size: 18),
                  label: const Text(
                    'Explore 10 Active & Passive Examples',
                    style: TextStyle(fontWeight: FontWeight.w700),
                  ),
                  style: OutlinedButton.styleFrom(
                    foregroundColor: accentColor,
                    padding: const EdgeInsets.symmetric(vertical: 13),
                    side: BorderSide(color: accentColor.withOpacity(0.35)),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                  ),
                ),

                const SizedBox(height: 24),

                // Why it matters
                Text(
                  'Why does it matter?',
                  style: TextStyle(
                    fontSize: 17.5,
                    fontWeight: FontWeight.w800,
                    letterSpacing: -0.3,
                    color: inkColor,
                  ),
                ),
                const SizedBox(height: 10),

                _SimplePointRow(
                  icon: Icons.history_rounded,
                  title: 'It can stick around',
                  subtitle:
                      'Even after you move on, old posts or public details can still be searched or saved.',
                  isDark: isDark,
                ),
                const SizedBox(height: 10),
                _SimplePointRow(
                  icon: Icons.auto_awesome_rounded,
                  title: 'It shapes what you see',
                  subtitle:
                      'Apps use your trail to choose which videos, news, and ads appear in your feed.',
                  isDark: isDark,
                ),
                const SizedBox(height: 10),
                _SimplePointRow(
                  icon: Icons.cleaning_services_rounded,
                  title: 'Small habits go a long way',
                  subtitle:
                      'You do not need to disappear online — just keep an eye on what you share.',
                  isDark: isDark,
                ),

                const SizedBox(height: 24),

                // Interactive 1-minute checklist
                Row(
                  children: [
                    Text(
                      'Try it in 1 minute',
                      style: TextStyle(
                        fontSize: 17.5,
                        fontWeight: FontWeight.w800,
                        letterSpacing: -0.3,
                        color: inkColor,
                      ),
                    ),
                    const Spacer(),
                    Text(
                      '$_checkedCount of ${_checklist.length} done',
                      style: TextStyle(
                        fontSize: 12.5,
                        fontWeight: FontWeight.w700,
                        color: accentColor,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 10),

                ..._checklist.map(
                  (item) => Padding(
                    padding: const EdgeInsets.only(bottom: 10),
                    child: InkWell(
                      onTap: () => setState(() => item.done = !item.done),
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
                              : Colors.white.withOpacity(0.88),
                          border: Border.all(
                            color: item.done
                                ? const Color(0xFF10B981).withOpacity(0.40)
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
                              item.done
                                  ? Icons.check_circle_rounded
                                  : Icons.radio_button_unchecked_rounded,
                              color: item.done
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
                                    item.title,
                                    style: TextStyle(
                                      fontSize: 14,
                                      fontWeight: FontWeight.w700,
                                      decoration: item.done
                                          ? TextDecoration.lineThrough
                                          : null,
                                      color: inkColor,
                                    ),
                                  ),
                                  const SizedBox(height: 2),
                                  Text(
                                    item.subtitle,
                                    style: TextStyle(
                                      fontSize: 12.5,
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

                const SizedBox(height: 14),

                // Primary CTA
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

class _ChecklistItem {
  _ChecklistItem({
    required this.title,
    required this.subtitle,
  });

  final String title;
  final String subtitle;
  bool done = false;
}

class _FootprintKindCard extends StatelessWidget {
  const _FootprintKindCard({
    required this.icon,
    required this.badge,
    required this.title,
    required this.description,
    required this.examples,
    required this.isDark,
  });

  final IconData icon;
  final String badge;
  final String title;
  final String description;
  final List<String> examples;
  final bool isDark;

  @override
  Widget build(BuildContext context) {
    final inkColor = isDark ? TracevaColors.darkInk : TracevaColors.lightInk;
    final mutedInk =
        isDark ? TracevaColors.darkMutedInk : TracevaColors.lightMutedInk;
    final accentColor =
        isDark ? TracevaColors.softLavender : TracevaColors.primaryPurple;

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(22),
        color: isDark
            ? Colors.white.withOpacity(0.06)
            : Colors.white.withOpacity(0.90),
        border: Border.all(
          color: isDark
              ? TracevaColors.softLavender.withOpacity(0.16)
              : TracevaColors.accentViolet.withOpacity(0.16),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(12),
                  color: accentColor.withOpacity(isDark ? 0.18 : 0.11),
                ),
                child: Icon(icon, size: 20, color: accentColor),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      badge,
                      style: TextStyle(
                        fontSize: 10.5,
                        fontWeight: FontWeight.w800,
                        letterSpacing: 1.2,
                        color: accentColor,
                      ),
                    ),
                    Text(
                      title,
                      style: TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w800,
                        color: inkColor,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          Text(
            description,
            style: TextStyle(
              fontSize: 13.5,
              height: 1.44,
              color: mutedInk,
            ),
          ),
          const SizedBox(height: 12),
          Wrap(
            spacing: 7,
            runSpacing: 7,
            children: examples
                .map(
                  (label) => Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 5,
                    ),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(99),
                      color: accentColor.withOpacity(isDark ? 0.14 : 0.08),
                    ),
                    child: Text(
                      label,
                      style: TextStyle(
                        fontSize: 11.5,
                        fontWeight: FontWeight.w700,
                        color: accentColor,
                      ),
                    ),
                  ),
                )
                .toList(),
          ),
        ],
      ),
    );
  }
}

class _SimplePointRow extends StatelessWidget {
  const _SimplePointRow({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.isDark,
  });

  final IconData icon;
  final String title;
  final String subtitle;
  final bool isDark;

  @override
  Widget build(BuildContext context) {
    final inkColor = isDark ? TracevaColors.darkInk : TracevaColors.lightInk;
    final mutedInk =
        isDark ? TracevaColors.darkMutedInk : TracevaColors.lightMutedInk;
    final accentColor =
        isDark ? TracevaColors.softLavender : TracevaColors.primaryPurple;

    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(18),
        color: isDark
            ? Colors.white.withOpacity(0.06)
            : Colors.white.withOpacity(0.84),
        border: Border.all(
          color: isDark
              ? TracevaColors.softLavender.withOpacity(0.14)
              : TracevaColors.accentViolet.withOpacity(0.14),
        ),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 36,
            height: 36,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(11),
              color: accentColor.withOpacity(isDark ? 0.18 : 0.10),
            ),
            child: Icon(icon, size: 18, color: accentColor),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: TextStyle(
                    fontSize: 14.5,
                    fontWeight: FontWeight.w700,
                    color: inkColor,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  subtitle,
                  style: TextStyle(
                    fontSize: 13,
                    height: 1.38,
                    color: mutedInk,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
