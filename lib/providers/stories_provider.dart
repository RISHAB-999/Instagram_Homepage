// lib/providers/stories_provider.dart

import 'package:flutter/foundation.dart';
import 'package:instagram_clone/models/post.dart';
import 'package:instagram_clone/services/post_repository.dart';

class StoriesProvider extends ChangeNotifier {
  final PostRepository _repo = PostRepository();

  List<Story> _stories = [];
  bool _isLoading = true;

  List<Story> get stories => _stories;
  bool get isLoading => _isLoading;

  StoriesProvider() {
    loadStories();
  }

  Future<void> loadStories() async {
    _isLoading = true;
    notifyListeners();
    try {
      _stories = await _repo.getStories();
    } catch (e) {
      if (kDebugMode) print('StoriesProvider error: $e');
    }
    _isLoading = false;
    notifyListeners();
  }

  void markViewed(int index) {
    if (index < 0 || index >= _stories.length) return;
    _stories[index].isViewed = true;
    notifyListeners();
  }
}
