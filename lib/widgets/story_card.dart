import 'package:flutter/material.dart';
import '../screens/story/story_detail_screen.dart';

class StoryCard extends StatelessWidget {
  final dynamic story;
  const StoryCard({super.key, required this.story});

  @override
  Widget build(BuildContext context) {
    return ListTile(
      title: Text(story['title']),
      subtitle: Text(story['description']),
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => StoryDetailScreen(storyId: story.id),
          ),
        );
      },
    );
  }
}
