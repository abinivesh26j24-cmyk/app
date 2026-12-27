import 'package:flutter/material.dart';

import '../theme/traceva_theme.dart';

/// Help & Support screen with filterable FAQs and an interactive support
/// contact section.
class HelpSupportScreen extends StatefulWidget {
  const HelpSupportScreen({super.key});

  @override
  State<HelpSupportScreen> createState() => _HelpSupportScreenState();
}

class _HelpSupportScreenState extends State<HelpSupportScreen> {
  final TextEditingController _searchController = TextEditingController();
  String _selectedCategory = 'All';
  String? _expandedFaqId = 'faq_what';

  final List<_FaqItem> _faqs = const [
    _FaqItem(
      id: 'faq_what',
      category: 'Privacy',
      question: 'What does Traceva do with my personal data?',
      answer:
          'Traceva is built to help you understand and shrink your digital footprint. Your checklist progress, saved articles, and preferences stay private and are never sold to advertisers.',
    ),
    _FaqItem(
      id: 'faq_score',
      category: 'App',
      question: 'How is my overall privacy progress calculated?',
      answer:
          'Your progress combines completed learning lessons, digital footprint checklist tasks, and finishing at least one privacy quiz. Each step you complete updates your score immediately.',
    ),
    _FaqItem(
      id: 'faq_delete',
      category: 'Account',
      question: 'How do I edit my name, email, or sign out?',
      answer:
          'Open the Profile tab, tap the edit icon in the top-right corner to update your display name or email, or scroll to the bottom and tap Sign Out.',
    ),
    _FaqItem(
      id: 'faq_saved',
      category: 'App',
      question: 'Where can I find my bookmarked articles?',
      answer:
          'Tap the bookmark icon on any article or inside the reader, then open Saved Articles from the Learning Articles header or your Profile progress grid.',
    ),
    _FaqItem(
      id: 'faq_quiz',
      category: 'Quizzes',
      question: 'Can I retake the Privacy Quiz to improve my score?',
      answer:
          'Yes! You can retake the Privacy Quiz as many times as you like. Your Quiz History keeps your attempts and highlights your best accuracy.',
    ),
    _FaqItem(
      id: 'faq_theme',
      category: 'Account',
      question: 'How do I switch between Light and Dark mode?',
      answer:
          'Go to Profile → Settings → Appearance and choose System, Light, or Dark to update the app theme right away.',
    ),
  ];

