/// Modèle représentant un indice boursier.
class MarketIndex {
  const MarketIndex({
    required this.name,
    required this.value,
    required this.change,
    required this.changePercent,
  });

  final String name;
  final double value;
  final double change;
  final double changePercent;

  /// `true` si l'indice est en hausse ou stable.
  bool get isPositive => change >= 0;

  /// Symbole directionnel.
  String get arrow => isPositive ? '▲' : '▼';

  /// Variation formatée avec signe.
  String get formattedChange {
    final sign = isPositive ? '+' : '';
    return '$sign${change.toStringAsFixed(2)}';
  }

  /// Pourcentage formaté avec signe.
  String get formattedPercent {
    final sign = isPositive ? '+' : '';
    return '$sign${changePercent.toStringAsFixed(2)}%';
  }
}
