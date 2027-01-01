import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/prompt.dart';

class StorageService {
  static const String _keyPrompts = 'saved_prompts_v1';

  Future<List<Prompt>> getPrompts() async {
    final prefs = await SharedPreferences.getInstance();
    final String? data = prefs.getString(_keyPrompts);
    if (data == null) return _getDefaultPrompts();
    
    try {
      final List decoded = jsonDecode(data);
      return decoded.map((e) => Prompt.fromJson(e)).toList();
    } catch (_) {
      return _getDefaultPrompts();
    }
  }

  Future<void> savePrompts(List<Prompt> prompts) async {
    final prefs = await SharedPreferences.getInstance();
    final String encoded = jsonEncode(prompts.map((e) => e.toJson()).toList());
    await prefs.setString(_keyPrompts, encoded);
  }

  List<Prompt> _getDefaultPrompts() {
    return [
      Prompt(
        id: '1',
        title: 'استخراج باگ و رفع خطا (Debug)',
        description: 'این پرامپت به هوش مصنوعی کمک می‌کند کدهای شما را موشکافی و خطاهای منطقی و نحوی را اصلاح کند.',
        code: 'لطفاً این قطعه کد را بررسی کنید و علاوه بر رفع خطاهای احتمالی، بهینه‌ترین و تمیزترین روش پیاده‌سازی را با توضیحات کامل ارائه دهید:\n\n[کد شما]',
        category: 'برنامه‌نویسی',
        tags: ['Flutter', 'Debug', 'Clean Code'],
        upvotes: 42,
      ),
      Prompt(
        id: '2',
        title: 'تولید محتوا و پست شبکه‌های اجتماعی',
        description: 'ایجاد متن‌های جذاب، حرفه‌ای و قلاب‌دار (Hook) برای جذب مخاطب در اینستاگرام و تلگرام.',
        code: 'شما یک کپی‌رایتر حرفه‌ای هستید. برای موضوع زیر یک پست جذاب با تیتر گیرا، متن اصلی با ایموجی‌های مرتبط و کال تو اکشن (CTA) بنویسید:\n\nموضوع: [موضوع شما]',
        category: 'بازاریابی',
        tags: ['Instagram', 'Copywriting', 'SEO'],
        upvotes: 28,
      ),
    ];
  }
}
