import 'dart:convert';
import 'dart:io';
import 'package:http/http.dart' as http;
import 'package:mime/mime.dart';
import 'package:http_parser/http_parser.dart';

class ProfileService {
  static const String _baseUrl = 'https://your-fastapi-backend.com/api';

  /// Fetch user profile data by userId (secure: requires Bearer token)
  static Future<Map<String, dynamic>> getUserProfile(
      String userId, String token) async {
    final url = Uri.parse('$_baseUrl/users/$userId');
    final response = await http.get(
      url,
      headers: {
        'Authorization': 'Bearer $token',
        'Accept': 'application/json',
      },
    );
    if (response.statusCode == 200) {
      return json.decode(response.body);
    } else {
      throw Exception('Failed to load profile: [${response.statusCode}]');
    }
  }

  /// Update user profile info (fields as patchData)
  static Future<Map<String, dynamic>> updateUserProfile({
    required String userId,
    required String token,
    required Map<String, dynamic> patchData,
  }) async {
    final url = Uri.parse('$_baseUrl/users/$userId');
    final response = await http.patch(
      url,
      headers: {
        'Authorization': 'Bearer $token',
        'Accept': 'application/json',
        'Content-Type': 'application/json',
      },
      body: json.encode(patchData),
    );
    if (response.statusCode == 200) {
      return json.decode(response.body);
    } else {
      throw Exception('Failed to update profile: [${response.statusCode}]');
    }
  }

  /// Upload or update the user's profile picture
  static Future<String> uploadProfilePicture({
    required String userId,
    required String token,
    required File imageFile,
  }) async {
    final url = Uri.parse('$_baseUrl/users/$userId/profile-picture');
    final request = http.MultipartRequest('POST', url)
      ..headers['Authorization'] = 'Bearer $token'
      ..files.add(await http.MultipartFile.fromPath(
        'file',
        imageFile.path,
        contentType:
            MediaType.parse(lookupMimeType(imageFile.path) ?? 'image/jpeg'),
      ));

    final streamed = await request.send();
    final resp = await http.Response.fromStream(streamed);

    if (resp.statusCode == 200) {
      // Return the new profile image URL or confirmation message
      final respData = json.decode(resp.body);
      return respData['profile_image_url'] as String? ?? '';
    } else {
      throw Exception('Failed to upload profile picture: [${resp.statusCode}]');
    }
  }
}
