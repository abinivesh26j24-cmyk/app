import 'package:flutter/material.dart';

import '../theme/traceva_theme.dart';

/// Shows relatable, real-life everyday scenarios illustrating what digital
/// footprints are left behind and one simple smart move for each.
class RealLifeExamplesScreen extends StatefulWidget {
  const RealLifeExamplesScreen({super.key});

  @override
  State<RealLifeExamplesScreen> createState() => _RealLifeExamplesScreenState();
}

class _RealLifeExamplesScreenState extends State<RealLifeExamplesScreen> {
  String _selectedCategory = 'All';

  final List<_RealLifeScenario> _scenarios = const [
    _RealLifeScenario(
      category: 'Everyday',
      footprintType: 'Active + Passive',
      icon: Icons.local_cafe_rounded,
      title: 'Ordering coffee on a mobile app',
      story:
          'You order your usual latte on the way to class and pick it up in two minutes.',
      traces: ['GPS location', 'Order history', 'Payment token', 'Visit time'],
      smartMove:
          'Set app location to "While using" and turn off marketing push alerts.',
    ),
    _RealLifeScenario(
      category: 'Social',
      footprintType: 'Active',
      icon: Icons.flight_takeoff_rounded,
      title: 'Posting vacation photos live',
      story:
          'You share a sunny beach selfie with the location sticker and tag two friends.',
      traces: ['Exact location', 'Timestamp', 'Tagged friends', 'Public caption'],
      smartMove:
          'Wait until you return to post, and share with Friends-only visibility.',
    ),
    _RealLifeScenario(
      category: 'Shopping',
      footprintType: 'Active + Passive',
      icon: Icons.shopping_bag_rounded,
      title: 'Signing up for a free trial',
      story:
          'You grab a 7-day shopping discount by entering your email, name, and phone.',
      traces: ['Email & phone', 'Home address', 'Ad cookies', 'Purchase profile'],
      smartMove:
          'Use an alias email for one-time discounts and reject tracking cookies.',
    ),
    _RealLifeScenario(
      category: 'Work',
      footprintType: 'Active',
      icon: Icons.work_rounded,
      title: 'Applying for a job online',
      story:
          'A recruiter receives your resume and quickly searches your name on the web.',
      traces: ['Public posts', 'Old comments', 'LinkedIn bio', 'Forum profiles'],
      smartMove:
          'Search your own name once a year and archive outdated public posts.',
    ),
    _RealLifeScenario(
      category: 'Everyday',
      footprintType: 'Passive',
      icon: Icons.wifi_rounded,
      title: 'Joining free café Wi-Fi',
      story:
          'Your phone connects automatically to an open hotspot while you check messages.',
      traces: ['Device name', 'IP address', 'Visit length', 'Domains visited'],
      smartMove:
          'Turn off auto-join for open Wi-Fi and avoid banking logins on it.',
    ),
    _RealLifeScenario(
      category: 'Shopping',
      footprintType: 'Passive',
      icon: Icons.search_rounded,
      title: 'Comparing headphones in 4 tabs',
      story:
          'You browse prices without buying anything, then see headphone ads all week.',
      traces: ['Browser cookies', 'Click trail', 'Time on page', 'Ad ID'],
      smartMove:
          'Block third-party cookies and use private browsing for quick lookups.',
    ),
  ];

  List<_RealLifeScenario> get _filtered {
    if (_selectedCategory == 'All') return _scenarios;
    return _scenarios.where((s) => s.category == _selectedCategory).toList();
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final inkColor = isDark ? TracevaColors.darkInk : TracevaColors.lightInk;
    final mutedInk =
        isDark ? TracevaColors.darkMutedInk : TracevaColors.lightMutedInk;
    final accentColor =
        isDark ? TracevaColors.softLavender : TracevaColors.primaryPurple;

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
                        'Real-Life Examples',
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
                        '${filtered.length} stories',
                        style: TextStyle(
                          fontSize: 11.5,
                          fontWeight: FontWeight.w700,
                          color: accentColor,
                        ),
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 14),

