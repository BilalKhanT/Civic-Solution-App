import 'create_visitor_response.dart';

class GetVisitorsResponse {
  final bool success;
  final String? message;
  final List<Visitor>? data;
  final Pagination? pagination;
  final String? timestamp;

  const GetVisitorsResponse({
    required this.success,
    this.data,
    this.pagination,
    this.message,
    this.timestamp,
  });

  factory GetVisitorsResponse.fromJson(Map<String, dynamic> json) {
    final list = (json['data'] as List<dynamic>? ?? []);
    return GetVisitorsResponse(
      success: json['success'] == true,
      message: json['message'] as String?,
      timestamp: json['timestamp'] as String?,
      data: list
          .map((e) => Visitor.fromJson(e as Map<String, dynamic>))
          .toList(),
      pagination: Pagination.fromJson(
        (json['pagination'] as Map<String, dynamic>?) ?? const {},
      ),
    );
  }
}

class Pagination {
  final int page;
  final int limit;
  final int total;
  final int totalPages;
  final bool hasNext;
  final bool hasPrev;

  const Pagination({
    required this.page,
    required this.limit,
    required this.total,
    required this.totalPages,
    required this.hasNext,
    required this.hasPrev,
  });

  factory Pagination.fromJson(Map<String, dynamic> json) {
    return Pagination(
      page: (json['page'] ?? 0) as int,
      limit: (json['limit'] ?? 0) as int,
      total: (json['total'] ?? 0) as int,
      totalPages: (json['totalPages'] ?? 0) as int,
      hasNext: json['hasNext'] == true,
      hasPrev: json['hasPrev'] == true,
    );
  }
}