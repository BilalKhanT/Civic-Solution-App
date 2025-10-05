import 'dart:convert';
import 'dart:developer';
import 'package:civic_solution_mobile/config/global/app_global.dart';
import 'package:civic_solution_mobile/config/network/api_endpoints.dart';
import 'package:civic_solution_mobile/data/models/api/request/set_profile_request.dart';
import 'package:civic_solution_mobile/data/models/api/response/login_response.dart';
import 'package:http/http.dart' as http;

class SignupRepository {
  Future<LoginResponse> setProfile(SetProfileRequest request, String cnicNumber) async {
    try {
      log('Signup Repo: Setting profile for CNIC $cnicNumber');

      final response = await http.put(
        Uri.parse('$authBaseUrl${ApiEndpoints.setProfile}/$cnicNumber'),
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
          response.statusCode == 404 ||
          response.statusCode == 409) {
        final Map<String, dynamic> jsonData = jsonDecode(response.body);
        return LoginResponse.fromJson(jsonData);
      } else {
        return LoginResponse(
          success: false,
          message: 'Failed to set profile, please try again',
        );
      }
    } catch (e) {
      log('Signup Repo Set Profile Error: ${e.toString()}');
      return LoginResponse(
        success: false,
        message: e.toString(),
      );
    }
  }
}