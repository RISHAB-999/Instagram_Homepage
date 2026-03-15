// lib/screens/home_screen.dart

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:instagram_clone/providers/feed_provider.dart';
import 'package:instagram_clone/providers/stories_provider.dart';
import 'package:instagram_clone/utils/theme.dart';
import 'package:instagram_clone/widgets/feed_header.dart';
import 'package:instagram_clone/widgets/post_card.dart';
import 'package:instagram_clone/widgets/post_shimmer_loader.dart';
import 'package:instagram_clone/widgets/stories_tray.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final ScrollController _scroll = ScrollController();

  @override
  void initState() {
    super.initState();
    _scroll.addListener(_onScroll);
  }

  @override
  void dispose() {
    _scroll
      ..removeListener(_onScroll)
      ..dispose();
    super.dispose();
  }

  // Trigger pagination when ~2 posts (≈ 800 px) from the bottom
  void _onScroll() {
    final feed = context.read<FeedProvider>();
    if (_scroll.position.pixels >=
        _scroll.position.maxScrollExtent - 800) {
      if (!feed.isLoadingMore) feed.loadMorePosts();
    }
  }

  void _snack(String msg) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(
        content: Text(msg),
        duration: const Duration(seconds: 3),
        backgroundColor: Colors.black87,
        behavior: SnackBarBehavior.floating,
        margin: const EdgeInsets.fromLTRB(16, 0, 16, 24),
        shape:
            RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
      ));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.white,
      body: SafeArea(
        child: CustomScrollView(
          controller: _scroll,
          slivers: [
            // ── Top bar ─────────────────────────────────────────────────────
            const SliverToBoxAdapter(child: FeedHeaderWidget()),

            // ── Stories tray ─────────────────────────────────────────────────
            SliverToBoxAdapter(
              child: Consumer<StoriesProvider>(
                builder: (_, sp, __) => StoriesTrayWidget(
                  stories: sp.stories,
                  isLoading: sp.isLoading,
                ),
              ),
            ),

            // ── Post feed ─────────────────────────────────────────────────────
            Consumer<FeedProvider>(
              builder: (_, feed, __) {
                // ── Shimmer while loading initial batch ──────────────────────
                if (feed.isLoading) {
                  return const SliverToBoxAdapter(
                    child: PostShimmerLoader(itemCount: 3),
                  );
                }

                // ── Empty state ───────────────────────────────────────────────
                if (feed.posts.isEmpty) {
                  return SliverToBoxAdapter(
                    child: Center(
                      child: Padding(
                        padding: const EdgeInsets.all(40),
                        child: Column(
                          children: [
                            Icon(Icons.inbox_outlined,
                                size: 60, color: Colors.grey.shade400),
                            const SizedBox(height: 16),
                            const Text('No posts yet',
                                style: TextStyle(
                                    fontSize: 16,
                                    fontWeight: FontWeight.w600)),
                          ],
                        ),
                      ),
                    ),
                  );
                }

                // ── Posts list ────────────────────────────────────────────────
                return SliverList.builder(
                  itemCount: feed.posts.length + 1, // +1 for footer
                  itemBuilder: (context, index) {
                    // Footer — loading spinner or "all caught up"
                    if (index == feed.posts.length) {
                      if (feed.isLoadingMore) {
                        return const Padding(
                          padding: EdgeInsets.symmetric(vertical: 24),
                          child: Center(
                            child: SizedBox(
                              width: 22,
                              height: 22,
                              child: CircularProgressIndicator(
                                strokeWidth: 2,
                                color: AppTheme.igBlue,
                              ),
                            ),
                          ),
                        );
                      }
                      return const SizedBox(height: 32);
                    }

                    final post = feed.posts[index];

                    return PostCardWidget(
                      post: post,
                      onLikeTap: () => feed.toggleLike(index),
                      onSaveTap: () => feed.toggleSave(index),
                      onCommentTap: () => _snack('Comments — coming soon!'),
                      onShareTap: () => _snack('Share — coming soon!'),
                    );
                  },
                );
              },
            ),
          ],
        ),
      ),

      // ── Bottom navigation bar ──────────────────────────────────────────────
      bottomNavigationBar: const _BottomNav(),
    );
  }
}

// ─── Bottom nav ───────────────────────────────────────────────────────────────

class _BottomNav extends StatefulWidget {
  const _BottomNav();

  @override
  State<_BottomNav> createState() => _BottomNavState();
}

class _BottomNavState extends State<_BottomNav> {
  int _sel = 0;

  @override
  Widget build(BuildContext context) {
    const icons = [
      Icons.home_filled,
      Icons.search,
      Icons.add_box_outlined,
      Icons.movie_outlined,
      Icons.person_outline,
    ];

    return Container(
      height: 52,
      decoration: const BoxDecoration(
        color: AppTheme.white,
        border: Border(top: BorderSide(color: AppTheme.divider, width: 0.5)),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: List.generate(5, (i) {
          final sel = _sel == i;
          return GestureDetector(
            onTap: () => setState(() => _sel = i),
            behavior: HitTestBehavior.opaque,
            child: SizedBox(
              width: 50,
              height: 52,
              child: Center(
                child: Icon(
                  icons[i],
                  size: 27,
                  color: sel
                      ? AppTheme.black
                      : AppTheme.black.withOpacity(0.4),
                ),
              ),
            ),
          );
        }),
      ),
    );
  }
}
