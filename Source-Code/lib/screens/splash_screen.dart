import 'package:flutter/material.dart';

import '../theme/traceva_theme.dart';
import '../widgets/traceva_footprint_logo.dart';

/// Modern animated splash screen for Traceva featuring the purple footprint logo.
class SplashScreen extends StatefulWidget {
  const SplashScreen({
    super.key,
    this.onFinished,
    this.holdDuration = const Duration(milliseconds: 2800),
    this.appVersion = 'v1.0.0',
  });

  /// Invoked after the intro animation and hold duration complete.
  final VoidCallback? onFinished;

  /// Total time the splash screen stays visible before calling [onFinished].
  final Duration holdDuration;

  /// Version label anchored subtly at the bottom.
  final String appVersion;

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with TickerProviderStateMixin {
  late final AnimationController _introController;
  late final AnimationController _pulseController;

  late final Animation<double> _badgeScale;
  late final Animation<double> _badgeOpacity;
  late final Animation<double> _leftFootprint;
  late final Animation<double> _rightFootprint;
  late final Animation<double> _wordmarkOpacity;
  late final Animation<Offset> _wordmarkSlide;
  late final Animation<double> _taglineOpacity;
  late final Animation<double> _loaderOpacity;

  bool _didTriggerFinish = false;

  @override
  void initState() {
    super.initState();

    _introController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1600),
    );

