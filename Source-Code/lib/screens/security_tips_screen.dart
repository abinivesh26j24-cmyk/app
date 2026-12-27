import 'package:flutter/material.dart';

import '../theme/traceva_theme.dart';

/// Displays practical online safety and security tips with category filtering
/// and bookmarking so users can save favorites for quick reference.
class SecurityTipsScreen extends StatefulWidget {
  const SecurityTipsScreen({
    super.key,
    this.onComplete,
  });

  final VoidCallback? onComplete;

  @override
  State<SecurityTipsScreen> createState() => _SecurityTipsScreenState();
}

class _SecurityTipsScreenState extends State<SecurityTipsScreen> {
  String _selectedCategory = 'All';

  final List<_SecurityTip> _tips = [
    _SecurityTip(
      id: 'unique_pw',
      category: 'Passwords',
      impact: 'Essential',
      icon: Icons.password_rounded,
      title: 'Use unique, long passwords',
      body:
          'Give every important account its own 12+ character passphrase so one leak never puts the rest at risk.',
      saved: true,
    ),
    _SecurityTip(
      id: 'enable_2fa',
      category: 'Passwords',
      impact: 'High impact',
      icon: Icons.verified_user_rounded,
      title: 'Turn on two-factor authentication',
      body:
          'Start with your primary email and banking apps. An authenticator app is safer than SMS codes.',
      saved: true,
    ),
    _SecurityTip(
      id: 'urgent_links',
      category: 'Scams',
      impact: 'High impact',
      icon: Icons.phishing_rounded,
      title: 'Pause before clicking urgent links',
      body:
          'Scammers rush you with warnings like "Account suspended." Open the official app or site directly instead.',
      saved: false,
    ),
    _SecurityTip(
      id: 'sender_check',
      category: 'Scams',
      impact: 'Quick win',
      icon: Icons.mark_email_unread_rounded,
      title: 'Check the sender address closely',
      body:
          'Look past the display name for slight misspellings or strange domains before replying or sharing info.',
      saved: false,
    ),
    _SecurityTip(
      id: 'updates',
      category: 'Devices',
      impact: 'Essential',
      icon: Icons.system_update_rounded,
      title: 'Keep your device and apps updated',
      body:
          'Updates patch real security flaws. Turn on automatic updates so protection runs quietly in the background.',
      saved: false,
    ),
    _SecurityTip(
      id: 'auto_lock',
      category: 'Devices',
      impact: 'Quick win',
      icon: Icons.phonelink_lock_rounded,
      title: 'Enable short auto-lock timers',
      body:
          'Set your phone to lock after 30–60 seconds with biometrics or a strong PIN to keep it safe if misplaced.',
      saved: false,
    ),
    _SecurityTip(
      id: 'public_wifi',
      category: 'Wi-Fi',
      impact: 'High impact',
      icon: Icons.wifi_protected_setup_rounded,
      title: 'Avoid banking on public Wi-Fi',
      body:
          'Switch to mobile data or a trusted VPN before logging into sensitive accounts at cafés or airports.',
      saved: false,
    ),
    _SecurityTip(
      id: 'auto_join',
      category: 'Wi-Fi',
      impact: 'Quick win',
      icon: Icons.wifi_off_rounded,
      title: 'Turn off open Wi-Fi auto-join',
      body:
          'Prevent your phone from silently connecting to unknown hotspots that could monitor unencrypted traffic.',
      saved: false,
    ),
  ];

  int get _savedCount => _tips.where((t) => t.saved).length;

