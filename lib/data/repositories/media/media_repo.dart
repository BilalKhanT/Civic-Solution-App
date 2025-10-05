import 'dart:convert';
import 'dart:developer';
import 'package:civic_solution_mobile/config/global/app_global.dart';
import 'package:civic_solution_mobile/config/network/api_endpoints.dart';
import 'package:civic_solution_mobile/data/models/api/request/media_upload_request.dart';
import 'package:civic_solution_mobile/data/models/api/response/media_upload_response.dart';
import 'package:http/http.dart' as http;

class MediaRepository {
  Future<MediaUploadResponse> uploadImage(MediaUploadRequest request) async {
    try {
      log('Media Repo: Uploading image to folder ${request.folder}');

      final requestHttp = http.MultipartRequest(
        'POST',
        Uri.parse('$mediaBaseUrl${ApiEndpoints.uploadImage}'),
      );

      requestHttp.headers.addAll({
        'Accept': 'application/json',
      });

      requestHttp.fields.addAll(request.fields);

      requestHttp.files.add(
        await http.MultipartFile.fromPath(
          'image',
          request.file.path,
        ),
      );

      final streamedResponse = await requestHttp.send();
      final response = await http.Response.fromStream(streamedResponse);

      if (response.statusCode == 201) {
        final Map<String, dynamic> jsonData = 
            response.body.isNotEmpty 
                ? jsonDecode(response.body)
                : {};
        return MediaUploadResponse.fromJson(jsonData);
      } else {
        return MediaUploadResponse(
          success: false,
          message: 'Failed to upload image, please try again',
        );
      }
    } catch (e) {
      log('Media Repo Upload Error: ${e.toString()}');
      return MediaUploadResponse(
        success: false,
        message: e.toString(),
      );
    }
  }
}
