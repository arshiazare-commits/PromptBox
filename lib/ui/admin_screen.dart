
import 'package:flutter/material.dart'; import '../models/prompt.dart'; import '../l10n/app_strings.dart';
/// Local-only admin (NOT a secure online panel). For a real multi-device
/// backend, wire CRUD to your authenticated HTTPS API (see README/backend).
class AdminScreen extends StatefulWidget{final AppStrings s;final List<PromptItem> prompts;final Future<void> Function(List<PromptItem>) onSave;const AdminScreen({super.key,required this.s,required this.prompts,required this.onSave});@override State<AdminScreen> createState()=>_A();}
class _A extends State<AdminScreen>{
 late List<PromptItem> items=List.from(widget.prompts);
 Future<void> _edit([PromptItem? p])async{
  final title=TextEditingController(text:p?.title??''),cat=TextEditingController(text:p?.category??'ai-image'),desc=TextEditingController(text:p?.description??''),body=TextEditingController(text:p?.prompt??''),img=TextEditingController(text:p?.previewImage??''),tags=TextEditingController(text:(p?.tags??[]).join(','));
  final ok=await showDialog<bool>(context:context,builder:(ctx)=>AlertDialog(title:Text(p==null?widget.s.add:widget.s.edit),content:SingleChildScrollView(child:Column(mainAxisSize:MainAxisSize.min,children:[TextField(controller:title,decoration:const InputDecoration(labelText:'Title')),TextField(controller:cat,decoration:const InputDecoration(labelText:'Category ID')),TextField(controller:desc,decoration:const InputDecoration(labelText:'Description')),TextField(controller:img,decoration:const InputDecoration(labelText:'Preview image URL')),TextField(controller:tags,decoration:const InputDecoration(labelText:'Tags (comma separated)')),TextField(controller:body,maxLines:5,decoration:const InputDecoration(labelText:'Prompt (English)'))])),actions:[TextButton(onPressed:()=>Navigator.pop(ctx,false),child:Text(widget.s.save==''?'':MaterialLocalizations.of(ctx).cancelButtonLabel)),FilledButton(onPressed:()=>Navigator.pop(ctx,true),child:Text(widget.s.save))]));
  if(ok!=true) return;
  final np=PromptItem(id:p?.id??'local${DateTime.now().millisecondsSinceEpoch}',title:title.text,category:cat.text,description:desc.text,prompt:body.text,previewImage:img.text,tags:tags.text.split(',').map((e)=>e.trim()).where((e)=>e.isNotEmpty).toList(),isPremium:p?.isPremium??false);
  setState(()=>p==null?items.add(np):items[items.indexWhere((e)=>e.id==p.id)]=np); await widget.onSave(items);
 }
 @override Widget build(BuildContext c)=>Scaffold(appBar:AppBar(title:Text(widget.s.admin),actions:[IconButton(icon:const Icon(Icons.add),onPressed:()=>_edit())]),body:Column(children:[const Padding(padding:EdgeInsets.all(12),child:Text('Local admin only — stored on this device. Publish by uploading prompts.json to your HTTPS backend (see README).')),Expanded(child:ListView.builder(itemCount:items.length,itemBuilder:(_,i){final p=items[i];return ListTile(title:Text(p.title),subtitle:Text(p.category),trailing:Row(mainAxisSize:MainAxisSize.min,children:[IconButton(icon:const Icon(Icons.edit),onPressed:()=>_edit(p)),IconButton(icon:const Icon(Icons.delete),onPressed:()async{setState(()=>items.removeAt(i));await widget.onSave(items);})]) );}))]));
}
