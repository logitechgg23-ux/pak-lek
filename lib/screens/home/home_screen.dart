import 'package:flutter/material.dart';
import '../../services/firestore_service.dart';
import '../../widgets/story_card.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final firestore = FirestoreService();

    return Scaffold(
      appBar: AppBar(title: const Text("CeritaKita")),
      body: StreamBuilder(
        stream: firestore.getStories(),
        builder: (context, snapshot) {
          if (!snapshot.hasData) return const Center(child: CircularProgressIndicator());

          return ListView(
            children: snapshot.data!.docs.map((doc) {
              return StoryCard(story: doc);
            }).toList(),
          );
        },
      ),
    );
  }
}
