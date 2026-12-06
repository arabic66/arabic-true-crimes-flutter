class CrimeStory {
  final String id;
  final String title;
  final String summary;
  final String content;
  final String country;

  CrimeStory({
    required this.id,
    required this.title,
    required this.summary,
    required this.content,
    required this.country,
  });

  factory CrimeStory.fromMap(String id, Map<String, dynamic> data) {
    return CrimeStory(
      id: id,
      title: data['title']?.toString() ?? 'Untitled Story',
      summary: data['summary']?.toString() ?? '',
      content: data['content']?.toString() ?? '',
      country: data['country']?.toString() ?? '',
    );
  }
}
