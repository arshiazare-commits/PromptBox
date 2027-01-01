
import 'package:flutter/material.dart';
/// DEMO rewarded-ad service. Replace showRewarded() body with a real SDK
/// (e.g. Google AdMob / a domestic Iranian network) and grant reward ONLY
/// in its onUserEarnedReward callback. Never unlock on ad close/dismiss.
abstract class RewardedAdService{ Future<bool> showRewarded(BuildContext context); }
class DemoRewardedAdService implements RewardedAdService{
 @override Future<bool> showRewarded(BuildContext context)async{
  bool reward=false;
  final result=await showDialog<bool>(context:context,builder:(ctx)=>AlertDialog(
    title:const Text('📺 DEMO REWARDED AD'),
    content:const Text('This is a clearly-labeled demo ad.\nWatching to the end grants the reward. Closing early grants nothing.'),
    actions:[
      TextButton(onPressed:()=>Navigator.pop(ctx,true),child:const Text('Watch to end (grant reward)')),
      TextButton(onPressed:()=>Navigator.pop(ctx,false),child:const Text('Close early (no reward)')),
    ]));
  reward = result==true; // Real SDK: set ONLY in onUserEarnedReward callback.
  return reward;
 }
}
