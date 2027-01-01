
import 'package:shared_preferences/shared_preferences.dart';
class StorageService{
 SharedPreferences? _p; Future<SharedPreferences> get _=>_p??=SharedPreferences.getInstance();
 Future<String?> language()async=>(await _).getString('lang');
 Future<void> setLanguage(String v)async=>(await _).setString('lang',v);
 Future<bool> onboarded()async=>(await _).getBool('onboarded')??false;
 Future<void> setOnboarded()async=>(await _).setBool('onboarded',true);
 Future<Set<String>> favorites()async=>(await _).getStringList('favs')?.toSet()??{};
 Future<void> toggleFav(String id)async{final p=await _;final s=p.getStringList('favs')?.toSet()??{}; s.contains(id)?s.remove(id):s.add(id); await p.setStringList('favs',s.toList());}
 Future<Set<String>> unlocked()async=>(await _).getStringList('unlocked')?.toSet()??{};
 Future<void> unlock(String id)async{final p=await _;final s=p.getStringList('unlocked')?.toSet()??{}; s.add(id); await p.setStringList('unlocked',s.toList());}
 Future<String?> remoteCache()async=>(await _).getString('remote_prompts');
 Future<void> setRemoteCache(String v)async=>(await _).setString('remote_prompts',v);
 Future<String?> customJson()async=>(await _).getString('custom_prompts');
 Future<void> setCustomJson(String v)async=>(await _).setString('custom_prompts',v);
}
