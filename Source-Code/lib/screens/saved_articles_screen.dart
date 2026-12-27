import 'package:flutter/material.dart';

import '../data/learning_articles.dart';
import '../data/saved_articles_store.dart';
import '../theme/traceva_theme.dart';
import 'article_reader_screen.dart';

/// Dedicated screen displaying all bookmarked Traceva learning articles
/// with quick unbookmarking and direct access to the article reader.
class SavedArticlesScreen extends StatefulWidget {
  const SavedArticlesScreen({super.key});

  @override
  State<SavedArticlesScreen> createState() => _SavedArticlesScreenState();
}

class _SavedArticlesScreenState extends State<SavedArticlesScreen> {
  final SavedArticlesStore _store = SavedArticlesStore.instance;

  @override
  void initState() {
    super.initState();
    _store.addListener(_onChanged);
  }

  @override
  void dispose() {
    _store.removeListener(_onChanged);
    super.dispose();
  }

  void _onChanged() {
    if (mounted) setState(() {});
  }

  void _removeArticle(LearningArticle article) {
    _store.remove(article.id);
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Text('Removed "${article.title}" from saved.'),
          action: SnackBarAction(
            label: 'Undo',
            onPressed: () => _store.toggleSave(article.id),
          ),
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

    final saved = _store.savedArticles;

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
          child: Column(
            children: [
              // Header
              Padding(
                padding: const EdgeInsets.fromLTRB(20, 14, 16, 12),
                child: Row(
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
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Saved Articles',
                            style: TextStyle(
                              fontSize: 19,
                              fontWeight: FontWeight.w800,
                              letterSpacing: -0.3,
                              color: inkColor,
                            ),
                          ),
                          Text(
                            '${saved.length} ${saved.length == 1 ? 'article' : 'articles'} bookmarked',
                            style: TextStyle(fontSize: 12, color: mutedInk),
                          ),
                        ],
                      ),
                    ),
                    if (saved.isNotEmpty)
                      TextButton(
                        onPressed: _store.clearAll,
                        child: Text(
                          'Clear all',
                          style: TextStyle(
                            fontSize: 12.5,
                            fontWeight: FontWeight.w700,
                            color: mutedInk,
                          ),
                        ),
                      ),
                  ],
                ),
              ),

              Expanded(
                child: saved.isEmpty
                    ? Center(
                        child: Padding(
                          padding: const EdgeInsets.all(28),
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Container(
                                width: 68,
                                height: 68,
                                decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  color: accentColor
                                      .withOpacity(isDark ? 0.18 : 0.10),
                                ),
                                child: Icon(
                                  Icons.bookmark_border_rounded,
                                  size: 32,
                                  color: accentColor,
                                ),
                              ),
                              const SizedBox(height: 14),
                              Text(
                                'No saved articles yet',
                                style: TextStyle(
                                  fontSize: 17,
                                  fontWeight: FontWeight.w800,
                                  color: inkColor,
                                ),
                              ),
                              const SizedBox(height: 6),
                              Text(
                                'Tap the bookmark icon on any article to keep it here for offline reading.',
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                  fontSize: 13.5,
                                  height: 1.4,
                                  color: mutedInk,
                                ),
                              ),
                            ],
                          ),
                        ),
                      )
                    : ListView.builder(
                        padding: const EdgeInsets.fromLTRB(20, 6, 20, 24),
                        itemCount: saved.length,
                        itemBuilder: (context, index) {
                          final article = saved[index];
                          return Padding(
                            padding: const EdgeInsets.only(bottom: 12),
                            child: InkWell(
                              onTap: () {
                                Navigator.of(context).push(
                                  MaterialPageRoute<void>(
                                    builder: (_) =>
                                        ArticleReaderScreen(article: article),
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
                                    color: isDark
                                        ? TracevaColors.softLavender
                                            .withOpacity(0.18)
                                        : TracevaColors.accentViolet
                                            .withOpacity(0.18),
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
                                            borderRadius:
                                                BorderRadius.circular(12),
                                            color: accentColor.withOpacity(
                                              isDark ? 0.18 : 0.11,
                                            ),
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
                                            borderRadius:
                                                BorderRadius.circular(99),
                                            color: accentColor.withOpacity(
                                              isDark ? 0.16 : 0.10,
                                            ),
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
                                        IconButton(
                                          tooltip: 'Remove bookmark',
                                          onPressed: () =>
                                              _removeArticle(article),
                                          icon: Icon(
                                            Icons.bookmark_rounded,
                                            color: accentColor,
                                            size: 21,
                                          ),
                                        ),
                                      ],
                                    ),
                                    const SizedBox(height: 10),
                                    Text(
                                      article.title,
                                      style: TextStyle(
                                        fontSize: 16,
                                        fontWeight: FontWeight.w800,
                                        color: inkColor,
                                      ),
                                    ),
                                    const SizedBox(height: 4),
                                    Text(
                                      article.subtitle,
                                      style: TextStyle(
                                        fontSize: 13,
                                        height: 1.4,
                                        color: mutedInk,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          );
                        },
                      ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
