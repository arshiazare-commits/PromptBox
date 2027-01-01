import 'package:flutter/material.dart';
import '../models/prompt.dart';
import '../services/storage_service.dart';
import '../services/clipboard_service.dart';
import '../services/rewarded_ad_service.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final StorageService _storageService = StorageService();
  List<Prompt> _prompts = [];
  List<Prompt> _filteredPrompts = [];
  String _searchQuery = '';
  String _selectedCategory = 'همه';
  int _userCoins = 50;

  final List<String> _categories = ['همه', 'برنامه‌نویسی', 'بازاریابی', 'نویسندگی', 'ترجمه'];

  @override
  void initState() {
    super.initState();
    _loadData();
  }

  Future<void> _loadData() async {
    final prompts = await _storageService.getPrompts();
    setState(() {
      _prompts = prompts;
      _filterPrompts();
    });
  }

  void _filterPrompts() {
    setState(() {
      _filteredPrompts = _prompts.where((p) {
        final matchesSearch = p.title.toLowerCase().contains(_searchQuery.toLowerCase()) ||
            p.description.toLowerCase().contains(_searchQuery.toLowerCase());
        final matchesCategory = _selectedCategory == 'همه' || p.category == _selectedCategory;
        return matchesSearch && matchesCategory;
      }).toList();
    });
  }

  void _addNewPromptDialog() {
    final titleController = TextEditingController();
    final descController = TextEditingController();
    final codeController = TextEditingController();
    String category = 'برنامه‌نویسی';

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('افزودن پرامپت جدید'),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(controller: titleController, decoration: const InputDecoration(labelText: 'عنوان')),
              TextField(controller: descController, decoration: const InputDecoration(labelText: 'توضیحات کوتاه')),
              TextField(controller: codeController, decoration: const InputDecoration(labelText: 'متن پرامپت اصلی'), maxLines: 3),
              DropdownButtonFormField<String>(
                value: category,
                items: _categories.where((c) => c != 'همه').map((c) => DropdownMenuItem(value: c, child: Text(c))).toList(),
                onChanged: (val) => category = val!,
                decoration: const InputDecoration(labelText: 'دسته‌بندی'),
              ),
            ],
          ),
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: const Text('انصراف')),
          ElevatedButton(
            onPressed: () async {
              if (titleController.text.isNotEmpty && codeController.text.isNotEmpty) {
                final newPrompt = Prompt(
                  id: DateTime.now().millisecondsSinceEpoch.toString(),
                  title: titleController.text,
                  description: descController.text,
                  code: codeController.text,
                  category: category,
                  tags: [category, 'جدید'],
                );
                _prompts.insert(0, newPrompt);
                await _storageService.savePrompts(_prompts);
                _filterPrompts();
                Navigator.pop(context);
              }
            },
            child: const Text('ذخیره'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('جعبه پرامپت هوش مصنوعی (PromptBox)'),
        actions: [
          Center(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8.0),
              child: Chip(
                avatar: const Icon(Icons.monetization_on, color: Colors.amber),
                label: Text('$_userCoins سکه'),
              ),
            ),
          ),
          IconButton(
            icon: const Icon(Icons.video_collection),
            tooltip: 'دریافت سکه رایگان',
            onPressed: () {
              RewardedAdService.showRewardedAd(context, () {
                setState(() => _userCoins += 5);
              });
            },
          ),
        ],
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: TextField(
              decoration: const InputDecoration(
                labelText: 'جستجو در پرامپت‌ها...',
                prefixIcon: Icon(Icons.search),
                border: OutlineInputBorder(),
              ),
              onChanged: (val) {
                _searchQuery = val;
                _filterPrompts();
              },
            ),
          ),
          SizedBox(
            height: 50,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: _categories.length,
              itemBuilder: (context, index) {
                final cat = _categories[index];
                return Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 4.0),
                  child: ChoiceChip(
                    label: Text(cat),
                    selected: _selectedCategory == cat,
                    onSelected: (selected) {
                      setState(() {
                        _selectedCategory = cat;
                        _filterPrompts();
                      });
                    },
                  ),
                );
              },
            ),
          ),
          Expanded(
            child: _filteredPrompts.isEmpty
                ? const Center(child: Text('پرامپتی یافت نشد.'))
                : ListView.builder(
                    itemCount: _filteredPrompts.length,
                    itemBuilder: (context, index) {
                      final prompt = _filteredPrompts[index];
                      return Card(
                        margin: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                        child: ListTile(
                          title: Text(prompt.title, style: const TextStyle(fontWeight: FontWeight.bold)),
                          subtitle: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(prompt.description, maxLines: 2, overflow: TextOverflow.ellipsis),
                              const SizedBox(height: 4),
                              Row(
                                children: [
                                  Chip(label: Text(prompt.category), visualDensity: VisualDensity.compact),
                                  const SizedBox(width: 8),
                                  Text('👍 ${prompt.upvotes}', style: const TextStyle(fontSize: 12)),
                                ],
                              ),
                            ],
                          ),
                          trailing: IconButton(
                            icon: const Icon(Icons.copy, color: Colors.blue),
                            onPressed: () {
                              ClipboardService.copyPrompt(prompt.code);
                              ScaffoldMessenger.of(context).showSnackBar(
                                const SnackBar(content: Text('پرامپت در کلیپ‌بورد کپی شد!')),
                              );
                            },
                          ),
                        ),
                      );
                    },
                  ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _addNewPromptDialog,
        child: const Icon(Icons.add),
      ),
    );
  }
}
