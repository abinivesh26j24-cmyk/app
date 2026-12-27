import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../theme/traceva_theme.dart';
import '../widgets/traceva_footprint_logo.dart';

/// Onboarding Step 2: Explains how personal data is collected online with a
/// simple visual flow and clear, approachable examples.
class OnboardingDataCollectionScreen extends StatefulWidget {
  const OnboardingDataCollectionScreen({
    super.key,
    this.onNext,
    this.onBack,
    this.onSkip,
    this.stepIndex = 1,
    this.totalSteps = 3,
  });

  final VoidCallback? onNext;
  final VoidCallback? onBack;
  final VoidCallback? onSkip;
  final int stepIndex;
  final int totalSteps;

  @override
  State<OnboardingDataCollectionScreen> createState() =>
      _OnboardingDataCollectionScreenState();
}

class _OnboardingDataCollectionScreenState
    extends State<OnboardingDataCollectionScreen>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final Animation<double> _cardFade;
  late final Animation<Offset> _cardSlide;
  late final Animation<double> _copyFade;
  late final Animation<double> _listFade;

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
      curve: const Interval(0.26, 0.70, curve: Curves.easeOut),
    );
    _listFade = CurvedAnimation(
      parent: _controller,
      curve: const Interval(0.46, 1.0, curve: Curves.easeOut),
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

                    // Simple data collection flow illustration
                    SlideTransition(
                      position: _cardSlide,
                      child: FadeTransition(
                        opacity: _cardFade,
                        child: _DataCollectionIllustration(isDark: isDark),
                      ),
                    ),

                    const SizedBox(height: 22),

                    // Step indicator (2 of 3)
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
                            'STEP ${widget.stepIndex + 1} · CONTROL',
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
                            'How your data is collected',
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
                              'Apps, websites, and trackers quietly gather small clues every day — and piece them together to learn your habits.',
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

                    const SizedBox(height: 20),

                    // Three everyday collection sources
                    FadeTransition(
                      opacity: _listFade,
                      child: Column(
                        children: [
                          _CollectionSourceCard(
                            icon: Icons.cookie_rounded,
                            title: 'Cookies & trackers',
                            subtitle:
                                'Follow which sites you visit and what catches your eye.',
                            isDark: isDark,
                          ),
                          const SizedBox(height: 10),
                          _CollectionSourceCard(
                            icon: Icons.lock_open_rounded,
                            title: 'App permissions',
                            subtitle:
                                'Access to location, mic, contacts, or photos you allow once.',
                            isDark: isDark,
                          ),
                          const SizedBox(height: 10),
                          _CollectionSourceCard(
                            icon: Icons.assignment_ind_rounded,
                            title: 'Accounts & forms',
                            subtitle:
                                'Emails, sign-ups, and saved details linked across services.',
                            isDark: isDark,
                          ),
                        ],
                      ),
                    ),

                    const Spacer(),
                    const SizedBox(height: 24),

                    // Footer: Back + Next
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

/// Simple visual funnel showing everyday online sources streaming small clues
/// down into one combined personal data profile card.
class _DataCollectionIllustration extends StatelessWidget {
  const _DataCollectionIllustration({required this.isDark});

  final bool isDark;

  @override
  Widget build(BuildContext context) {
    final surface = isDark ? TracevaColors.darkBgMid : Colors.white;
    final primary =
        isDark ? TracevaColors.softLavender : TracevaColors.primaryPurple;

    return Container(
      height: 224,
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
          Positioned.fill(
            child: CustomPaint(
              painter: _FunnelFlowPainter(isDark: isDark),
            ),
          ),

          // Top row: 3 everyday sources
          Positioned(
            top: 26,
            left: 28,
            right: 28,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                _SourceBubble(
                  icon: Icons.public_rounded,
                  label: 'Sites',
                  isDark: isDark,
                ),
                _SourceBubble(
                  icon: Icons.apps_rounded,
                  label: 'Apps',
                  isDark: isDark,
                ),
                _SourceBubble(
                  icon: Icons.shopping_bag_rounded,
                  label: 'Shops',
                  isDark: isDark,
                ),
              ],
            ),
          ),

          // Bottom center: combined Data Profile card
          Positioned(
            bottom: 22,
            child: Container(
              width: 196,
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(18),
                color: surface,
                border: Border.all(
                  color: primary.withOpacity(isDark ? 0.36 : 0.24),
                  width: 1.6,
                ),
                boxShadow: [
                  BoxShadow(
                    color: TracevaColors.primaryPurple
                        .withOpacity(isDark ? 0.36 : 0.16),
                    blurRadius: 18,
                    offset: const Offset(0, 8),
                  ),
                ],
              ),
              child: Row(
                children: [
                  Container(
                    width: 38,
                    height: 38,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(12),
                      gradient: const LinearGradient(
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                        colors: [
                          TracevaColors.vividPurple,
                          TracevaColors.deepPurple,
                        ],
                      ),
                    ),
                    child: const Icon(
                      Icons.folder_shared_rounded,
                      size: 20,
                      color: Colors.white,
                    ),
                  ),
                  const SizedBox(width: 11),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          'Your Data Profile',
                          style: TextStyle(
                            fontSize: 12.5,
                            fontWeight: FontWeight.w800,
                            color: isDark
                                ? TracevaColors.darkInk
                                : TracevaColors.lightInk,
                          ),
                        ),
                        const SizedBox(height: 6),
                        Row(
                          children: [
                            _MiniBar(width: 48, opacity: 0.55, color: primary),
                            const SizedBox(width: 5),
                            _MiniBar(width: 28, opacity: 0.32, color: primary),
                          ],
                        ),
                        const SizedBox(height: 4),
                        _MiniBar(width: 66, opacity: 0.22, color: primary),
                      ],
                    ),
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

class _MiniBar extends StatelessWidget {
  const _MiniBar({
    required this.width,
    required this.opacity,
    required this.color,
  });

  final double width;
  final double opacity;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: width,
      height: 5,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(99),
        color: color.withOpacity(opacity),
      ),
    );
  }
}

