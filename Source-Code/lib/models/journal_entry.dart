import 'enums.dart';

/// Represents a single private or demo-shared journal reflection.
class JournalEntry {
  const JournalEntry({
    required this.id,
    required this.title,
    required this.body,
    required this.category,
    required this.mood,
    required this.createdAt,
    required this.updatedAt,
    this.tags = const <String>[],
    this.promptId,
    this.isDemoSeed = false,
  });

  final String id;
  final String title;
  final String body;
  final JournalCategory category;
  final MoodType mood;
  final List<String> tags;
  final String? promptId;
  final DateTime createdAt;
  final DateTime updatedAt;
  final bool isDemoSeed;

  Map<String, dynamic> toJson() => <String, dynamic>{
        'id': id,
        'title': title,
        'body': body,
        'category': category.name,
        'mood': mood.name,
        'tags': tags,
        'promptId': promptId,
        'createdAt': createdAt.toIso8601String(),
        'updatedAt': updatedAt.toIso8601String(),
        'isDemoSeed': isDemoSeed,
      };

  factory JournalEntry.fromJson(Map<String, dynamic> json) {
    return JournalEntry(
      id: json['id'] as String,
      title: json['title'] as String,
      body: json['body'] as String,
      category: JournalCategory.values.byName(json['category'] as String),
      mood: MoodType.values.byName(json['mood'] as String),
      tags: (json['tags'] as List<dynamic>? ?? <dynamic>[]).cast<String>(),
      promptId: json['promptId'] as String?,
      createdAt: DateTime.parse(json['createdAt'] as String),
      updatedAt: DateTime.parse(json['updatedAt'] as String),
      isDemoSeed: json['isDemoSeed'] as bool? ?? false,
    );
  }
}
