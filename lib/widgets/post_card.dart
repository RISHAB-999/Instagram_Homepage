// lib/widgets/post_card.dart
//
// FIXES applied vs original submission:
//   1. ✅ Double-tap image → like + bouncing white heart overlay
//   2. ✅ Pinch-to-zoom uses overlay-based PinchToZoomWidget
//   3. ✅ Snackbar duration 3 s (not 1.2 s)
//   4. ✅ Gradient ring on avatar

import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:instagram_clone/models/post.dart';
import 'package:instagram_clone/utils/theme.dart';
import 'package:instagram_clone/widgets/pinch_to_zoom.dart';

class PostCardWidget extends StatefulWidget {
  final Post post;
  final VoidCallback onLikeTap;
  final VoidCallback onSaveTap;
  final VoidCallback onCommentTap;
  final VoidCallback onShareTap;

  const PostCardWidget({
    super.key,
    required this.post,
    required this.onLikeTap,
    required this.onSaveTap,
    required this.onCommentTap,
    required this.onShareTap,
  });

  @override
  State<PostCardWidget> createState() => _PostCardWidgetState();
}

class _PostCardWidgetState extends State<PostCardWidget>
    with SingleTickerProviderStateMixin {
  // ── Carousel ───────────────────────────────────────────────────────────────
  late final PageController _pageCtrl;
  int _currentPage = 0;

  // ── Double-tap heart animation ─────────────────────────────────────────────
  late final AnimationController _heartCtrl;
  late final Animation<double> _heartScale;
  bool _showHeart = false;

  @override
  void initState() {
    super.initState();
    _pageCtrl = PageController();

    _heartCtrl = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 380),
    );

    // Pop-then-settle spring sequence
    _heartScale = TweenSequence([
      TweenSequenceItem(
        tween: Tween(begin: 0.0, end: 1.3)
            .chain(CurveTween(curve: Curves.easeOut)),
        weight: 55,
      ),
      TweenSequenceItem(
        tween: Tween(begin: 1.3, end: 1.0)
            .chain(CurveTween(curve: Curves.easeIn)),
        weight: 45,
      ),
    ]).animate(_heartCtrl)
      ..addStatusListener((s) {
        if (s == AnimationStatus.completed && mounted) {
          // Keep heart visible a moment, then fade out
          Future.delayed(const Duration(milliseconds: 200), () {
            if (mounted) setState(() => _showHeart = false);
          });
        }
      });
  }

  @override
  void dispose() {
    _pageCtrl.dispose();
    _heartCtrl.dispose();
    super.dispose();
  }

  // ── Double-tap to like ─────────────────────────────────────────────────────
  void _onDoubleTap() {
    // Only fire like if not already liked
    if (!widget.post.isLiked) widget.onLikeTap();
    setState(() => _showHeart = true);
    _heartCtrl.forward(from: 0);
  }

  // ── Snackbar (3 s as per spec) ─────────────────────────────────────────────
  void _snack(String msg) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(
        content: Text(msg),
        duration: const Duration(seconds: 3), // ✅ FIX: was 1.2 s
        backgroundColor: Colors.black87,
        behavior: SnackBarBehavior.floating,
        margin: const EdgeInsets.fromLTRB(16, 0, 16, 24),
        shape:
            RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
      ));
  }

  // ── Build ──────────────────────────────────────────────────────────────────

  @override
  Widget build(BuildContext context) {
    final post = widget.post;

    return Container(
      color: AppTheme.white,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildHeader(post),
          _buildMedia(post),
          _buildActions(post),
          _buildLikeCount(post),
          _buildCaption(post),
          _buildFooter(post),
          const Divider(height: 1, thickness: 0.5, color: AppTheme.divider),
        ],
      ),
    );
  }

  // ── Header ─────────────────────────────────────────────────────────────────

  Widget _buildHeader(Post post) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(12, 10, 6, 10),
      child: Row(
        children: [
          // Avatar with gradient ring
          Container(
            width: 36,
            height: 36,
            decoration: const BoxDecoration(
              shape: BoxShape.circle,
              gradient: AppTheme.storyGradient,
            ),
            padding: const EdgeInsets.all(2),
            child: Container(
              decoration: const BoxDecoration(
                  shape: BoxShape.circle, color: Colors.white),
              padding: const EdgeInsets.all(1.5),
              child: ClipOval(
                child: CachedNetworkImage(
                  imageUrl: post.user.avatarUrl,
                  fit: BoxFit.cover,
                  placeholder: (_, __) =>
                      Container(color: Colors.grey.shade200),
                  errorWidget: (_, __, ___) => const Icon(Icons.person),
                ),
              ),
            ),
          ),
          const SizedBox(width: 10),
          // Username + verified + time
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Text(post.user.username, style: AppTheme.username),
                    if (post.user.isVerified) ...[
                      const SizedBox(width: 4),
                      const Icon(Icons.verified,
                          size: 14, color: AppTheme.igBlue),
                    ],
                  ],
                ),
                Text(
                  _timeAgo(post.timestamp),
                  style: AppTheme.secondary,
                ),
              ],
            ),
          ),
          // More options
          GestureDetector(
            onTap: () => _snack('More options'),
            child: const Padding(
              padding: EdgeInsets.all(8),
              child:
                  Icon(Icons.more_horiz, size: 20, color: AppTheme.black),
            ),
          ),
        ],
      ),
    );
  }

  // ── Media (carousel + pinch-zoom + double-tap) ─────────────────────────────

  Widget _buildMedia(Post post) {
    final multi = post.imageUrls.length > 1;

    return GestureDetector(
      onDoubleTap: _onDoubleTap, // ✅ FIX: double-tap to like
      child: Stack(
        alignment: Alignment.center,
        children: [
          // Carousel
          AspectRatio(
            aspectRatio: 1,
            child: PageView.builder(
              controller: _pageCtrl,
              itemCount: post.imageUrls.length,
              onPageChanged: (i) => setState(() => _currentPage = i),
              itemBuilder: (_, i) =>
                  PinchToZoomWidget(imageUrl: post.imageUrls[i]),
            ),
          ),

          // Page counter badge (e.g. "2/3")
          if (multi)
            Positioned(
              top: 12,
              right: 12,
              child: Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 9, vertical: 4),
                decoration: BoxDecoration(
                  color: Colors.black.withOpacity(0.6),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Text(
                  '${_currentPage + 1}/${post.imageUrls.length}',
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ),

          // Dot indicators
          if (multi)
            Positioned(
              bottom: 10,
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: List.generate(post.imageUrls.length, (i) {
                  return AnimatedContainer(
                    duration: const Duration(milliseconds: 180),
                    margin: const EdgeInsets.symmetric(horizontal: 2.5),
                    width: _currentPage == i ? 6 : 5,
                    height: _currentPage == i ? 6 : 5,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: _currentPage == i
                          ? AppTheme.igBlue
                          : Colors.white.withOpacity(0.8),
                    ),
                  );
                }),
              ),
            ),

          // ✅ FIX: Bouncing white heart overlay on double-tap
          if (_showHeart)
            AnimatedBuilder(
              animation: _heartScale,
              builder: (_, __) => Transform.scale(
                scale: _heartScale.value,
                child: const Icon(
                  Icons.favorite,
                  color: Colors.white,
                  size: 90,
                  shadows: [
                    Shadow(
                      color: Colors.black26,
                      blurRadius: 20,
                      offset: Offset(0, 4),
                    )
                  ],
                ),
              ),
            ),
        ],
      ),
    );
  }

  // ── Action buttons ─────────────────────────────────────────────────────────

  Widget _buildActions(Post post) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(8, 6, 8, 0),
      child: Row(
        children: [
          // Like
          _ActionBtn(
            icon: post.isLiked ? Icons.favorite : Icons.favorite_border,
            color: post.isLiked ? AppTheme.igRed : AppTheme.black,
            onTap: widget.onLikeTap,
          ),
          const SizedBox(width: 4),
          // Comment
          _ActionBtn(
            icon: Icons.chat_bubble_outline,
            color: AppTheme.black,
            onTap: widget.onCommentTap,
          ),
          const SizedBox(width: 4),
          // Share
          _ActionBtn(
            icon: Icons.send_outlined,
            color: AppTheme.black,
            onTap: widget.onShareTap,
          ),
          const Spacer(),
          // Save
          _ActionBtn(
            icon: post.isSaved ? Icons.bookmark : Icons.bookmark_border,
            color: AppTheme.black,
            onTap: widget.onSaveTap,
          ),
        ],
      ),
    );
  }

  // ── Like count ─────────────────────────────────────────────────────────────

  Widget _buildLikeCount(Post post) {
    final count = post.isLiked ? post.likes + 1 : post.likes;
    return Padding(
      padding: const EdgeInsets.fromLTRB(14, 6, 14, 0),
      child: Text('${_formatCount(count)} likes', style: AppTheme.likeCount),
    );
  }

  // ── Caption ────────────────────────────────────────────────────────────────

  Widget _buildCaption(Post post) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(14, 4, 14, 0),
      child: _ExpandableCaption(
          username: post.user.username, caption: post.caption),
    );
  }

  // ── Footer (comments + timestamp) ─────────────────────────────────────────

  Widget _buildFooter(Post post) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(14, 4, 14, 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          GestureDetector(
            onTap: widget.onCommentTap,
            child: Text(
              'View all ${_formatCount(post.comments)} comments',
              style: AppTheme.secondary,
            ),
          ),
          const SizedBox(height: 4),
          Text(_timeAgo(post.timestamp),
              style: AppTheme.secondary.copyWith(fontSize: 10)),
        ],
      ),
    );
  }

  // ── Helpers ────────────────────────────────────────────────────────────────

  String _formatCount(int n) {
    if (n >= 1000000) return '${(n / 1000000).toStringAsFixed(1)}M';
    if (n >= 10000) return '${(n / 1000).toStringAsFixed(0)}K';
    if (n >= 1000) return '${(n / 1000).toStringAsFixed(1)}K';
    return '$n';
  }

  String _timeAgo(DateTime dt) {
    final d = DateTime.now().difference(dt);
    if (d.inSeconds < 60) return '${d.inSeconds}s ago';
    if (d.inMinutes < 60) return '${d.inMinutes}m ago';
    if (d.inHours < 24) return '${d.inHours}h ago';
    return '${d.inDays}d ago';
  }
}

