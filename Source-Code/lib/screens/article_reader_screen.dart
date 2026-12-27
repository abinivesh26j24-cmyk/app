import 'package:flutter/material.dart';

import '../data/learning_articles.dart';
import '../data/saved_articles_store.dart';
import '../theme/traceva_theme.dart';

/// Distraction-free article reader with live reading progress bar,
/// adjustable font size, bookmark toggle, and mark-as-read action.
class ArticleReaderScreen extends StatefulWidget {
  const ArticleReaderScreen({
    super.key,
    required this.article,
    this.isRead = false,
    this.onMarkRead,
  });

  final LearningArticle article;
  final bool isRead;
  final VoidCallback? onMarkRead;

  @override
  State<ArticleReaderScreen> createState() => _ArticleReaderScreenState();
}

class _ArticleReaderScreenState extends State<ArticleReaderScreen> {
  final ScrollController _scrollController = ScrollController();
  final SavedArticlesStore _savedStore = SavedArticlesStore.instance;
  double _readProgress = 0.0;
  double _fontScale = 1.0;
  late bool _isRead;

  @override
  void initState() {
    super.initState();
    _isRead = widget.isRead;
    _scrollController.addListener(_updateProgress);
    _savedStore.addListener(_onSavedChanged);
  }

  @override
  void dispose() {
    _savedStore.removeListener(_onSavedChanged);
    _scrollController.removeListener(_updateProgress);
    _scrollController.dispose();
    super.dispose();
  }

  void _onSavedChanged() {
    if (mounted) setState(() {});
  }

  void _updateProgress() {
    if (!_scrollController.hasClients) return;
    final max = _scrollController.position.maxScrollExtent;
    if (max <= 0) {
      setState(() => _readProgress = 1.0);
      return;
    }
    setState(() {
      _readProgress = (_scrollController.offset / max).clamp(0.0, 1.0);
    });
  }

  void _adjustFont(double delta) {
    setState(() {
      _fontScale = (_fontScale + delta).clamp(0.88, 1.32);
    });
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final inkColor = isDark ? TracevaColors.darkInk : TracevaColors.lightInk;
    final mutedInk =
        isDark ? TracevaColors.darkMutedInk : TracevaColors.lightMutedInk;
    final accentColor =
        isDark ? TracevaColors.softLavender : TracevaColors.primaryPurple;

    final article = widget.article;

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
              // Reader top toolbar
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 10, 12, 8),
                child: Row(
                  children: [
                    InkWell(
                      onTap: () => Navigator.of(context).maybePop(),
                      borderRadius: BorderRadius.circular(14),
                      child: Container(
                        width: 40,
                        height: 40,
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
                    const Spacer(),
                    // Font size controls
                    IconButton(
                      tooltip: 'Smaller text',
                      onPressed: () => _adjustFont(-0.1),
                      icon: Text(
                        'A-',
                        style: TextStyle(
                          fontWeight: FontWeight.w800,
                          fontSize: 13.5,
                          color: mutedInk,
                        ),
                      ),
                    ),
                    IconButton(
                      tooltip: 'Larger text',
                      onPressed: () => _adjustFont(0.1),
                      icon: Text(
                        'A+',
                        style: TextStyle(
                          fontWeight: FontWeight.w800,
                          fontSize: 16,
                          color: inkColor,
                        ),
                      ),
                    ),
                    Builder(
                      builder: (context) {
                        final isBookmarked =
                            _savedStore.isSaved(widget.article.id);
                        return IconButton(
                          tooltip: isBookmarked ? 'Remove bookmark' : 'Bookmark',
                          onPressed: () {
                            final added =
                                _savedStore.toggleSave(widget.article.id);
                            ScaffoldMessenger.of(context)
                              ..hideCurrentSnackBar()
                              ..showSnackBar(
                                SnackBar(
                                  content: Text(
                                    added
                                        ? 'Saved "${widget.article.title}"'
                                        : 'Removed "${widget.article.title}" from saved',
                                  ),
                                  behavior: SnackBarBehavior.floating,
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(14),
                                  ),
                                ),
                              );
                          },
                          icon: Icon(
                            isBookmarked
                                ? Icons.bookmark_rounded
                                : Icons.bookmark_border_rounded,
                            color: isBookmarked ? accentColor : mutedInk,
                          ),
                        );
                      },
                    ),
                  ],
                ),
              ),

              // Live reading progress bar
              LinearProgressIndicator(
                value: _readProgress,
                minHeight: 3,
                backgroundColor: accentColor.withOpacity(0.14),
                valueColor: AlwaysStoppedAnimation<Color>(accentColor),
              ),

