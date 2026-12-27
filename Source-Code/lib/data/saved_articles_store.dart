import 'package:flutter/foundation.dart';

import 'learning_articles.dart';

/// Reactive store managing bookmarked learning articles across Traceva.
class SavedArticlesStore extends ChangeNotifier {
  SavedArticlesStore._();

  static final SavedArticlesStore instance = SavedArticlesStore._();

  final Set<String> _savedIds = {'understanding_footprint'};

  int get savedCount => _savedIds.length;

  bool isSaved(String articleId) => _savedIds.contains(articleId);

  List<LearningArticle> get savedArticles => LearningArticlesData.articles
      .where((article) => _savedIds.contains(article.id))
      .toList();

  /// Toggles bookmark status for [articleId] and returns the new state.
  bool toggleSave(String articleId) {
    final added = !_savedIds.contains(articleId);
    if (added) {
      _savedIds.add(articleId);
    } else {
      _savedIds.remove(articleId);
    }
    notifyListeners();
    return added;
  }

  void remove(String articleId) {
    if (_savedIds.remove(articleId)) {
      notifyListeners();
    }
  }

  void clearAll() {
    if (_savedIds.isEmpty) return;
    _savedIds.clear();
    notifyListeners();
  }
}
