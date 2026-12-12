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
    final sale = double.tryParse('${json['salePrice']}');
    final normal = double.tryParse('${json['normalPrice']}');
    if (id == null ||
        dealId == null ||
        title == null ||
        sale == null ||
        normal == null ||
        !sale.isFinite ||
        !normal.isFinite ||
        sale < 0 ||
        normal < 0) {
      throw const FormatException('Missing or invalid game deal fields');
    }

    final savings = double.tryParse('${json['savings']}');
    final steamReviews = _score(json['steamRatingCount']);
    return Game(
      id: id,
      dealId: dealId,
      title: title,
      thumbnail: _text(json['thumb']),
      salePrice: sale,
      normalPrice: normal,
      discount: savings != null && savings.isFinite
          ? savings.clamp(0, 100).toDouble()
          : normal > sale
          ? (normal - sale) / normal * 100
          : 0,
      steamRating: steamReviews == 0
          ? null
          : _rating(json['steamRatingPercent']),
      steamRatingText: steamReviews == 0
          ? null
          : _text(json['steamRatingText']),
      metacriticScore: _rating(json['metacriticScore'], zeroIsMissing: true),
    );
  }

  static String? _text(Object? value) {
    final text = value?.toString().trim();
    return text == null || text.isEmpty ? null : text;
  }

  static int? _score(Object? value) => int.tryParse('$value');

  static int? _rating(Object? value, {bool zeroIsMissing = false}) {
    final score = _score(value);
    if (score == null || score < (zeroIsMissing ? 1 : 0) || score > 100) {
      return null;
    }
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
