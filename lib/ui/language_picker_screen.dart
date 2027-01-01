import 'package:flutter/material.dart';
import '../l10n/app_strings.dart';

class LanguagePickerScreen extends StatefulWidget {
  final AppStrings s;
  final Future<void> Function(String) onPick;
  const LanguagePickerScreen({super.key, required this.s, required this.onPick});
  @override State<LanguagePickerScreen> createState() => _LanguagePickerScreenState();
}

class _LanguagePickerScreenState extends State<LanguagePickerScreen> with SingleTickerProviderStateMixin {
  String? _selected;
  late final AnimationController _c = AnimationController(vsync: this, duration: const Duration(milliseconds: 700));
  @override void initState() { super.initState(); _c.forward(); }
  @override void dispose() { _c.dispose(); super.dispose(); }

  Widget _card(int i, String value, String title, String subtitle, IconData icon) {
    final anim = CurvedAnimation(parent: _c, curve: Interval(0.15 * i, 0.6 + 0.2 * i, curve: Curves.easeOutCubic));
    final selected = _selected == value;
    return SlideTransition(position: Tween<Offset>(begin: const Offset(0, 0.25), end: Offset.zero).animate(anim),
      child: FadeTransition(opacity: anim, child: AnimatedScale(scale: selected ? 1.04 : 1.0, duration: const Duration(milliseconds: 200),
        child: Card(elevation: selected ? 8 : 2, color: selected ? Theme.of(context).colorScheme.primaryContainer : null,
          child: InkWell(onTap: () => setState(() => _selected = value), borderRadius: BorderRadius.circular(12),
            child: Padding(padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 16), child: Row(children: [
              Icon(icon, size: 32), const SizedBox(width: 16),
              Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text(title, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                Text(subtitle, style: TextStyle(color: Theme.of(context).colorScheme.onSurfaceVariant)),
              ])),
              if (selected) const Icon(Icons.check_circle, color: Colors.green),
            ]))))));
  }

  @override Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(child: Padding(padding: const EdgeInsets.all(24), child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
        const Icon(Icons.language, size: 64),
        const SizedBox(height: 20),
        Text(widget.s.chooseLanguage, style: const TextStyle(fontSize: 26, fontWeight: FontWeight.bold), textAlign: TextAlign.center),
        const SizedBox(height: 8),
        Text(widget.s.chooseLanguageSub, style: TextStyle(color: Theme.of(context).colorScheme.onSurfaceVariant)),
        const SizedBox(height: 32),
        _card(0, 'fa', widget.s.persian, 'فارسی', Icons.translate),
        const SizedBox(height: 14),
        _card(1, 'en', widget.s.english, 'English', Icons.translate),
        const SizedBox(height: 28),
        AnimatedOpacity(opacity: _selected == null ? 0.35 : 1, duration: const Duration(milliseconds: 200),
          child: FilledButton(onPressed: _selected == null ? null : () => widget.onPick(_selected!), child: Padding(padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 6), child: Text(widget.s.continueTxt)))),
      ]))),
    );
  }
}
