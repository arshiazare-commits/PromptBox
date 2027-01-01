import 'package:flutter/material.dart';
import '../l10n/app_strings.dart';
import '../models/prompt.dart';
import '../services/prompt_repository.dart';
import '../services/storage_service.dart';
import 'prompt_card.dart';
import 'prompt_detail_screen.dart';
import 'settings_screen.dart';

class HomeScreen extends StatefulWidget {
  final AppStrings s;
  final String currentLang;
  final Function(String) onLangChange;

  const HomeScreen({
    super.key,
    required this.s,
    required this.currentLang,
    required this.onLangChange,
  });

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  List<Prompt> prompts = [];
  List<String> favs = StorageService.getFavorites();
  List<String> unlocked = StorageService.getUnlocked();
  bool favOnly = false;
  String query = '';
  String selectedCat = 'All';

  @override
  void initState() {
    super.initState();
    loadData();
  }

  void loadData() async {
    final loaded = await PromptRepository.loadPrompts();
    setState(() {
      prompts = loaded;
    });
  }

  @override
  Widget build(BuildContext context) {
    List<Prompt> list = prompts.where((p) {
      if (favOnly && !favs.contains(p.id)) return false;
      if (selectedCat != 'All' && p.category != selectedCat) return false;
      if (query.isNotEmpty &&
          !p.title.toLowerCase().contains(query.toLowerCase()) &&
          !p.content.toLowerCase().contains(query.toLowerCase())) {
        return false;
      }
      return true;
    }).toList();

    return Scaffold(
      appBar: AppBar(
        title: const Text('PromptBox'),
        actions: [
          IconButton(
            icon: Icon(favOnly ? Icons.favorite : Icons.favorite_border),
            onPressed: () {
              setState(() {
                favOnly = !favOnly;
              });
            },
          ),
          IconButton(
            icon: const Icon(Icons.settings),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => SettingsScreen(
                    s: widget.s,
                    currentLang: widget.currentLang,
                    onLangChange: widget.onLangChange,
                  ),
                ),
              );
            },
          ),
        ],
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(12),
            child: TextField(
              decoration: InputDecoration(
                hintText: widget.s.searchHint,
                prefixIcon: const Icon(Icons.search),
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
              ),
              onChanged: (val) {
                setState(() {
                  query = val;
                });
              },
            ),
          ),
          Expanded(
            child: list.isEmpty
                ? Center(child: Text(widget.s.noResults))
                : ListView.builder(
                    itemCount: list.length,
                    itemBuilder: (_, i) {
                      final p = list[i];
                      return PromptCard(
                        prompt: p,
                        s: widget.s,
                        isFav: favs.contains(p.id),
                        isUnlocked: unlocked.contains(p.id) || !p.isPremium,
                        onFav: () {
                          setState(() {
                            if (favs.contains(p.id)) {
                              favs.remove(p.id);
                            } else {
                              favs.add(p.id);
                            }
                            StorageService.saveFavorites(favs);
                          });
                        },
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => PromptDetailScreen(
                                s: widget.s,
                                prompt: p,
                                isUnlocked: unlocked.contains(p.id) || !p.isPremium,
                                onUnlock: () {
                                  setState(() {
                                    unlocked.add(p.id);
                                    StorageService.saveUnlocked(unlocked);
                                  });
                                },
                              ),
                            ),
                          );
                        },
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}
