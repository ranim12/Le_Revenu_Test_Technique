

/// Modèle représentant un article du Revenu.
class Article {
  const Article({
    required this.id,
    required this.title,
    required this.excerpt,
    required this.imageUrl,
    required this.category,
    required this.author,
    required this.publishedAt,
    this.isPremium = false,
    this.readTimeMinutes = 3,
  });

  final String id;
  final String title;
  final String excerpt;
  final String imageUrl;
  final String category;
  final String author;
  final DateTime publishedAt;
  final bool isPremium;
  final int readTimeMinutes;

  /// Temps de lecture formaté.
  String get readTimeLabel => '$readTimeMinutes min';

  /// Date formatée (ex : "1 juil. 2026").
  String get formattedDate {
    const months = [
      'janv.', 'fév.', 'mars', 'avr.', 'mai', 'juin',
      'juil.', 'août', 'sept.', 'oct.', 'nov.', 'déc.',
    ];
    return '${publishedAt.day} ${months[publishedAt.month - 1]} ${publishedAt.year}';
  }
}
