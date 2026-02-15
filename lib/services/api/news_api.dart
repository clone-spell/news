import 'package:dio/dio.dart';
import 'package:news/models/news.dart';

class NewsApi {
  final Dio dio;
  final String apiKey = 'c853da2f60ac4ec89a9eb123b1041cb1';

  NewsApi(this.dio);

  Future<List<Article>> fetchTopHeadlines({required String country}) async {
    try {
      final response = await dio.get(
        '/top-headlines',
        queryParameters: {'country': country, 'apiKey': apiKey},
      );

      final articles = (response.data['articles'] as List)
          .map((json) => Article.fromJson(json))
          .toList();

      return articles;
    } on DioException catch (e) {
      throw Exception('Network Error: ${e.message}');
    }
  }
}
