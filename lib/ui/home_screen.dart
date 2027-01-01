import 'package:flutter/material.dart';
import '../models/prompt.dart';
import '../l10n/app_strings.dart';
import '../services/prompt_repository.dart';
import '../services/storage_service.dart';
import 'prompt_card.dart';
import 'prompt_detail_screen.dart';
import 'settings_screen.dart';

class HomeScreen extends StatefulWidget {
  final AppStrings s;
  final String currentLang;
  final Future<void> Function(String) onLanguageChanged;
  final StorageService storage;

  const HomeScreen({
    super.key,
    required this.s,
    required this.currentLang,
    required this.onLanguageChanged,
    required this.storage,
  });

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  late PromptRepository repo;
  bool isLoading = true;
  String query = '';
  String selectedCat = 'All';
  bool favOnly = false;
  List<String> favIds = [];

  @override
  void initState() {
    super.initState();
    repo = PromptRepository(widget.storage);
    _loadData();
  }

  Future<void> _loadData() async {
    setState(() => isLoading = true);
    favIds = await widget.storage.getFavorites();
    await repo.loadLocal();
    await repo.fetchRemote();
    setState(() => isLoading = false);
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    
    // Filter prompts
    List<PromptItem> list = repo.prompts.where((p) {
      if (favOnly && !favIds.contains(p.id)) return false;
      if (selectedCat != 'All' && p.category != selectedCat) return false;
      if (query.isNotEmpty) {
        final q = query.toLowerCase();
        if (!p.title.toLowerCase().contains(q) && !p.content.toLowerCase().contains(q)) {
          return false;
        }
      }
      return true;
    }).toList();

    return Scaffold(
      appBar: AppBar(
        title: Text(widget.s.appName),
        actions: [
          IconButton(
            icon: Icon(favOnly ? Icons.favorite : Icons.favorite_border),
            onPressed: () => setState(() => favOnly = !favOnly),
          ),
          IconButton(
            icon: const Icon(Icons.settings),
            onPressed: () async {
              await Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => SettingsScreen(
                    s: widget.s,
                    onLanguage: widget.onLanguageChanged,
                    onRefresh: _loadData,
                    prompts: repo.prompts,
                    onSaveAdmin: (newPrompts) async {
                      repo.prompts = newPrompts;
                      await repo.saveLocal();
                      setState(() {});
                    },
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
            padding: const EdgeInsets.all(12.0),
            child: TextField(
              onChanged: (v) => setState(() => query = v),
              decoration: InputDecoration(
                hintText: widget.s.searchPrompt,
                prefixIcon: const Icon(Icons.search),
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                filled: true,
              ),
            ),
          ),
          Expanded(
            child: isLoading
                ? const Center(child: CircularProgressIndicator())
                : list.isEmpty
                    ? Center(child: Text(widget.s.noPrompts))
                    : ListView.builder(
                        itemCount: list.length,
                        itemBuilder: (context, index) {
                          final p = list[index];
                          final isFav = favIds.contains(p.id);
                          final displayPrompt = PromptItem(
                            id: p.id,
                            title: p.title,
                            content: p.content,
                            category: p.category,
                            author: p.author,
                            tags: p.tags,
                            isFavorite: isFav,
                          );
                          return PromptCard(
                            prompt: displayPrompt,
                            s: widget.s,
                            onFav: () async {
                              if (isFav) {
                                favIds.remove(p.id);
                              } else {
                                favIds.add(p.id);
                              }
                              await widget.storage.setFavorites(favIds);
                              setState(() {});
                            },
                            onTap: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (_) => PromptDetailScreen(prompt: displayPrompt, s: widget.s),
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
