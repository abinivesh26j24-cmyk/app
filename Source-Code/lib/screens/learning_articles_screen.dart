import 'package:flutter/material.dart';

import '../data/learning_articles.dart';
import '../data/saved_articles_store.dart';
import '../theme/traceva_theme.dart';
import 'article_reader_screen.dart';
import 'saved_articles_screen.dart';

/// Browsable library of educational privacy articles with category filters
/// and read status badges.
class LearningArticlesScreen extends StatefulWidget {
  const LearningArticlesScreen({super.key});

  @override
  State<LearningArticlesScreen> createState() => _LearningArticlesScreenState();
}

class _LearningArticlesScreenState extends State<LearningArticlesScreen> {
  final SavedArticlesStore _savedStore = SavedArticlesStore.instance;
  String _selectedCategory = 'All';
  final Set<String> _readIds = {'understanding_footprint'};

  @override
  void initState() {
    super.initState();
    _savedStore.addListener(_onSavedChanged);
  }

  @override
  void dispose() {
    _savedStore.removeListener(_onSavedChanged);
    super.dispose();
  }

  void _onSavedChanged() {
    if (mounted) setState(() {});
  }

  List<LearningArticle> get _filtered {
    if (_selectedCategory == 'All') return LearningArticlesData.articles;
    if (_selectedCategory == 'Saved') return _savedStore.savedArticles;
    return LearningArticlesData.articles
        .where((a) => a.category == _selectedCategory)
        .toList();
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final inkColor = isDark ? TracevaColors.darkInk : TracevaColors.lightInk;
    final mutedInk =
        isDark ? TracevaColors.darkMutedInk : TracevaColors.lightMutedInk;
    final accentColor =
        isDark ? TracevaColors.softLavender : TracevaColors.primaryPurple;

    final filtered = _filtered;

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
                        'Learning Articles',
                        style: TextStyle(
                          fontSize: 19,
                          fontWeight: FontWeight.w800,
                          letterSpacing: -0.3,
                          color: inkColor,
                        ),
                      ),
                    ),
                    InkWell(
                      onTap: () {
                        Navigator.of(context).push(
                          MaterialPageRoute<void>(
                            builder: (_) => const SavedArticlesScreen(),
                          ),
                        );
                      },
                      borderRadius: BorderRadius.circular(99),
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 10,
                          vertical: 5,
                        ),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(99),
                          color: accentColor.withOpacity(isDark ? 0.18 : 0.10),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(
                              Icons.bookmark_rounded,
                              size: 14,
                              color: accentColor,
                            ),
                            const SizedBox(width: 4),
                            Text(
                              'Saved (${_savedStore.savedCount})',
                              style: TextStyle(
                                fontSize: 11.5,
                                fontWeight: FontWeight.w700,
                                color: accentColor,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 16),

                // Category filter chips
                SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(
                    children:
                        ['All', 'Saved', 'Know', 'Control', 'Protect'].map((cat) {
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

                // Article cards
                ...filtered.map((article) {
                  final isRead = _readIds.contains(article.id);
                  return Padding(
                    padding: const EdgeInsets.only(bottom: 12),
                    child: InkWell(
                      onTap: () {
                        Navigator.of(context).push(
                          MaterialPageRoute<void>(
                            builder: (_) => ArticleReaderScreen(
                              article: article,
                              isRead: isRead,
                              onMarkRead: () =>
                                  setState(() => _readIds.add(article.id)),
                            ),
                          ),
                        );
                      },
                      borderRadius: BorderRadius.circular(22),
                      child: Container(
                        padding: const EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(22),
                          color: isDark
                              ? Colors.white.withOpacity(0.06)
                              : Colors.white.withOpacity(0.92),
                          border: Border.all(
                            color: isRead
                                ? const Color(0xFF10B981).withOpacity(0.36)
                                : (isDark
                                    ? TracevaColors.softLavender
                                        .withOpacity(0.16)
                                    : TracevaColors.accentViolet
                                        .withOpacity(0.16)),
                          ),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                Container(
                                  width: 40,
                                  height: 40,
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(12),
                                    color: accentColor
                                        .withOpacity(isDark ? 0.18 : 0.11),
                                  ),
                                  child: Icon(
                                    article.icon,
                                    size: 20,
                                    color: accentColor,
                                  ),
                                ),
                                const SizedBox(width: 10),
                                Container(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 8,
                                    vertical: 3,
                                  ),
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(99),
                                    color: accentColor
                                        .withOpacity(isDark ? 0.16 : 0.10),
                                  ),
                                  child: Text(
                                    article.category.toUpperCase(),
                                    style: TextStyle(
                                      fontSize: 9.5,
                                      fontWeight: FontWeight.w800,
                                      letterSpacing: 0.7,
                                      color: accentColor,
                                    ),
                                  ),
                                ),
                                const SizedBox(width: 8),
                                Text(
                                  article.readTime,
                                  style: TextStyle(
                                    fontSize: 11.5,
                                    fontWeight: FontWeight.w600,
                                    color: mutedInk,
                                  ),
                                ),
                                const Spacer(),
                                if (isRead)
                                  const Icon(
                                    Icons.check_circle_rounded,
                                    size: 19,
                                    color: Color(0xFF10B981),
                                  ),
                                IconButton(
                                  tooltip: _savedStore.isSaved(article.id)
                                      ? 'Remove bookmark'
                                      : 'Bookmark article',
                                  onPressed: () =>
                                      _savedStore.toggleSave(article.id),
                                  icon: Icon(
                                    _savedStore.isSaved(article.id)
                                        ? Icons.bookmark_rounded
                                        : Icons.bookmark_border_rounded,
                                    size: 20,
                                    color: _savedStore.isSaved(article.id)
                                        ? accentColor
                                        : mutedInk,
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 12),
                            Text(
                              article.title,
                              style: TextStyle(
                                fontSize: 16.5,
                                fontWeight: FontWeight.w800,
                                letterSpacing: -0.2,
                                color: inkColor,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              article.subtitle,
                              style: TextStyle(
                                fontSize: 13.2,
                                height: 1.4,
                                color: mutedInk,
                              ),
                            ),
                            const SizedBox(height: 10),
                            Row(
                              children: [
                                Text(
                                  'Read article',
                                  style: TextStyle(
                                    fontSize: 12.5,
                                    fontWeight: FontWeight.w700,
                                    color: accentColor,
                                  ),
                                ),
                                const SizedBox(width: 4),
                                Icon(
                                  Icons.arrow_forward_rounded,
                                  size: 15,
                                  color: accentColor,
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ),
                  );
                }),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
