class StoryModel {
  final String id;
  final String title;
  final String description;
  final String coverUrl;

  StoryModel({
    required this.id,
    required this.title,
    required this.description,
    required this.coverUrl,
  });

  factory StoryModel.fromMap(String id, Map<String, dynamic> data) {
    return StoryModel(
      id: id,
      title: data['title'],
      description: data['description'],
      coverUrl: data['coverUrl'] ?? '',
    );
  }
}
