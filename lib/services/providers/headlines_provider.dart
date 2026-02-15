import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:news/models/news.dart';
import 'package:news/services/providers/news_api_provider.dart';

final headlinesProvider = FutureProvider<List<Article>>((ref) {
  final country = 'us';

  final api = ref.watch(newsApiProvider);
  return api.fetchTopHeadlines(country: country);
});
