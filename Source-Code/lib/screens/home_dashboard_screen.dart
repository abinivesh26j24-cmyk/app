import 'package:flutter/material.dart';

import '../data/progress_tracker_store.dart';
import '../theme/traceva_theme.dart';
import '../widgets/traceva_footprint_logo.dart';
import 'digital_footprint_screen.dart';
import 'digital_rights_screen.dart';
import 'footprint_checklist_screen.dart';
import 'learning_articles_screen.dart';
import 'privacy_guide_screen.dart';
import 'privacy_quiz_screen.dart';
import 'progress_tracking_screen.dart';
import 'search_screen.dart';
import 'security_tips_screen.dart';
import 'user_profile_screen.dart';

/// Home dashboard with live search, quick actions, learning progress summary,
/// filterable learning topics, and Material 3 bottom navigation.
class HomeDashboardScreen extends StatefulWidget {
  const HomeDashboardScreen({
    super.key,
    this.userName,
    this.onSignOut,
  });

  final String? userName;
  final VoidCallback? onSignOut;

  @override
  State<HomeDashboardScreen> createState() => _HomeDashboardScreenState();
}

class _HomeDashboardScreenState extends State<HomeDashboardScreen> {
  final _searchController = TextEditingController();
  String _selectedCategory = 'All';
  int _navIndex = 0;

  late final List<_LearningTopic> _topics = [
    _LearningTopic(
      id: 'footprints',
      title: 'Digital Footprints 101',
      subtitle: 'Active vs. passive trails and how to spot them.',
      category: 'Know',
      duration: '4 min',
      icon: Icons.directions_walk_rounded,
      completed: true,
    ),
    _LearningTopic(
      id: 'collection',
      title: 'How Data Is Collected',
      subtitle: 'Cookies, trackers, and permissions explained simply.',
      category: 'Know',
      duration: '5 min',
      icon: Icons.hub_rounded,
      completed: true,
    ),
    _LearningTopic(
      id: 'permissions',
      title: 'Lock Down App Permissions',
      subtitle: 'Review camera, mic, and location access in minutes.',
      category: 'Control',
      duration: '6 min',
      icon: Icons.tune_rounded,
      completed: false,
    ),
    _LearningTopic(
      id: 'passwords',
      title: 'Strong Passwords & 2FA',
      subtitle: 'Simple habits that keep every account protected.',
      category: 'Protect',
      duration: '5 min',
      icon: Icons.password_rounded,
      completed: false,
    ),
    _LearningTopic(
      id: 'phishing',
      title: 'Spotting Phishing & Scams',
      subtitle: 'Quick clues to catch suspicious links and messages.',
      category: 'Protect',
      duration: '4 min',
      icon: Icons.phishing_rounded,
      completed: false,
    ),
    _LearningTopic(
      id: 'rights',
      title: 'Your Digital Rights',
      subtitle: 'Know your right to access, correct, delete, and opt out.',
      category: 'Control',
      duration: '5 min',
      icon: Icons.verified_user_rounded,
      completed: false,
    ),
  ];

  final _progressStore = ProgressTrackerStore.instance;

  @override
  void initState() {
    super.initState();
    _searchController.addListener(() => setState(() {}));
    _progressStore.addListener(_onProgressChanged);
  }

  @override
  void dispose() {
    _progressStore.removeListener(_onProgressChanged);
    _searchController.dispose();
    super.dispose();
  }

  void _onProgressChanged() {
    if (!mounted) return;
    setState(() {
      for (final topic in _topics) {
        topic.completed = _progressStore.isLessonCompleted(topic.id);
      }
    });
  }

  List<_LearningTopic> get _filteredTopics {
    final query = _searchController.text.trim().toLowerCase();
    return _topics.where((topic) {
      final matchesCategory =
          _selectedCategory == 'All' || topic.category == _selectedCategory;
      final matchesQuery = query.isEmpty ||
          topic.title.toLowerCase().contains(query) ||
          topic.subtitle.toLowerCase().contains(query) ||
          topic.category.toLowerCase().contains(query);
      return matchesCategory && matchesQuery;
    }).toList();
  }

  int get _completedCount => _topics.where((t) => t.completed).length;

