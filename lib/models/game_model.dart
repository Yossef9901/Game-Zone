class Game {
  const Game({
    required this.id,
    required this.dealId,
    required this.title,
    required this.thumbnail,
    required this.salePrice,
    required this.normalPrice,
    required this.discount,
    this.steamRating,
    this.steamRatingText,
    this.metacriticScore,
  });

  final String id;
  final String dealId;
  final String title;
  final String? thumbnail;
  final double salePrice;
  final double normalPrice;
  final double discount;
  final int? steamRating;
  final String? steamRatingText;
  final int? metacriticScore;

  factory Game.fromJson(Map<String, dynamic> json) {
    final id = _text(json['gameID']);
    final dealId = _text(json['dealID']);
    final title = _text(json['title']);
    if (id == null || dealId == null || title == null) {
      throw const FormatException('Missing or invalid game deal fields');
    }

    final sale = _parsePrice(json['salePrice']);
    final normal = _parsePrice(json['normalPrice']);

    final savings = double.tryParse('${json['savings']}');
    double discount = 0;
    if (savings != null && savings.isFinite) {
      discount = savings.clamp(0, 100).toDouble();
    } else if (normal > sale) {
      discount = (normal - sale) / normal * 100;
    }

    // Saved deals omit the count. Hide the rating only when the count is zero.
    final hasNoSteamReviews = _score(json['steamRatingCount']) == 0;
    return Game(
      id: id,
      dealId: dealId,
      title: title,
      thumbnail: _text(json['thumb']),
      salePrice: sale,
      normalPrice: normal,
      discount: discount,
      steamRating: hasNoSteamReviews
          ? null
          : _rating(json['steamRatingPercent']),
      steamRatingText: hasNoSteamReviews
          ? null
          : _text(json['steamRatingText']),
      metacriticScore: _rating(json['metacriticScore'], zeroIsMissing: true),
    );
  }

  static double _parsePrice(Object? value) {
    final price = double.tryParse('$value');
    if (price == null || !price.isFinite || price < 0) {
      throw const FormatException('Missing or invalid game deal fields');
    }
    return price;
  }

  static String? _text(Object? value) {
    final text = value?.toString().trim();
    return text == null || text.isEmpty ? null : text;
  }

  static int? _score(Object? value) => int.tryParse('$value');

  static int? _rating(Object? value, {bool zeroIsMissing = false}) {
    final score = _score(value);
    if (score == null || score < 0 || score > 100) {
      return null;
    }
    if (zeroIsMissing && score == 0) return null;
    return score;
  }

  // Use the same keys for stored deals so restoring them can reuse fromJson.
  Map<String, dynamic> toJson() => {
    'gameID': id,
    'dealID': dealId,
    'title': title,
    'thumb': thumbnail,
    'salePrice': salePrice,
    'normalPrice': normalPrice,
    'savings': discount,
    'steamRatingPercent': steamRating,
    'steamRatingText': steamRatingText,
    'metacriticScore': metacriticScore,
  };

  String get saleLabel => usd(salePrice);
  String get normalLabel => usd(normalPrice);
  String get discountLabel => '-${discount.round()}%';
  String? get ratingLabel {
    if (steamRating != null) return 'Steam $steamRating%';
    if (metacriticScore != null) return 'Metacritic $metacriticScore/100';
    return null;
  }

  static String usd(double amount) => '\$${amount.toStringAsFixed(2)}';
}
