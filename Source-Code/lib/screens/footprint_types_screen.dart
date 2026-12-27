import 'package:flutter/material.dart';

import '../theme/traceva_theme.dart';
import 'real_life_examples_screen.dart';

/// Displays clear examples of active and passive digital footprints with
/// filter tabs and tap-to-reveal privacy tips for each example.
class FootprintTypesScreen extends StatefulWidget {
  const FootprintTypesScreen({super.key});

  @override
  State<FootprintTypesScreen> createState() => _FootprintTypesScreenState();
}

class _FootprintTypesScreenState extends State<FootprintTypesScreen> {
  String _filter = 'All';
  String? _expandedId;

  static const _activeAccent = TracevaColors.primaryPurple;
  static const _activeAccentDark = TracevaColors.softLavender;
  static const _passiveAccent = Color(0xFF0F766E);
  static const _passiveAccentDark = Color(0xFF5EEAD4);

  final List<_FootprintExample> _examples = const [
    // Active examples
    _FootprintExample(
      id: 'social_posts',
      type: 'Active',
      title: 'Social media posts',
      subtitle: 'Photos, stories, captions, and check-ins you share.',
      tag: 'High visibility',
      icon: Icons.photo_library_rounded,
      tip: 'Use friends-only audiences and avoid sharing live locations.',
    ),
    _FootprintExample(
      id: 'comments',
      type: 'Active',
      title: 'Comments & reviews',
      subtitle: 'Product ratings, replies, and forum posts tied to your name.',
      tag: 'Public',
      icon: Icons.rate_review_rounded,
      tip: 'Skip personal details and review old public comments yearly.',
    ),
    _FootprintExample(
      id: 'forms',
      type: 'Active',
      title: 'Online forms & sign-ups',
      subtitle: 'Newsletters, surveys, and account registrations.',
      tag: 'Shared',
      icon: Icons.assignment_rounded,
      tip: 'Use an alias email for one-time sign-ups and newsletters.',
    ),
    _FootprintExample(
      id: 'messages',
      type: 'Active',
      title: 'Messages & emails',
      subtitle: 'Direct chats and emails stored on sender & receiver servers.',
      tag: 'Stored',
      icon: Icons.chat_rounded,
      tip: 'Avoid sending passwords or ID photos over plain email or SMS.',
    ),
    _FootprintExample(
      id: 'likes',
      type: 'Active',
      title: 'Likes & reactions',
      subtitle: 'Votes, saves, and follows that reveal your interests.',
      tag: 'Tracked',
      icon: Icons.favorite_rounded,
      tip: 'Review your liked lists occasionally to keep feeds balanced.',
    ),

    // Passive examples
    _FootprintExample(
      id: 'ip_location',
      type: 'Passive',
      title: 'IP address & location',
      subtitle: 'Approximate city, ISP, or GPS coordinates logged on visits.',
      tag: 'Automatic',
      icon: Icons.location_on_rounded,
      tip: 'Set app location access to "While using" or approximate only.',
    ),
    _FootprintExample(
      id: 'cookies',
      type: 'Passive',
      title: 'Browser cookies',
      subtitle: 'Tiny files that remember logins and follow you across sites.',
      tag: 'Persistent',
      icon: Icons.cookie_rounded,
      tip: 'Block third-party cookies and clear site data regularly.',
    ),
    _FootprintExample(
      id: 'history',
      type: 'Passive',
      title: 'Browsing history',
      subtitle: 'Pages viewed, time spent, and links clicked in a session.',
      tag: 'Logged',
      icon: Icons.history_rounded,
      tip: 'Use private browsing for sensitive lookups you prefer unlogged.',
    ),
    _FootprintExample(
      id: 'device_fp',
      type: 'Passive',
      title: 'Device fingerprint',
      subtitle: 'Phone model, screen size, OS version, and language settings.',
      tag: 'Technical',
      icon: Icons.devices_rounded,
      tip: 'Keep browsers updated — modern ones limit fingerprinting.',
    ),
    _FootprintExample(
      id: 'telemetry',
      type: 'Passive',
      title: 'Search & app telemetry',
      subtitle: 'Queries typed, crash logs, and feature usage stats.',
      tag: 'Background',
      icon: Icons.insights_rounded,
      tip: 'Turn off optional analytics sharing in your phone settings.',
    ),
  ];