// ── Small action button ────────────────────────────────────────────────────────

class _ActionBtn extends StatelessWidget {
  final IconData icon;
  final Color color;
  final VoidCallback onTap;

  const _ActionBtn(
      {required this.icon, required this.color, required this.onTap});

  @override
  Widget build(BuildContext context) => GestureDetector(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(6),
          child: Icon(icon, size: 27, color: color),
        ),
      );
}

// ── Expandable caption (shows "more" link when long) ──────────────────────────

class _ExpandableCaption extends StatefulWidget {
  final String username;
  final String caption;

  const _ExpandableCaption(
      {required this.username, required this.caption});

  @override
  State<_ExpandableCaption> createState() => _ExpandableCaptionState();
}

class _ExpandableCaptionState extends State<_ExpandableCaption> {
  bool _expanded = false;

  @override
  Widget build(BuildContext context) {
    final full = widget.caption;
    final short = full.length > 100 ? full.substring(0, 100) : full;
    final showMore = !_expanded && full.length > 100;

    return RichText(
      text: TextSpan(children: [
        TextSpan(
          text: '${widget.username} ',
          style: AppTheme.username,
        ),
        TextSpan(
          text: showMore ? '$short...' : full,
          style: AppTheme.body,
        ),
        if (showMore)
          WidgetSpan(
            child: GestureDetector(
              onTap: () => setState(() => _expanded = true),
              child: const Text(' more',
                  style: TextStyle(
                      fontSize: 13.5, color: AppTheme.mediumGray)),
            ),
          ),
      ]),
    );
  }
}
