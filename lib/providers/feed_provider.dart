// lib/providers/feed_provider.dart

import 'package:flutter/foundation.dart';
import 'package:instagram_clone/models/post.dart';
import 'package:instagram_clone/services/post_repository.dart';

class FeedProvider extends ChangeNotifier {
  final PostRepository _repo = PostRepository();

  List<Post> _posts = [];
  bool _isLoading = true;
  bool _isLoadingMore = false;
  int _currentPage = 0;

  List<Post> get posts => _posts;
  bool get isLoading => _isLoading;
  bool get isLoadingMore => _isLoadingMore;

  FeedProvider() {
    loadInitialPosts();
  }

  Future<void> loadInitialPosts() async {
    _isLoading = true;
    notifyListeners();
    try {
      _posts = await _repo.getInitialPosts();
      _currentPage = 0;
    } catch (e) {
      if (kDebugMode) print('FeedProvider error: $e');
    }
    _isLoading = false;
    notifyListeners();
  }

  Future<void> loadMorePosts() async {
    if (_isLoadingMore) return;
    _isLoadingMore = true;
    notifyListeners();
    try {
      _currentPage++;
      final more = await _repo.getMorePosts(_currentPage);
      _posts.addAll(more);
    } catch (e) {
      if (kDebugMode) print('FeedProvider loadMore error: $e');
      _currentPage--;
    }
    _isLoadingMore = false;
    notifyListeners();
  }

  void toggleLike(int index) {
    if (index < 0 || index >= _posts.length) return;
    _posts[index].toggleLike();
    notifyListeners();
  }

  void toggleSave(int index) {
    if (index < 0 || index >= _posts.length) return;
    _posts[index].toggleSave();
    notifyListeners();
  }
}
