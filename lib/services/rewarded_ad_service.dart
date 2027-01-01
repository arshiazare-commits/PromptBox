import 'package:flutter/material.dart';

class RewardedAdService {
  static void showRewardedAd(BuildContext context, VoidCallback onRewardGranted) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('تماشای تبلیغ جایزه‌دار'),
        content: const Text('در حال پخش تبلیغ ویدیویی (نسخه نمایشی)...\n\nبرای دریافت پاداش ۵ امتیاز، لطفاً تا پایان صبر کنید.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('لغو'),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
              onRewardGranted();
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('تبریک! ۵ امتیاز به حساب شما اضافه شد 🎁')),
              );
            },
            child: const Text('اتمام تبلیغ و دریافت پاداش'),
          ),
        ],
      ),
    );
  }
}
