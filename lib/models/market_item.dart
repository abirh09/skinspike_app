class MarketItem {
  final int classId;
  final String itemName;
  final String period;
  final int oldPrice;
  final int currentPrice;
  final int listingsChangePercent;
  final String type;
  final String imageUrl;
  final int count;
  final int priceChangePercent;

  MarketItem({
    required this.classId,
    required this.itemName,
    required this.period,
    required this.oldPrice,
    required this.currentPrice,
    required this.listingsChangePercent,
    required this.type,
    required this.imageUrl,
    required this.count,
    required this.priceChangePercent,
  });

  factory MarketItem.fromJson(Map<String, dynamic> json) {
    return MarketItem(
      classId: json['class_id'] ?? 0,
      itemName: json['item_name'] ?? '',
      period: json['period'] ?? '',
      oldPrice: json['old_price'] ?? 0,
      currentPrice: json['current_price'] ?? 0,
      listingsChangePercent: json['listings_change_percent'] ?? 0,
      type: json['type'] ?? '',
      imageUrl: json['image_url'] ?? '',
      count: json['count'] ?? 0,
      priceChangePercent: json['price_change_percent'] ?? 0,
    );
  }

  double get currentPriceInDollars => currentPrice / 100.0;
  double get oldPriceInDollars => oldPrice / 100.0;
}