  List<_SecurityTip> get _filteredTips {
    if (_selectedCategory == 'All') return _tips;
    if (_selectedCategory == 'Saved') {
      return _tips.where((t) => t.saved).toList();
    }
    return _tips.where((t) => t.category == _selectedCategory).toList();
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final inkColor = isDark ? TracevaColors.darkInk : TracevaColors.lightInk;
    final mutedInk =
        isDark ? TracevaColors.darkMutedInk : TracevaColors.lightMutedInk;
    final accentColor =
        isDark ? TracevaColors.softLavender : TracevaColors.primaryPurple;

    final filtered = _filteredTips;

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
                        'Security Tips',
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
                        '$_savedCount saved',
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

                // Featured Tip of the Day
                Container(
                  padding: const EdgeInsets.all(19),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(24),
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
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 9,
                              vertical: 4,
                            ),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(99),
                              color: Colors.white.withOpacity(0.20),
                            ),
                            child: const Text(
                              'TIP OF THE DAY',
                              style: TextStyle(
                                fontSize: 10,
                                fontWeight: FontWeight.w800,
                                letterSpacing: 1.2,
                                color: Colors.white,
                              ),
                            ),
                          ),
                          const Spacer(),
                          const Icon(
                            Icons.shield_rounded,
                            color: Colors.white,
                            size: 20,
                          ),
                        ],
                      ),
                      const SizedBox(height: 12),
                      const Text(
                        'Protect your email first with 2FA — it unlocks password resets for almost every other account.',
                        style: TextStyle(
                          fontSize: 16.5,
                          fontWeight: FontWeight.w800,
                          height: 1.32,
                          color: Colors.white,
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 18),

                // Category filter chips
                SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(
                    children: [
                      'All',
                      'Saved',
                      'Passwords',
                      'Scams',
                      'Devices',
                      'Wi-Fi',
                    ].map((cat) {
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

                if (filtered.isEmpty)
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 20,
                      vertical: 30,
                    ),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(20),
                      color: isDark
                          ? Colors.white.withOpacity(0.05)
                          : Colors.white.withOpacity(0.82),
                      border: Border.all(
                        color: TracevaColors.accentViolet.withOpacity(0.16),
                      ),
                    ),
                    child: Column(
                      children: [
                        Icon(
                          Icons.bookmark_border_rounded,
                          size: 36,
                          color: mutedInk,
                        ),
                        const SizedBox(height: 8),
                        Text(
                          'No saved tips yet',
                          style: TextStyle(
                            fontSize: 15,
                            fontWeight: FontWeight.w800,
                            color: inkColor,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          'Tap the bookmark icon on any tip to keep it handy.',
                          textAlign: TextAlign.center,
                          style: TextStyle(fontSize: 12.5, color: mutedInk),
                        ),
                      ],
                    ),
                  )
                else
                  ...filtered.map(
                    (tip) => Padding(
                      padding: const EdgeInsets.only(bottom: 10),
                      child: _TipCard(
                        tip: tip,
                        isDark: isDark,
                        onToggleSave: () =>
                            setState(() => tip.saved = !tip.saved),
                      ),
                    ),
                  ),

                const SizedBox(height: 12),

                // Done button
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
                    onPressed: () {
                      widget.onComplete?.call();
                      Navigator.of(context).maybePop();
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.transparent,
                      shadowColor: Colors.transparent,
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(vertical: 15),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(18),
                      ),
                    ),
                    child: const Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Icons.check_rounded, size: 19),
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

class _SecurityTip {
  _SecurityTip({
    required this.id,
    required this.category,
    required this.impact,
    required this.icon,
    required this.title,
    required this.body,
    required this.saved,
  });

  final String id;
  final String category;
  final String impact;
  final IconData icon;
  final String title;
  final String body;
  bool saved;
}

class _TipCard extends StatelessWidget {
  const _TipCard({
    required this.tip,
    required this.isDark,
    required this.onToggleSave,
  });

  final _SecurityTip tip;
  final bool isDark;
  final VoidCallback onToggleSave;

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
        borderRadius: BorderRadius.circular(20),
        color: isDark
            ? Colors.white.withOpacity(0.06)
            : Colors.white.withOpacity(0.92),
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
            width: 42,
            height: 42,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(13),
              color: accentColor.withOpacity(isDark ? 0.18 : 0.11),
            ),
            child: Icon(tip.icon, size: 20, color: accentColor),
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
                        color: accentColor.withOpacity(isDark ? 0.16 : 0.10),
                      ),
                      child: Text(
                        tip.category.toUpperCase(),
                        style: TextStyle(
                          fontSize: 9.5,
                          fontWeight: FontWeight.w800,
                          letterSpacing: 0.6,
                          color: accentColor,
                        ),
                      ),
                    ),
                    const SizedBox(width: 7),
                    Text(
                      tip.impact,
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
                  tip.title,
                  style: TextStyle(
                    fontSize: 14.5,
                    fontWeight: FontWeight.w800,
                    color: inkColor,
                  ),
                ),
                const SizedBox(height: 3),
                Text(
                  tip.body,
                  style: TextStyle(
                    fontSize: 12.8,
                    height: 1.38,
                    color: mutedInk,
                  ),
                ),
              ],
            ),
          ),
          IconButton(
            onPressed: onToggleSave,
            tooltip: tip.saved ? 'Remove bookmark' : 'Save tip',
            icon: Icon(
              tip.saved
                  ? Icons.bookmark_rounded
                  : Icons.bookmark_border_rounded,
              color: tip.saved ? accentColor : mutedInk,
              size: 21,
            ),
          ),
        ],
      ),
    );
  }
}
