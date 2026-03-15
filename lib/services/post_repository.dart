// lib/services/post_repository.dart

import 'package:instagram_clone/models/post.dart';

class PostRepository {
  static const List<Map<String, dynamic>> _mockPosts = [
    {
      'id': '1',
      'user': {
        'id': 'u1',
        'username': 'natgeo',
        'name': 'National Geographic',
        'avatarUrl': 'https://images.unsplash.com/photo-1494790108377-be9c29b29330?w=200&h=200&fit=crop&crop=face',
        'isVerified': true,
      },
      'imageUrls': [
        'https://images.unsplash.com/photo-1506905925346-21bda4d32df4?w=1080&fit=crop',
      ],
      'caption': 'The jagged peaks of Patagonia pierce the sky at dawn 🏔️ Every hike here feels like stepping into a painting. #Patagonia #NatGeo #Adventure',
      'likes': 847293,
      'comments': 3812,
    },
    {
      'id': '2',
      'user': {
        'id': 'u2',
        'username': 'nasa',
        'name': 'NASA',
        'avatarUrl': 'https://images.unsplash.com/photo-1507003211169-0a1dd7228f2d?w=200&h=200&fit=crop&crop=face',
        'isVerified': true,
      },
      'imageUrls': [
        'https://images.unsplash.com/photo-1446776653964-20c1d3a81b06?w=1080&fit=crop',
        'https://images.unsplash.com/photo-1451187580459-43490279c0fa?w=1080&fit=crop',
        'https://images.unsplash.com/photo-1614732414444-096e5f1122d5?w=1080&fit=crop',
      ],
      'caption': 'Earth from 408 km above. Our pale blue dot — the only home we have ever known 🌍 #NASA #Space #Earth',
      'likes': 1203481,
      'comments': 7421,
    },
    {
      'id': '3',
      'user': {
        'id': 'u3',
        'username': 'foodie.tales',
        'name': 'Foodie Tales',
        'avatarUrl': 'https://images.unsplash.com/photo-1438761681033-6461ffad8d80?w=200&h=200&fit=crop&crop=face',
        'isVerified': false,
      },
      'imageUrls': [
        'https://images.unsplash.com/photo-1546069901-ba9599a7e63c?w=1080&fit=crop',
        'https://images.unsplash.com/photo-1565299624946-b28f40a0ae38?w=1080&fit=crop',
      ],
      'caption': 'Ramen at 2AM hits different in Tokyo. The broth had been simmering for 18 hours 🍜 #TokyoFood #Ramen #Japan',
      'likes': 24873,
      'comments': 412,
    },
    {
      'id': '4',
      'user': {
        'id': 'u4',
        'username': 'wildlifeplanet',
        'name': 'Wildlife Planet',
        'avatarUrl': 'https://images.unsplash.com/photo-1500648767791-00dcc994a43e?w=200&h=200&fit=crop&crop=face',
        'isVerified': true,
      },
      'imageUrls': [
        'https://images.unsplash.com/photo-1474511320723-9a56873867b5?w=1080&fit=crop',
        'https://images.unsplash.com/photo-1518020382113-a7e8fc38eac9?w=1080&fit=crop',
        'https://images.unsplash.com/photo-1437622368342-7a3d73a34c8f?w=1080&fit=crop',
      ],
      'caption': 'The Great Migration — 1.5 million wildebeest crossing the Mara River 🦁 Witnessing this was life-changing. #Wildlife #Serengeti #Africa',
      'likes': 92847,
      'comments': 1834,
    },
    {
      'id': '5',
      'user': {
        'id': 'u5',
        'username': 'minimal.living',
        'name': 'Minimal Living',
        'avatarUrl': 'https://images.unsplash.com/photo-1544005313-94ddf0286df2?w=200&h=200&fit=crop&crop=face',
        'isVerified': false,
      },
      'imageUrls': [
        'https://images.unsplash.com/photo-1586023492125-27b2c045efd7?w=1080&fit=crop',
      ],
      'caption': 'Less is more. A clean space = a clear mind ✨ #MinimalDesign #Interior #Hygge',
      'likes': 18293,
      'comments': 287,
    },
    {
      'id': '6',
      'user': {
        'id': 'u6',
        'username': 'surfingmag',
        'name': 'Surfing Magazine',
        'avatarUrl': 'https://images.unsplash.com/photo-1535713875002-d1d0cf377fde?w=200&h=200&fit=crop&crop=face',
        'isVerified': true,
      },
      'imageUrls': [
        'https://images.unsplash.com/photo-1502680390469-be75c86b636f?w=1080&fit=crop',
        'https://images.unsplash.com/photo-1455264745730-cb3b76250ae8?w=1080&fit=crop',
      ],
      'caption': 'Riding the Banzai Pipeline — the most dangerous wave on Earth 🌊 #Surfing #Pipeline #Hawaii',
      'likes': 231048,
      'comments': 4102,
    },
    {
      'id': '7',
      'user': {
        'id': 'u7',
        'username': 'street.portraits',
        'name': 'Street Portraits',
        'avatarUrl': 'https://images.unsplash.com/photo-1580489944761-15a19d654956?w=200&h=200&fit=crop&crop=face',
        'isVerified': false,
      },
      'imageUrls': [
        'https://images.unsplash.com/photo-1531746020798-e6953c6e8e04?w=1080&fit=crop',
      ],
      'caption': 'Stories in every face. This city never sleeps and neither does its spirit 📸 #StreetPhotography #Mumbai #Portraits',
      'likes': 47291,
      'comments': 823,
    },
    {
      'id': '8',
      'user': {
        'id': 'u8',
        'username': 'theplantdiary',
        'name': 'The Plant Diary',
        'avatarUrl': 'https://images.unsplash.com/photo-1527980965255-d3b416303d12?w=200&h=200&fit=crop&crop=face',
        'isVerified': false,
      },
      'imageUrls': [
        'https://images.unsplash.com/photo-1416879595882-3373a0480b5b?w=1080&fit=crop',
        'https://images.unsplash.com/photo-1463936575829-25148e1db1b8?w=1080&fit=crop',
        'https://images.unsplash.com/photo-1459156212016-c812468e2115?w=1080&fit=crop',
      ],
      'caption': 'Spring in Keukenhof — 7 million tulips in bloom 🌷 Come for the flowers, stay forever. #Tulips #Spring #Netherlands',
      'likes': 156023,
      'comments': 2341,
    },
    {
      'id': '9',
      'user': {
        'id': 'u9',
        'username': 'canyon.runner',
        'name': 'Canyon Runner',
        'avatarUrl': 'https://images.unsplash.com/photo-1507209382457-0adb802a36f7?w=200&h=200&fit=crop&crop=face',
        'isVerified': false,
      },
      'imageUrls': [
        'https://images.unsplash.com/photo-1474044159687-1ee9f3a51722?w=1080&fit=crop',
      ],
      'caption': 'Light beams through Antelope Canyon. Some places genuinely feel spiritual 🙏 #AntelopeCanyon #Arizona',
      'likes': 78430,
      'comments': 1209,
    },
    {
      'id': '10',
      'user': {
        'id': 'u10',
        'username': 'architecturaldigest',
        'name': 'Architectural Digest',
        'avatarUrl': 'https://images.unsplash.com/photo-1494790108377-be9c29b29330?w=200&h=200&fit=crop&crop=face',
        'isVerified': true,
      },
      'imageUrls': [
        'https://images.unsplash.com/photo-1570077188670-e3a8d69ac5ff?w=1080&fit=crop',
      ],
      'caption': 'The timeless blue domes of Oia. Whitewashed walls against an endless Aegean sky 🇬🇷 #Santorini #Architecture',
      'likes': 381920,
      'comments': 2109,
    },
  ];