              // Article body
              Expanded(
                child: SingleChildScrollView(
                  controller: _scrollController,
                  padding: const EdgeInsets.fromLTRB(22, 22, 22, 34),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Category + read time
                      Row(
                        children: [
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 10,
                              vertical: 4,
                            ),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(99),
                              color:
                                  accentColor.withOpacity(isDark ? 0.18 : 0.11),
                            ),
                            child: Text(
                              article.category.toUpperCase(),
                              style: TextStyle(
                                fontSize: 10.5,
                                fontWeight: FontWeight.w800,
                                letterSpacing: 1.0,
                                color: accentColor,
                              ),
                            ),
                          ),
                          const SizedBox(width: 10),
                          Text(
                            article.readTime,
                            style: TextStyle(
                              fontSize: 12.5,
                              fontWeight: FontWeight.w600,
                              color: mutedInk,
                            ),
                          ),
                        ],
                      ),

                      const SizedBox(height: 14),

                      Text(
                        article.title,
                        style: TextStyle(
                          fontSize: 28 * _fontScale.clamp(0.95, 1.15),
                          fontWeight: FontWeight.w800,
                          letterSpacing: -0.6,
                          height: 1.18,
                          color: inkColor,
                        ),
                      ),
                      const SizedBox(height: 10),
                      Text(
                        article.subtitle,
                        style: TextStyle(
                          fontSize: 16 * _fontScale,
                          height: 1.5,
                          color: mutedInk,
                        ),
                      ),

                      const SizedBox(height: 20),

                      // Key takeaway callout
                      Container(
                        width: double.infinity,
                        padding: const EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(18),
                          color: accentColor.withOpacity(isDark ? 0.16 : 0.09),
                          border: Border.all(
                            color: accentColor.withOpacity(0.26),
                          ),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                Icon(
                                  Icons.lightbulb_outline_rounded,
                                  size: 16,
                                  color: accentColor,
                                ),
                                const SizedBox(width: 6),
                                Text(
                                  'KEY TAKEAWAY',
                                  style: TextStyle(
                                    fontSize: 10.5,
                                    fontWeight: FontWeight.w800,
                                    letterSpacing: 1.1,
                                    color: accentColor,
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 7),
                            Text(
                              article.keyTakeaway,
                              style: TextStyle(
                                fontSize: 14.5 * _fontScale,
                                fontWeight: FontWeight.w600,
                                height: 1.48,
                                color: inkColor,
                              ),
                            ),
                          ],
                        ),
                      ),

                      const SizedBox(height: 24),

                      // Sections
                      ...article.sections.map(
                        (section) => Padding(
                          padding: const EdgeInsets.only(bottom: 22),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                section.heading,
                                style: TextStyle(
                                  fontSize: 19 * _fontScale,
                                  fontWeight: FontWeight.w800,
                                  letterSpacing: -0.3,
                                  color: inkColor,
                                ),
                              ),
                              const SizedBox(height: 8),
                              Text(
                                section.body,
                                style: TextStyle(
                                  fontSize: 15.5 * _fontScale,
                                  height: 1.62,
                                  color: isDark
                                      ? TracevaColors.darkInk.withOpacity(0.90)
                                      : TracevaColors.lightInk
                                          .withOpacity(0.88),
                                ),
                              ),
                              if (section.bullets.isNotEmpty) ...[
                                const SizedBox(height: 10),
                                ...section.bullets.map(
                                  (bullet) => Padding(
                                    padding: const EdgeInsets.only(bottom: 8),
                                    child: Row(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Container(
                                          margin:
                                              const EdgeInsets.only(top: 8),
                                          width: 6,
                                          height: 6,
                                          decoration: BoxDecoration(
                                            shape: BoxShape.circle,
                                            color: accentColor,
                                          ),
                                        ),
                                        const SizedBox(width: 10),
                                        Expanded(
                                          child: Text(
                                            bullet,
                                            style: TextStyle(
                                              fontSize: 15 * _fontScale,
                                              height: 1.54,
                                              color: isDark
                                                  ? TracevaColors.darkInk
                                                      .withOpacity(0.90)
                                                  : TracevaColors.lightInk
                                                      .withOpacity(0.88),
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              ],
                            ],
                          ),
                        ),
                      ),

                      const SizedBox(height: 6),

                      // Mark read button
                      SizedBox(
                        width: double.infinity,
                        child: DecoratedBox(
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(18),
                            gradient: LinearGradient(
                              colors: _isRead
                                  ? const [Color(0xFF059669), Color(0xFF10B981)]
                                  : const [
                                      TracevaColors.vividPurple,
                                      TracevaColors.primaryPurple,
                                      TracevaColors.deepPurple,
                                    ],
                            ),
                          ),
                          child: ElevatedButton.icon(
                            onPressed: () {
                              setState(() => _isRead = true);
                              widget.onMarkRead?.call();
                            },
                            icon: Icon(
                              _isRead
                                  ? Icons.check_circle_rounded
                                  : Icons.done_all_rounded,
                              size: 20,
                            ),
                            label: Text(
                              _isRead ? 'Article Completed' : 'Mark as Read',
                              style: const TextStyle(
                                fontSize: 15.5,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.transparent,
                              shadowColor: Colors.transparent,
                              foregroundColor: Colors.white,
                              padding: const EdgeInsets.symmetric(vertical: 15),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(18),
                              ),
                            ),
                          ),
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
