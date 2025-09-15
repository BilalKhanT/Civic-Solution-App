import 'dart:convert';
import 'dart:developer';
import 'package:civic_solution_mobile/config/global/app_global.dart';
import 'package:civic_solution_mobile/config/network/api_endpoints.dart';
import 'package:civic_solution_mobile/data/models/api/request/check_cnic_request.dart';
import 'package:civic_solution_mobile/data/models/api/request/login_request.dart';
import 'package:http/http.dart' as http;
import '../../models/api/response/check_cnic_response.dart';
import '../../models/api/response/login_response.dart';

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
      return CnicCheckResponse(success: false, message: e.toString());
    }
  }

  Future<LoginResponse> loginResident(LoginRequest request) async {
    try {
      log('Login Repo: Logging in resident with CNIC ${request.cnicNumber}');

      final response = await http.post(
        Uri.parse('$authBaseUrl${ApiEndpoints.login}'),
        headers: {
          "Content-Type": "application/json",
          'Accept': 'application/json',
        },
        body: jsonEncode(request.toJson()),
      );

      if (response.statusCode == 200 ||
          response.statusCode == 400 ||
          response.statusCode == 401 ||
          response.statusCode == 403 ||
          response.statusCode == 404) {
        final Map<String, dynamic> jsonData = jsonDecode(response.body);
        return LoginResponse.fromJson(jsonData);
      } else {
        return LoginResponse(
          success: false,
          message: 'Failed to login, please try again',
        );
      }
    } catch (e) {
      log('Login Repo Login Error: ${e.toString()}');
      return LoginResponse(success: false, message: e.toString());
    }
  }
}
