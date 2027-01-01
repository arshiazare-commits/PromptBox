import 'package:flutter/material.dart';
import 'services/storage_service.dart';
import 'ui/splash_screen.dart';
import 'ui/home_screen.dart';
import 'ui/language_picker_screen.dart';
import 'l10n/app_strings.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final storage = StorageService();
  await storage.init();
  runApp(const PromptBoxApp());
}

class PromptBoxApp extends StatefulWidget {
  const PromptBoxApp({super.key});

  @override
  State<PromptBoxApp> createState() => _PromptBoxAppState();
}

class _PromptBoxAppState extends State<PromptBoxApp> {
  final StorageService _storage = StorageService();
  String _lang = 'en';
  bool _isInit = true;

  @override
  void initState() {
    super.initState();
    _loadLang();
  }

  Future<void> _loadLang() async {
    await _storage.init();
    final l = await _storage.getLanguage();
    setState(() {
      _lang = l;
      _isInit = false;
    });
  }

  Future<void> _setLang(String l) async {
    await _storage.setLanguage(l);
    setState(() => _lang = l);
  }

  @override
  Widget build(BuildContext context) {
    if (_isInit) {
      return const MaterialApp(home: Scaffold(body: Center(child: CircularProgressIndicator())));
    }

    final s = AppStrings(_lang);

    return MaterialApp(
      title: 'PromptBox',
      theme: ThemeData(
        useMaterial3: true,
        colorSchemeSeed: Colors.deepPurple,
        fontFamily: 'Vazir',
      ),
      home: SplashScreen(
        s: s,
        onFinish: () {
          Navigator.pushReplacement(
            context,
            MaterialPageRoute(
              builder: (_) => HomeScreen(
                s: s,
                currentLang: _lang,
                onLanguageChanged: _setLang,
                storage: _storage,
              ),
            ),
          );
        },
      ),
      routes: {
        '/language': (_) => LanguagePickerScreen(s: s, onPick: _setLang),
      },
    );
  }
}