  @override
  void initState() {
    super.initState();
    _searchController.addListener(() => setState(() {}));
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  List<_FaqItem> get _filteredFaqs {
    final query = _searchController.text.trim().toLowerCase();
    return _faqs.where((faq) {
      final matchesCategory =
          _selectedCategory == 'All' || faq.category == _selectedCategory;
      final matchesQuery = query.isEmpty ||
          faq.question.toLowerCase().contains(query) ||
          faq.answer.toLowerCase().contains(query) ||
          faq.category.toLowerCase().contains(query);
      return matchesCategory && matchesQuery;
    }).toList();
  }

  void _openContactSheet({String initialTopic = 'General question'}) {
    final messageController = TextEditingController();
    String topic = initialTopic;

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

        return StatefulBuilder(
          builder: (context, setSheetState) {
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
                      'Contact Traceva Support',
                      style: TextStyle(
                        fontSize: 18.5,
                        fontWeight: FontWeight.w800,
                        color: inkColor,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      'We typically reply within 24 hours.',
                      style: TextStyle(fontSize: 12.5, color: mutedInk),
                    ),
                    const SizedBox(height: 12),
                    SingleChildScrollView(
                      scrollDirection: Axis.horizontal,
                      child: Row(
                        children: [
                          'General question',
                          'Privacy concern',
                          'Bug report',
                        ].map((t) {
                          final selected = topic == t;
                          return Padding(
                            padding: const EdgeInsets.only(right: 8),
                            child: ChoiceChip(
                              label: Text(t),
                              selected: selected,
                              onSelected: (_) =>
                                  setSheetState(() => topic = t),
                              selectedColor: TracevaColors.primaryPurple,
                              labelStyle: TextStyle(
                                fontSize: 12,
                                fontWeight: FontWeight.w700,
                                color: selected ? Colors.white : inkColor,
                              ),
                            ),
                          );
                        }).toList(),
                      ),
                    ),
                    const SizedBox(height: 12),
                    TextField(
                      controller: messageController,
                      maxLines: 4,
                      style: TextStyle(color: inkColor),
                      decoration: InputDecoration(
                        hintText: 'Describe how we can help…',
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
                          if (messageController.text.trim().isEmpty) return;
                          Navigator.of(context).pop();
                          ScaffoldMessenger.of(this.context)
                            ..hideCurrentSnackBar()
                            ..showSnackBar(
                              SnackBar(
                                content: Text(
                                  'Support request sent ($topic). We will reply soon!',
                                ),
                                behavior: SnackBarBehavior.floating,
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(14),
                                ),
                              ),
                            );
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
                          'Send Message',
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

    final filtered = _filteredFaqs;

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
                        'Help & Support',
                        style: TextStyle(
                          fontSize: 19,
                          fontWeight: FontWeight.w800,
                          letterSpacing: -0.3,
                          color: inkColor,
                        ),
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 16),

                // Hero support banner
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
                        width: 54,
                        height: 54,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(16),
                          color: Colors.white.withOpacity(0.18),
                          border: Border.all(
                            color: Colors.white.withOpacity(0.30),
                          ),
                        ),
                        child: const Icon(
                          Icons.support_agent_rounded,
                          color: Colors.white,
                          size: 28,
                        ),
                      ),
                      const SizedBox(width: 14),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text(
                              'How can we help?',
                              style: TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.w800,
                                color: Colors.white,
                              ),
                            ),
                            const SizedBox(height: 3),
                            Text(
                              'Browse quick answers below or reach out to our team anytime.',
                              style: TextStyle(
                                fontSize: 12.5,
                                height: 1.35,
                                color: Colors.white.withOpacity(0.88),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 16),

                // FAQ Search bar
                Container(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(16),
                    color: isDark
                        ? Colors.white.withOpacity(0.07)
                        : Colors.white.withOpacity(0.92),
                    border: Border.all(
                      color: isDark
                          ? TracevaColors.softLavender.withOpacity(0.18)
                          : TracevaColors.accentViolet.withOpacity(0.18),
                    ),
                  ),
                  child: TextField(
                    controller: _searchController,
                    style: TextStyle(color: inkColor, fontSize: 14),
                    decoration: InputDecoration(
                      hintText: 'Search FAQs…',
                      hintStyle: TextStyle(
                        color: mutedInk.withOpacity(0.75),
                        fontSize: 13.5,
                      ),
                      prefixIcon: Icon(
                        Icons.search_rounded,
                        color: accentColor,
                        size: 20,
                      ),
                      suffixIcon: _searchController.text.isNotEmpty
                          ? IconButton(
                              onPressed: _searchController.clear,
                              icon: Icon(
                                Icons.close_rounded,
                                color: mutedInk,
                                size: 18,
                              ),
                            )
                          : null,
                      border: InputBorder.none,
                      contentPadding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 12,
                      ),
                    ),
                  ),
                ),

                const SizedBox(height: 16),

