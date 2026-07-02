import 'package:flutter_test/flutter_test.dart';
import 'package:le_revenu/data/models/article.dart';

void main() {
  test('Article model should format date correctly', () {
    final article = Article(
      id: '1',
      title: 'Test',
      excerpt: 'Test',
      imageUrl: '',
      category: 'Test',
      author: 'Author',
      publishedAt: DateTime(2026, 7, 1),
    );

    expect(article.formattedDate, '1 juil. 2026');
  });

  test('Article model should format read time correctly', () {
    final article = Article(
      id: '1',
      title: 'Test',
      excerpt: 'Test',
      imageUrl: '',
      category: 'Test',
      author: 'Author',
      publishedAt: DateTime.now(),
      readTimeMinutes: 5,
    );

    expect(article.readTimeLabel, '5 min');
  });
}
