import 'package:flutter/material.dart';

import '../data/learning_catalog.dart';
import '../theme/traceva_theme.dart';
import 'digital_footprint_screen.dart';
import 'digital_rights_screen.dart';
import 'footprint_types_screen.dart';
import 'search_results_screen.dart';

/// Dedicated full-catalog search screen across all Traceva topics,
/// active/passive footprint examples, digital rights, and quick tips.
class SearchScreen extends StatefulWidget {
  const SearchScreen({
    super.key,
    this.initialQuery = '',
  });

  final String initialQuery;

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  late final TextEditingController _controller;
  final FocusNode _focusNode = FocusNode();
  String _selectedType = 'All';
  final List<String> _recentSearches = ['cookies', 'Right to Delete'];

  @override
  void initState() {
    super.initState();
    _controller = TextEditingController(text: widget.initialQuery);
    _controller.addListener(() => setState(() {}));
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted && widget.initialQuery.isEmpty) {
        _focusNode.requestFocus();
      }
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    _focusNode.dispose();
    super.dispose();
  }

  void _applyQuery(String query) {
    final trimmed = query.trim();
    if (trimmed.isEmpty) return;
    setState(() {
      _controller.text = trimmed;
      _controller.selection = TextSelection.fromPosition(
        TextPosition(offset: trimmed.length),
      );
      _recentSearches.removeWhere(
        (item) => item.toLowerCase() == trimmed.toLowerCase(),
      );
      _recentSearches.insert(0, trimmed);
      if (_recentSearches.length > 5) {
        _recentSearches.removeLast();
      }
    });
  }

  void _openResultsPage(String query) {
    final trimmed = query.trim();
    if (trimmed.isEmpty) return;
    _applyQuery(trimmed);
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => SearchResultsScreen(initialQuery: trimmed),
      ),
    );
  }

  void _openItem(LearningItem item) {
    final query = _controller.text.trim();
    if (query.isNotEmpty) _applyQuery(query);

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

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final inkColor = isDark ? TracevaColors.darkInk : TracevaColors.lightInk;
    final mutedInk =
        isDark ? TracevaColors.darkMutedInk : TracevaColors.lightMutedInk;
    final accentColor =
        isDark ? TracevaColors.softLavender : TracevaColors.primaryPurple;

    final query = _controller.text;
    final results = LearningCatalog.search(
      query: query,
      typeFilter: _selectedType,
    );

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
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // Top search bar header
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 12, 16, 8),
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
                          controller: _controller,
                          focusNode: _focusNode,
                          textInputAction: TextInputAction.search,
                          onSubmitted: _openResultsPage,
                          style: TextStyle(color: inkColor, fontSize: 14.5),
                          decoration: InputDecoration(
                            hintText: 'Search all learning content…',
                            hintStyle: TextStyle(
                              color: mutedInk.withOpacity(0.75),
                              fontSize: 14,
                            ),
                            prefixIcon: Icon(
                              Icons.search_rounded,
                              color: accentColor,
                              size: 20,
                            ),
                            suffixIcon: query.isNotEmpty
                                ? IconButton(
                                    onPressed: () {
                                      _controller.clear();
                                      setState(() {});
                                    },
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

              // Type filter chips
              SizedBox(
                height: 44,
                child: ListView(
                  scrollDirection: Axis.horizontal,
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  children: ['All', 'Topics', 'Footprints', 'Rights', 'Tips']
                      .map((type) {
                    final selected = _selectedType == type;
                    return Padding(
                      padding: const EdgeInsets.only(right: 8),
                      child: ChoiceChip(
                        label: Text(type),
                        selected: selected,
                        onSelected: (_) =>
                            setState(() => _selectedType = type),
                        selectedColor: TracevaColors.primaryPurple,
                        backgroundColor: isDark
                            ? Colors.white.withOpacity(0.06)
                            : Colors.white.withOpacity(0.84),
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

              const SizedBox(height: 8),

              // Body
              Expanded(
                child: ListView(
                  padding: const EdgeInsets.fromLTRB(16, 4, 16, 24),
                  children: [
                    // Suggested & recent chips when query is empty
                    if (query.trim().isEmpty) ...[
                      if (_recentSearches.isNotEmpty) ...[
                        Row(
                          children: [
                            Text(
                              'Recent searches',
                              style: TextStyle(
                                fontSize: 13.5,
                                fontWeight: FontWeight.w800,
                                color: inkColor,
                              ),
                            ),
                            const Spacer(),
                            TextButton(
                              onPressed: () =>
                                  setState(() => _recentSearches.clear()),
                              child: Text(
                                'Clear',
                                style: TextStyle(
                                  fontSize: 12,
                                  fontWeight: FontWeight.w600,
                                  color: mutedInk,
                                ),
                              ),
                            ),
                          ],
                        ),
                        Wrap(
                          spacing: 8,
                          runSpacing: 8,
                          children: _recentSearches
                              .map(
                                (term) => ActionChip(
                                  avatar: Icon(
                                    Icons.history_rounded,
                                    size: 15,
                                    color: accentColor,
                                  ),
                                  label: Text(term),
                                  onPressed: () => _applyQuery(term),
                                  backgroundColor: isDark
                                      ? Colors.white.withOpacity(0.06)
                                      : Colors.white.withOpacity(0.86),
                                  labelStyle: TextStyle(
                                    fontSize: 12.5,
                                    fontWeight: FontWeight.w600,
                                    color: inkColor,
                                  ),
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(99),
                                  ),
                                ),
                              )
                              .toList(),
                        ),
                        const SizedBox(height: 16),
                      ],
                      Text(
                        'Try searching',
                        style: TextStyle(
                          fontSize: 13.5,
                          fontWeight: FontWeight.w800,
                          color: inkColor,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Wrap(
                        spacing: 8,
                        runSpacing: 8,
                        children: LearningCatalog.suggestedQueries
                            .map(
                              (term) => ActionChip(
                                label: Text(term),
                                onPressed: () => _applyQuery(term),
                                backgroundColor:
                                    accentColor.withOpacity(isDark ? 0.16 : 0.10),
                                labelStyle: TextStyle(
                                  fontSize: 12.5,
                                  fontWeight: FontWeight.w700,
                                  color: accentColor,
                                ),
                                side: BorderSide.none,
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(99),
                                ),
                              ),
                            )
                            .toList(),
                      ),
                      const SizedBox(height: 18),
                    ],

                    // Live result count
                    Row(
                      children: [
                        Text(
                          query.trim().isEmpty ? 'All learning content' : 'Results',
                          style: TextStyle(
                            fontSize: 15,
                            fontWeight: FontWeight.w800,
                            color: inkColor,
                          ),
                        ),
                        const Spacer(),
                        if (query.trim().isNotEmpty && results.isNotEmpty)
                          TextButton(
                            onPressed: () => _openResultsPage(query),
                            child: Text(
                              'View grouped →',
                              style: TextStyle(
                                fontSize: 12,
                                fontWeight: FontWeight.w700,
                                color: accentColor,
                              ),
                            ),
                          )
                        else
                          Text(
                            '${results.length} ${results.length == 1 ? 'result' : 'results'}',
                            style: TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.w600,
                              color: mutedInk,
                            ),
                          ),
                      ],
                    ),
                    const SizedBox(height: 10),

                    if (results.isEmpty)
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 20,
                          vertical: 34,
                        ),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(22),
                          color: isDark
                              ? Colors.white.withOpacity(0.05)
                              : Colors.white.withOpacity(0.80),
                          border: Border.all(
                            color: TracevaColors.accentViolet.withOpacity(0.16),
                          ),
                        ),
                        child: Column(
                          children: [
                            Icon(
                              Icons.search_off_rounded,
                              size: 38,
                              color: mutedInk,
                            ),
                            const SizedBox(height: 10),
                            Text(
                              'No matches for "$query"',
                              style: TextStyle(
                                fontSize: 15,
                                fontWeight: FontWeight.w800,
                                color: inkColor,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              'Try another keyword like "cookies", "location", or "delete".',
                              textAlign: TextAlign.center,
                              style: TextStyle(fontSize: 13, color: mutedInk),
                            ),
                            const SizedBox(height: 14),
                            OutlinedButton(
                              onPressed: () {
                                _controller.clear();
                                setState(() => _selectedType = 'All');
                              },
                              child: const Text('Reset search'),
                            ),
                          ],
                        ),
                      )
                    else
                      ...results.map(
                        (item) => Padding(
                          padding: const EdgeInsets.only(bottom: 10),
                          child: _SearchResultCard(
                            item: item,
                            isDark: isDark,
                            onTap: () => _openItem(item),
                          ),
                        ),
                      ),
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

class _SearchResultCard extends StatelessWidget {
  const _SearchResultCard({
    required this.item,
    required this.isDark,
    required this.onTap,
  });

  final LearningItem item;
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
              ? Colors.white.withOpacity(0.06)
              : Colors.white.withOpacity(0.90),
          border: Border.all(
            color: isDark
                ? TracevaColors.softLavender.withOpacity(0.14)
                : TracevaColors.accentViolet.withOpacity(0.14),
          ),
        ),
        child: Row(
          children: [
            Container(
              width: 42,
              height: 42,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(13),
                color: accentColor.withOpacity(isDark ? 0.18 : 0.11),
              ),
              child: Icon(item.icon, size: 20, color: accentColor),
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
                          horizontal: 7,
                          vertical: 2,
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
                            letterSpacing: 0.6,
                            color: accentColor,
                          ),
                        ),
                      ),
                      const SizedBox(width: 7),
                      Text(
                        item.category,
                        style: TextStyle(
                          fontSize: 11,
                          fontWeight: FontWeight.w600,
                          color: mutedInk,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 4),
                  Text(
                    item.title,
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w700,
                      color: inkColor,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    item.subtitle,
                    style: TextStyle(
                      fontSize: 12.2,
                      color: mutedInk,
                      height: 1.3,
                    ),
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
