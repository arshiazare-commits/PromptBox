
import 'dart:convert'; import 'package:flutter/services.dart'; import 'package:http/http.dart' as http;
import '../models/prompt.dart'; import 'storage_service.dart';
const kRemotePromptsUrl='https://YOUR-BACKEND.example.com/prompts.json'; // TODO: replace with your HTTPS URL
class PromptRepository{
 final StorageService storage; PromptRepository(this.storage);
 List<Category> categories=[]; List<PromptItem> prompts=[];
 Future<void> load()async{
  String raw=await storage.remoteCache()??await storage.customJson()??'';
  if(raw.isEmpty){ raw=await rootBundle.loadString('assets/prompts.json'); }
  _parse(raw);
 }
 void _parse(String raw){ final j=jsonDecode(raw); categories=((j['categories']??[]) as List).map((e)=>Category.fromJson(e)).toList(); prompts=((j['prompts']??[]) as List).map((e)=>PromptItem.fromJson(Map<String,dynamic>.from(e))).toList(); }
 Future<bool> refreshRemote()async{
  try{ final res=await http.get(Uri.parse(kRemotePromptsUrl)).timeout(const Duration(seconds:10)); if(res.statusCode!=200) return false; jsonDecode(res.body); await storage.setRemoteCache(res.body); _parse(res.body); return true; }catch(_){ return false; }
 }
 Future<void> saveLocal()async{ await storage.setCustomJson(jsonEncode({'categories':categories.map((c)=>{'id':c.id,'nameEn':c.nameEn,'icon':c.icon}).toList(),'prompts':prompts.map((p)=>p.toJson()).toList()})); }
}
