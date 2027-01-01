import 'package:flutter/material.dart';
import '../l10n/app_strings.dart';

class SplashScreen extends StatefulWidget {
  final AppStrings s;
  const SplashScreen({super.key, required this.s});
  @override State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> with TickerProviderStateMixin {
  late final AnimationController _logo = AnimationController(vsync: this, duration: const Duration(milliseconds: 900));
  late final Animation<double> _scale = Tween<double>(begin: 0.7, end: 1).animate(CurvedAnimation(parent: _logo, curve: Curves.elasticOut));
  late final Animation<double> _fade = Tween<double>(begin: 0, end: 1).animate(CurvedAnimation(parent: _logo, curve: Curves.easeOut));
  late final AnimationController _pulse = AnimationController(vsync: this, duration: const Duration(milliseconds: 1200))..repeat(reverse: true);
  late final Animation<double> _pulseScale = Tween<double>(begin: 1, end: 1.08).animate(CurvedAnimation(parent: _pulse, curve: Curves.easeInOut));

  @override void initState() { super.initState(); _logo.forward(); }
  @override void dispose() { _logo.dispose(); _pulse.dispose(); super.dispose(); }

  @override Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(gradient: LinearGradient(begin: Alignment.topRight, end: Alignment.bottomLeft, colors: [cs.primaryContainer, cs.surface])),
        child: Center(
          child: FadeTransition(opacity: _fade, child: Column(mainAxisSize: MainAxisSize.min, children: [
            ScaleTransition(scale: _scale, child: ScaleTransition(scale: _pulseScale, child: Container(
              width: 110, height: 110,
              decoration: BoxDecoration(shape: BoxShape.circle, color: cs.primary, boxShadow: [BoxShadow(color: cs.primary.withValues(alpha:0.45), blurRadius: 28, spreadRadius: 4)]),
              child: const Icon(Icons.auto_awesome, size: 56, color: Colors.white),
            ))),
            const SizedBox(height: 28),
            const Text('PromptBox', style: TextStyle(fontSize: 34, fontWeight: FontWeight.bold, letterSpacing: 0.5)),
            const SizedBox(height: 8),
            Text(widget.s.splashTagline, style: TextStyle(fontSize: 15, color: cs.onSurfaceVariant)),
            const SizedBox(height: 36),
            const SizedBox(width: 36, height: 36, child: CircularProgressIndicator(strokeWidth: 3)),
            const SizedBox(height: 14),
            Text(widget.s.splashLoading, style: TextStyle(color: cs.onSurfaceVariant)),
          ])),
        ),
      ),
    );
  }
}
