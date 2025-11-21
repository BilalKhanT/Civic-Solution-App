import 'dart:convert';
import 'dart:developer';
import 'package:civic_solution_mobile/config/global/app_global.dart';
import 'package:civic_solution_mobile/config/network/api_endpoints.dart';
import 'package:civic_solution_mobile/data/models/api/request/create_visitor_request.dart';
import 'package:civic_solution_mobile/data/models/api/response/create_visitor_response.dart';
import 'package:http/http.dart' as http;
import '../../models/api/request/get_visitor_request.dart';
import '../../models/api/response/get_visitor_response.dart';

class VisitorRepository {
  Future<CreateVisitorResponse> createVisitor(
    CreateVisitorRequest req,
    String token,
  ) async {
    try {
      log('Visitor Repo Creating Visitor');
      final response = await http.post(
        Uri.parse('$visitorBaseUrl${ApiEndpoints.visitor}'),
        headers: {
          "Authorization": 'Bearer $token',
          "Content-Type": "application/json",
          'Accept': 'application/json',
        },
        body: jsonEncode(req.toJson()),
      );
      if (response.statusCode == 201) {
        log('Visitor Repo Create Visitor Success');
        final Map<String, dynamic> jsonData = jsonDecode(response.body);
        return CreateVisitorResponse.fromJson(jsonData);
      } else {
        log('Visitor Repo Create Error: ${response.body}');
        return CreateVisitorResponse(
          success: false,
          message: 'Failed to create visitor, please try again',
        );
      }
    } catch (e) {
      log('Visitor Repo Create Error: ${e.toString()}');
      return CreateVisitorResponse(success: false, message: e.toString());
    }
  }

  Future<GetVisitorsResponse> getVisitors(
    GetVisitorsRequest request,
    String token,
  ) async {
    try {
      log('Visitor Repo Getting Visitor');
      final response = await http.get(
        Uri.parse(
          '$visitorBaseUrl${ApiEndpoints.visitor}',
        ).replace(queryParameters: request.toQueryParams()),
        headers: {
          "Authorization": 'Bearer $token',
          "Content-Type": "application/json",
          'Accept': 'application/json',
        },
      );
      if (response.statusCode >= 200 && response.statusCode < 300) {
        final Map<String, dynamic> json =
            jsonDecode(response.body) as Map<String, dynamic>;
        return GetVisitorsResponse.fromJson(json);
      } else {
        return GetVisitorsResponse(
          success: false,
          message: 'Failed to load guests data, please try again.',
        );
      }
    } catch (e) {
      log('Visitor Repo Getting Visitor Error: ${e.toString()}');
      return GetVisitorsResponse(
        success: false,
        message: 'Failed to load guests data, please try again.',
      );
    }
  }
}
