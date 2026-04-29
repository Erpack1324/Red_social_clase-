import 'dart:convert';

import 'package:http/http.dart' as http;

import '../model/comment.dart';
import '../model/post.dart';
import '../model/user.dart';

class ApiService {
  static const String baseUrl = 'https://jsonplaceholder.typicode.com';

  Future<List<Post>> getPosts() async {
    final response = await http.get(Uri.parse('$baseUrl/posts'));

    if (response.statusCode == 200) {
      final List data = json.decode(response.body);
      return data.map((e) => Post.fromJson(e)).toList();
    }

    throw Exception('Error al cargar posts');
  }

  Future<Post> getPost(int id) async {
    final response = await http.get(Uri.parse('$baseUrl/posts/$id'));

    if (response.statusCode == 200) {
      final data = json.decode(response.body) as Map<String, dynamic>;
      return Post.fromJson(data);
    }

    throw Exception('Error al cargar el post');
  }

  Future<List<Comment>> getCommentsByPost(int postId) async {
    final response = await http.get(
      Uri.parse('$baseUrl/comments?postId=$postId'),
    );

    if (response.statusCode == 200) {
      final List data = json.decode(response.body);
      return data.map((e) => Comment.fromJson(e)).toList();
    }

    throw Exception('Error al cargar comentarios');
  }

  Future<UserProfile> getUser(int userId) async {
    final response = await http.get(Uri.parse('$baseUrl/users/$userId'));

    if (response.statusCode == 200) {
      final data = json.decode(response.body) as Map<String, dynamic>;
      return UserProfile.fromJson(data);
    }

    throw Exception('Error al cargar usuario');
  }
}
