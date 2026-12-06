import 'package:flutter/material.dart';
import '../models/story_model.dart';
import 'story_reader_screen.dart';

class StoriesListScreen extends StatelessWidget {
  const StoriesListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final sampleStories = <CrimeStory>[];

    return Scaffold(
      appBar: AppBar(
        title: const Text('Arabic True Crimes'),
      ),
      body: sampleStories.isEmpty
          ? const Center(
              child: Text('No stories available yet.'),
            )
          : ListView.builder(
              itemCount: sampleStories.length,
              itemBuilder: (context, index) {
                final story = sampleStories[index];
                return Card(
                  color: const Color(0xFF1B1B24),
                  margin:
                      const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                  child: ListTile(
                    title: Text(
                      story.title,
                      style: const TextStyle(fontWeight: FontWeight.bold),
                    ),
                    subtitle: Text(
                      story.summary,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => StoryReaderScreen(story: story),
                        ),
                      );
                    },
                  ),
                );
              },
            ),
    );
  }
}
