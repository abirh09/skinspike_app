import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/market_response.dart';

class ApiService {
  static const String baseUrl = 'https://6957085d0002702104c4.fra.appwrite.run';

  Future<MarketResponse> getMarketItems({int limit = 9, int page = 1, String? type}) async {
    try {
      String url = '$baseUrl/?limit=$limit&page=$page';
      if (type != null && type.isNotEmpty && type != 'all') {
        url += '&type=$type';
      }

      final response = await http.get(Uri.parse(url));

      if (response.statusCode == 200) {
        final jsonData = json.decode(response.body);
        return MarketResponse.fromJson(jsonData);
      } else {
        throw Exception('Failed to load market items: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Error fetching market items: $e');
    }
  }
}