  void _openDigitalFootprint() {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => DigitalFootprintScreen(
          onComplete: () => _progressStore.setLessonCompleted('footprints', true),
        ),
      ),
    );
  }

  void _openDigitalRights() {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => DigitalRightsScreen(
          onComplete: () => _progressStore.setLessonCompleted('rights', true),
        ),
      ),
    );
  }

  void _openPrivacyGuide() {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => PrivacyGuideScreen(
          onComplete: () =>
              _progressStore.setLessonCompleted('permissions', true),
        ),
      ),
    );
  }

  void _openSecurityTips() {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => SecurityTipsScreen(
          onComplete: () => _progressStore.setLessonCompleted('passwords', true),
        ),
      ),
    );
  }

  void _openProgressTracking() {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => const ProgressTrackingScreen(),
      ),
    );
  }

  void _openFullSearch() {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => SearchScreen(initialQuery: _searchController.text),
      ),
    );
  }

  void _showFeedback(String message) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Text(message),
          behavior: SnackBarBehavior.floating,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(14),
          ),
        ),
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

    final displayName =
        (widget.userName != null && widget.userName!.trim().isNotEmpty)
            ? widget.userName!.trim()
            : 'there';

    final filtered = _filteredTopics;
    final progress = _topics.isEmpty ? 0.0 : _completedCount / _topics.length;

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
          bottom: false,
          child: CustomScrollView(
            slivers: [
              SliverPadding(
                padding: const EdgeInsets.fromLTRB(20, 14, 20, 24),
                sliver: SliverList(
                  delegate: SliverChildListDelegate([
                    // Header greeting row
                    Row(
                      children: [
                        const TracevaLogoBadge(size: 42),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Hi, $displayName',
                                overflow: TextOverflow.ellipsis,
                                style: TextStyle(
                                  fontSize: 20,
                                  fontWeight: FontWeight.w800,
                                  letterSpacing: -0.4,
                                  color: inkColor,
                                ),
                              ),
                              Text(
                                'Know, Control. Protect.',
                                style: TextStyle(
                                  fontSize: 12.5,
                                  fontWeight: FontWeight.w600,
                                  color: accentColor,
                                ),
                              ),
                            ],
                          ),
                        ),
                        _IconCircleButton(
                          icon: Icons.notifications_none_rounded,
                          isDark: isDark,
                          showDot: true,
                          onTap: () => _showFeedback(
                            'You are all caught up on privacy alerts.',
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 18),

                    // Search bar
                    Container(
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(18),
                        color: isDark
                            ? Colors.white.withOpacity(0.07)
                            : Colors.white.withOpacity(0.92),
                        border: Border.all(
                          color: isDark
                              ? TracevaColors.softLavender.withOpacity(0.18)
                              : TracevaColors.accentViolet.withOpacity(0.18),
                        ),
                        boxShadow: [
                          BoxShadow(
                            color: TracevaColors.primaryPurple
                                .withOpacity(isDark ? 0.16 : 0.06),
                            blurRadius: 16,
                            offset: const Offset(0, 6),
                            spreadRadius: -4,
                          ),
                        ],
                      ),
                      child: TextField(
                        controller: _searchController,
                        style: TextStyle(color: inkColor, fontSize: 14.5),
                        decoration: InputDecoration(
                          hintText: 'Search topics, tips, or privacy tools…',
                          hintStyle: TextStyle(
                            color: mutedInk.withOpacity(0.75),
                            fontSize: 14,
                          ),
                          prefixIcon: Icon(
                            Icons.search_rounded,
                            color: accentColor,
                            size: 21,
                          ),
                          suffixIcon: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              if (_searchController.text.isNotEmpty)
                                IconButton(
                                  onPressed: _searchController.clear,
                                  icon: Icon(
                                    Icons.close_rounded,
                                    color: mutedInk,
                                    size: 18,
                                  ),
                                ),
                              IconButton(
                                tooltip: 'Search all content',
                                onPressed: _openFullSearch,
                                icon: Icon(
                                  Icons.open_in_full_rounded,
                                  color: accentColor,
                                  size: 18,
                                ),
                              ),
                            ],
                          ),
                          border: InputBorder.none,
                          contentPadding: const EdgeInsets.symmetric(
                            horizontal: 14,
                            vertical: 14,
                          ),
                        ),
                      ),
                    ),

                    const SizedBox(height: 18),

                    // Learning progress hero banner (tap for full Progress Tracking)
                    GestureDetector(
                      onTap: _openProgressTracking,
                      child: _ProgressBanner(
                        completed: _completedCount,
                        total: _topics.length,
                        progress: progress,
                      ),
                    ),

                    const SizedBox(height: 22),

                    // Quick actions section
                    Text(
                      'Quick Actions',
                      style: TextStyle(
                        fontSize: 17,
                        fontWeight: FontWeight.w800,
                        letterSpacing: -0.3,
                        color: inkColor,
                      ),
                    ),
                    const SizedBox(height: 12),
                    Row(
                      children: [
                        Expanded(
                          child: _QuickActionTile(
                            icon: Icons.radar_rounded,
                            label: 'Footprint',
                            isDark: isDark,
                            onTap: _openDigitalFootprint,
                          ),
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: _QuickActionTile(
                            icon: Icons.quiz_rounded,
                            label: 'Quiz',
                            isDark: isDark,
                            onTap: () {
                              Navigator.of(context).push(
                                MaterialPageRoute<void>(
                                  builder: (_) => const PrivacyQuizScreen(),
                                ),
                              );
                            },
                          ),
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: _QuickActionTile(
                            icon: Icons.tune_rounded,
                            label: 'Access',
                            isDark: isDark,
                            onTap: _openPrivacyGuide,
                          ),
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: _QuickActionTile(
                            icon: Icons.shield_rounded,
                            label: 'Tips',
                            isDark: isDark,
                            onTap: _openSecurityTips,
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 24),

                    // Learning topics header + Articles link
                    Row(
                      children: [
                        Text(
                          'Learning Topics',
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
                                builder: (_) => const LearningArticlesScreen(),
                              ),
                            );
                          },
                          child: Text(
                            'Articles (${filtered.length})',
                            style: TextStyle(
                              fontSize: 12.5,
                              fontWeight: FontWeight.w700,
                              color: accentColor,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 10),

                    // Category filter chips
                    SingleChildScrollView(
                      scrollDirection: Axis.horizontal,
                      child: Row(
                        children: ['All', 'Know', 'Control', 'Protect']
                            .map(
                              (cat) => Padding(
                                padding: const EdgeInsets.only(right: 8),
                                child: ChoiceChip(
                                  label: Text(cat),
                                  selected: _selectedCategory == cat,
                                  onSelected: (_) =>
                                      setState(() => _selectedCategory = cat),
                                  selectedColor: TracevaColors.primaryPurple,
                                  backgroundColor: isDark
                                      ? Colors.white.withOpacity(0.06)
                                      : Colors.white.withOpacity(0.84),
                                  labelStyle: TextStyle(
                                    fontSize: 13,
                                    fontWeight: FontWeight.w700,
                                    color: _selectedCategory == cat
                                        ? Colors.white
                                        : (isDark
                                            ? TracevaColors.darkInk
                                            : TracevaColors.lightInk),
                                  ),
                                  side: BorderSide(
                                    color: _selectedCategory == cat
                                        ? TracevaColors.primaryPurple
                                        : TracevaColors.accentViolet
                                            .withOpacity(0.20),
                                  ),
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(99),
                                  ),
                                ),
                              ),
                            )
                            .toList(),
                      ),
                    ),

                    const SizedBox(height: 12),

                    // Filtered learning topic cards
                    if (filtered.isEmpty)
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 20,
                          vertical: 28,
                        ),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(20),
                          color: isDark
                              ? Colors.white.withOpacity(0.05)
                              : Colors.white.withOpacity(0.75),
                          border: Border.all(
                            color:
                                TracevaColors.accentViolet.withOpacity(0.16),
                          ),
                        ),
                        child: Column(
                          children: [
                            Icon(
                              Icons.search_off_rounded,
                              size: 32,
                              color: mutedInk,
                            ),
                            const SizedBox(height: 8),
                            Text(
                              'No topics match your search.',
                              style: TextStyle(
                                fontSize: 14.5,
                                fontWeight: FontWeight.w700,
                                color: inkColor,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              'Try searching "cookies", "passwords", or clear the filter.',
                              textAlign: TextAlign.center,
                              style: TextStyle(fontSize: 12.5, color: mutedInk),
                            ),
                          ],
                        ),
                      )
                    else
                      ...filtered.map(
                        (topic) => Padding(
                          padding: const EdgeInsets.only(bottom: 10),
                          child: _TopicCard(
                            topic: topic,
                            isDark: isDark,
                            onTap: () {
                              if (topic.id == 'footprints') {
                                _openDigitalFootprint();
                                return;
                              }
                              if (topic.id == 'rights') {
                                _openDigitalRights();
                                return;
                              }
                              if (topic.id == 'permissions') {
                                _openPrivacyGuide();
                                return;
                              }
                              if (topic.id == 'passwords' ||
                                  topic.id == 'phishing') {
                                _openSecurityTips();
                                return;
                              }
                              _progressStore.toggleLesson(topic.id);
                              _showFeedback(
                                _progressStore.isLessonCompleted(topic.id)
                                    ? 'Marked "${topic.title}" complete.'
                                    : 'Marked "${topic.title}" to review.',
                              );
                            },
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
      bottomNavigationBar: NavigationBar(
        selectedIndex: _navIndex,
        onDestinationSelected: (index) {
          setState(() => _navIndex = index);
          if (index == 1) {
            _openFullSearch();
          } else if (index == 2) {
            Navigator.of(context).push(
              MaterialPageRoute<void>(
                builder: (_) => const FootprintChecklistScreen(),
              ),
            );
          } else if (index == 3) {
            Navigator.of(context).push(
              MaterialPageRoute<void>(
                builder: (_) => UserProfileScreen(onSignOut: widget.onSignOut),
              ),
            );
          }
        },
        backgroundColor: isDark ? TracevaColors.darkBgMid : Colors.white,
        indicatorColor: TracevaColors.accentViolet.withOpacity(0.20),
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.home_outlined),
            selectedIcon: Icon(Icons.home_rounded),
            label: 'Home',
          ),
          NavigationDestination(
            icon: Icon(Icons.menu_book_outlined),
            selectedIcon: Icon(Icons.menu_book_rounded),
            label: 'Learn',
          ),
          NavigationDestination(
            icon: Icon(Icons.shield_outlined),
            selectedIcon: Icon(Icons.shield_rounded),
            label: 'Shield',
          ),
          NavigationDestination(
            icon: Icon(Icons.person_outline_rounded),
            selectedIcon: Icon(Icons.person_rounded),
            label: 'Profile',
          ),
        ],
      ),
    );
  }
}