                // FAQ header + category chips
                Text(
                  'Frequently Asked Questions',
                  style: TextStyle(
                    fontSize: 17,
                    fontWeight: FontWeight.w800,
                    letterSpacing: -0.3,
                    color: inkColor,
                  ),
                ),
                const SizedBox(height: 10),
                SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(
                    children: ['All', 'Privacy', 'Account', 'Quizzes', 'App']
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

                const SizedBox(height: 12),

                if (filtered.isEmpty)
                  Container(
                    padding: const EdgeInsets.all(22),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(18),
                      color: isDark
                          ? Colors.white.withOpacity(0.05)
                          : Colors.white.withOpacity(0.84),
                      border: Border.all(
                        color: TracevaColors.accentViolet.withOpacity(0.14),
                      ),
                    ),
                    child: Text(
                      'No FAQs match your search. Send us a message below and we’ll help!',
                      textAlign: TextAlign.center,
                      style: TextStyle(fontSize: 13, color: mutedInk),
                    ),
                  )
                else
                  ...filtered.map((faq) {
                    final expanded = _expandedFaqId == faq.id;
                    return Padding(
                      padding: const EdgeInsets.only(bottom: 9),
                      child: InkWell(
                        onTap: () => setState(() {
                          _expandedFaqId = expanded ? null : faq.id;
                        }),
                        borderRadius: BorderRadius.circular(18),
                        child: AnimatedContainer(
                          duration: const Duration(milliseconds: 200),
                          padding: const EdgeInsets.all(14),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(18),
                            color: isDark
                                ? Colors.white.withOpacity(0.06)
                                : Colors.white.withOpacity(0.92),
                            border: Border.all(
                              color: expanded
                                  ? accentColor.withOpacity(0.42)
                                  : (isDark
                                      ? TracevaColors.softLavender
                                          .withOpacity(0.14)
                                      : TracevaColors.accentViolet
                                          .withOpacity(0.14)),
                            ),
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                children: [
                                  Expanded(
                                    child: Text(
                                      faq.question,
                                      style: TextStyle(
                                        fontSize: 14,
                                        fontWeight: FontWeight.w700,
                                        color: inkColor,
                                      ),
                                    ),
                                  ),
                                  const SizedBox(width: 8),
                                  Icon(
                                    expanded
                                        ? Icons.keyboard_arrow_up_rounded
                                        : Icons.keyboard_arrow_down_rounded,
                                    color: mutedInk,
                                  ),
                                ],
                              ),
                              if (expanded) ...[
                                const SizedBox(height: 9),
                                Text(
                                  faq.answer,
                                  style: TextStyle(
                                    fontSize: 13,
                                    height: 1.44,
                                    color: mutedInk,
                                  ),
                                ),
                              ],
                            ],
                          ),
                        ),
                      ),
                    );
                  }),

                const SizedBox(height: 20),

                // Support section
                Text(
                  'Support',
                  style: TextStyle(
                    fontSize: 17,
                    fontWeight: FontWeight.w800,
                    letterSpacing: -0.3,
                    color: inkColor,
                  ),
                ),
                const SizedBox(height: 10),

                _SupportActionTile(
                  icon: Icons.chat_bubble_outline_rounded,
                  title: 'Send a message',
                  subtitle: 'Ask a question or share feedback with our team.',
                  isDark: isDark,
                  onTap: () => _openContactSheet(),
                ),
                const SizedBox(height: 9),
                _SupportActionTile(
                  icon: Icons.shield_outlined,
                  title: 'Report a privacy issue',
                  subtitle: 'Flag suspicious links, scams, or data concerns.',
                  isDark: isDark,
                  onTap: () =>
                      _openContactSheet(initialTopic: 'Privacy concern'),
                ),
                const SizedBox(height: 9),
                _SupportActionTile(
                  icon: Icons.mail_outline_rounded,
                  title: 'Email support@traceva.app',
                  subtitle: 'Direct email support · Typically replies in 24h.',
                  isDark: isDark,
                  onTap: () {
                    ScaffoldMessenger.of(context)
                      ..hideCurrentSnackBar()
                      ..showSnackBar(
                        SnackBar(
                          content:
                              const Text('Support email: support@traceva.app'),
                          behavior: SnackBarBehavior.floating,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(14),
                          ),
                        ),
                      );
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _FaqItem {
  const _FaqItem({
    required this.id,
    required this.category,
    required this.question,
    required this.answer,
  });

  final String id;
  final String category;
  final String question;
  final String answer;
}

class _SupportActionTile extends StatelessWidget {
  const _SupportActionTile({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.isDark,
    required this.onTap,
  });

  final IconData icon;
  final String title;
  final String subtitle;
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
      borderRadius: BorderRadius.circular(18),
      child: Container(
        padding: const EdgeInsets.all(14),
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
            Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(12),
                color: accentColor.withOpacity(isDark ? 0.18 : 0.11),
              ),
              child: Icon(icon, size: 20, color: accentColor),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: TextStyle(
                      fontSize: 14.2,
                      fontWeight: FontWeight.w700,
                      color: inkColor,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    subtitle,
                    style: TextStyle(fontSize: 12, color: mutedInk),
                  ),
                ],
              ),
            ),
            Icon(Icons.chevron_right_rounded, color: mutedInk, size: 20),
          ],
        ),
      ),
    );
  }
}
