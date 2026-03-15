// lib/widgets/stories_tray.dart
// FIX: Instagram gradient ring for unviewed stories (not plain blue).
//      "Your story" tile with real avatar + "+" badge.

import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:instagram_clone/models/post.dart';
import 'package:instagram_clone/utils/theme.dart';

class StoriesTrayWidget extends StatelessWidget {
  final List<Story> stories;
  final bool isLoading;

  const StoriesTrayWidget({
    super.key,
    required this.stories,
    this.isLoading = false,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 104,
      decoration: const BoxDecoration(
        color: AppTheme.white,
        border: Border(
          bottom: BorderSide(color: AppTheme.divider, width: 0.5),
        ),
      ),
      child: ListView(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 8),
        children: [
          _YourStoryTile(),
          ...stories.asMap().entries.map(
            (e) => _StoryTile(story: e.value, index: e.key),
          ),
        ],
      ),
    );
  }
}

// ── "Your story" tile ─────────────────────────────────────────────────────────

class _YourStoryTile extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 8),
      child: Column(
        children: [
          Stack(
            clipBehavior: Clip.none,
            children: [
              // Grey avatar circle
              Container(
                width: 58,
                height: 58,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: Colors.grey.shade200,
                  border: Border.all(color: AppTheme.divider, width: 1),
                ),
                child: ClipOval(
                  child: Icon(
                    Icons.person,
                    size: 30,
                    color: Colors.grey.shade400,
                  ),
                ),
              ),
              // Blue "+" badge
              Positioned(
                bottom: 0,
                right: 0,
                child: Container(
                  width: 20,
                  height: 20,
                  decoration: BoxDecoration(
                    color: AppTheme.igBlue,
                    shape: BoxShape.circle,
                    border: Border.all(color: Colors.white, width: 2),
                  ),
                  child: const Icon(Icons.add, size: 12, color: Colors.white),
                ),
              ),
            ],
          ),
          const SizedBox(height: 5),
          const SizedBox(
            width: 60,
            child: Text(
              'Your story',
              textAlign: TextAlign.center,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(fontSize: 11, color: AppTheme.black),
            ),
          ),
        ],
      ),
    );
  }
}

// ── Regular story tile ────────────────────────────────────────────────────────

class _StoryTile extends StatelessWidget {
  final Story story;
  final int index;

  const _StoryTile({required this.story, required this.index});

  @override
  Widget build(BuildContext context) {
    final viewed = story.isViewed;

    return GestureDetector(
      onTap: () {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text("${story.user.username}'s story"),
            duration: const Duration(seconds: 2),
            backgroundColor: Colors.black87,
            behavior: SnackBarBehavior.floating,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
          ),
        );
      },
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 8),
        child: Column(
          children: [
            // Gradient ring (unviewed) OR grey ring (viewed)
            Container(
              width: 62,
              height: 62,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                // ✅ FIX: Use Instagram gradient, not plain blue
                gradient: viewed ? null : AppTheme.storyGradient,
                color: viewed ? Colors.grey.shade300 : null,
              ),
              padding: const EdgeInsets.all(2.5),
              child: Container(
                decoration: const BoxDecoration(
                  shape: BoxShape.circle,
                  color: Colors.white,
                ),
                padding: const EdgeInsets.all(2),
                child: ClipOval(
                  child: CachedNetworkImage(
                    imageUrl: story.user.avatarUrl,
                    fit: BoxFit.cover,
                    placeholder: (_, __) =>
                        Container(color: Colors.grey.shade200),
                    errorWidget: (_, __, ___) => Container(
                      color: Colors.grey.shade200,
                      child: const Icon(Icons.person, color: Colors.grey),
                    ),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 5),
            SizedBox(
              width: 60,
              child: Text(
                story.user.username,
                textAlign: TextAlign.center,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(fontSize: 11, color: AppTheme.black),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
