import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/prompt.dart';
import 'storage_service.dart';

class PromptRepository {
  final StorageService storage;
  PromptRepository(this.storage);

  List<PromptCategory> categories = [];
  List<PromptItem> prompts = [];

  static const String kRemotePromptsUrl = 'https://raw.githubusercontent.com/arshiazare-commits/PromptBox/main/assets/prompts.json';

  Future<void> loadLocal() async {
    String raw = await storage.getCustomJson() ?? '';
    if (raw.isEmpty) {
      // Fallback empty or default structure
      categories = [];
      prompts = [];
      return;
    }
    _parse(raw);
  }

  Future<bool> fetchRemote() async {
    try {
      final res = await http.get(Uri.parse(kRemotePromptsUrl)).timeout(const Duration(seconds: 10));
      if (res.statusCode != 200) return false;
      jsonDecode(res.body);
      await storage.setCustomJson(res.body);
      _parse(res.body);
      return true;
    } catch (_) {
      return false;
    }
  }

  void _parse(String jsonStr) {
    try {
      final data = jsonDecode(jsonStr);
      if (data is Map<String, dynamic>) {
        if (data['categories'] != null) {
          categories = (data['categories'] as List).map((c) => PromptCategory.fromJson(c)).toList();
        }
        if (data['prompts'] != null) {
          prompts = (data['prompts'] as List).map((p) => PromptItem.fromJson(p)).toList();
        }
      }
    } catch (_) {}
  }

  Future<void> saveLocal() async {
    await storage.setCustomJson(jsonEncode({
      'categories': categories.map((c) => {'id': c.id, 'nameEn': c.nameEn, 'icon': c.icon}).toList(),
      'prompts': prompts.map((p) => p.toJson()).toList(),
    }));
  }
}
