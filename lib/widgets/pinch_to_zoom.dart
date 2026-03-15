// lib/widgets/pinch_to_zoom.dart
//
// FIX: The previous InteractiveViewer approach kept the image clipped inside
// its container — it did NOT scale "over the UI" as required by the brief.
//
// This implementation:
//   1. Shows the normal image when idle.
//   2. On pinch-start, inserts an OverlayEntry that draws the zoomed image
//      on top of EVERYTHING (nav bars, other posts, etc.).
//   3. On pinch-end, runs a spring-back animation then removes the overlay.

import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';

class PinchToZoomWidget extends StatefulWidget {
  final String imageUrl;
  const PinchToZoomWidget({super.key, required this.imageUrl});

  @override
  State<PinchToZoomWidget> createState() => _PinchToZoomWidgetState();
}

class _PinchToZoomWidgetState extends State<PinchToZoomWidget>
    with SingleTickerProviderStateMixin {
  // ── Animation ──────────────────────────────────────────────────────────────
  late final AnimationController _ctrl;
  Animation<double>? _scaleAnim;
  Animation<Offset>? _offsetAnim;

  // ── Gesture tracking ───────────────────────────────────────────────────────
  double _scale = 1.0;
  double _prevScale = 1.0;
  Offset _offset = Offset.zero;
  Offset _prevOffset = Offset.zero;

  OverlayEntry? _overlay;
  final GlobalKey _imgKey = GlobalKey();

  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 250),
    )..addStatusListener((status) {
        if (status == AnimationStatus.completed) {
          _removeOverlay();
          _scale = 1.0;
          _offset = Offset.zero;
        }
      });
  }

  @override
  void dispose() {
    _removeOverlay();
    _ctrl.dispose();
    super.dispose();
  }

  // ── Overlay helpers ────────────────────────────────────────────────────────

  void _showOverlay(Offset globalOrigin, Size size) {
    _overlay = OverlayEntry(builder: (_) {
      return _ZoomedOverlay(
        imageUrl: widget.imageUrl,
        origin: globalOrigin,
        size: size,
        scaleGetter: () =>
            _ctrl.isAnimating ? _scaleAnim!.value : _scale,
        offsetGetter: () =>
            _ctrl.isAnimating ? _offsetAnim!.value : _offset,
        animation: _ctrl,
      );
    });
    Overlay.of(context).insert(_overlay!);
  }

  void _removeOverlay() {
    _overlay?.remove();
    _overlay = null;
  }

  // ── Gesture callbacks ──────────────────────────────────────────────────────

  void _onScaleStart(ScaleStartDetails d) {
    _prevScale = _scale;
    _prevOffset = _offset;
  }

  void _onScaleUpdate(ScaleUpdateDetails d) {
    if (d.pointerCount < 2) return; // Pinch only — ignore single-finger pan

    final box = _imgKey.currentContext?.findRenderObject() as RenderBox?;
    if (box == null) return;

    setState(() {
      _scale = (_prevScale * d.scale).clamp(1.0, 5.0);
      _offset = _prevOffset + d.focalPointDelta;
    });

    if (_overlay == null) {
      _showOverlay(box.localToGlobal(Offset.zero), box.size);
    } else {
      _overlay!.markNeedsBuild();
    }
  }

  void _onScaleEnd(ScaleEndDetails d) {
    if (_scale <= 1.0) return;

    // Animate scale + offset back to identity
    _scaleAnim = Tween<double>(begin: _scale, end: 1.0).animate(
      CurvedAnimation(parent: _ctrl, curve: Curves.easeOutCubic),
    );
    _offsetAnim = Tween<Offset>(begin: _offset, end: Offset.zero).animate(
      CurvedAnimation(parent: _ctrl, curve: Curves.easeOutCubic),
    );

    _ctrl.forward(from: 0);
    _overlay?.markNeedsBuild();
  }

  // ── Build ──────────────────────────────────────────────────────────────────

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      key: _imgKey,
      onScaleStart: _onScaleStart,
      onScaleUpdate: _onScaleUpdate,
      onScaleEnd: _onScaleEnd,
      child: CachedNetworkImage(
        imageUrl: widget.imageUrl,
        fit: BoxFit.cover,
        width: double.infinity,
        height: double.infinity,
        placeholder: (_, __) => Container(color: Colors.grey.shade200),
        errorWidget: (_, __, ___) => Container(
          color: Colors.grey.shade200,
          child: const Center(
            child: Icon(Icons.broken_image_outlined,
                color: Colors.grey, size: 40),
          ),
        ),
      ),
    );
  }
}

// ── The overlay widget rendered above everything ───────────────────────────────

class _ZoomedOverlay extends StatelessWidget {
  final String imageUrl;
  final Offset origin;
  final Size size;
  final double Function() scaleGetter;
  final Offset Function() offsetGetter;
  final Animation<double> animation;

  const _ZoomedOverlay({
    required this.imageUrl,
    required this.origin,
    required this.size,
    required this.scaleGetter,
    required this.offsetGetter,
    required this.animation,
  });

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: animation,
      builder: (_, __) {
        final s = scaleGetter();
        final o = offsetGetter();

        return Positioned(
          left: origin.dx + o.dx,
          top: origin.dy + o.dy,
          width: size.width,
          height: size.height,
          child: IgnorePointer(
            child: Transform.scale(
              scale: s,
              child: CachedNetworkImage(
                imageUrl: imageUrl,
                fit: BoxFit.cover,
                width: size.width,
                height: size.height,
              ),
            ),
          ),
        );
      },
    );
  }
}
