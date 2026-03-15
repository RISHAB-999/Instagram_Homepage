// lib/widgets/feed_header.dart

import 'package:flutter/material.dart';
import 'package:instagram_clone/utils/theme.dart';

class FeedHeaderWidget extends StatelessWidget {
  const FeedHeaderWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
      decoration: const BoxDecoration(
        color: AppTheme.white,
        border: Border(
          bottom: BorderSide(color: AppTheme.divider, width: 0.5),
        ),
      ),
      child: Row(
        children: [
          // ── Instagram wordmark ──────────────────────────────────────────
          const Text(
            'Instagram',
            style: TextStyle(
              fontFamily: 'serif',
              fontSize: 28,
              fontWeight: FontWeight.w700,
              fontStyle: FontStyle.italic,
              letterSpacing: -1,
              color: AppTheme.black,
            ),
          ),
          const Spacer(),
          // ── Notifications ───────────────────────────────────────────────
          _HeaderButton(
            icon: Icons.favorite_border,
            onTap: () => _snack(context, 'Notifications'),
          ),
          const SizedBox(width: 4),
          // ── Messages ────────────────────────────────────────────────────
          _HeaderButton(
            icon: Icons.send_outlined,
            onTap: () => _snack(context, 'Messages'),
          ),
        ],
      ),
    );
  }

  void _snack(BuildContext context, String label) {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(
      content: Text(label),
      duration: const Duration(seconds: 3),
      backgroundColor: Colors.black87,
      behavior: SnackBarBehavior.floating,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
    ));
  }
}

class _HeaderButton extends StatelessWidget {
  final IconData icon;
  final VoidCallback onTap;

  const _HeaderButton({required this.icon, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.all(6),
        child: Icon(icon, size: 26, color: AppTheme.black),
      ),
    );
  }
}
