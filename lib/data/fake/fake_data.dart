import 'package:flutter/material.dart';

import '../../core/theme/app_colors.dart';
import '../models/article.dart';
import '../models/category.dart';
import '../models/market_index.dart';

/// Données fictives réalistes inspirées de [www.lerevenu.com].
abstract final class FakeData {
  // ── Rubriques

  static final List<Category> categories = [
    Category(
      name: 'Bourse',
      icon: Icons.candlestick_chart_rounded,
      color: AppColors.categoryBourse,
    ),
    Category(
      name: 'Immobilier',
      icon: Icons.apartment_rounded,
      color: AppColors.categoryImmobilier,
    ),
    Category(
      name: 'Placements',
      icon: Icons.savings_rounded,
      color: AppColors.categoryPlacements,
    ),
    Category(
      name: 'Fiscalité',
      icon: Icons.receipt_long_rounded,
      color: AppColors.categoryFiscalite,
    ),
    Category(
      name: 'Assurance',
      icon: Icons.shield_rounded,
      color: AppColors.categoryAssurance,
    ),
    Category(
      name: 'Retraite',
      icon: Icons.elderly_rounded,
      color: AppColors.categoryRetraite,
    ),
    Category(
      name: 'Patrimoine',
      icon: Icons.account_balance_rounded,
      color: AppColors.categoryPatrimoine,
    ),
  ];

  // ── Indices boursiers

  static const List<MarketIndex> marketIndices = [
    MarketIndex(
      name: 'CAC 40',
      value: 7856.32,
      change: -42.18,
      changePercent: -0.53,
    ),
    MarketIndex(
      name: 'S&P 500',
      value: 5487.60,
      change: 23.45,
      changePercent: 0.43,
    ),
    MarketIndex(
      name: 'EURO STOXX',
      value: 5012.88,
      change: -15.70,
      changePercent: -0.31,
    ),
    MarketIndex(
      name: 'Or (€/oz)',
      value: 2345.50,
      change: 12.30,
      changePercent: 0.53,
    ),
    MarketIndex(
      name: 'EUR/USD',
      value: 1.0892,
      change: -0.0034,
      changePercent: -0.31,
    ),
    MarketIndex(
      name: 'BTC/EUR',
      value: 56780.00,
      change: 1245.00,
      changePercent: 2.24,
    ),
  ];

  // ── Articles ─

  /// Article principal à la une.
  static final Article featuredArticle = Article(
    id: '1',
    title: "Budget de l'UE : Berlin craque sous la pression !",
    excerpt:
        "L'Allemagne hausse le ton dans les négociations sur le prochain "
        "budget européen. Berlin réclame une réduction massive du projet "
        "présenté par la Commission européenne, estimant que son coût "
        "actuel ferait peser un fardeau insoutenable sur les finances "
        "publiques allemandes.",
    imageUrl: 'https://picsum.photos/seed/lerevenu1/800/450',
    category: 'Bourse',
    author: 'Gaspard de Monclin',
    publishedAt: DateTime(2026, 7, 1, 8, 30),
    readTimeMinutes: 5,
  );

  /// Articles secondaires à la une.
  static final List<Article> secondaryHeadlines = [
    Article(
      id: '2',
      title: 'CAC 40 : un troisième trimestre qui commence sous pression',
      excerpt:
          'Le marché parisien débute le second semestre dans le rouge, '
          'marqué par un regain de prudence sur le front géopolitique.',
      imageUrl: 'https://picsum.photos/seed/lerevenu2/400/300',
      category: 'Bourse',
      author: 'Christine Ellouze',
      publishedAt: DateTime(2026, 7, 1, 10, 15),
      readTimeMinutes: 4,
    ),
    Article(
      id: '3',
      title:
          "IA : Schneider Electric s'offre Cognite pour plus de 3 milliards \$",
      excerpt:
          'Schneider Electric franchit une nouvelle étape dans sa stratégie '
          "autour de l'intelligence artificielle industrielle.",
      imageUrl: 'https://picsum.photos/seed/lerevenu3/400/300',
      category: 'Bourse',
      author: 'Marie Dupont',
      publishedAt: DateTime(2026, 7, 1, 9, 45),
      isPremium: true,
      readTimeMinutes: 6,
    ),
  ];

