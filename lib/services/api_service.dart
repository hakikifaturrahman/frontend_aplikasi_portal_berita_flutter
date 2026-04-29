import 'package:http/http.dart' as http;
import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/news_model.dart';
import '../models/comment_model.dart';

class ApiService {
  static const String baseUrl = 'http://localhost:8000/api';
  
  // Get news list
  static Future<List<News>> getNews() async {
    try {
      final response = await http.get(
        Uri.parse('$baseUrl/news'),
        headers: {
          'Content-Type': 'application/json',
          'Accept': 'application/json',
        },
      );

      if (response.statusCode == 200) {
        final jsonData = jsonDecode(response.body);
        final List<dynamic> newsList = jsonData['news'] ?? [];
        return newsList.map((news) => News.fromJson(news)).toList();
      } else {
        throw Exception('Failed to load news: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Error: $e');
    }
  }

  // Get news by ID
  static Future<News> getNewsById(int id) async {
    try {
      final response = await http.get(
        Uri.parse('$baseUrl/news/$id'),
        headers: {
          'Content-Type': 'application/json',
          'Accept': 'application/json',
        },
      );

      if (response.statusCode == 200) {
        final jsonData = jsonDecode(response.body);
        return News.fromJson(jsonData['news']);
      } else {
        throw Exception('Failed to load news detail');
      }
    } catch (e) {
      throw Exception('Error: $e');
    }
  }

  // Get comments by news ID
  static Future<List<Comment>> getComments(int newsId) async {
    try {
      final response = await http.get(
        Uri.parse('$baseUrl/news/$newsId/comments'),
        headers: {
          'Content-Type': 'application/json',
          'Accept': 'application/json',
        },
      );

      if (response.statusCode == 200) {
        final jsonData = jsonDecode(response.body);
        final List<dynamic> commentsList = jsonData['comments'] ?? [];
        return commentsList.map((comment) => Comment.fromJson(comment)).toList();
      } else {
        return [];
      }
    } catch (e) {
      throw Exception('Error: $e');
    }
  }

  // Post comment
  static Future<Comment> postComment(int newsId, String content) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final token = prefs.getString('auth_token');

      final response = await http.post(
        Uri.parse('$baseUrl/news/$newsId/comments'),
        headers: {
          'Content-Type': 'application/json',
          'Accept': 'application/json',
          'Authorization': 'Bearer $token',
        },
        body: jsonEncode({'content': content}),
      );

      if (response.statusCode == 201) {
        final jsonData = jsonDecode(response.body);
        return Comment.fromJson(jsonData['comment']);
      } else {
        throw Exception('Failed to post comment');
      }
    } catch (e) {
      throw Exception('Error: $e');
    }
  }

  // Delete comment
  static Future<void> deleteComment(int commentId) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final token = prefs.getString('auth_token');

      final response = await http.delete(
        Uri.parse('$baseUrl/comments/$commentId'),
        headers: {
          'Content-Type': 'application/json',
          'Accept': 'application/json',
          'Authorization': 'Bearer $token',
        },
      );

      if (response.statusCode != 200) {
        throw Exception('Failed to delete comment');
      }
    } catch (e) {
      throw Exception('Error: $e');
    }
  }

  // Sync user
  static Future<void> syncUser(String firebaseUid, String email, String name) async {
    try {
      final response = await http.post(
        Uri.parse('$baseUrl/users/sync'),
        headers: {
          'Content-Type': 'application/json',
          'Accept': 'application/json',
        },
        body: jsonEncode({
          'firebase_uid': firebaseUid,
          'email': email,
          'name': name,
        }),
      );

      if (response.statusCode != 200) {
        throw Exception('Failed to sync user');
      }
    } catch (e) {
      throw Exception('Error: $e');
    }
  }

  // Get user
  static Future<Map<String, dynamic>> getUser(String firebaseUid) async {
    try {
      final response = await http.get(
        Uri.parse('$baseUrl/users/$firebaseUid'),
        headers: {
          'Content-Type': 'application/json',
          'Accept': 'application/json',
        },
      );

      if (response.statusCode == 200) {
        return jsonDecode(response.body);
      } else {
        throw Exception('Failed to get user');
      }
    } catch (e) {
      throw Exception('Error: $e');
    }
  }

  // Update user
  static Future<void> updateUser(
    String firebaseUid,
    String name,
    String? avatar,
  ) async {
    try {
      final response = await http.put(
        Uri.parse('$baseUrl/users/$firebaseUid'),
        headers: {
          'Content-Type': 'application/json',
          'Accept': 'application/json',
        },
        body: jsonEncode({
          'name': name,
          'avatar': avatar,
        }),
      );

      if (response.statusCode != 200) {
        throw Exception('Failed to update user');
      }
    } catch (e) {
      throw Exception('Error: $e');
    }
  }
}
