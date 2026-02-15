import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:news/services/api/news_api.dart';
import 'package:news/services/providers/dio_client_provider.dart';

final newsApiProvider = Provider<NewsApi>((ref) {
  final dio = ref.watch(dioProvider);
  return NewsApi(dio);
});
