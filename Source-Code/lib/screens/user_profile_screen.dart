import 'package:flutter/material.dart';

import '../data/progress_tracker_store.dart';
import '../data/saved_articles_store.dart';
import '../data/user_settings_store.dart';
import '../theme/traceva_theme.dart';
import '../widgets/traceva_footprint_logo.dart';
import 'help_support_screen.dart';
import 'progress_tracking_screen.dart';
import 'saved_articles_screen.dart';

/// User Profile screen combining account identity, live progress summary,
/// and interactive app/privacy settings.
class UserProfileScreen extends StatefulWidget {
  const UserProfileScreen({
    super.key,
    this.onSignOut,
  });

  final VoidCallback? onSignOut;

  @override
  State<UserProfileScreen> createState() => _UserProfileScreenState();
}

class _UserProfileScreenState extends State<UserProfileScreen> {
  final UserSettingsStore _settings = UserSettingsStore.instance;
  final ProgressTrackerStore _progress = ProgressTrackerStore.instance;
  final SavedArticlesStore _saved = SavedArticlesStore.instance;

  @override
  void initState() {
    super.initState();
    _settings.addListener(_onChanged);
    _progress.addListener(_onChanged);
    _saved.addListener(_onChanged);
  }

  @override
  void dispose() {
    _settings.removeListener(_onChanged);
    _progress.removeListener(_onChanged);
    _saved.removeListener(_onChanged);
    super.dispose();
  }

  void _onChanged() {
    if (mounted) setState(() {});
  }

