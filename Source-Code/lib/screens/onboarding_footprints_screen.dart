import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../theme/traceva_theme.dart';
import '../widgets/traceva_footprint_logo.dart';

/// Onboarding Step 1: Introduces digital footprints with a simple, friendly
/// custom-drawn illustration and clear, jargon-free copy.
class OnboardingFootprintsScreen extends StatefulWidget {
  const OnboardingFootprintsScreen({
    super.key,
    this.onNext,
    this.onBack,
    this.onSkip,
    this.stepIndex = 0,
    this.totalSteps = 3,
  });

  final VoidCallback? onNext;
  final VoidCallback? onBack;
  final VoidCallback? onSkip;
  final int stepIndex;
  final int totalSteps;

  @override
  State<OnboardingFootprintsScreen> createState() =>
      _OnboardingFootprintsScreenState();
}

class _OnboardingFootprintsScreenState extends State<OnboardingFootprintsScreen>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final Animation<double> _cardFade;
  late final Animation<Offset> _cardSlide;
  late final Animation<double> _copyFade;
  late final Animation<double> _chipsFade;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 850),
    )..forward();

    _cardFade = CurvedAnimation(
      parent: _controller,
      curve: const Interval(0.0, 0.50, curve: Curves.easeOut),
    );
    _cardSlide = Tween<Offset>(
      begin: const Offset(0, 0.06),
      end: Offset.zero,
    ).animate(
      CurvedAnimation(
        parent: _controller,
        curve: const Interval(0.0, 0.55, curve: Curves.easeOutCubic),
      ),
    );
    _copyFade = CurvedAnimation(
      parent: _controller,
      curve: const Interval(0.28, 0.72, curve: Curves.easeOut),
    );
    _chipsFade = CurvedAnimation(
      parent: _controller,
      curve: const Interval(0.48, 1.0, curve: Curves.easeOut),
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
            padding: const EdgeInsets.fromLTRB(24, 14, 24, 24),
            child: ConstrainedBox(
              constraints: BoxConstraints(
                minHeight: MediaQuery.of(context).size.height -
                    MediaQuery.of(context).padding.vertical -
                    38,
              ),
              child: IntrinsicHeight(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    // Header: brand + Skip
                    Row(
                      children: [
                        const TracevaLogoBadge(size: 38),
                        const SizedBox(width: 10),
                        Text(
                          'Traceva',
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.w800,
                            letterSpacing: -0.3,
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

                    const SizedBox(height: 18),

                    // Simple digital footprint illustration card
                    SlideTransition(
                      position: _cardSlide,
                      child: FadeTransition(
                        opacity: _cardFade,
                        child: _FootprintTrailIllustration(isDark: isDark),
                      ),
                    ),

                    const SizedBox(height: 22),

                    // Step indicator (1 of 3)
                    Center(
                      child: _StepIndicator(
                        activeIndex: widget.stepIndex,
                        total: widget.totalSteps,
                        isDark: isDark,
                      ),
                    ),

                    const SizedBox(height: 18),

                    // Heading + friendly explanation
                    FadeTransition(
                      opacity: _copyFade,
                      child: Column(
                        children: [
                          Text(
                            'STEP ${widget.stepIndex + 1} · KNOW',
                            style: TextStyle(
                              fontSize: 11.5,
                              fontWeight: FontWeight.w800,
                              letterSpacing: 1.4,
                              color: isDark
                                  ? TracevaColors.softLavender
                                  : TracevaColors.primaryPurple,
                            ),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            'What is a digital footprint?',
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              fontSize: 28,
                              fontWeight: FontWeight.w800,
                              letterSpacing: -0.6,
                              height: 1.14,
                              color: inkColor,
                            ),
                          ),
                          const SizedBox(height: 12),
                          Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 4),
                            child: Text(
                              'Every search, post, photo, and tap leaves a quiet trail online. Traceva helps you see it clearly — no jargon, no guesswork.',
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

                    const SizedBox(height: 22),

                    // Two concise takeaway cards
                    FadeTransition(
                      opacity: _chipsFade,
                      child: Column(
                        children: [
                          _TrailTypeCard(
                            icon: Icons.touch_app_rounded,
                            title: 'Active trail',
                            subtitle:
                                'What you choose to share — posts, comments, and profiles.',
                            isDark: isDark,
                          ),
                          const SizedBox(height: 10),
                          _TrailTypeCard(
                            icon: Icons.radar_rounded,
                            title: 'Passive trail',
                            subtitle:
                                'Quiet background details — location, cookies, and device info.',
                            isDark: isDark,
                          ),
                        ],
                      ),
                    ),

                    const Spacer(),
                    const SizedBox(height: 24),

                    // Navigation footer: Back + Next
                    Row(
                      children: [
                        if (widget.onBack != null) ...[
                          InkWell(
                            onTap: widget.onBack,
                            borderRadius: BorderRadius.circular(16),
                            child: Container(
                              width: 52,
                              height: 52,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(16),
                                color: isDark
                                    ? Colors.white.withOpacity(0.08)
                                    : Colors.white.withOpacity(0.82),
                                border: Border.all(
                                  color: isDark
                                      ? TracevaColors.softLavender
                                          .withOpacity(0.20)
                                      : TracevaColors.accentViolet
                                          .withOpacity(0.18),
                                ),
                              ),
                              child: Icon(
                                Icons.arrow_back_rounded,
                                color: inkColor,
                              ),
                            ),
                          ),
                          const SizedBox(width: 12),
                        ],
                        Expanded(
                          child: DecoratedBox(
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
                                  color: TracevaColors.primaryPurple
                                      .withOpacity(0.32),
                                  blurRadius: 18,
                                  offset: const Offset(0, 8),
                                  spreadRadius: -3,
                                ),
                              ],
                            ),
                            child: ElevatedButton(
                              onPressed: widget.onNext,
                              style: ElevatedButton.styleFrom(
                                backgroundColor: Colors.transparent,
                                shadowColor: Colors.transparent,
                                foregroundColor: Colors.white,
                                padding:
                                    const EdgeInsets.symmetric(vertical: 15),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(18),
                                ),
                              ),
                              child: const Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Text(
                                    'Next',
                                    style: TextStyle(
                                      fontSize: 16,
                                      fontWeight: FontWeight.w700,
                                    ),
                                  ),
                                  SizedBox(width: 8),
                                  Icon(Icons.arrow_forward_rounded, size: 19),
                                ],
                              ),
                            ),
                          ),
                        ),
                      ],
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

/// Simple, approachable vector illustration showing a phone emitting dotted
/// trails of tiny footprints toward everyday digital actions.
class _FootprintTrailIllustration extends StatelessWidget {
  const _FootprintTrailIllustration({required this.isDark});

  final bool isDark;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 236,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(30),
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: isDark
              ? [
                  TracevaColors.accentViolet.withOpacity(0.22),
                  TracevaColors.deepPurple.withOpacity(0.42),
                ]
              : [
                  Colors.white.withOpacity(0.95),
                  TracevaColors.mistLavender.withOpacity(0.92),
                ],
        ),
        border: Border.all(
          color: isDark
              ? TracevaColors.softLavender.withOpacity(0.22)
              : TracevaColors.accentViolet.withOpacity(0.20),
          width: 1.4,
        ),
        boxShadow: [
          BoxShadow(
            color: (isDark
                    ? TracevaColors.accentViolet
                    : TracevaColors.primaryPurple)
                .withOpacity(isDark ? 0.22 : 0.14),
            blurRadius: 26,
            offset: const Offset(0, 14),
            spreadRadius: -6,
          ),
        ],
      ),
      child: Stack(
        alignment: Alignment.center,
        children: [
          // Custom-painted dotted trail curves + small purple footprints
          Positioned.fill(
            child: CustomPaint(
              painter: _TrailPathsPainter(isDark: isDark),
            ),
          ),

          // Center stylized phone card
          Container(
            width: 84,
            height: 126,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(20),
              color: isDark ? TracevaColors.darkBgMid : Colors.white,
              border: Border.all(
                color: isDark
                    ? TracevaColors.softLavender.withOpacity(0.42)
                    : TracevaColors.primaryPurple.withOpacity(0.28),
                width: 2.2,
              ),
              boxShadow: [
                BoxShadow(
                  color: TracevaColors.primaryPurple
                      .withOpacity(isDark ? 0.36 : 0.18),
                  blurRadius: 18,
                  offset: const Offset(0, 8),
                ),
              ],
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(
                  width: 24,
                  height: 3.5,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(99),
                    color: (isDark
                            ? TracevaColors.softLavender
                            : TracevaColors.accentViolet)
                        .withOpacity(0.35),
                  ),
                ),
                const SizedBox(height: 12),
                TracevaFootprintLogo(size: 46, isDark: isDark),
                const SizedBox(height: 12),
                Container(
                  width: 34,
                  height: 5,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(99),
                    color: (isDark
                            ? TracevaColors.softLavender
                            : TracevaColors.accentViolet)
                        .withOpacity(0.22),
                  ),
                ),
                const SizedBox(height: 6),
                Container(
                  width: 22,
                  height: 5,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(99),
                    color: (isDark
                            ? TracevaColors.softLavender
                            : TracevaColors.accentViolet)
                        .withOpacity(0.14),
                  ),
                ),
              ],
            ),
          ),

          // Four everyday digital action nodes
          Positioned(
            top: 26,
            left: 28,
            child: _ActionNode(
              icon: Icons.search_rounded,
              label: 'Search',
              isDark: isDark,
            ),
          ),
          Positioned(
            top: 26,
            right: 28,
            child: _ActionNode(
              icon: Icons.location_on_rounded,
              label: 'Location',
              isDark: isDark,
            ),
          ),
          Positioned(
            bottom: 24,
            left: 30,
            child: _ActionNode(
              icon: Icons.photo_camera_rounded,
              label: 'Photos',
              isDark: isDark,
            ),
          ),
          Positioned(
            bottom: 24,
            right: 30,
            child: _ActionNode(
              icon: Icons.chat_bubble_rounded,
              label: 'Posts',
              isDark: isDark,
            ),
          ),
        ],
      ),
    );
  }
}

