import 'package:flutter/material.dart';
import 'services/storage_service.dart';
import 'ui/splash_screen.dart';
import 'ui/home_screen.dart';
import 'ui/language_picker_screen.dart';
import 'l10n/app_strings.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await StorageService.init();
  runApp(const PromptBoxApp());
}

class PromptBoxApp extends StatefulWidget {
  const PromptBoxApp({super.key});

  @override
  State<PromptBoxApp> createState() => _PromptBoxApp();
}

class _PromptBoxApp extends State<PromptBoxApp> {
  String lang = StorageService.getLanguage();

  void setLang(String l) async {
    setState(() {
      lang = l;
    });
    await StorageService.saveLanguage(l);
  }

  @override
  Widget build(BuildContext context) {
    final s = AppStrings(lang);
    return MaterialApp(
      title: 'PromptBox',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blueGrey),
      ),
      home: SplashScreen(
        s: s,
        onFinish: () {
          final savedLang = StorageService.getLanguage();
          if (savedLang.isEmpty) {
            Navigator.of(context).pushReplacement(
              MaterialPageRoute(builder: (_) => LanguagePickerScreen(s: s, onSelect: setLang)),
            );
          } else {
            Navigator.of(context).pushReplacement(
              MaterialPageRoute(builder: (_) => HomeScreen(s: s, currentLang: lang, onLangChange: setLang)),
            );
          }
        },
      ),
    );
  }
}