  void _openEditProfileSheet() {
    final nameController = TextEditingController(text: _settings.displayName);
    final emailController = TextEditingController(text: _settings.email);

    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) {
        final isDark = Theme.of(context).brightness == Brightness.dark;
        final inkColor =
            isDark ? TracevaColors.darkInk : TracevaColors.lightInk;
        final mutedInk =
            isDark ? TracevaColors.darkMutedInk : TracevaColors.lightMutedInk;

        return Padding(
          padding: EdgeInsets.only(
            bottom: MediaQuery.of(context).viewInsets.bottom,
          ),
          child: Container(
            padding: const EdgeInsets.fromLTRB(22, 12, 22, 26),
            decoration: BoxDecoration(
              borderRadius:
                  const BorderRadius.vertical(top: Radius.circular(28)),
              color: isDark ? TracevaColors.darkBgMid : Colors.white,
              border: Border.all(
                color: TracevaColors.accentViolet.withOpacity(0.18),
              ),
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Center(
                  child: Container(
                    width: 40,
                    height: 4,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(99),
                      color: mutedInk.withOpacity(0.35),
                    ),
                  ),
                ),
                const SizedBox(height: 16),
                Text(
                  'Edit Profile',
                  style: TextStyle(
                    fontSize: 18.5,
                    fontWeight: FontWeight.w800,
                    color: inkColor,
                  ),
                ),
                const SizedBox(height: 14),
                TextField(
                  controller: nameController,
                  style: TextStyle(color: inkColor),
                  decoration: InputDecoration(
                    labelText: 'Full name',
                    filled: true,
                    fillColor: isDark
                        ? TracevaColors.darkBgTop.withOpacity(0.6)
                        : TracevaColors.lightBgTop,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(14),
                    ),
                  ),
                ),
                const SizedBox(height: 10),
                TextField(
                  controller: emailController,
                  keyboardType: TextInputType.emailAddress,
                  style: TextStyle(color: inkColor),
                  decoration: InputDecoration(
                    labelText: 'Email address',
                    filled: true,
                    fillColor: isDark
                        ? TracevaColors.darkBgTop.withOpacity(0.6)
                        : TracevaColors.lightBgTop,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(14),
                    ),
                  ),
                ),
                const SizedBox(height: 16),
                DecoratedBox(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(16),
                    gradient: const LinearGradient(
                      colors: [
                        TracevaColors.vividPurple,
                        TracevaColors.primaryPurple,
                        TracevaColors.deepPurple,
                      ],
                    ),
                  ),
                  child: ElevatedButton(
                    onPressed: () {
                      _settings.updateProfile(
                        displayName: nameController.text,
                        email: emailController.text,
                      );
                      Navigator.of(context).pop();
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.transparent,
                      shadowColor: Colors.transparent,
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(vertical: 14),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16),
                      ),
                    ),
                    child: const Text(
                      'Save Changes',
                      style: TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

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
                        'Profile',
                        style: TextStyle(
                          fontSize: 19,
                          fontWeight: FontWeight.w800,
                          letterSpacing: -0.3,
                          color: inkColor,
                        ),
                      ),
                    ),
                    IconButton(
                      tooltip: 'Edit profile',
                      onPressed: _openEditProfileSheet,
                      icon: Icon(Icons.edit_outlined, color: accentColor),
                    ),
                  ],
                ),

                const SizedBox(height: 16),

                // User identity hero card
                Container(
                  padding: const EdgeInsets.all(18),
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
                  child: Row(
                    children: [
                      Container(
                        width: 62,
                        height: 62,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: Colors.white.withOpacity(0.18),
                          border: Border.all(
                            color: Colors.white.withOpacity(0.38),
                            width: 1.8,
                          ),
                        ),
                        child: Center(
                          child: Text(
                            _settings.initials,
                            style: const TextStyle(
                              fontSize: 21,
                              fontWeight: FontWeight.w800,
                              color: Colors.white,
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(width: 14),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              _settings.displayName,
                              overflow: TextOverflow.ellipsis,
                              style: const TextStyle(
                                fontSize: 19,
                                fontWeight: FontWeight.w800,
                                color: Colors.white,
                              ),
                            ),
                            const SizedBox(height: 2),
                            Text(
                              _settings.email,
                              overflow: TextOverflow.ellipsis,
                              style: TextStyle(
                                fontSize: 12.8,
                                color: Colors.white.withOpacity(0.86),
                              ),
                            ),
                            const SizedBox(height: 8),
                            Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 10,
                                vertical: 4,
                              ),
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(99),
                                color: Colors.white.withOpacity(0.18),
                              ),
                              child: Text(
                                '${_progress.overallPercent}% Privacy Progress',
                                style: const TextStyle(
                                  fontSize: 11,
                                  fontWeight: FontWeight.w700,
                                  color: Colors.white,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      const TracevaFootprintLogo(size: 38, isDark: true),
                    ],
                  ),
                ),

                const SizedBox(height: 20),

                // Progress summary header
                Row(
                  children: [
                    Text(
                      'Your Progress',
                      style: TextStyle(
                        fontSize: 17,
                        fontWeight: FontWeight.w800,
                        letterSpacing: -0.3,
                        color: inkColor,
                      ),
                    ),
                    const Spacer(),
                    TextButton(
                      onPressed: () {
                        Navigator.of(context).push(
                          MaterialPageRoute<void>(
                            builder: (_) => const ProgressTrackingScreen(),
                          ),
                        );
                      },
                      child: Text(
                        'View details →',
                        style: TextStyle(
                          fontSize: 12.5,
                          fontWeight: FontWeight.w700,
                          color: accentColor,
                        ),
                      ),
                    ),
                  ],
                ),

                // 2x2 progress grid
                Row(
                  children: [
                    Expanded(
                      child: _MiniStatCard(
                        icon: Icons.menu_book_rounded,
                        label: 'Lessons',
                        value:
                            '${_progress.completedLessonsCount}/${_progress.totalLessonsCount}',
                        color: accentColor,
                        isDark: isDark,
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: _MiniStatCard(
                        icon: Icons.quiz_rounded,
                        label: 'Quizzes',
                        value: '${_progress.quizzesCompletedCount} done',
                        color: const Color(0xFFF59E0B),
                        isDark: isDark,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 10),
                Row(
                  children: [
                    Expanded(
                      child: _MiniStatCard(
                        icon: Icons.check_circle_rounded,
                        label: 'Checklist',
                        value:
                            '${_progress.completedTasksCount}/${_progress.totalTasksCount}',
                        color: const Color(0xFF10B981),
                        isDark: isDark,
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: _MiniStatCard(
                        icon: Icons.bookmark_rounded,
                        label: 'Saved Articles',
                        value: '${_saved.savedCount} saved',
                        color: TracevaColors.vividPurple,
                        isDark: isDark,
                        onTap: () {
                          Navigator.of(context).push(
                            MaterialPageRoute<void>(
                              builder: (_) => const SavedArticlesScreen(),
                            ),
                          );
                        },
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 22),

                // Settings section
                Text(
                  'Settings',
                  style: TextStyle(
                    fontSize: 17,
                    fontWeight: FontWeight.w800,
                    letterSpacing: -0.3,
                    color: inkColor,
                  ),
                ),
                const SizedBox(height: 10),

                // Appearance theme selector
                Container(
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
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Icon(
                            Icons.palette_outlined,
                            size: 19,
                            color: accentColor,
                          ),
                          const SizedBox(width: 8),
                          Text(
                            'Appearance',
                            style: TextStyle(
                              fontSize: 14.5,
                              fontWeight: FontWeight.w700,
                              color: inkColor,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 10),
                      Row(
                        children: [
                          _ThemeOptionButton(
                            label: 'System',
                            selected: _settings.themeMode == ThemeMode.system,
                            isDark: isDark,
                            onTap: () =>
                                _settings.setThemeMode(ThemeMode.system),
                          ),
                          const SizedBox(width: 8),
                          _ThemeOptionButton(
                            label: 'Light',
                            selected: _settings.themeMode == ThemeMode.light,
                            isDark: isDark,
                            onTap: () =>
                                _settings.setThemeMode(ThemeMode.light),
                          ),
                          const SizedBox(width: 8),
                          _ThemeOptionButton(
                            label: 'Dark',
                            selected: _settings.themeMode == ThemeMode.dark,
                            isDark: isDark,
                            onTap: () => _settings.setThemeMode(ThemeMode.dark),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 10),

                // Preference switches
                _SettingSwitchTile(
                  icon: Icons.notifications_active_outlined,
                  title: 'Privacy alerts',
                  subtitle: 'Notify about risky permissions or new trackers.',
                  value: _settings.privacyAlerts,
                  isDark: isDark,
                  onChanged: _settings.setPrivacyAlerts,
                ),
                const SizedBox(height: 9),
                _SettingSwitchTile(
                  icon: Icons.mail_outline_rounded,
                  title: 'Weekly footprint digest',
                  subtitle: 'A calm summary of your progress every week.',
                  value: _settings.weeklyDigest,
                  isDark: isDark,
                  onChanged: _settings.setWeeklyDigest,
                ),
                const SizedBox(height: 9),
                _SettingSwitchTile(
                  icon: Icons.fingerprint_rounded,
                  title: 'App lock',
                  subtitle: 'Require device PIN or biometrics to open Traceva.',
                  value: _settings.appLock,
                  isDark: isDark,
                  onChanged: _settings.setAppLock,
                ),

                const SizedBox(height: 10),

                // Help & Support link
                InkWell(
                  onTap: () {
                    Navigator.of(context).push(
                      MaterialPageRoute<void>(
                        builder: (_) => const HelpSupportScreen(),
                      ),
                    );
                  },
                  borderRadius: BorderRadius.circular(18),
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 14,
                      vertical: 14,
                    ),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(18),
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
                      children: [
                        Icon(
                          Icons.help_outline_rounded,
                          size: 20,
                          color: accentColor,
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Help & Support',
                                style: TextStyle(
                                  fontSize: 14,
                                  fontWeight: FontWeight.w700,
                                  color: inkColor,
                                ),
                              ),
                              Text(
                                'Browse FAQs or contact the Traceva team.',
                                style: TextStyle(
                                  fontSize: 11.8,
                                  color: mutedInk,
                                ),
                              ),
                            ],
                          ),
                        ),
                        Icon(
                          Icons.chevron_right_rounded,
                          color: mutedInk,
                          size: 20,
                        ),
                      ],
                    ),
                  ),
                ),

                const SizedBox(height: 20),

                // Sign out button
                OutlinedButton.icon(
                  onPressed: () {
                    if (widget.onSignOut != null) {
                      Navigator.of(context).popUntil((route) => route.isFirst);
                      widget.onSignOut!();
                    } else {
                      Navigator.of(context).maybePop();
                    }
                  },
                  icon: const Icon(Icons.logout_rounded, size: 18),
                  label: const Text(
                    'Sign Out',
                    style: TextStyle(fontWeight: FontWeight.w700),
                  ),
                  style: OutlinedButton.styleFrom(
                    foregroundColor: const Color(0xFFEF4444),
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    side: BorderSide(
                      color: const Color(0xFFEF4444).withOpacity(0.35),
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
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

class _MiniStatCard extends StatelessWidget {
  const _MiniStatCard({
    required this.icon,
    required this.label,
    required this.value,
    required this.color,
    required this.isDark,
    this.onTap,
  });

  final IconData icon;
  final String label;
  final String value;
  final Color color;
  final bool isDark;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(18),
      child: Container(
        padding: const EdgeInsets.all(13),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(18),
          color: isDark
              ? Colors.white.withOpacity(0.06)
              : Colors.white.withOpacity(0.92),
          border: Border.all(color: color.withOpacity(0.24)),
        ),
        child: Row(
          children: [
            Container(
              width: 36,
              height: 36,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(11),
                color: color.withOpacity(isDark ? 0.18 : 0.11),
              ),
              child: Icon(icon, size: 19, color: color),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    value,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                      color:
                          isDark ? TracevaColors.darkInk : TracevaColors.lightInk,
                    ),
                  ),
                  Text(
                    label,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      fontSize: 11,
                      fontWeight: FontWeight.w600,
                      color: isDark
                          ? TracevaColors.darkMutedInk
                          : TracevaColors.lightMutedInk,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _ThemeOptionButton extends StatelessWidget {
  const _ThemeOptionButton({
    required this.label,
    required this.selected,
    required this.isDark,
    required this.onTap,
  });

  final String label;
  final bool selected;
  final bool isDark;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: GestureDetector(
        onTap: onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 180),
          padding: const EdgeInsets.symmetric(vertical: 9),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(12),
            color: selected
                ? TracevaColors.primaryPurple
                : (isDark
                    ? Colors.white.withOpacity(0.06)
                    : TracevaColors.lightBgTop),
            border: Border.all(
              color: selected
                  ? TracevaColors.primaryPurple
                  : TracevaColors.accentViolet.withOpacity(0.18),
            ),
          ),
          child: Text(
            label,
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 12.5,
              fontWeight: FontWeight.w700,
              color: selected
                  ? Colors.white
                  : (isDark ? TracevaColors.darkInk : TracevaColors.lightInk),
            ),
          ),
        ),
      ),
    );
  }
}

class _SettingSwitchTile extends StatelessWidget {
  const _SettingSwitchTile({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.value,
    required this.isDark,
    required this.onChanged,
  });

  final IconData icon;
  final String title;
  final String subtitle;
  final bool value;
  final bool isDark;
  final ValueChanged<bool> onChanged;

  @override
  Widget build(BuildContext context) {
    final inkColor = isDark ? TracevaColors.darkInk : TracevaColors.lightInk;
    final mutedInk =
        isDark ? TracevaColors.darkMutedInk : TracevaColors.lightMutedInk;
    final accentColor =
        isDark ? TracevaColors.softLavender : TracevaColors.primaryPurple;

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(18),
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
        children: [
          Icon(icon, size: 20, color: accentColor),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w700,
                    color: inkColor,
                  ),
                ),
                Text(
                  subtitle,
                  style: TextStyle(fontSize: 11.8, color: mutedInk),
                ),
              ],
            ),
          ),
          Switch(
            value: value,
            onChanged: onChanged,
            activeColor: TracevaColors.primaryPurple,
          ),
        ],
      ),
    );
  }
}