class _TrailPathsPainter extends CustomPainter {
  const _TrailPathsPainter({required this.isDark});

  final bool isDark;

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final linePaint = Paint()
      ..color = (isDark
              ? TracevaColors.softLavender
              : TracevaColors.accentViolet)
          .withOpacity(isDark ? 0.28 : 0.34)
      ..strokeWidth = 1.8
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round;

    final targets = [
      Offset(58, 52),
      Offset(size.width - 58, 52),
      Offset(60, size.height - 50),
      Offset(size.width - 60, size.height - 50),
    ];

    for (final target in targets) {
      _drawDashedLine(canvas, center, target, linePaint);
    }

    // Soft ambient halo circles behind phone
    final ringPaint = Paint()
      ..color = (isDark
              ? TracevaColors.softLavender
              : TracevaColors.accentViolet)
          .withOpacity(isDark ? 0.14 : 0.16)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.2;

    canvas.drawCircle(center, 74, ringPaint);
    canvas.drawCircle(center, 102, ringPaint);

    // Small stepping dots along the diagonals (footprint motif)
    final dotPaint = Paint()
      ..color = (isDark
              ? TracevaColors.softLavender
              : TracevaColors.primaryPurple)
          .withOpacity(isDark ? 0.55 : 0.45)
      ..style = PaintingStyle.fill;

