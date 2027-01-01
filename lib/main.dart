import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'l10n/app_strings.dart';
import 'services/storage_service.dart';
import 'services/prompt_repository.dart';
import 'services/rewarded_ad_service.dart';
import 'ui/home_screen.dart';
import 'ui/settings_screen.dart';
import 'ui/splash_screen.dart';
import 'ui/language_picker_screen.dart';

void main() => runApp(const PromptBoxApp());

class PromptBoxApp extends StatefulWidget {
  const PromptBoxApp({super.key});
  @override State<PromptBoxApp> createState() => _PromptBoxAppState();
}

class _PromptBoxAppState extends State<PromptBoxApp> {
  final storage = StorageService();
  late final repo = PromptRepository(storage);
  final ads = DemoRewardedAdService();
  String? lang;
  bool onboarded = false;
  bool loading = true;
  Set<String> favs = {};
  Set<String> unlocked = {};
  int tab = 0;

  @override
  void initState() {
    super.initState();
    _init();
  }

  Future<void> _init() async {
    final start = DateTime.now();
    await repo.load();
    lang = await storage.language();
    onboarded = await storage.onboarded();
    favs = await storage.favorites();
    unlocked = await storage.unlocked();
    // Keep splash visible briefly so the entrance animation is seen.
    final elapsed = DateTime.now().difference(start).inMilliseconds;
    if (elapsed < 1400) {
      await Future.delayed(Duration(milliseconds: 1400 - elapsed));
    }
    if (mounted) {
      setState(() => loading = false);
    }
  }

  Future<void> _setLang(String v) async {
    await storage.setLanguage(v);
    if (mounted) {
      setState(() => lang = v);
    }
  }

  Future<void> _pickLanguage(String v) async {
    await _setLang(v);
    await storage.setOnboarded();
    if (mounted) {
      setState(() => onboarded = true);
    }
  }

  Future<void> _refresh() async {
    final ok = await repo.refreshRemote();
    if (ok && mounted) {
      setState(() {});
    }
  }

  Future<bool> _unlock(dynamic p) async {
    final granted = await ads.showRewarded(context);
    if (granted) {
      await storage.unlock(p.id as String);
      if (mounted) {
        setState(() => unlocked = {...unlocked, p.id as String});
      }
    }
    return granted;
  }

  ThemeData _theme() => ThemeData.dark(useMaterial3: true, colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple, fontFamily: lang == 'fa' ? 'Vazir' : null);

  @override
  Widget build(BuildContext context) {
    final s = AppStrings(lang ?? 'fa');
    if (loading) {
      return MaterialApp(debugShowCheckedModeBanner: false, title: 'PromptBox', theme: _theme(), home: SplashScreen(s: s));
    }
    if (!onboarded || lang == null) {
      return MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'PromptBox',
        theme: _theme(),
        home: Directionality(
          textDirection: lang == 'en' ? TextDirection.ltr : TextDirection.rtl,
          child: LanguagePickerScreen(s: s, onPick: _pickLanguage),
        ),
      );
    }
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'PromptBox',
      theme: _theme(),
      locale: Locale(lang!),
      supportedLocales: const [Locale('fa'), Locale('en')],
      localizationsDelegates: const [
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      home: Directionality(
        textDirection: s.isFa ? TextDirection.rtl : TextDirection.ltr,
        child: Scaffold(
          body: AnimatedSwitcher(
            duration: const Duration(milliseconds: 350),
            child: IndexedStack(
              key: ValueKey('main-$tab'),
              index: tab,
              children: [
                HomeScreen(
                  s: s,
                  prompts: repo.prompts,
                  cats: repo.categories,
                  favs: favs,
                  unlocked: unlocked,
                  onFav: (id) async {
                    await storage.toggleFav(id);
                    if (mounted) {
                      setState(() => favs.contains(id) ? favs.remove(id) : favs.add(id));
                    }
                  },
                  onUnlock: _unlock,
                ),
                SettingsScreen(
                  s: s,
                  onLanguage: _setLang,
                  onRefresh: _refresh,
                  prompts: repo.prompts,
                  onSaveAdmin: (items) async {
                    repo.prompts = items;
                    await repo.saveLocal();
                    await storage.setRemoteCache('');
                    if (mounted) {
                      setState(() {});
                    }
                  },
                ),
              ],
            ),
          ),
          bottomNavigationBar: NavigationBar(
            selectedIndex: tab,
            onDestinationSelected: (i) => setState(() => tab = i),
            destinations: [
              NavigationDestination(icon: const Icon(Icons.home), label: s.home),
              NavigationDestination(icon: const Icon(Icons.settings), label: s.settings),
            ],
          ),
        ),
      ),
    );
  }
}
