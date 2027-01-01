
class PromptItem {
  final String id,title,category,description,prompt,previewImage;
  final List<String> tags; final bool isPremium;
  const PromptItem({required this.id,required this.title,required this.category,required this.description,required this.prompt,required this.previewImage,this.tags=const[],this.isPremium=false});
  factory PromptItem.fromJson(Map<String,dynamic> j)=>PromptItem(id:j['id']?.toString()??'',title:j['title']??'',category:j['category']??'',description:j['description']??'',prompt:j['prompt']??'',previewImage:j['previewImage']??'',tags:(j['tags'] as List?)?.map((e)=>e.toString()).toList()??[],isPremium:j['isPremium']==true);
  Map<String,dynamic> toJson()=>{'id':id,'title':title,'category':category,'description':description,'prompt':prompt,'previewImage':previewImage,'tags':tags,'isPremium':isPremium};
  PromptItem copyWith({String? id,String? title,String? category,String? description,String? prompt,String? previewImage,List<String>? tags,bool? isPremium})=>PromptItem(id:id??this.id,title:title??this.title,category:category??this.category,description:description??this.description,prompt:prompt??this.prompt,previewImage:previewImage??this.previewImage,tags:tags??this.tags,isPremium:isPremium??this.isPremium);
}
class Category{final String id,nameEn,icon;const Category(this.id,this.nameEn,this.icon);factory Category.fromJson(Map<String,dynamic>j)=>Category(j['id']??'',j['nameEn']??j['id'],j['icon']??'•');}
