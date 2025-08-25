import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:flutter_dotenv/flutter_dotenv.dart';

class CohereService {
  static final String _apiKey = dotenv.env['COHERE_API_KEY'] ?? " ";
  static final String _url = dotenv.env['COHERE_API_URL'] ?? " ";


  static Future<String> generateIdeas(String prompt) async {
    if (_apiKey.isEmpty) {
      return "❌ API key not found. Please check your .env file.";
    }

    try {
      final response = await http.post(
        Uri.parse(_url),
        headers: {
          'Authorization': 'Bearer $_apiKey',
          'Content-Type': 'application/json',
        },
        body: jsonEncode({
          "model": "command",
          "prompt": prompt,
          "max_tokens": 100,
          "temperature": 0.8,
        }),
      );

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        final text = data['generations'][0]['text']?.toString().trim();
        return text?.isNotEmpty == true ? text! : "🤖 No suggestions received.";
      } else {
        return "⚠️ Cohere API Error: ${response.statusCode}";
      }
    } catch (e) {
      return "❌ Network Error: $e";
    }
  }
}