
import 'package:dio/dio.dart';

class ApiService {
  static const String apiKey = "2fe7ae0013f04482801d4dab9654b450";  
  static const String endpoint =
      "https://newsapi.org/v2/top-headlines?country=us&apiKey=$apiKey";

  static Future<List<dynamic>> fetchNews() async {
    final dio = Dio();
    final response = await dio.get(endpoint);

    if (response.statusCode == 200) {
      return response.data["articles"];
    } else {
      throw Exception("Failed to load news");
    }
  }
}
