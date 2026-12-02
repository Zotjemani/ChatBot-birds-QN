import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/message_model_local.dart';

class ApiService {
  // Catatan: Jika menjalankan di Android Emulator, ganti 'localhost' menjadi '10.0.2.2'
  static const String baseUrl = 'http://localhost:3000/';
  static const String apiKey = 'qna-st407';

  static Future<BotResponse> sendQuestion(String userInput) async {
    final uri = Uri.parse(baseUrl).replace(queryParameters: {
      'key': apiKey,
      'input': userInput,
    });

    final response = await http.get(uri);

    if (response.statusCode == 200) {
      final Map<String, dynamic> jsonData = jsonDecode(response.body);
      return BotResponse.fromJson(jsonData);
    } else {
      throw Exception('Gagal terhubung ke server: ${response.statusCode}');
    }
  }
}