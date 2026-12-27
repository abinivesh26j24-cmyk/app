import 'package:flutter/material.dart';

import '../theme/traceva_theme.dart';
import '../widgets/traceva_footprint_logo.dart';

/// Friendly welcome screen introducing Traceva and its core tagline:
/// "Know. Control. Protect."
class WelcomeScreen extends StatefulWidget {
  const WelcomeScreen({
    super.key,
    this.onGetStarted,
    this.onSignIn,
    this.onSkip,
  });

  final VoidCallback? onGetStarted;
  final VoidCallback? onSignIn;
  final VoidCallback? onSkip;

  @override
  State<WelcomeScreen> createState() => _WelcomeScreenState();
}

class _WelcomeScreenState extends State<WelcomeScreen>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final Animation<double> _heroFade;
  late final Animation<Offset> _heroSlide;
  late final Animation<double> _copyFade;
  late final Animation<double> _pillarsFade;
  late final Animation<double> _ctaFade;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 950),
    )..forward();

    _heroFade = CurvedAnimation(
      parent: _controller,
      curve: const Interval(0.0, 0.45, curve: Curves.easeOut),
    );
    _heroSlide = Tween<Offset>(
      begin: const Offset(0, 0.08),
      end: Offset.zero,
    ).animate(
      CurvedAnimation(
        parent: _controller,
        curve: const Interval(0.0, 0.55, curve: Curves.easeOutCubic),
      ),
    );
    _copyFade = CurvedAnimation(
      parent: _controller,
      curve: const Interval(0.22, 0.65, curve: Curves.easeOut),
    );
    _pillarsFade = CurvedAnimation(
      parent: _controller,
      curve: const Interval(0.40, 0.85, curve: Curves.easeOut),
    );
    _ctaFade = CurvedAnimation(
      parent: _controller,
      curve: const Interval(0.58, 1.0, curve: Curves.easeOut),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final inkColor = isDark ? TracevaColors.darkInk : TracevaColors.lightInk;
    final mutedInk =
        isDark ? TracevaColors.darkMutedInk : TracevaColors.lightMutedInk;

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
            padding: const EdgeInsets.fromLTRB(24, 16, 24, 24),
            child: ConstrainedBox(
              constraints: BoxConstraints(
                minHeight: MediaQuery.of(context).size.height -
                    MediaQuery.of(context).padding.vertical -
                    40,
              ),
              child: IntrinsicHeight(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    // Compact brand header
                    Row(
                      children: [
                        const TracevaLogoBadge(size: 42),
                        const SizedBox(width: 12),
                        Text(
                          'Traceva',
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.w800,
                            letterSpacing: -0.4,
                            color: inkColor,
                          ),
                        ),
                        const Spacer(),
                        if (widget.onSkip != null)
                          TextButton(
                            onPressed: widget.onSkip,
                            child: Text(
                              'Skip',
                              style: TextStyle(
                                color: mutedInk,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                      ],
                    ),

                    const SizedBox(height: 22),

                    // Friendly hero illustration card
                    SlideTransition(
                      position: _heroSlide,
                      child: FadeTransition(
                        opacity: _heroFade,
                        child: _WelcomeHeroCard(isDark: isDark),
                      ),
                    ),

                    const SizedBox(height: 26),

                    // Greeting + tagline
                    FadeTransition(
                      opacity: _copyFade,
                      child: Column(
                        children: [
                          Text(
                            'Welcome to Traceva',
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              fontSize: 30,
                              fontWeight: FontWeight.w800,
                              letterSpacing: -0.7,
                              height: 1.12,
                              color: inkColor,
                            ),
                          ),
                          const SizedBox(height: 10),
                          _TaglinePill(isDark: isDark),
                          const SizedBox(height: 14),
                          Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 6),
                            child: Text(
                              'A calmer, friendlier way to understand your digital footprint, stay in charge, and keep what matters safe.',
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                fontSize: 15,
                                height: 1.48,
                                color: mutedInk,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 24),

                    // Three pillar highlights
                    FadeTransition(
                      opacity: _pillarsFade,
                      child: Column(
                        children: [
                          _PillarRow(
                            icon: Icons.visibility_rounded,
                            title: 'Know',
                            subtitle:
                                'Get a clear view of your footprint at a glance.',
                            isDark: isDark,
                          ),
                          const SizedBox(height: 10),
                          _PillarRow(
                            icon: Icons.tune_rounded,
                            title: 'Control',
                            subtitle:
                                'Manage what you share with simple, honest choices.',
                            isDark: isDark,
                          ),
                          const SizedBox(height: 10),
                          _PillarRow(
                            icon: Icons.shield_rounded,
                            title: 'Protect',
                            subtitle:
                                'Stay guarded quietly in the background every day.',
                            isDark: isDark,
                          ),
                        ],
                      ),
                    ),

                    const Spacer(),
                    const SizedBox(height: 24),

                    // Primary + secondary actions
                    FadeTransition(
                      opacity: _ctaFade,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          _PrimaryGradientButton(
                            label: 'Get Started',
                            onPressed: widget.onGetStarted,
                          ),
                          const SizedBox(height: 10),
                          TextButton(
                            onPressed: widget.onSignIn,
                            style: TextButton.styleFrom(
                              padding: const EdgeInsets.symmetric(vertical: 14),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(16),
                              ),
                            ),
                            child: Text(
                              'I already have an account',
                              style: TextStyle(
                                fontSize: 15,
                                fontWeight: FontWeight.w600,
                                color: isDark
                                    ? TracevaColors.softLavender
                                    : TracevaColors.primaryPurple,
                              ),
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
      ),
    );
  }
}

class _WelcomeHeroCard extends StatelessWidget {
  const _WelcomeHeroCard({required this.isDark});

  final bool isDark;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 196,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(30),
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: isDark
              ? [
                  TracevaColors.accentViolet.withOpacity(0.24),
                  TracevaColors.deepPurple.withOpacity(0.45),
                ]
              : [
                  Colors.white.withOpacity(0.95),
                  TracevaColors.mistLavender.withOpacity(0.92),
                ],
        ),
        border: Border.all(
          color: isDark
              ? TracevaColors.softLavender.withOpacity(0.24)
              : TracevaColors.accentViolet.withOpacity(0.20),
          width: 1.4,
        ),
        boxShadow: [
          BoxShadow(
            color: (isDark
                    ? TracevaColors.accentViolet
                    : TracevaColors.primaryPurple)
                .withOpacity(isDark ? 0.22 : 0.14),
            blurRadius: 28,
            offset: const Offset(0, 14),
            spreadRadius: -6,
          ),
        ],
      ),
      child: Stack(
        alignment: Alignment.center,
        children: [
          // Soft concentric decorative rings
          Container(
            width: 164,
            height: 164,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(
                color: (isDark
                        ? TracevaColors.softLavender
                        : TracevaColors.accentViolet)
                    .withOpacity(isDark ? 0.16 : 0.18),
              ),
            ),
          ),
          Container(
            width: 120,
            height: 120,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: (isDark
                      ? TracevaColors.accentViolet
                      : TracevaColors.softLavender)
                  .withOpacity(isDark ? 0.16 : 0.28),
            ),
          ),

          // Main purple footprint badge
          const TracevaLogoBadge(size: 86),

          // Friendly floating mini chips
          Positioned(
            top: 22,
            left: 20,
            child: _FloatingBadge(
              icon: Icons.visibility_outlined,
              label: 'Know',
              isDark: isDark,
            ),
          ),
          Positioned(
            top: 30,
            right: 18,
            child: _FloatingBadge(
              icon: Icons.tune_rounded,
              label: 'Control',
              isDark: isDark,
            ),
          ),
          Positioned(
            bottom: 20,
            right: 34,
            child: _FloatingBadge(
              icon: Icons.verified_user_outlined,
              label: 'Protect',
              isDark: isDark,
            ),
          ),
        ],
      ),
    );
  }
}