class _LearningTopic {
  _LearningTopic({
    required this.id,
    required this.title,
    required this.subtitle,
    required this.category,
    required this.duration,
    required this.icon,
    required this.completed,
  });

  final String id;
  final String title;
  final String subtitle;
  final String category;
  final String duration;
  final IconData icon;
  bool completed;
}

class _ProgressBanner extends StatelessWidget {
  const _ProgressBanner({
    required this.completed,
    required this.total,
    required this.progress,
  });

  final int completed;
  final int total;
  final double progress;

  @override
  Widget build(BuildContext context) {
    final percent = (progress * 100).round();

    return Container(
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
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'LEARNING PROGRESS',
                  style: TextStyle(
                    fontSize: 10.5,
                    fontWeight: FontWeight.w800,
                    letterSpacing: 1.3,
                    color: Colors.white.withOpacity(0.80),
                  ),
                ),
                const SizedBox(height: 5),
                Text(
                  '$completed of $total modules done',
                  style: const TextStyle(
                    fontSize: 19,
                    fontWeight: FontWeight.w800,
                    color: Colors.white,
                    letterSpacing: -0.3,
                  ),
                ),
                const SizedBox(height: 12),
                ClipRRect(
                  borderRadius: BorderRadius.circular(99),
                  child: LinearProgressIndicator(
                    value: progress,
                    minHeight: 7,
                    backgroundColor: Colors.white.withOpacity(0.24),
                    valueColor:
                        const AlwaysStoppedAnimation<Color>(Colors.white),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 16),
          Container(
            width: 56,
            height: 56,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: Colors.white.withOpacity(0.16),
              border: Border.all(
                color: Colors.white.withOpacity(0.32),
                width: 1.5,
              ),
            ),
            child: Center(
              child: Text(
                '$percent%',
                style: const TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.w800,
                  color: Colors.white,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _QuickActionTile extends StatelessWidget {
  const _QuickActionTile({
    required this.icon,
    required this.label,
    required this.isDark,
    required this.onTap,
  });

  final IconData icon;
  final String label;
  final bool isDark;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(18),
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 6),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(18),
          color: isDark
              ? Colors.white.withOpacity(0.06)
              : Colors.white.withOpacity(0.88),
          border: Border.all(
            color: isDark
                ? TracevaColors.softLavender.withOpacity(0.16)
                : TracevaColors.accentViolet.withOpacity(0.16),
          ),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 38,
              height: 38,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(12),
                color: (isDark
                        ? TracevaColors.accentViolet
                        : TracevaColors.primaryPurple)
                    .withOpacity(isDark ? 0.24 : 0.12),
              ),
              child: Icon(
                icon,
                size: 20,
                color: isDark
                    ? TracevaColors.softLavender
                    : TracevaColors.primaryPurple,
              ),
            ),
            const SizedBox(height: 7),
            Text(
              label,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                fontSize: 11.5,
                fontWeight: FontWeight.w700,
                color: isDark ? TracevaColors.darkInk : TracevaColors.lightInk,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _TopicCard extends StatelessWidget {
  const _TopicCard({
    required this.topic,
    required this.isDark,
    required this.onTap,
  });

  final _LearningTopic topic;
  final bool isDark;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final inkColor = isDark ? TracevaColors.darkInk : TracevaColors.lightInk;
    final mutedInk =
        isDark ? TracevaColors.darkMutedInk : TracevaColors.lightMutedInk;
    final accentColor =
        isDark ? TracevaColors.softLavender : TracevaColors.primaryPurple;

    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(20),
      child: Container(
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(20),
          color: isDark
              ? Colors.white.withOpacity(0.06)
              : Colors.white.withOpacity(0.90),
          border: Border.all(
            color: topic.completed
                ? const Color(0xFF10B981).withOpacity(0.32)
                : (isDark
                    ? TracevaColors.softLavender.withOpacity(0.14)
                    : TracevaColors.accentViolet.withOpacity(0.14)),
          ),
        ),
        child: Row(
          children: [
            Container(
              width: 46,
              height: 46,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(14),
                gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: isDark
                      ? [
                          TracevaColors.accentViolet.withOpacity(0.32),
                          TracevaColors.primaryPurple.withOpacity(0.32),
                        ]
                      : [
                          TracevaColors.mistLavender,
                          TracevaColors.softLavender.withOpacity(0.42),
                        ],
                ),
              ),
              child: Icon(topic.icon, size: 22, color: accentColor),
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
                          horizontal: 8,
                          vertical: 2.5,
                        ),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(99),
                          color: accentColor.withOpacity(isDark ? 0.16 : 0.10),
                        ),
                        child: Text(
                          topic.category,
                          style: TextStyle(
                            fontSize: 10.5,
                            fontWeight: FontWeight.w800,
                            color: accentColor,
                          ),
                        ),
                      ),
                      const SizedBox(width: 8),
                      Text(
                        topic.duration,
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
                    topic.title,
                    style: TextStyle(
                      fontSize: 14.5,
                      fontWeight: FontWeight.w700,
                      color: inkColor,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    topic.subtitle,
                    style: TextStyle(
                      fontSize: 12.5,
                      color: mutedInk,
                      height: 1.3,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 8),
            Icon(
              topic.completed
                  ? Icons.check_circle_rounded
                  : Icons.chevron_right_rounded,
              color: topic.completed ? const Color(0xFF10B981) : mutedInk,
              size: 22,
            ),
          ],
        ),
      ),
    );
  }
}

class _IconCircleButton extends StatelessWidget {
  const _IconCircleButton({
    required this.icon,
    required this.isDark,
    required this.onTap,
    this.showDot = false,
  });

  final IconData icon;
  final bool isDark;
  final VoidCallback onTap;
  final bool showDot;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(99),
      child: Container(
        width: 42,
        height: 42,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: isDark
              ? Colors.white.withOpacity(0.08)
              : Colors.white.withOpacity(0.88),
          border: Border.all(
            color: isDark
                ? TracevaColors.softLavender.withOpacity(0.18)
                : TracevaColors.accentViolet.withOpacity(0.16),
          ),
        ),
        child: Stack(
          alignment: Alignment.center,
          children: [
            Icon(
              icon,
              size: 21,
              color: isDark ? TracevaColors.darkInk : TracevaColors.lightInk,
            ),
            if (showDot)
              Positioned(
                top: 10,
                right: 10,
                child: Container(
                  width: 7,
                  height: 7,
                  decoration: const BoxDecoration(
                    shape: BoxShape.circle,
                    color: TracevaColors.vividPurple,
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
