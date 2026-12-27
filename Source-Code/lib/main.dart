import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'screens/home_dashboard_screen.dart';
import 'screens/login_screen.dart';
import 'screens/onboarding_data_collection_screen.dart';
import 'screens/onboarding_footprints_screen.dart';
import 'screens/registration_screen.dart';
import 'screens/splash_screen.dart';
import 'screens/welcome_screen.dart';
import 'theme/traceva_theme.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  SystemChrome.setSystemUIOverlayStyle(
    const SystemUiOverlayStyle(
      statusBarColor: Colors.transparent,
      systemNavigationBarColor: Colors.transparent,
    ),
  );
  runApp(const TracevaApp());
}

class TracevaApp extends StatelessWidget {
  const TracevaApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Traceva',
      debugShowCheckedModeBanner: false,
      theme: TracevaTheme.light,
      darkTheme: TracevaTheme.dark,
      themeMode: ThemeMode.system,
      home: const _SplashEntry(),
    );
  }
}

class _SplashEntry extends StatelessWidget {
  const _SplashEntry();

  void _openWelcome(BuildContext context) {
    Navigator.of(context).pushReplacement(
      PageRouteBuilder<void>(
        transitionDuration: const Duration(milliseconds: 500),
        pageBuilder: (_, __, ___) => const _WelcomeEntry(),
        transitionsBuilder: (_, animation, __, child) {
          return FadeTransition(opacity: animation, child: child);
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return SplashScreen(
      onFinished: () => _openWelcome(context),
    );
  }
}

class _WelcomeEntry extends StatelessWidget {
  const _WelcomeEntry();

  void _openOnboarding1(BuildContext context) {
    Navigator.of(context).pushReplacement(
      PageRouteBuilder<void>(
        transitionDuration: const Duration(milliseconds: 420),
        pageBuilder: (_, __, ___) => const _Onboarding1Entry(),
        transitionsBuilder: (_, animation, __, child) {
          return FadeTransition(opacity: animation, child: child);
        },
      ),
    );
  }

  void _openLogin(BuildContext context) {
    Navigator.of(context).pushReplacement(
      PageRouteBuilder<void>(
        transitionDuration: const Duration(milliseconds: 400),
        pageBuilder: (_, __, ___) => const _LoginEntry(),
        transitionsBuilder: (_, animation, __, child) {
          return FadeTransition(opacity: animation, child: child);
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return WelcomeScreen(
      onGetStarted: () => _openOnboarding1(context),
      onSignIn: () => _openLogin(context),
      onSkip: () => _openLogin(context),
    );
  }
}

class _Onboarding1Entry extends StatelessWidget {
  const _Onboarding1Entry();

  void _openWelcome(BuildContext context) {
    Navigator.of(context).pushReplacement(
      PageRouteBuilder<void>(
        transitionDuration: const Duration(milliseconds: 360),
        pageBuilder: (_, __, ___) => const _WelcomeEntry(),
        transitionsBuilder: (_, animation, __, child) {
          return FadeTransition(opacity: animation, child: child);
        },
      ),
    );
  }

  void _openOnboarding2(BuildContext context) {
    Navigator.of(context).pushReplacement(
      PageRouteBuilder<void>(
        transitionDuration: const Duration(milliseconds: 400),
        pageBuilder: (_, __, ___) => const _Onboarding2Entry(),
        transitionsBuilder: (_, animation, __, child) {
          return FadeTransition(opacity: animation, child: child);
        },
      ),
    );
  }

  void _openHome(BuildContext context) {
    Navigator.of(context).pushReplacement(
      PageRouteBuilder<void>(
        transitionDuration: const Duration(milliseconds: 400),
        pageBuilder: (_, __, ___) => const _HomePlaceholderScreen(),
        transitionsBuilder: (_, animation, __, child) {
          return FadeTransition(opacity: animation, child: child);
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return OnboardingFootprintsScreen(
      onBack: () => _openWelcome(context),
      onNext: () => _openOnboarding2(context),
      onSkip: () => _openHome(context),
    );
  }
}

class _Onboarding2Entry extends StatelessWidget {
  const _Onboarding2Entry();

  void _openOnboarding1(BuildContext context) {
    Navigator.of(context).pushReplacement(
      PageRouteBuilder<void>(
        transitionDuration: const Duration(milliseconds: 360),
        pageBuilder: (_, __, ___) => const _Onboarding1Entry(),
        transitionsBuilder: (_, animation, __, child) {
          return FadeTransition(opacity: animation, child: child);
        },
      ),
    );
  }

  void _openRegistration(BuildContext context) {
    Navigator.of(context).pushReplacement(
      PageRouteBuilder<void>(
        transitionDuration: const Duration(milliseconds: 400),
        pageBuilder: (_, __, ___) => const _RegistrationEntry(),
        transitionsBuilder: (_, animation, __, child) {
          return FadeTransition(opacity: animation, child: child);
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return OnboardingDataCollectionScreen(
      onBack: () => _openOnboarding1(context),
      onNext: () => _openRegistration(context),
      onSkip: () => _openRegistration(context),
    );
  }
}

class _RegistrationEntry extends StatelessWidget {
  const _RegistrationEntry();

  void _openOnboarding2(BuildContext context) {
    Navigator.of(context).pushReplacement(
      PageRouteBuilder<void>(
        transitionDuration: const Duration(milliseconds: 360),
        pageBuilder: (_, __, ___) => const _Onboarding2Entry(),
        transitionsBuilder: (_, animation, __, child) {
          return FadeTransition(opacity: animation, child: child);
        },
      ),
    );
  }

  void _openLogin(BuildContext context) {
    Navigator.of(context).pushReplacement(
      PageRouteBuilder<void>(
        transitionDuration: const Duration(milliseconds: 400),
        pageBuilder: (_, __, ___) => const _LoginEntry(),
        transitionsBuilder: (_, animation, __, child) {
          return FadeTransition(opacity: animation, child: child);
        },
      ),
    );
  }

  void _openHome(BuildContext context, {String? userName}) {
    Navigator.of(context).pushReplacement(
      PageRouteBuilder<void>(
        transitionDuration: const Duration(milliseconds: 420),
        pageBuilder: (_, __, ___) => HomeDashboardScreen(userName: userName),
        transitionsBuilder: (_, animation, __, child) {
          return FadeTransition(opacity: animation, child: child);
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return RegistrationScreen(
      onBack: () => _openOnboarding2(context),
      onSignIn: () => _openLogin(context),
      onRegistered: ({required String name, required String email}) {
        _openHome(context, userName: name);
      },
    );
  }
}

class _LoginEntry extends StatelessWidget {
  const _LoginEntry();

  void _openWelcome(BuildContext context) {
    Navigator.of(context).pushReplacement(
      PageRouteBuilder<void>(
        transitionDuration: const Duration(milliseconds: 360),
        pageBuilder: (_, __, ___) => const _WelcomeEntry(),
        transitionsBuilder: (_, animation, __, child) {
          return FadeTransition(opacity: animation, child: child);
        },
      ),
    );
  }

  void _openRegistration(BuildContext context) {
    Navigator.of(context).pushReplacement(
      PageRouteBuilder<void>(
        transitionDuration: const Duration(milliseconds: 360),
        pageBuilder: (_, __, ___) => const _RegistrationEntry(),
        transitionsBuilder: (_, animation, __, child) {
          return FadeTransition(opacity: animation, child: child);
        },
      ),
    );
  }

  void _openHome(BuildContext context, {String? userName}) {
    Navigator.of(context).pushReplacement(
      PageRouteBuilder<void>(
        transitionDuration: const Duration(milliseconds: 420),
        pageBuilder: (_, __, ___) => HomeDashboardScreen(userName: userName),
        transitionsBuilder: (_, animation, __, child) {
          return FadeTransition(opacity: animation, child: child);
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return LoginScreen(
      onBack: () => _openWelcome(context),
      onCreateAccount: () => _openRegistration(context),
      onLoggedIn: ({required String email, required bool rememberMe}) {
        _openHome(context, userName: email.split('@').first);
      },
    );
  }
}
