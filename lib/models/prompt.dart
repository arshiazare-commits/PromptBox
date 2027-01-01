class Prompt {
  final String id;
  final String title;
  final String description;
  final String code;
  final String category;
  final List<String> tags;
  int upvotes;
  int downvotes;

  Prompt({
    required this.id,
    required this.title,
    required this.description,
    required this.code,
    required this.category,
    required this.tags,
    this.upvotes = 0,
    this.downvotes = 0,
  });

  Map<String, dynamic> toJson() => {
    'id': id,
    'title': title,
    'description': description,
    'code': code,
    'category': category,
    'tags': tags,
    'upvotes': upvotes,
    'downvotes': downvotes,
  };

  factory Prompt.fromJson(Map<String, dynamic> json) => Prompt(
    id: json['id'],
    title: json['title'],
    description: json['description'],
    code: json['code'],
    category: json['category'],
    tags: List<String>.from(json['tags']),
    upvotes: json['upvotes'] ?? 0,
    downvotes: json['downvotes'] ?? 0,
  );
}