  List<_FootprintExample> get _filtered {
    if (_filter == 'All') return _examples;
    return _examples.where((e) => e.type == _filter).toList();
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final inkColor = isDark ? TracevaColors.darkInk : TracevaColors.lightInk;
    final mutedInk =
        isDark ? TracevaColors.darkMutedInk : TracevaColors.lightMutedInk;
    final filtered = _filtered;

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
          child: CustomScrollView(
            slivers: [
              SliverPadding(
                padding: const EdgeInsets.fromLTRB(20, 14, 20, 28),
                sliver: SliverList(
                  delegate: SliverChildListDelegate([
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
                                    ? TracevaColors.softLavender
                                        .withOpacity(0.18)
                                    : TracevaColors.accentViolet
                                        .withOpacity(0.16),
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
                            'Footprint Types',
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
                            color: (isDark
                                    ? TracevaColors.softLavender
                                    : TracevaColors.primaryPurple)
                                .withOpacity(isDark ? 0.16 : 0.10),
                          ),
                          child: Text(
                            '${filtered.length} examples',
                            style: TextStyle(
                              fontSize: 11.5,
                              fontWeight: FontWeight.w700,
                              color: isDark
                                  ? TracevaColors.softLavender
                                  : TracevaColors.primaryPurple,
                            ),
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 18),

                    // Side-by-side comparison summary
                    Row(
                      children: [
                        Expanded(
                          child: _TypeSummaryCard(
                            label: 'ACTIVE',
                            title: 'You share it',
                            subtitle: 'Posts, forms & likes',
                            accent: isDark ? _activeAccentDark : _activeAccent,
                            icon: Icons.touch_app_rounded,
                            isDark: isDark,
                          ),
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: _TypeSummaryCard(
                            label: 'PASSIVE',
                            title: 'Saved quietly',
                            subtitle: 'Cookies, IP & logs',
                            accent:
                                isDark ? _passiveAccentDark : _passiveAccent,
                            icon: Icons.radar_rounded,
                            isDark: isDark,
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 16),

                    // Segmented filter tabs
                    Container(
                      padding: const EdgeInsets.all(5),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(16),
                        color: isDark
                            ? Colors.white.withOpacity(0.06)
                            : Colors.white.withOpacity(0.84),
                        border: Border.all(
                          color: isDark
                              ? TracevaColors.softLavender.withOpacity(0.16)
                              : TracevaColors.accentViolet.withOpacity(0.16),
                        ),
                      ),
                      child: Row(
                        children: ['All', 'Active', 'Passive'].map((tab) {
                          final selected = _filter == tab;
                          final activeColor = tab == 'Passive'
                              ? (isDark ? _passiveAccentDark : _passiveAccent)
                              : TracevaColors.primaryPurple;

                          return Expanded(
                            child: GestureDetector(
                              onTap: () => setState(() {
                                _filter = tab;
                                _expandedId = null;
                              }),
                              child: AnimatedContainer(
                                duration: const Duration(milliseconds: 200),
                                padding:
                                    const EdgeInsets.symmetric(vertical: 10),
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(12),
                                  color: selected
                                      ? activeColor
                                      : Colors.transparent,
                                ),
                                child: Text(
                                  tab,
                                  textAlign: TextAlign.center,
                                  style: TextStyle(
                                    fontSize: 13.5,
                                    fontWeight: FontWeight.w700,
                                    color: selected
                                        ? (tab == 'Passive' && isDark
                                            ? TracevaColors.darkBgTop
                                            : Colors.white)
                                        : mutedInk,
                                  ),
                                ),
                              ),
                            ),
                          );
                        }).toList(),
                      ),
                    ),

                    const SizedBox(height: 10),

                    Text(
                      'Tap any example to see a quick way to reduce it.',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 12.5,
                        color: mutedInk,
                      ),
                    ),

                    const SizedBox(height: 14),

                    // Filtered example cards
                    ...filtered.map((example) {
                      final isPassive = example.type == 'Passive';
                      final accent = isPassive
                          ? (isDark ? _passiveAccentDark : _passiveAccent)
                          : (isDark ? _activeAccentDark : _activeAccent);
                      final expanded = _expandedId == example.id;

                      return Padding(
                        padding: const EdgeInsets.only(bottom: 10),
                        child: _ExampleCard(
                          example: example,
                          accent: accent,
                          expanded: expanded,
                          isDark: isDark,
                          onTap: () => setState(() {
                            _expandedId = expanded ? null : example.id;
                          }),
                        ),
                      );
                    }),
                    const SizedBox(height: 6),
                    OutlinedButton.icon(
                      onPressed: () {
                        Navigator.of(context).push(
                          MaterialPageRoute<void>(
                            builder: (_) => const RealLifeExamplesScreen(),
                          ),
                        );
                      },
                      icon: const Icon(Icons.auto_stories_rounded, size: 18),
                      label: const Text(
                        'See 6 Real-Life Scenarios',
                        style: TextStyle(fontWeight: FontWeight.w700),
                      ),
                      style: OutlinedButton.styleFrom(
                        foregroundColor: isDark
                            ? TracevaColors.softLavender
                            : TracevaColors.primaryPurple,
                        padding: const EdgeInsets.symmetric(vertical: 13),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(16),
                        ),
                      ),
                    ),
                  ]),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _FootprintExample {
  const _FootprintExample({
    required this.id,
    required this.type,
    required this.title,
    required this.subtitle,
    required this.tag,
    required this.icon,
    required this.tip,
  });

  final String id;
  final String type;
  final String title;
  final String subtitle;
  final String tag;
  final IconData icon;
  final String tip;
}

class _TypeSummaryCard extends StatelessWidget {
  const _TypeSummaryCard({
    required this.label,
    required this.title,
    required this.subtitle,
    required this.accent,
    required this.icon,
    required this.isDark,
  });

  final String label;
  final String title;
  final String subtitle;
  final Color accent;
  final IconData icon;
  final bool isDark;

  @override
  Widget build(BuildContext context) {
    final inkColor = isDark ? TracevaColors.darkInk : TracevaColors.lightInk;
    final mutedInk =
        isDark ? TracevaColors.darkMutedInk : TracevaColors.lightMutedInk;

    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        color: isDark
            ? Colors.white.withOpacity(0.06)
            : Colors.white.withOpacity(0.90),
        border: Border.all(color: accent.withOpacity(0.28)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 32,
                height: 32,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(10),
                  color: accent.withOpacity(isDark ? 0.20 : 0.12),
                ),
                child: Icon(icon, size: 17, color: accent),
              ),
              const SizedBox(width: 8),
              Text(
                label,
                style: TextStyle(
                  fontSize: 10.5,
                  fontWeight: FontWeight.w800,
                  letterSpacing: 1.1,
                  color: accent,
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          Text(
            title,
            style: TextStyle(
              fontSize: 14.5,
              fontWeight: FontWeight.w800,
              color: inkColor,
            ),
          ),
          const SizedBox(height: 2),
          Text(
            subtitle,
            style: TextStyle(fontSize: 12, color: mutedInk),
          ),
        ],
      ),
    );
  }
}

class _ExampleCard extends StatelessWidget {
  const _ExampleCard({
    required this.example,
    required this.accent,
    required this.expanded,
    required this.isDark,
    required this.onTap,
  });

  final _FootprintExample example;
  final Color accent;
  final bool expanded;
  final bool isDark;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final inkColor = isDark ? TracevaColors.darkInk : TracevaColors.lightInk;
    final mutedInk =
        isDark ? TracevaColors.darkMutedInk : TracevaColors.lightMutedInk;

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
                ? accent.withOpacity(0.46)
                : (isDark
                    ? TracevaColors.softLavender.withOpacity(0.14)
                    : TracevaColors.accentViolet.withOpacity(0.14)),
            width: expanded ? 1.4 : 1.0,
          ),
        ),
        child: Column(
          children: [
            Row(
              children: [
                Container(
                  width: 44,
                  height: 44,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(13),
                    color: accent.withOpacity(isDark ? 0.18 : 0.11),
                  ),
                  child: Icon(example.icon, size: 21, color: accent),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 7,
                              vertical: 2,
                            ),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(99),
                              color: accent.withOpacity(isDark ? 0.18 : 0.11),
                            ),
                            child: Text(
                              example.type.toUpperCase(),
                              style: TextStyle(
                                fontSize: 9.5,
                                fontWeight: FontWeight.w800,
                                letterSpacing: 0.7,
                                color: accent,
                              ),
                            ),
                          ),
                          const SizedBox(width: 7),
                          Text(
                            example.tag,
                            style: TextStyle(
                              fontSize: 11,
                              fontWeight: FontWeight.w600,
                              color: mutedInk,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 5),
                      Text(
                        example.title,
                        style: TextStyle(
                          fontSize: 14.5,
                          fontWeight: FontWeight.w700,
                          color: inkColor,
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        example.subtitle,
                        style: TextStyle(
                          fontSize: 12.5,
                          color: mutedInk,
                          height: 1.32,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 6),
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
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(11),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(13),
                  color: accent.withOpacity(isDark ? 0.14 : 0.08),
                ),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Icon(Icons.shield_outlined, size: 16, color: accent),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        example.tip,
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