    for (final target in targets) {
      for (final t in [0.56, 0.72]) {
        final p = Offset.lerp(center, target, t)!;
        final angle = math.atan2(target.dy - center.dy, target.dx - center.dx);
        canvas.save();
        canvas.translate(p.dx, p.dy);
        canvas.rotate(angle);
        canvas.drawOval(
          Rect.fromCenter(center: Offset.zero, width: 7.5, height: 4.6),
          dotPaint,
        );
        canvas.restore();
      }
    }
  }

  void _drawDashedLine(Canvas canvas, Offset a, Offset b, Paint paint) {
    final total = (b - a).distance;
    const dash = 5.0;
    const gap = 6.0;
    var dist = 0.0;
    while (dist < total) {
      final start = Offset.lerp(a, b, dist / total)!;
      final end = Offset.lerp(a, b, math.min(dist + dash, total) / total)!;
      canvas.drawLine(start, end, paint);
      dist += dash + gap;
    }
  }

  @override
  bool shouldRepaint(covariant _TrailPathsPainter oldDelegate) {
    return oldDelegate.isDark != isDark;
  }
}

class _ActionNode extends StatelessWidget {
  const _ActionNode({
    required this.icon,
    required this.label,
    required this.isDark,
  });

  final IconData icon;
  final String label;
  final bool isDark;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 44,
          height: 44,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: isDark ? TracevaColors.darkBgMid : Colors.white,
            border: Border.all(
              color: isDark
                  ? TracevaColors.softLavender.withOpacity(0.26)
                  : TracevaColors.accentViolet.withOpacity(0.22),
              width: 1.4,
            ),
            boxShadow: [
              BoxShadow(
                color: TracevaColors.primaryPurple
                    .withOpacity(isDark ? 0.28 : 0.12),
                blurRadius: 12,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: Icon(
            icon,
            size: 20,
            color: isDark
                ? TracevaColors.softLavender
                : TracevaColors.primaryPurple,
          ),
        ),
        const SizedBox(height: 5),
        Text(
          label,
          style: TextStyle(
            fontSize: 11,
            fontWeight: FontWeight.w700,
            color: isDark ? TracevaColors.darkInk : TracevaColors.lightInk,
          ),
        ),
      ],
    );
  }
}

class _StepIndicator extends StatelessWidget {
  const _StepIndicator({
    required this.activeIndex,
    required this.total,
    required this.isDark,
  });

  final int activeIndex;
  final int total;
  final bool isDark;

  @override
  Widget build(BuildContext context) {
    final activeColor = isDark
        ? TracevaColors.softLavender
        : TracevaColors.primaryPurple;

    return Row(
      mainAxisSize: MainAxisSize.min,
      children: List.generate(total, (index) {
        final isActive = index == activeIndex;
        return AnimatedContainer(
          duration: const Duration(milliseconds: 240),
          margin: const EdgeInsets.symmetric(horizontal: 4),
          width: isActive ? 26 : 8,
          height: 8,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(99),
            color: isActive
                ? activeColor
                : activeColor.withOpacity(isDark ? 0.28 : 0.22),
          ),
        );
      }),
    );
  }
}

class _TrailTypeCard extends StatelessWidget {
  const _TrailTypeCard({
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
            : Colors.white.withOpacity(0.82),
        border: Border.all(
          color: isDark
              ? TracevaColors.softLavender.withOpacity(0.14)
              : TracevaColors.accentViolet.withOpacity(0.14),
        ),
      ),
      child: Row(
        children: [
          Container(
            width: 38,
            height: 38,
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
              size: 19,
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
                    fontSize: 14.5,
                    fontWeight: FontWeight.w700,
                    color: inkColor,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  subtitle,
                  style: TextStyle(
                    fontSize: 12.8,
                    color: mutedInk,
                    height: 1.32,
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
