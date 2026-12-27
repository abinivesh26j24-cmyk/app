import 'package:flutter/material.dart';

/// Unified searchable entry covering all Traceva learning content.
class LearningItem {
  const LearningItem({
    required this.id,
    required this.title,
    required this.subtitle,
    required this.type,
    required this.category,
    required this.routeKey,
    required this.icon,
    this.keywords = const [],
  });

  final String id;
  final String title;
  final String subtitle;

  /// One of: 'Topics', 'Footprints', 'Rights', 'Tips'
  final String type;

  /// One of: 'Know', 'Control', 'Protect'
  final String category;

  /// Target screen identifier: 'footprint', 'footprint_types', 'rights'
  final String routeKey;

  final IconData icon;
  final List<String> keywords;

  bool matches(String query) {
    final q = query.trim().toLowerCase();
    if (q.isEmpty) return true;
    return title.toLowerCase().contains(q) ||
        subtitle.toLowerCase().contains(q) ||
        type.toLowerCase().contains(q) ||
        category.toLowerCase().contains(q) ||
        keywords.any((k) => k.toLowerCase().contains(q));
  }
}

/// Central catalog containing all Traceva topics, footprint examples,
/// digital rights, and quick privacy tips.
class LearningCatalog {
  LearningCatalog._();

  static const List<String> suggestedQueries = [
    'cookies',
    'location',
    'delete',
    'passwords',
    'passive',
    'opt out',
  ];

