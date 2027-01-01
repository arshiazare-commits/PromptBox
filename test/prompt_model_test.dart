
import 'package:flutter_test/flutter_test.dart'; import 'package:promptbox/models/prompt.dart';
void main(){test('PromptItem json roundtrip excludes createdAt',(){final p=PromptItem.fromJson({'id':'1','title':'T','category':'ai-image','description':'d','prompt':'hi','previewImage':'u','tags':['a'],'createdAt':'2020'});expect(p.title,'T');expect(p.toJson().containsKey('createdAt'),isFalse);});}
