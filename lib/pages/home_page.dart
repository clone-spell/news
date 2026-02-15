import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:news/models/news.dart';
import 'package:news/services/providers/headlines_provider.dart';
import 'package:news/widgets/article_list.dart';
import 'package:skeletonizer/skeletonizer.dart';

class HomePage extends ConsumerStatefulWidget {
  const HomePage({super.key});

  @override
  ConsumerState<HomePage> createState() => _HomePageState();
}

class _HomePageState extends ConsumerState<HomePage> {
  late AsyncValue<List<Article>> headlineAsync;

  @override
  Widget build(BuildContext context) {
    headlineAsync = ref.watch(headlinesProvider);
    return Scaffold(
      appBar: AppBar(title: Text('All News')),
      body: _buildUI(),
    );
  }

  Widget _buildUI() {
    return headlineAsync.when(
      data: (articles) {
        return ArticleList(articles: articles);
      },
      error: (error, _) {
        return Padding(
          padding: const EdgeInsets.all(16.0),
          child: Text('Error: $error', textAlign: TextAlign.justify),
        );
      },
      loading: () => Skeletonizer(
        enabled: true,
        child: ArticleList(
          articles: List<Article>.generate(
            20,
            (index) => Article(
              source: Source(id: 'id', name: 'name'),
              author: 'author',
              title:
                  'Column | A new mortgage crisis is quietly hitting those who can least afford it - The Washington Post',
              description:
                  'This week, there was yet another warning that many homeowners might be headed for trouble.',
              url: 'url',
              urlToImage: 'urlToImage',
              publishedAt: DateTime.now(),
              content: 'content',
            ),
          ),
        ),
      ),
    );
  }
}