class _FloatingBadge extends StatelessWidget {
  const _FloatingBadge({
    required this.icon,
    required this.label,
    required this.isDark,
  });

  final IconData icon;
  final String label;
  final bool isDark;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(99),
        color: isDark
            ? TracevaColors.darkBgMid.withOpacity(0.86)
            : Colors.white.withOpacity(0.94),
        border: Border.all(
          color: isDark
              ? TracevaColors.softLavender.withOpacity(0.24)
              : TracevaColors.accentViolet.withOpacity(0.20),
        ),
        boxShadow: [
          BoxShadow(
            color: TracevaColors.deepPurple.withOpacity(isDark ? 0.30 : 0.10),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            icon,
            size: 13,
            color: isDark
                ? TracevaColors.softLavender
                : TracevaColors.primaryPurple,
          ),
          const SizedBox(width: 5),
          Text(
            label,
            style: TextStyle(
              fontSize: 11.5,
              fontWeight: FontWeight.w700,
              color: isDark ? TracevaColors.darkInk : TracevaColors.lightInk,
            ),
          ),
        ],
      ),
    );
  }
}

class _TaglinePill extends StatelessWidget {
  const _TaglinePill({required this.isDark});

  final bool isDark;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 7),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(99),
        color: (isDark
                ? TracevaColors.accentViolet
                : TracevaColors.primaryPurple)
            .withOpacity(isDark ? 0.22 : 0.10),
        border: Border.all(
          color: (isDark
                  ? TracevaColors.softLavender
                  : TracevaColors.accentViolet)
              .withOpacity(isDark ? 0.30 : 0.22),
        ),
      ),
      child: Text(
        'Know, Control. Protect.',
        style: TextStyle(
          fontSize: 14.5,
          fontWeight: FontWeight.w700,
          letterSpacing: 0.3,
          color: isDark
              ? TracevaColors.softLavender
              : TracevaColors.primaryPurple,
        ),
      ),
    );
  }
}