  static const List<Map<String, dynamic>> _mockStories = [
    {
      'id': 'story_1',
      'username': 'natgeo',
      'avatarUrl': 'https://images.unsplash.com/photo-1494790108377-be9c29b29330?w=150&h=150&fit=crop&crop=face',
      'isVerified': true,
      'isViewed': false,
    },
    {
      'id': 'story_2',
      'username': 'nasa',
      'avatarUrl': 'https://images.unsplash.com/photo-1507003211169-0a1dd7228f2d?w=150&h=150&fit=crop&crop=face',
      'isVerified': true,
      'isViewed': false,
    },
    {
      'id': 'story_3',
      'username': 'foodie.tales',
      'avatarUrl': 'https://images.unsplash.com/photo-1438761681033-6461ffad8d80?w=150&h=150&fit=crop&crop=face',
      'isVerified': false,
      'isViewed': true,
    },
    {
      'id': 'story_4',
      'username': 'wildlifeplanet',
      'avatarUrl': 'https://images.unsplash.com/photo-1500648767791-00dcc994a43e?w=150&h=150&fit=crop&crop=face',
      'isVerified': false,
      'isViewed': false,
    },
    {
      'id': 'story_5',
      'username': 'minimal.living',
      'avatarUrl': 'https://images.unsplash.com/photo-1544005313-94ddf0286df2?w=150&h=150&fit=crop&crop=face',
      'isVerified': false,
      'isViewed': false,
    },
    {
      'id': 'story_6',
      'username': 'surfingmag',
      'avatarUrl': 'https://images.unsplash.com/photo-1535713875002-d1d0cf377fde?w=150&h=150&fit=crop&crop=face',
      'isVerified': true,
      'isViewed': true,
    },
    {
      'id': 'story_7',
      'username': 'street.portraits',
      'avatarUrl': 'https://images.unsplash.com/photo-1580489944761-15a19d654956?w=150&h=150&fit=crop&crop=face',
      'isVerified': false,
      'isViewed': false,
    },
  ];

