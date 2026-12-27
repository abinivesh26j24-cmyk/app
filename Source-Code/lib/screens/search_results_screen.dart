import 'package:flutter/material.dart';

import '../data/learning_catalog.dart';
import '../theme/traceva_theme.dart';
import 'digital_footprint_screen.dart';
import 'digital_rights_screen.dart';
import 'footprint_types_screen.dart';

/// Displays grouped search results (matching articles/guides and quick
/// information/examples) with keyword highlighting, sorting, and previews.
class SearchResultsScreen extends StatefulWidget {
  const SearchResultsScreen({
    super.key,
    required this.initialQuery,
  });

  final String initialQuery;

  @override
  State<SearchResultsScreen> createState() => _SearchResultsScreenState();
}

class _SearchResultsScreenState extends State<SearchResultsScreen> {
  late final TextEditingController _queryController;
  String _sortMode = 'Relevance';

  @override
  void initState() {
    super.initState();
    _queryController = TextEditingController(text: widget.initialQuery);
    _queryController.addListener(() => setState(() {}));
  }

  @override
  void dispose() {
    _queryController.dispose();
    super.dispose();
  }

  List<LearningItem> _sortedResults(List<LearningItem> items) {
    final copy = List<LearningItem>.from(items);
    if (_sortMode == 'A–Z') {
      copy.sort((a, b) => a.title.compareTo(b.title));
    } else if (_sortMode == 'Category') {
      copy.sort((a, b) => a.category.compareTo(b.category));
    }
    return copy;
  }

  void _openFullScreen(LearningItem item) {
    final Widget screen;
    switch (item.routeKey) {
      case 'footprint':
        screen = const DigitalFootprintScreen();
        break;
      case 'footprint_types':
        screen = const FootprintTypesScreen();
        break;
      case 'rights':
      default:
        screen = const DigitalRightsScreen();
        break;
    }

    Navigator.of(context).push(
      MaterialPageRoute<void>(builder: (_) => screen),
    );
  }

  void _showPreviewSheet(LearningItem item) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final inkColor = isDark ? TracevaColors.darkInk : TracevaColors.lightInk;
    final mutedInk =
        isDark ? TracevaColors.darkMutedInk : TracevaColors.lightMutedInk;
    final accentColor =
        isDark ? TracevaColors.softLavender : TracevaColors.primaryPurple;

