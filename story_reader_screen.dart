import 'package:flutter/material.dart';
import '../models/story_model.dart';

class StoryReaderScreen extends StatelessWidget {
  final CrimeStory story;

  const StoryReaderScreen({super.key, required this.story});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(story.title),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (story.country.isNotEmpty) ...[
              Text(
                'Location: ${story.country}',
                style: const TextStyle(
                  color: Colors.amber,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 8),
            ],
            if (story.summary.isNotEmpty) ...[
              Text(
                story.summary,
                style: const TextStyle(
                  fontSize: 16,
                  fontStyle: FontStyle.italic,
                  color: Colors.white70,
                ),
              ),
              const Divider(height: 24),
            ],
            Text(
              story.content,
              style: const TextStyle(
                fontSize: 16,
                height: 1.7,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
