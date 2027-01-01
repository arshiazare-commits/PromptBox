
import 'package:flutter/material.dart'; import '../models/prompt.dart'; import '../l10n/app_strings.dart'; import '../services/clipboard_service.dart';
class PromptDetailScreen extends StatelessWidget{final AppStrings s;final PromptItem prompt;final bool isUnlocked;final Future<bool> Function() onUnlock;const PromptDetailScreen({super.key,required this.s,required this.prompt,required this.isUnlocked,required this.onUnlock});
 @override Widget build(BuildContext c)=>Scaffold(appBar:AppBar(title:Text(prompt.title)),body:ListView(padding:const EdgeInsets.all(16),children:[
  if(prompt.previewImage.isNotEmpty) ClipRRect(borderRadius:BorderRadius.circular(16),child:Image.network(prompt.previewImage,height:200,fit:BoxFit.cover,errorBuilder:(_,__,___)=>const SizedBox(height:120,child:Icon(Icons.image,size:64)))),
  const SizedBox(height:16),Text(prompt.title,style:Theme.of(c).textTheme.headlineSmall),const SizedBox(height:8),Text(prompt.description),
  const SizedBox(height:12),Wrap(spacing:6,children:prompt.tags.map((t)=>Chip(label:Text(t))).toList()),const SizedBox(height:16),
  Text(isUnlocked?prompt.prompt:'🔒 ${s.locked}',style:const TextStyle(fontFamily:'monospace')),
  const SizedBox(height:20),
  if(!isUnlocked) FilledButton.icon(icon:const Icon(Icons.play_circle),label:Text(s.unlock),onPressed:()async{final ok=await onUnlock(); if(ok&&c.mounted) Navigator.pop(c);}),
  const SizedBox(height:10),
  FilledButton.icon(icon:const Icon(Icons.copy),label:Text(s.copy),onPressed:isUnlocked?()async{await ClipboardService.copy(prompt.prompt); if(c.mounted) ScaffoldMessenger.of(c).showSnackBar(SnackBar(content:Text(s.copied)));}:null),
  const SizedBox(height:10),Text(s.adDemoNote,style:Theme.of(c).textTheme.bodySmall),
 ]));
}
