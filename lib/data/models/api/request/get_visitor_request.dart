class GetVisitorsRequest {
  final int page;
  final int limit;
  final String? residentId;
  final String? vehicleType;
  final String? visitorType;
  final String? search;

  const GetVisitorsRequest({
    this.page = 1,
    this.limit = 10,
    this.residentId,
    this.vehicleType,
    this.visitorType,
    this.search,
  });

  Map<String, String> toQueryParams() {
    final params = <String, String>{
      'page': page.toString(),
      'limit': limit.toString(),
    };
    if (residentId != null && residentId!.isNotEmpty) {
      params['residentId'] = residentId!;
    }
    if (vehicleType != null && vehicleType!.isNotEmpty) {
      params['vehicleType'] = vehicleType!;
    }
    if (visitorType != null && visitorType!.isNotEmpty) {
      params['visitorType'] = visitorType!;
    }
    if (search != null && search!.isNotEmpty) {
      params['search'] = search!;
    }
    return params;
  }

  GetVisitorsRequest copyWith({
    int? page,
    int? limit,
    String? residentId,
    String? vehicleType,
    String? visitorType,
    String? search,
  }) {
    return GetVisitorsRequest(
      page: page ?? this.page,
      limit: limit ?? this.limit,
      residentId: residentId ?? this.residentId,
      vehicleType: vehicleType ?? this.vehicleType,
      visitorType: visitorType ?? this.visitorType,
      search: search ?? this.search,
    );
  }
}