  static const List<LearningItem> allItems = [
    // Learning Topics
    LearningItem(
      id: 'topic_footprints',
      title: 'Digital Footprints 101',
      subtitle: 'Active vs. passive trails explained in simple language.',
      type: 'Topics',
      category: 'Know',
      routeKey: 'footprint',
      icon: Icons.directions_walk_rounded,
      keywords: ['trail', 'sand', 'online', 'history', 'basics', 'intro'],
    ),
    LearningItem(
      id: 'topic_collection',
      title: 'How Data Is Collected',
      subtitle: 'Cookies, trackers, and permissions explained simply.',
      type: 'Topics',
      category: 'Know',
      routeKey: 'footprint_types',
      icon: Icons.hub_rounded,
      keywords: ['apps', 'websites', 'trackers', 'cookies', 'profile'],
    ),
    LearningItem(
      id: 'topic_permissions',
      title: 'Lock Down App Permissions',
      subtitle: 'Review camera, mic, and location access in minutes.',
      type: 'Topics',
      category: 'Control',
      routeKey: 'footprint_types',
      icon: Icons.tune_rounded,
      keywords: ['camera', 'mic', 'microphone', 'location', 'access', 'gps'],
    ),
    LearningItem(
      id: 'topic_passwords',
      title: 'Strong Passwords & 2FA',
      subtitle: 'Simple habits that keep every account protected.',
      type: 'Topics',
      category: 'Protect',
      routeKey: 'rights',
      icon: Icons.password_rounded,
      keywords: ['password', 'login', 'security', '2fa', 'two-factor', 'safe'],
    ),
    LearningItem(
      id: 'topic_phishing',
      title: 'Spotting Phishing & Scams',
      subtitle: 'Quick clues to catch suspicious links and messages.',
      type: 'Topics',
      category: 'Protect',
      routeKey: 'rights',
      icon: Icons.phishing_rounded,
      keywords: ['scam', 'link', 'email', 'sms', 'fraud', 'fake'],
    ),
    LearningItem(
      id: 'topic_rights',
      title: 'Your Digital Rights',
      subtitle: 'Know your right to access, correct, delete, and opt out.',
      type: 'Topics',
      category: 'Control',
      routeKey: 'rights',
      icon: Icons.verified_user_rounded,
      keywords: ['gdpr', 'ccpa', 'privacy', 'law', 'rights', 'data'],
    ),

    // Active & Passive Footprint Examples
    LearningItem(
      id: 'fp_social',
      title: 'Social media posts',
      subtitle: 'Active footprint — photos, stories, captions, and check-ins.',
      type: 'Footprints',
      category: 'Know',
      routeKey: 'footprint_types',
      icon: Icons.photo_library_rounded,
      keywords: ['active', 'posts', 'photos', 'stories', 'public', 'social'],
    ),
    LearningItem(
      id: 'fp_comments',
      title: 'Comments & reviews',
      subtitle: 'Active footprint — product ratings, replies, and forum posts.',
      type: 'Footprints',
      category: 'Know',
      routeKey: 'footprint_types',
      icon: Icons.rate_review_rounded,
      keywords: ['active', 'reviews', 'forums', 'public', 'name'],
    ),
    LearningItem(
      id: 'fp_forms',
      title: 'Online forms & sign-ups',
      subtitle: 'Active footprint — newsletters, surveys, and registrations.',
      type: 'Footprints',
      category: 'Control',
      routeKey: 'footprint_types',
      icon: Icons.assignment_rounded,
      keywords: ['active', 'email', 'alias', 'newsletter', 'signup'],
    ),
    LearningItem(
      id: 'fp_ip',
      title: 'IP address & location',
      subtitle: 'Passive footprint — approximate city, ISP, or GPS coordinates.',
      type: 'Footprints',
      category: 'Know',
      routeKey: 'footprint_types',
      icon: Icons.location_on_rounded,
      keywords: ['passive', 'ip', 'location', 'gps', 'city', 'tracking'],
    ),
    LearningItem(
      id: 'fp_cookies',
      title: 'Browser cookies',
      subtitle: 'Passive footprint — files that follow you across websites.',
      type: 'Footprints',
      category: 'Control',
      routeKey: 'footprint_types',
      icon: Icons.cookie_rounded,
      keywords: ['passive', 'cookies', 'third-party', 'browser', 'ads'],
    ),
    LearningItem(
      id: 'fp_device',
      title: 'Device fingerprint',
      subtitle: 'Passive footprint — phone model, screen size, and OS version.',
      type: 'Footprints',
      category: 'Know',
      routeKey: 'footprint_types',
      icon: Icons.devices_rounded,
      keywords: ['passive', 'device', 'browser', 'os', 'screen'],
    ),

    // Digital Rights
    LearningItem(
      id: 'right_know',
      title: 'Right to Know',
      subtitle: 'See what data companies collect, use, and share.',
      type: 'Rights',
      category: 'Know',
      routeKey: 'rights',
      icon: Icons.visibility_rounded,
      keywords: ['rights', 'know', 'transparency', 'privacy policy'],
    ),
    LearningItem(
      id: 'right_access',
      title: 'Right to Access',
      subtitle: 'Request a downloadable copy of your stored data.',
      type: 'Rights',
      category: 'Know',
      routeKey: 'rights',
      icon: Icons.folder_shared_rounded,
      keywords: ['rights', 'access', 'download', 'copy', 'export'],
    ),
    LearningItem(
      id: 'right_delete',
      title: 'Right to Delete',
      subtitle: 'Ask services to erase your account and personal records.',
      type: 'Rights',
      category: 'Control',
      routeKey: 'rights',
      icon: Icons.delete_sweep_rounded,
      keywords: ['rights', 'delete', 'erase', 'forgotten', 'remove', 'account'],
    ),
    LearningItem(
      id: 'right_opt_out',
      title: 'Right to Opt Out',
      subtitle: 'Decline targeted ads, data selling, and extra tracking.',
      type: 'Rights',
      category: 'Control',
      routeKey: 'rights',
      icon: Icons.block_rounded,
      keywords: ['rights', 'opt out', 'ads', 'cookies', 'reject', 'tracking'],
    ),

    // Quick Tips
    LearningItem(
      id: 'tip_alias',
      title: 'Use alias emails for sign-ups',
      subtitle: 'Keep your main inbox cleaner and reduce account linkage.',
      type: 'Tips',
      category: 'Protect',
      routeKey: 'footprint_types',
      icon: Icons.alternate_email_rounded,
      keywords: ['tip', 'email', 'alias', 'spam', 'sign-up'],
    ),
    LearningItem(
      id: 'tip_audit',
      title: 'Delete unused apps monthly',
      subtitle: 'Fewer installed apps means fewer active data permissions.',
      type: 'Tips',
      category: 'Protect',
      routeKey: 'footprint',
      icon: Icons.cleaning_services_rounded,
      keywords: ['tip', 'apps', 'delete', 'permissions', 'audit', 'clean'],
    ),
  ];

  static List<LearningItem> search({
    required String query,
    String typeFilter = 'All',
  }) {
    return allItems.where((item) {
      final matchesType = typeFilter == 'All' || item.type == typeFilter;
      return matchesType && item.matches(query);
    }).toList();
  }
}
