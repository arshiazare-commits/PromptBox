
import 'package:flutter_test/flutter_test.dart'; import 'package:flutter/material.dart'; import 'package:promptbox/l10n/app_strings.dart';
void main(){testWidgets('strings FA/EN',(t)async{await t.pumpWidget(MaterialApp(home:Text(AppStrings('fa').home)));expect(find.text('خانه'),findsOneWidget);});}
