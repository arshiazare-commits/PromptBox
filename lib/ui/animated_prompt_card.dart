import 'package:flutter/material.dart';

/// Wraps tap targets with press-scale feedback (0.96) + entrance stagger.
class PressableCard extends StatefulWidget {
  final Widget child; final VoidCallback onTap; final int index;
  const PressableCard({super.key, required this.child, required this.onTap, this.index = 0});
  @override State<PressableCard> createState() => _PressableCardState();
}
class _PressableCardState extends State<PressableCard> with SingleTickerProviderStateMixin {
  late final AnimationController _c = AnimationController(vsync: this, duration: const Duration(milliseconds: 140));
  late final Animation<double> _scale = Tween<double>(begin: 1, end: 0.96).animate(CurvedAnimation(parent: _c, curve: Curves.easeOut));
  bool _entered = false;
  @override void initState() { super.initState(); WidgetsBinding.instance.addPostFrameCallback((_) { if (mounted) setState(() => _entered = true); }); }
  @override void dispose() { _c.dispose(); super.dispose(); }
  @override Widget build(BuildContext context) {
    final delay = Duration(milliseconds: 60 * (widget.index % 8));
    return AnimatedOpacity(opacity: _entered ? 1 : 0, duration: Duration(milliseconds: 350 + delay.inMilliseconds), curve: Curves.easeOut,
      child: AnimatedPadding(padding: EdgeInsets.only(top: _entered ? 0 : 24), duration: Duration(milliseconds: 350 + delay.inMilliseconds), curve: Curves.easeOut,
        child: GestureDetector(behavior: HitTestBehavior.opaque,
          onTapDown: (_) => _c.forward(), onTapUp: (_) => _c.reverse(), onTapCancel: () => _c.reverse(),
          onTap: widget.onTap,
          child: ScaleTransition(scale: _scale, child: widget.child))));
  }
}

/// Animated page-route transition: fade + slide up.
class FadeSlideRoute<T> extends PageRouteBuilder<T> {
  final Widget child;
  FadeSlideRoute({required this.child, super.settings}) : super(
    transitionDuration: const Duration(milliseconds: 380),
    reverseTransitionDuration: const Duration(milliseconds: 250),
    pageBuilder: (_, __, ___) => child,
    transitionsBuilder: (_, anim, __, ch) {
      final curved = CurvedAnimation(parent: anim, curve: Curves.easeOutCubic);
      return FadeTransition(opacity: curved, child: SlideTransition(
        position: Tween<Offset>(begin: const Offset(0, 0.06), end: Offset.zero).animate(curved), child: ch));
    });
}
