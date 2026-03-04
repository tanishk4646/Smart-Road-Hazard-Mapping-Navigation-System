import 'dart:convert';
import 'dart:io';
import 'package:http/http.dart' as http;

class ApiService {
  static Future<String> detectPothole(File imageFile) async {
    var uri = Uri.parse(
        "http://your-backend-api.com/predict"); // Replace with your ML API

    var request = http.MultipartRequest('POST', uri)
      ..files.add(await http.MultipartFile.fromPath('image', imageFile.path));

    var response = await request.send();

    if (response.statusCode == 200) {
      final respStr = await response.stream.bytesToString();
      return jsonDecode(respStr)['result'] ?? 'Unknown';
    } else {
      return 'Error: ${response.statusCode}';
    }
  }
}
