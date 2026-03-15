// lib/models/post.dart

class Post {
  final String id;
  final User user;
  final List<String> imageUrls;
  final String caption;
  final int likes;
  final int comments;
  final DateTime timestamp;
  bool isLiked;
  bool isSaved;

  Post({
    required this.id,
    required this.user,
    required this.imageUrls,
    required this.caption,
    required this.likes,
    required this.comments,
    required this.timestamp,
    this.isLiked = false,
    this.isSaved = false,
  });

  void toggleLike() => isLiked = !isLiked;
  void toggleSave() => isSaved = !isSaved;
}

class User {
  final String id;
  final String username;
  final String name;
  final String avatarUrl;
  final bool isVerified;

  User({
    required this.id,
    required this.username,
    required this.name,
    required this.avatarUrl,
    this.isVerified = false,
  });
}

class Story {
  final String id;
  final User user;
  final String imageUrl;
  final DateTime timestamp;
  bool isViewed;

  Story({
    required this.id,
    required this.user,
    required this.imageUrl,
    required this.timestamp,
    this.isViewed = false,
  });
}
