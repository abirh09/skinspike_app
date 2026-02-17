import 'package:flutter/material.dart';
import '../models/market_item.dart';
import '../models/pagination.dart';
import '../services/api_service.dart';

class MarketProvider extends ChangeNotifier {
  final ApiService _apiService = ApiService();

  List<MarketItem> _items = [];
  Pagination? _pagination;
  bool _isLoading = false;
  String? _error;
  int _currentPage = 1;
  String _currentFilter = 'all';

  List<MarketItem> get items => _items;
  Pagination? get pagination => _pagination;
  bool get isLoading => _isLoading;
  String? get error => _error;
  int get currentPage => _currentPage;
  String get currentFilter => _currentFilter;

  Future<void> fetchMarketItems({int page = 1, String filter = 'all'}) async {
    _isLoading = true;
    _error = null;
    _currentPage = page;
    _currentFilter = filter;
    notifyListeners();

    try {
      final response = await _apiService.getMarketItems(limit: 9, page: page, type: filter == 'all' ? null : filter);

      _items = response.items;
      _pagination = response.pagination;
      _error = null;
    } catch (e) {
      _error = e.toString();
      _items = [];
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  void nextPage() {
    if (_pagination?.hasNextPage ?? false) {
      fetchMarketItems(page: _currentPage + 1, filter: _currentFilter);
    }
  }

  void previousPage() {
    if (_pagination?.hasPrevPage ?? false) {
      fetchMarketItems(page: _currentPage - 1, filter: _currentFilter);
    }
  }

  void setFilter(String filter) {
    fetchMarketItems(page: 1, filter: filter);
  }

  void refresh() {
    fetchMarketItems(page: _currentPage, filter: _currentFilter);
  }
}
