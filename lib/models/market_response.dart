import 'market_item.dart';
import 'pagination.dart';

class MarketResponse {
  final bool success;
  final List<MarketItem> items;
  final bool fallbackApplied;
  final Pagination pagination;

  MarketResponse({required this.success, required this.items, required this.fallbackApplied, required this.pagination});

  factory MarketResponse.fromJson(Map<String, dynamic> json) {
    return MarketResponse(
      success: json['success'] ?? false,
      items: (json['items'] as List?)?.map((item) => MarketItem.fromJson(item)).toList() ?? [],
      fallbackApplied: json['fallbackApplied'] ?? false,
      pagination: Pagination.fromJson(json['pagination'] ?? {}),
    );
  }
}