class _PillarRow extends StatelessWidget {
  const _PillarRow({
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

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(18),
        color: isDark
            ? Colors.white.withOpacity(0.06)
            : Colors.white.withOpacity(0.80),
        border: Border.all(
          color: isDark
              ? TracevaColors.softLavender.withOpacity(0.14)
              : TracevaColors.accentViolet.withOpacity(0.14),
        ),
      ),
      child: Row(
        children: [
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(12),
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: isDark
                    ? [
                        TracevaColors.accentViolet.withOpacity(0.35),
                        TracevaColors.primaryPurple.withOpacity(0.35),
                      ]
                    : [
                        TracevaColors.mistLavender,
                        TracevaColors.softLavender.withOpacity(0.45),
                      ],
              ),
            ),
            child: Icon(
              icon,
              size: 20,
              color: isDark
                  ? TracevaColors.softLavender
                  : TracevaColors.primaryPurple,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w700,
                    color: inkColor,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  subtitle,
                  style: TextStyle(
                    fontSize: 13,
                    color: mutedInk,
                    height: 1.3,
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

class _PrimaryGradientButton extends StatelessWidget {
  const _PrimaryGradientButton({
    required this.label,
    this.onPressed,
  });

  final String label;
  final VoidCallback? onPressed;

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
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
            color: TracevaColors.primaryPurple.withOpacity(0.34),
            blurRadius: 18,
            offset: const Offset(0, 8),
            spreadRadius: -3,
          ),
        ],
      ),
      child: ElevatedButton(
        onPressed: onPressed,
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
            Text(
              label,
              style: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w700,
                letterSpacing: 0.2,
              ),
            ),
            const SizedBox(width: 8),
            const Icon(Icons.arrow_forward_rounded, size: 19),
          ],
        ),
      ),
    );
  }
}