  /// Liste d'articles standard.
  static final List<Article> articles = [
    Article(
      id: '4',
      title:
          'Immobilier : les taux repassent sous les 3 %, faut-il en '
          'profiter ?',
      excerpt:
          'Après des mois de hausse, les taux immobiliers amorcent enfin '
          'une décrue significative. Les emprunteurs reprennent espoir.',
      imageUrl: 'https://picsum.photos/seed/lerevenu4/400/300',
      category: 'Immobilier',
      author: 'Pierre Martin',
      publishedAt: DateTime(2026, 6, 30, 16, 0),
      readTimeMinutes: 4,
    ),
    Article(
      id: '5',
      title: 'Assurance-vie : le fonds euros fait son grand retour en 2026',
      excerpt:
          'Avec des rendements qui remontent enfin, le fonds en euros '
          "séduit à nouveau les épargnants. Notre analyse complète.",
      imageUrl: 'https://picsum.photos/seed/lerevenu5/400/300',
      category: 'Placements',
      author: 'Sophie Leroy',
      publishedAt: DateTime(2026, 6, 30, 14, 30),
      isPremium: true,
      readTimeMinutes: 7,
    ),
    Article(
      id: '6',
      title:
          'Fiscalité : les 5 erreurs à éviter dans votre déclaration de '
          'revenus',
      excerpt:
          'Chaque année, des milliers de contribuables commettent les mêmes '
          'erreurs. Voici comment les éviter et optimiser votre impôt.',
      imageUrl: 'https://picsum.photos/seed/lerevenu6/400/300',
      category: 'Fiscalité',
      author: 'Jean-Luc Bernard',
      publishedAt: DateTime(2026, 6, 30, 11, 0),
      readTimeMinutes: 5,
    ),
    Article(
      id: '7',
      title: "PEA : notre sélection de 10 actions pour l'été 2026",
      excerpt:
          'Profitez des valorisations attractives du marché européen. '
          'Découvrez nos 10 valeurs préférées pour votre PEA.',
      imageUrl: 'https://picsum.photos/seed/lerevenu7/400/300',
      category: 'Bourse',
      author: 'Antoine Duval',
      publishedAt: DateTime(2026, 6, 29, 18, 0),
      isPremium: true,
      readTimeMinutes: 8,
    ),
    Article(
      id: '8',
      title: 'Retraite : le point sur la réforme et ses impacts pour 2027',
      excerpt:
          'La réforme des retraites continue de faire débat. Quels sont '
          'les changements concrets qui vous attendent ?',
      imageUrl: 'https://picsum.photos/seed/lerevenu8/400/300',
      category: 'Retraite',
      author: 'Claire Moreau',
      publishedAt: DateTime(2026, 6, 29, 10, 0),
      readTimeMinutes: 6,
    ),
    Article(
      id: '9',
      title: 'SCPI : les meilleurs rendements du premier semestre 2026',
      excerpt:
          'Les SCPI diversifiées tirent leur épingle du jeu avec des '
          'rendements supérieurs à 5 % annualisés.',
      imageUrl: 'https://picsum.photos/seed/lerevenu9/400/300',
      category: 'Placements',
      author: 'Julien Blanc',
      publishedAt: DateTime(2026, 6, 28, 15, 0),
      readTimeMinutes: 5,
    ),
  ];

  /// Articles tendances (les plus lus).
  static final List<Article> trendingArticles = [
    Article(
      id: '10',
      title: "Derichebourg bloque sur les 10 € : signal de vente ?",
      excerpt: 'Le titre consolide après une forte hausse annuelle.',
      imageUrl: 'https://picsum.photos/seed/lerevenu10/400/300',
      category: 'Bourse',
      author: 'Christine Ellouze',
      publishedAt: DateTime(2026, 6, 29, 10, 5),
      isPremium: true,
      readTimeMinutes: 4,
    ),
    Article(
      id: '11',
      title: "LDC : l'envolée après des résultats record",
      excerpt: 'Le groupe agroalimentaire surprend par ses marges.',
      imageUrl: 'https://picsum.photos/seed/lerevenu11/400/300',
      category: 'Bourse',
      author: 'Marie Dupont',
      publishedAt: DateTime(2026, 6, 28, 9, 30),
      isPremium: true,
      readTimeMinutes: 5,
    ),
    Article(
      id: '12',
      title: "Crypto : Bitcoin dépasse les 55 000 €, jusqu'où ?",
      excerpt: 'L\'afflux institutionnel continue de porter le marché.',
      imageUrl: 'https://picsum.photos/seed/lerevenu12/400/300',
      category: 'Placements',
      author: 'Antoine Duval',
      publishedAt: DateTime(2026, 6, 28, 14, 0),
      readTimeMinutes: 4,
    ),
    Article(
      id: '13',
      title: 'Patrimoine : comment transmettre sans payer trop d\'impôts',
      excerpt: 'Les stratégies de transmission patrimoniale en 2026.',
      imageUrl: 'https://picsum.photos/seed/lerevenu13/400/300',
      category: 'Patrimoine',
      author: 'Jean-Luc Bernard',
      publishedAt: DateTime(2026, 6, 27, 11, 0),
      readTimeMinutes: 7,
    ),
  ];

  static final List<Article> breakingNews = [
    Article(
      id: 'bn1',
      title: 'FLASH — CAC 40 : la Bourse de Paris ouvre en baisse de 0,53 %',
      excerpt:
          'Le CAC 40 ouvre en baisse dans le sillage de Wall Street et des marchés asiatiques.',
      imageUrl: 'https://picsum.photos/seed/bn1/400/300',
      category: 'Bourse',
      author: 'Rédaction',
      publishedAt: DateTime.now(),
      readTimeMinutes: 2,
    ),
    Article(
      id: 'bn2',
      title:
          'URGENT — BCE : Christine Lagarde annonce une pause dans les baisses de taux',
      excerpt:
          'La Banque Centrale Européenne maintient ses taux directeurs face à une inflation persistante.',
      imageUrl: 'https://picsum.photos/seed/bn2/400/300',
      category: 'Bourse',
      author: 'Rédaction',
      publishedAt: DateTime.now(),
      readTimeMinutes: 3,
    ),
    Article(
      id: 'bn3',
      title: 'INFO — Pétrole : le Brent recule sous les 75 \$ le baril',
      excerpt:
          'Les cours du brut reculent face aux craintes sur la demande mondiale et au ralentissement économique.',
      imageUrl: 'https://picsum.photos/seed/bn3/400/300',
      category: 'Placements',
      author: 'Rédaction',
      publishedAt: DateTime.now(),
      readTimeMinutes: 2,
    ),
  ];
}
