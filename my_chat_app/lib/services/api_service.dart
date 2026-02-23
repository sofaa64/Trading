import 'dart:io';
import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import '../models/message.dart';

class ApiService {
  static String get baseUrl {
    if (kIsWeb) {
      return "http://localhost:5204/api/messages";
    }
    if (Platform.isAndroid) {
      // Android
      return "http://10.0.2.2:5204/api/messages";
    }
    if (Platform.isIOS) {
      // iOS
      return "http://localhost:5204/api/messages";
    }
    return "http://localhost:5204/api/messages";
  }

  static Future<void> sendMessage(Message message) async {
    try {
      final url = Uri.parse(baseUrl);
      print("POST to: $baseUrl");

      final response = await http.post(
        url,
        headers: {"Content-Type": "application/json"},
        body: jsonEncode(message.toJson()),
      );

      print("Response code: ${response.statusCode}");
      if (response.statusCode != 200) {
        print("Error sending message: ${response.body}");
      }
    } catch (e) {
      print("Exception during sending message: $e");
    }
  }
}
