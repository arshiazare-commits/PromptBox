
import 'package:flutter/material.dart'; import '../l10n/app_strings.dart'; import 'admin_screen.dart'; import '../models/prompt.dart';
class SettingsScreen extends StatelessWidget{final AppStrings s;final Future<void> Function(String) onLanguage;final Future<void> Function() onRefresh;final List<PromptItem> prompts;final Future<void> Function(List<PromptItem>) onSaveAdmin;const SettingsScreen({super.key,required this.s,required this.onLanguage,required this.onRefresh,required this.prompts,required this.onSaveAdmin});
 @override Widget build(BuildContext c)=>ListView(padding:const EdgeInsets.all(16),children:[
  Text(s.language,style:Theme.of(c).textTheme.titleLarge),
  ListTile(title:Text(s.persian),leading:Icon(s.locale=='fa'?Icons.check_circle:Icons.circle_outlined),onTap:()=>onLanguage('fa')),
  ListTile(title:Text(s.english),leading:Icon(s.locale=='en'?Icons.check_circle:Icons.circle_outlined),onTap:()=>onLanguage('en')),
  const Divider(),ListTile(leading:const Icon(Icons.cloud_download),title:Text(s.remoteUpdate),onTap:()async{await onRefresh(); if(c.mounted) ScaffoldMessenger.of(c).showSnackBar(SnackBar(content:Text(s.updated)));}),
  ListTile(leading:const Icon(Icons.admin_panel_settings),title:Text(s.admin),subtitle:Text('Local device admin (not secure online panel)'),onTap:()=>Navigator.push(c,MaterialPageRoute(builder:(_)=>AdminScreen(s:s,prompts:prompts,onSave:onSaveAdmin)))),
 ]);
}