    _pulseController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 2400),
    )..repeat();

    _badgeScale = Tween<double>(begin: 0.72, end: 1.0).animate(
      CurvedAnimation(
        parent: _introController,
        curve: const Interval(0.0, 0.45, curve: Curves.easeOutBack),
      ),
    );

    _badgeOpacity = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(
        parent: _introController,
        curve: const Interval(0.0, 0.28, curve: Curves.easeOut),
      ),
    );

    _leftFootprint = CurvedAnimation(
      parent: _introController,
      curve: const Interval(0.20, 0.56, curve: Curves.easeOutCubic),
    );

    _rightFootprint = CurvedAnimation(
      parent: _introController,
      curve: const Interval(0.36, 0.72, curve: Curves.easeOutCubic),
    );

    _wordmarkOpacity = CurvedAnimation(
      parent: _introController,
      curve: const Interval(0.46, 0.80, curve: Curves.easeOut),
    );

    _wordmarkSlide =
        Tween<Offset>(begin: const Offset(0, 0.35), end: Offset.zero).animate(
      CurvedAnimation(
        parent: _introController,
        curve: const Interval(0.46, 0.82, curve: Curves.easeOutCubic),
      ),
    );

    _taglineOpacity = CurvedAnimation(
      parent: _introController,
      curve: const Interval(0.62, 0.94, curve: Curves.easeOut),
    );

    _loaderOpacity = CurvedAnimation(
      parent: _introController,
      curve: const Interval(0.70, 1.0, curve: Curves.easeOut),
    );

    _introController.forward();

    if (widget.onFinished != null) {
      Future<void>.delayed(widget.holdDuration, () {
        if (mounted && !_didTriggerFinish) {
          _didTriggerFinish = true;
          widget.onFinished!();
        }
      });
    }
  }

  @override
  void dispose() {
    _introController.dispose();
    _pulseController.dispose();
    super.dispose();
  }

  void _replayIntro() {
    _introController
      ..reset()
      ..forward();
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final inkColor = isDark ? TracevaColors.darkInk : TracevaColors.lightInk;
    final mutedInk =
        isDark ? TracevaColors.darkMutedInk : TracevaColors.lightMutedInk;

    return Scaffold(
      body: GestureDetector(
        onTap: _replayIntro,
        behavior: HitTestBehavior.opaque,
        child: Container(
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
          child: Stack(
            alignment: Alignment.center,
            children: [
              // Ambient top-right violet glow orb
              Positioned(
                top: -90,
                right: -70,
                child: _AmbientGlowOrb(
                  size: 280,
                  color: TracevaColors.accentViolet
                      .withOpacity(isDark ? 0.24 : 0.16),
                ),
              ),
              // Ambient bottom-left deep purple glow orb
              Positioned(
                bottom: -110,
                left: -80,
                child: _AmbientGlowOrb(
                  size: 300,
                  color: TracevaColors.primaryPurple
                      .withOpacity(isDark ? 0.28 : 0.14),
                ),
              ),
              // Soft center spotlight behind logo
              _AmbientGlowOrb(
                size: 240,
                color: (isDark
                        ? TracevaColors.accentViolet
                        : TracevaColors.softLavender)
                    .withOpacity(isDark ? 0.18 : 0.34),
              ),

              // Main centered brand composition
              SafeArea(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 32),
                  child: Column(
                    children: [
                      const Spacer(flex: 3),

                      // Radiating trace rings + glass badge + purple footprint logo
                      AnimatedBuilder(
                        animation:
                            Listenable.merge([_introController, _pulseController]),
                        builder: (context, child) {
                          return SizedBox(
                            width: 220,
                            height: 220,
                            child: Stack(
                              alignment: Alignment.center,
                              children: [
                                _TracePulseRing(
                                  progress: _pulseController.value,
                                  isDark: isDark,
                                ),
                                _TracePulseRing(
                                  progress: (_pulseController.value + 0.5) % 1.0,
                                  isDark: isDark,
                                ),
                                Opacity(
                                  opacity: _badgeOpacity.value,
                                  child: Transform.scale(
                                    scale: _badgeScale.value,
                                    child: TracevaLogoBadge(
                                      size: 118,
                                      leftStepProgress: _leftFootprint.value,
                                      rightStepProgress: _rightFootprint.value,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          );
                        },
                      ),

                      const SizedBox(height: 18),

                      // Wordmark
                      SlideTransition(
                        position: _wordmarkSlide,
                        child: FadeTransition(
                          opacity: _wordmarkOpacity,
                          child: ShaderMask(
                            blendMode: BlendMode.srcIn,
                            shaderCallback: (bounds) => LinearGradient(
                              begin: Alignment.topLeft,
                              end: Alignment.bottomRight,
                              colors: isDark
                                  ? const [
                                      Color(0xFFFFFFFF),
                                      TracevaColors.softLavender,
                                    ]
                                  : [
                                      inkColor,
                                      TracevaColors.deepPurple,
                                    ],
                            ).createShader(bounds),
                            child: const Text(
                              'Traceva',
                              style: TextStyle(
                                fontSize: 42,
                                fontWeight: FontWeight.w800,
                                letterSpacing: -0.8,
                                height: 1.05,
                              ),
                            ),
                          ),
                        ),
                      ),

                      const SizedBox(height: 10),

                      // Tagline
                      FadeTransition(
                        opacity: _taglineOpacity,
                        child: Text(
                          'Every step, traced.',
                          style: TextStyle(
                            fontSize: 15,
                            fontWeight: FontWeight.w500,
                            letterSpacing: 0.4,
                            color: mutedInk,
                          ),
                        ),
                      ),

                      const Spacer(flex: 3),

                      // Minimal animated step-progress indicator + version
                      FadeTransition(
                        opacity: _loaderOpacity,
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            AnimatedBuilder(
                              animation: _pulseController,
                              builder: (context, _) {
                                return _SteppingDotsIndicator(
                                  progress: _pulseController.value,
                                  isDark: isDark,
                                );
                              },
                            ),
                            const SizedBox(height: 18),
                            Text(
                              widget.appVersion,
                              style: TextStyle(
                                fontSize: 12,
                                fontWeight: FontWeight.w600,
                                letterSpacing: 1.2,
                                color: mutedInk.withOpacity(0.7),
                              ),
                            ),
                            const SizedBox(height: 20),
                          ],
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
    );
  }
}

class _AmbientGlowOrb extends StatelessWidget {
  const _AmbientGlowOrb({required this.size, required this.color});

  final double size;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return IgnorePointer(
      child: Container(
        width: size,
        height: size,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          gradient: RadialGradient(
            colors: [color, color.withOpacity(0)],
          ),
        ),
      ),
    );
  }
}

class _TracePulseRing extends StatelessWidget {
  const _TracePulseRing({required this.progress, required this.isDark});

  final double progress;
  final bool isDark;

  @override
  Widget build(BuildContext context) {
    final eased = Curves.easeOut.transform(progress);
    final size = 112 + (108 * eased);
    final opacity = (1.0 - eased) * (isDark ? 0.34 : 0.28);

    return IgnorePointer(
      child: Container(
        width: size,
        height: size,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          border: Border.all(
            color: (isDark
                    ? TracevaColors.softLavender
                    : TracevaColors.accentViolet)
                .withOpacity(opacity),
            width: 1.5,
          ),
        ),
      ),
    );
  }
}

class _SteppingDotsIndicator extends StatelessWidget {
  const _SteppingDotsIndicator({
    required this.progress,
    required this.isDark,
  });

  final double progress;
  final bool isDark;

  @override
  Widget build(BuildContext context) {
    const dotCount = 3;
    final activeBase = isDark
        ? TracevaColors.softLavender
        : TracevaColors.primaryPurple;

    return Row(
      mainAxisSize: MainAxisSize.min,
      children: List.generate(dotCount, (index) {
        final phase = (progress - index * 0.22) % 1.0;
        final wave = phase < 0.4 ? (1.0 - (phase - 0.2).abs() / 0.2) : 0.0;
        final active = wave.clamp(0.0, 1.0);

        return AnimatedContainer(
          duration: const Duration(milliseconds: 80),
          margin: const EdgeInsets.symmetric(horizontal: 4),
          width: 7 + (11 * active),
          height: 7,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(99),
            color: activeBase.withOpacity(0.28 + 0.72 * active),
          ),
        );
      }),
    );
  }
}
