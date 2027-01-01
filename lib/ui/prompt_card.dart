
import 'package:flutter/material.dart'; import 'package:cached_network_image/cached_network_image.dart';
import '../models/prompt.dart';
class PromptCard extends StatelessWidget{
 final PromptItem prompt; final bool isFav,isUnlocked; final VoidCallback onTap,onFav;
 const PromptCard({super.key,required this.prompt,required this.isFav,required this.isUnlocked,required this.onTap,required this.onFav});
 @override Widget build(BuildContext context)=>Card(clipBehavior:Clip.antiAlias,child:InkWell(onTap:onTap,child:Column(crossAxisAlignment:CrossAxisAlignment.start,children:[
  Stack(children:[CachedNetworkImage(imageUrl:prompt.previewImage,height:130,width:double.infinity,fit:BoxFit.cover,placeholder:(c,u)=>const SizedBox(height:130,child:Center(child:CircularProgressIndicator())),errorWidget:(c,u,e)=>const SizedBox(height:130,child:Icon(Icons.image_not_supported,size:48))),
   if(prompt.isPremium&&!isUnlocked) const Positioned(top:8,right:8,child:Chip(avatar:Icon(Icons.lock,size:16),label:Text('Premium'))),
   Positioned(top:4,left:4,child:IconButton.filledTonal(onPressed:onFav,icon:Icon(isFav?Icons.favorite:Icons.favorite_border,color:isFav?Colors.red:null)))]),
  Padding(padding:const EdgeInsets.all(12),child:Column(crossAxisAlignment:CrossAxisAlignment.start,children:[Text(prompt.title,style:Theme.of(context).textTheme.titleMedium),const SizedBox(height:4),Text(prompt.description,maxLines:2,overflow:TextOverflow.ellipsis),const SizedBox(height:6),Wrap(spacing:6,children:prompt.tags.map((t)=>Chip(label:Text(t),visualDensity:VisualDensity.compact)).toList())]))
 ])));
}