    showModalBottomSheet<void>(
      context: context,
      backgroundColor: Colors.transparent,
      builder: (context) => Container(
        padding: const EdgeInsets.fromLTRB(22, 12, 22, 26),
        decoration: BoxDecoration(
          borderRadius: const BorderRadius.vertical(top: Radius.circular(28)),
          color: isDark ? TracevaColors.darkBgMid : Colors.white,
          border: Border.all(
            color: isDark
                ? TracevaColors.softLavender.withOpacity(0.18)
                : TracevaColors.accentViolet.withOpacity(0.16),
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
            const SizedBox(height: 18),
            Row(
              children: [
                Container(
                  width: 46,
                  height: 46,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(14),
                    color: accentColor.withOpacity(isDark ? 0.20 : 0.12),
                  ),
                  child: Icon(item.icon, color: accentColor, size: 22),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        '${item.type.toUpperCase()} · ${item.category.toUpperCase()}',
                        style: TextStyle(
                          fontSize: 10.5,
                          fontWeight: FontWeight.w800,
                          letterSpacing: 1.0,
                          color: accentColor,
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        item.title,
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.w800,
                          color: inkColor,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 14),
            Text(
              item.subtitle,
              style: TextStyle(
                fontSize: 14.5,
                height: 1.45,
                color: mutedInk,
              ),
            ),
            if (item.keywords.isNotEmpty) ...[
              const SizedBox(height: 14),
              Wrap(
                spacing: 7,
                runSpacing: 7,
                children: item.keywords
                    .take(5)
                    .map(
                      (k) => Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 10,
                          vertical: 4,
                        ),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(99),
                          color: accentColor.withOpacity(isDark ? 0.14 : 0.08),
                        ),
                        child: Text(
                          '#$k',
                          style: TextStyle(
                            fontSize: 11.5,
                            fontWeight: FontWeight.w700,
                            color: accentColor,
                          ),
                        ),
                      ),
                    )
                    .toList(),
              ),
            ],
            const SizedBox(height: 20),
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
                  Navigator.of(context).pop();
                  _openFullScreen(item);
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.transparent,
                  shadowColor: Colors.transparent,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 15),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                ),
                child: const Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      'Open Full Guide',
                      style: TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    SizedBox(width: 7),
                    Icon(Icons.arrow_forward_rounded, size: 18),
                  ],
                ),
              ),
            ),
          ],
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

    final query = _queryController.text.trim();
    final allMatches = _sortedResults(LearningCatalog.search(query: query));

    final articles = allMatches
        .where((i) => i.type == 'Topics' || i.type == 'Rights')
        .toList();
    final infoItems = allMatches
        .where((i) => i.type == 'Footprints' || i.type == 'Tips')
        .toList();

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
              // Header with editable query bar
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 12, 16, 10),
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
                    const SizedBox(width: 10),
                    Expanded(
                      child: Container(
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(16),
                          color: isDark
                              ? Colors.white.withOpacity(0.08)
                              : Colors.white.withOpacity(0.94),
                          border: Border.all(
                            color: accentColor.withOpacity(0.28),
                            width: 1.2,
                          ),
                        ),
                        child: TextField(
                          controller: _queryController,
                          style: TextStyle(color: inkColor, fontSize: 14.5),
                          decoration: InputDecoration(
                            hintText: 'Refine search…',
                            prefixIcon: Icon(
                              Icons.search_rounded,
                              color: accentColor,
                              size: 20,
                            ),
                            suffixIcon: query.isNotEmpty
                                ? IconButton(
                                    onPressed: _queryController.clear,
                                    icon: Icon(
                                      Icons.close_rounded,
                                      size: 18,
                                      color: mutedInk,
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
                    ),
                  ],
                ),
              ),

              // Summary + sort row
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Row(
                  children: [
                    Expanded(
                      child: Text(
                        query.isEmpty
                            ? 'Showing all ${allMatches.length} matches'
                            : '${allMatches.length} ${allMatches.length == 1 ? 'match' : 'matches'} for "$query"',
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          fontSize: 13,
                          fontWeight: FontWeight.w700,
                          color: inkColor,
                        ),
                      ),
                    ),
                    const SizedBox(width: 8),
                    PopupMenuButton<String>(
                      onSelected: (value) => setState(() => _sortMode = value),
                      itemBuilder: (_) => const [
                        PopupMenuItem(
                          value: 'Relevance',
                          child: Text('Sort: Relevance'),
                        ),
                        PopupMenuItem(
                          value: 'A–Z',
                          child: Text('Sort: A–Z'),
                        ),
                        PopupMenuItem(
                          value: 'Category',
                          child: Text('Sort: Category'),
                        ),
                      ],
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 10,
                          vertical: 6,
                        ),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(99),
                          color: accentColor.withOpacity(isDark ? 0.16 : 0.10),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(
                              Icons.sort_rounded,
                              size: 15,
                              color: accentColor,
                            ),
                            const SizedBox(width: 4),
                            Text(
                              _sortMode,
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
              ),

              const SizedBox(height: 10),

              // Grouped results list
              Expanded(
                child: allMatches.isEmpty
                    ? Center(
                        child: Padding(
                          padding: const EdgeInsets.all(28),
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Icon(
                                Icons.search_off_rounded,
                                size: 44,
                                color: mutedInk,
                              ),
                              const SizedBox(height: 10),
                              Text(
                                'No matching articles found',
                                style: TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.w800,
                                  color: inkColor,
                                ),
                              ),
                              const SizedBox(height: 4),
                              Text(
                                'Try keywords like "cookies", "delete", or "location".',
                                textAlign: TextAlign.center,
                                style: TextStyle(fontSize: 13, color: mutedInk),
                              ),
                            ],
                          ),
                        ),
                      )
                    : ListView(
                        padding: const EdgeInsets.fromLTRB(16, 4, 16, 24),
                        children: [
                          if (articles.isNotEmpty) ...[
                            _SectionHeader(
                              title: 'Matching Articles & Guides',
                              count: articles.length,
                              inkColor: inkColor,
                              mutedInk: mutedInk,
                            ),
                            const SizedBox(height: 10),
                            ...articles.map(
                              (item) => Padding(
                                padding: const EdgeInsets.only(bottom: 10),
                                child: _ArticleResultCard(
                                  item: item,
                                  query: query,
                                  isDark: isDark,
                                  onTap: () => _showPreviewSheet(item),
                                ),
                              ),
                            ),
                            const SizedBox(height: 14),
                          ],
                          if (infoItems.isNotEmpty) ...[
                            _SectionHeader(
                              title: 'Quick Information & Examples',
                              count: infoItems.length,
                              inkColor: inkColor,
                              mutedInk: mutedInk,
                            ),
                            const SizedBox(height: 10),
                            ...infoItems.map(
                              (item) => Padding(
                                padding: const EdgeInsets.only(bottom: 10),
                                child: _InfoResultCard(
                                  item: item,
                                  query: query,
                                  isDark: isDark,
                                  onTap: () => _showPreviewSheet(item),
                                ),
                              ),
                            ),
                          ],
                        ],
                      ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _SectionHeader extends StatelessWidget {
  const _SectionHeader({
    required this.title,
    required this.count,
    required this.inkColor,
    required this.mutedInk,
  });

  final String title;
  final int count;
  final Color inkColor;
  final Color mutedInk;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Text(
          title,
          style: TextStyle(
            fontSize: 15.5,
            fontWeight: FontWeight.w800,
            letterSpacing: -0.2,
            color: inkColor,
          ),
        ),
        const Spacer(),
        Text(
          '$count',
          style: TextStyle(
            fontSize: 12.5,
            fontWeight: FontWeight.w700,
            color: mutedInk,
          ),
        ),
      ],
    );
  }
}

