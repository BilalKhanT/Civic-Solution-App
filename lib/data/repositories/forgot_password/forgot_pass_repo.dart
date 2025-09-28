import 'dart:convert';
import 'dart:developer';
import 'package:civic_solution_mobile/config/global/app_global.dart';
import 'package:civic_solution_mobile/config/network/api_endpoints.dart';
import 'package:civic_solution_mobile/data/models/api/request/reset_password_request.dart';
import 'package:civic_solution_mobile/data/models/api/request/send_otp_request.dart';
import 'package:civic_solution_mobile/data/models/api/request/verify_otp_request.dart';
import 'package:http/http.dart' as http;
import '../../models/api/response/reset_password_response.dart';
import '../../models/api/response/send_otp_response.dart';
import '../../models/api/response/verify_otp_response.dart';

class ForgotPasswordRepository {
  Future<SendOtpResponse> sendResidentOtp(SendOtpRequest request) async {
    try {
      log('Login Repo: Sending OTP for CNIC ${request.cnicNumber}');

      final response = await http.post(
        Uri.parse('$authBaseUrl${ApiEndpoints.sendOtp}'),
        headers: {
          "Content-Type": "application/json",
          'Accept': 'application/json',
        },
        body: jsonEncode(request.toJson()),
      );

      if (response.statusCode == 200 ||
          response.statusCode == 400 ||
          response.statusCode == 404 ||
          response.statusCode == 429) {
        final Map<String, dynamic> jsonData = jsonDecode(response.body);
        return SendOtpResponse.fromJson(jsonData);
      } else {
        return SendOtpResponse(
          success: false,
          message: 'Failed to send OTP, please try again',
        );
      }
    } catch (e) {
      log('Login Repo Send OTP Error: ${e.toString()}');
      return SendOtpResponse(success: false, message: e.toString());
    }
  }

  Future<VerifyOtpResponse> verifyResidentOtp(VerifyOtpRequest request) async {
    try {
      log('Forgot Password Repo: Verifying OTP for CNIC ${request.cnicNumber}');

      final response = await http.post(
        Uri.parse('$authBaseUrl${ApiEndpoints.verifyOtp}'),
        headers: {
          "Content-Type": "application/json",
          'Accept': 'application/json',
        },
        body: jsonEncode(request.toJson()),
      );

      if (response.statusCode == 200 ||
          response.statusCode == 400 ||
          response.statusCode == 404) {
        final Map<String, dynamic> jsonData = jsonDecode(response.body);
        return VerifyOtpResponse.fromJson(jsonData);
      } else {
        return VerifyOtpResponse(
          success: false,
          message: 'Failed to verify OTP, please try again',
        );
      }
    } catch (e) {
      log('Forgot Password Repo Verify OTP Error: ${e.toString()}');
      return VerifyOtpResponse(success: false, message: e.toString());
    }
  }

  Future<ResetPasswordResponse> resetResidentPassword(ResetPasswordRequest request) async {
    try {
      log('Forgot Password Repo: Resetting password for CNIC ${request.cnicNumber}');

      final response = await http.post(
        Uri.parse('$authBaseUrl${ApiEndpoints.resetPassword}'),
        headers: {
          "Content-Type": "application/json",
          'Accept': 'application/json',
        },
        body: jsonEncode(request.toJson()),
      );

      if (response.statusCode == 200 ||
          response.statusCode == 400 ||
          response.statusCode == 404) {
        final Map<String, dynamic> jsonData = jsonDecode(response.body);
        return ResetPasswordResponse.fromJson(jsonData);
      } else {
        return ResetPasswordResponse(
          success: false,
          message: 'Failed to reset password, please try again',
        );
      }
    } catch (e) {
      log('Forgot Password Repo Reset Password Error: ${e.toString()}');
      return ResetPasswordResponse(success: false, message: e.toString());
    }
  }
}
