import 'dart:convert';
import 'dart:developer';
import 'package:civic_solution_mobile/config/global/app_global.dart';
import 'package:civic_solution_mobile/config/network/api_endpoints.dart';
import 'package:civic_solution_mobile/data/models/api/request/check_cnic_request.dart';
import 'package:http/http.dart' as http;
import '../../models/api/response/check_cnic_response.dart';

class LoginRepository {
  Future<CnicCheckResponse> checkResidentCnic(CnicCheckRequest request) async {
    try {
      log('Login Repo: Checking CNIC for ${request.cnicNumber}');

      final response = await http.post(
        Uri.parse('$authBaseUrl${ApiEndpoints.checkCnic}'),
        headers: {
          "Content-Type": "application/json",
          'Accept': 'application/json',
        },
        body: jsonEncode(request.toJson()),
      );

      if (response.statusCode == 200 || response.statusCode == 404) {
        final Map<String, dynamic> jsonData = jsonDecode(response.body);
        return CnicCheckResponse.fromJson(jsonData);
      } else {
        return CnicCheckResponse(
          success: false,
          message: 'Failed to verify cnic, please try again',
        );
      }
    } catch (e) {
      log('Login Repo Check Cnic Error: ${e.toString()}');
      return CnicCheckResponse(
        success: false,
        message: e.toString(),
      );
    }
  }
}