  /// Fetches first page of posts with 1.5 s simulated latency.
  Future<List<Post>> getInitialPosts() async {
    await Future.delayed(const Duration(milliseconds: 1500));
    return _parsePosts(_mockPosts);
  }

  /// Fetches subsequent pages with 1.5 s simulated latency.
  Future<List<Post>> getMorePosts(int page) async {
    await Future.delayed(const Duration(milliseconds: 1500));
    final extra = <Map<String, dynamic>>[];
    for (int i = 0; i < 10; i++) {
      final base = Map<String, dynamic>.from(
          _mockPosts[i % _mockPosts.length]);
      extra.add({
        ...base,
        'id': '${page}_$i',
        'caption': '${base['caption']} • Page $page',
        'likes': (base['likes'] as int) + page * 50 + i * 10,
        'comments': (base['comments'] as int) + page * 10,
      });
    }
    return _parsePosts(extra);
  }

  /// Fetches stories — no latency needed (lightweight).
  Future<List<Story>> getStories() async {
    await Future.delayed(const Duration(milliseconds: 600));
    return _mockStories.map((s) {
      final user = User(
        id: s['id'] as String,
        username: s['username'] as String,
        name: s['username'] as String,
        avatarUrl: s['avatarUrl'] as String,
        isVerified: s['isVerified'] as bool,
      );
      return Story(
        id: s['id'] as String,
        user: user,
        imageUrl: s['avatarUrl'] as String,
        timestamp: DateTime.now().subtract(const Duration(hours: 2)),
        isViewed: s['isViewed'] as bool,
      );
    }).toList();
  }

  static List<Post> _parsePosts(List<Map<String, dynamic>> data) {
    return data.asMap().entries.map((entry) {
      final i = entry.key;
      final p = entry.value;
      final u = p['user'] as Map<String, dynamic>;
      return Post(
        id: p['id'] as String,
        user: User(
          id: u['id'] as String,
          username: u['username'] as String,
          name: u['name'] as String,
          avatarUrl: u['avatarUrl'] as String,
          isVerified: (u['isVerified'] as bool?) ?? false,
        ),
        imageUrls: List<String>.from(p['imageUrls'] as List),
        caption: p['caption'] as String,
        likes: p['likes'] as int,
        comments: p['comments'] as int,
        timestamp: DateTime.now().subtract(Duration(hours: i + 1)),
      );
    }).toList();
  }
}
