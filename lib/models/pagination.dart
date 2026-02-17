class Pagination {
  final int total;
  final int limit;
  final int offset;
  final int currentPage;
  final int totalPages;
  final bool hasNextPage;
  final bool hasPrevPage;
  final int? nextOffset;
  final int? prevOffset;

  Pagination({
    required this.total,
    required this.limit,
    required this.offset,
    required this.currentPage,
    required this.totalPages,
    required this.hasNextPage,
    required this.hasPrevPage,
    this.nextOffset,
    this.prevOffset,
  });

  factory Pagination.fromJson(Map<String, dynamic> json) {
    return Pagination(
      total: json['total'] ?? 0,
      limit: json['limit'] ?? 9,
      offset: json['offset'] ?? 0,
      currentPage: json['currentPage'] ?? 1,
      totalPages: json['totalPages'] ?? 1,
      hasNextPage: json['hasNextPage'] ?? false,
      hasPrevPage: json['hasPrevPage'] ?? false,
      nextOffset: json['nextOffset'],
      prevOffset: json['prevOffset'],
    );
  }
}