                Text(
                  'Everyday moments showing the exact trail left behind — and one easy way to stay private.',
                  style: TextStyle(
                    fontSize: 13.8,
                    height: 1.44,
                    color: mutedInk,
                  ),
                ),

                const SizedBox(height: 14),

                // Category filter chips
                SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(
                    children: ['All', 'Everyday', 'Social', 'Shopping', 'Work']
                        .map((cat) {
                      final selected = _selectedCategory == cat;
                      return Padding(
                        padding: const EdgeInsets.only(right: 8),
                        child: ChoiceChip(
                          label: Text(cat),
                          selected: selected,
                          onSelected: (_) =>
                              setState(() => _selectedCategory = cat),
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

                // Scenario cards
                ...filtered.map(
                  (scenario) => Padding(
                    padding: const EdgeInsets.only(bottom: 12),
                    child: _ScenarioCard(
                      scenario: scenario,
                      isDark: isDark,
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

class _RealLifeScenario {
  const _RealLifeScenario({
    required this.category,
    required this.footprintType,
    required this.icon,
    required this.title,
    required this.story,
    required this.traces,
    required this.smartMove,
  });

  final String category;
  final String footprintType;
  final IconData icon;
  final String title;
  final String story;
  final List<String> traces;
  final String smartMove;
}

class _ScenarioCard extends StatelessWidget {
  const _ScenarioCard({
    required this.scenario,
    required this.isDark,
  });

  final _RealLifeScenario scenario;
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
            : Colors.white.withOpacity(0.92),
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
                width: 42,
                height: 42,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(13),
                  color: accentColor.withOpacity(isDark ? 0.18 : 0.11),
                ),
                child: Icon(scenario.icon, size: 21, color: accentColor),
              ),
              const SizedBox(width: 11),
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
                            color: accentColor.withOpacity(isDark ? 0.16 : 0.10),
                          ),
                          child: Text(
                            scenario.category.toUpperCase(),
                            style: TextStyle(
                              fontSize: 9.5,
                              fontWeight: FontWeight.w800,
                              letterSpacing: 0.7,
                              color: accentColor,
                            ),
                          ),
                        ),
                        const SizedBox(width: 7),
                        Text(
                          scenario.footprintType,
                          style: TextStyle(
                            fontSize: 11,
                            fontWeight: FontWeight.w600,
                            color: mutedInk,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 4),
                    Text(
                      scenario.title,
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
            scenario.story,
            style: TextStyle(
              fontSize: 13.2,
              height: 1.42,
              color: mutedInk,
            ),
          ),
          const SizedBox(height: 12),
          Text(
            'TRAIL LEFT BEHIND',
            style: TextStyle(
              fontSize: 10,
              fontWeight: FontWeight.w800,
              letterSpacing: 1.0,
              color: mutedInk,
            ),
          ),
          const SizedBox(height: 6),
          Wrap(
            spacing: 6,
            runSpacing: 6,
            children: scenario.traces
                .map(
                  (t) => Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 9,
                      vertical: 4,
                    ),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(99),
                      color: accentColor.withOpacity(isDark ? 0.14 : 0.08),
                    ),
                    child: Text(
                      t,
                      style: TextStyle(
                        fontSize: 11.2,
                        fontWeight: FontWeight.w700,
                        color: accentColor,
                      ),
                    ),
                  ),
                )
                .toList(),
          ),
          const SizedBox(height: 12),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(11),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(13),
              color: const Color(0xFF10B981).withOpacity(isDark ? 0.16 : 0.10),
            ),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Icon(
                  Icons.shield_outlined,
                  size: 16,
                  color: Color(0xFF10B981),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    scenario.smartMove,
                    style: TextStyle(
                      fontSize: 12.2,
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
      ),
    );
  }
}