class _ArticleResultCard extends StatelessWidget {
  const _ArticleResultCard({
    required this.item,
    required this.query,
    required this.isDark,
    required this.onTap,
  });

  final LearningItem item;
  final String query;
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
        padding: const EdgeInsets.all(15),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(20),
          color: isDark
              ? Colors.white.withOpacity(0.06)
              : Colors.white.withOpacity(0.92),
          border: Border.all(
            color: isDark
                ? TracevaColors.softLavender.withOpacity(0.18)
                : TracevaColors.accentViolet.withOpacity(0.18),
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  width: 38,
                  height: 38,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(12),
                    color: accentColor.withOpacity(isDark ? 0.20 : 0.12),
                  ),
                  child: Icon(item.icon, size: 19, color: accentColor),
                ),
                const SizedBox(width: 10),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 8,
                    vertical: 3,
                  ),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(99),
                    color: accentColor.withOpacity(isDark ? 0.16 : 0.10),
                  ),
                  child: Text(
                    item.type.toUpperCase(),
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
                  item.category,
                  style: TextStyle(
                    fontSize: 11.5,
                    fontWeight: FontWeight.w600,
                    color: mutedInk,
                  ),
                ),
                const Spacer(),
                Icon(Icons.chevron_right_rounded, color: mutedInk, size: 20),
              ],
            ),
            const SizedBox(height: 10),
            _HighlightedText(
              text: item.title,
              query: query,
              baseStyle: TextStyle(
                fontSize: 15.5,
                fontWeight: FontWeight.w800,
                color: inkColor,
              ),
              highlightColor: accentColor.withOpacity(isDark ? 0.28 : 0.18),
            ),
            const SizedBox(height: 4),
            _HighlightedText(
              text: item.subtitle,
              query: query,
              baseStyle: TextStyle(
                fontSize: 13,
                height: 1.38,
                color: mutedInk,
              ),
              highlightColor: accentColor.withOpacity(isDark ? 0.26 : 0.16),
            ),
          ],
        ),
      ),
    );
  }
}

class _InfoResultCard extends StatelessWidget {
  const _InfoResultCard({
    required this.item,
    required this.query,
    required this.isDark,
    required this.onTap,
  });

  final LearningItem item;
  final String query;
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
        padding: const EdgeInsets.all(13),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(18),
          color: isDark
              ? Colors.white.withOpacity(0.05)
              : Colors.white.withOpacity(0.86),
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
                borderRadius: BorderRadius.circular(11),
                color: accentColor.withOpacity(isDark ? 0.16 : 0.10),
              ),
              child: Icon(item.icon, size: 19, color: accentColor),
            ),
            const SizedBox(width: 11),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _HighlightedText(
                    text: item.title,
                    query: query,
                    baseStyle: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w700,
                      color: inkColor,
                    ),
                    highlightColor:
                        accentColor.withOpacity(isDark ? 0.28 : 0.18),
                  ),
                  const SizedBox(height: 2),
                  _HighlightedText(
                    text: item.subtitle,
                    query: query,
                    baseStyle: TextStyle(
                      fontSize: 12.2,
                      color: mutedInk,
                      height: 1.32,
                    ),
                    highlightColor:
                        accentColor.withOpacity(isDark ? 0.26 : 0.16),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 6),
            Text(
              item.type,
              style: TextStyle(
                fontSize: 10.5,
                fontWeight: FontWeight.w700,
                color: accentColor,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Highlights case-insensitive occurrences of [query] inside [text].
class _HighlightedText extends StatelessWidget {
  const _HighlightedText({
    required this.text,
    required this.query,
    required this.baseStyle,
    required this.highlightColor,
  });

  final String text;
  final String query;
  final TextStyle baseStyle;
  final Color highlightColor;

  @override
  Widget build(BuildContext context) {
    final trimmed = query.trim();
    if (trimmed.isEmpty) {
      return Text(text, style: baseStyle);
    }

    final lowerText = text.toLowerCase();
    final lowerQuery = trimmed.toLowerCase();
    final spans = <TextSpan>[];
    var start = 0;

    while (true) {
      final index = lowerText.indexOf(lowerQuery, start);
      if (index == -1) {
        spans.add(TextSpan(text: text.substring(start)));
        break;
      }
      if (index > start) {
        spans.add(TextSpan(text: text.substring(start, index)));
      }
      spans.add(
        TextSpan(
          text: text.substring(index, index + trimmed.length),
          style: baseStyle.copyWith(
            backgroundColor: highlightColor,
            fontWeight: FontWeight.w800,
          ),
        ),
      );
      start = index + trimmed.length;
    }

    return RichText(text: TextSpan(style: baseStyle, children: spans));
  }
}