class _SourceBubble extends StatelessWidget {
  const _SourceBubble({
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
          width: 46,
          height: 46,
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
            size: 21,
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

class _FunnelFlowPainter extends CustomPainter {
  const _FunnelFlowPainter({required this.isDark});

  final bool isDark;

  @override
  void paint(Canvas canvas, Size size) {
    final linePaint = Paint()
      ..color = (isDark
              ? TracevaColors.softLavender
              : TracevaColors.accentViolet)
          .withOpacity(isDark ? 0.30 : 0.36)
      ..strokeWidth = 1.8
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round;

    final target = Offset(size.width / 2, size.height - 84);
    final starts = [
      Offset(51, 88),
      Offset(size.width / 2, 88),
      Offset(size.width - 51, 88),
    ];

    final dotPaint = Paint()
      ..color = (isDark
              ? TracevaColors.softLavender
              : TracevaColors.primaryPurple)
          .withOpacity(isDark ? 0.62 : 0.52)
      ..style = PaintingStyle.fill;

    for (final start in starts) {
      _drawDashedLine(canvas, start, target, linePaint);
      for (final t in [0.36, 0.66]) {
        final p = Offset.lerp(start, target, t)!;
        canvas.drawCircle(p, 3.6, dotPaint);
      }
    }
  }

  void _drawDashedLine(Canvas canvas, Offset a, Offset b, Paint paint) {
    final total = (b - a).distance;
    const dash = 5.0;
    const gap = 5.5;
    var dist = 0.0;
    while (dist < total) {
      final start = Offset.lerp(a, b, dist / total)!;
      final end = Offset.lerp(a, b, math.min(dist + dash, total) / total)!;
      canvas.drawLine(start, end, paint);
      dist += dash + gap;
    }
  }

  @override
  bool shouldRepaint(covariant _FunnelFlowPainter oldDelegate) {
    return oldDelegate.isDark != isDark;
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

class _CollectionSourceCard extends StatelessWidget {
  const _CollectionSourceCard({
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
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 11),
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
