
import 'package:flutter/services.dart';
class ClipboardService{ static Future<void> copy(String text)=>Clipboard.setData(ClipboardData(text:text)); }
