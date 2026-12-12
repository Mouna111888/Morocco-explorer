class Destination {
  final String id;
  final Map<String, String> name;
  final Map<String, String> description;
  final Map<String, List<String>> activities;
  final String category; // nature, culture, beach, adventure
  final int dailyBudget; // en MAD
  final String image;
  final bool popular;

  const Destination({
    required this.id,
    required this.name,
    required this.description,
    required this.activities,
    required this.category,
    required this.dailyBudget,
    required this.image,
    this.popular = false,
  });

  // lang = 'fr' / 'en' / 'ar'
  String getName(String lang) => name[lang] ?? name['fr']!;
  String getDescription(String lang) =>
      description[lang] ?? description['fr']!;
  List<String> getActivities(String lang) =>
      activities[lang] ?? activities['fr']!;
}