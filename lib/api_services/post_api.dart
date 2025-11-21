import 'dart:convert';
import 'package:http/http.dart' as http;

class PostApi {
  static const String baseUrl = 'https://jsonplaceholder.typicode.com';
  
  Future<List<dynamic>> getPost(String endPoint) async {
    try {
      final url = Uri.parse('$baseUrl/$endPoint');
      
      //print('url is $url');
      
      // Add headers to bypass Cloudflare blocking
      final response = await http.get(
        url,
        headers: {
          'User-Agent': 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/120.0.0.0 Safari/537.36',
          'Accept': 'application/json',
          'Accept-Language': 'en-US,en;q=0.9',
          'Accept-Encoding': 'gzip, deflate, br',
          'Connection': 'keep-alive',
        },
      );

      //print('Status code: ${response.statusCode}');

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        //print("response is $data");
        return data as List<dynamic>;
      } else {
        // print('Error: Status code ${response.statusCode}');
        // print('Response body: ${response.body}');
        throw Exception('Failed to load posts: ${response.statusCode}');
      }
    } catch (e) {
      print('API Error: $e');
      throw Exception('Post not found: $e');
    }
  }
}