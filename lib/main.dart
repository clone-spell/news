import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:news/models/news.dart';
import 'package:news/pages/details_page.dart';
import 'package:news/pages/home_page.dart';
import 'package:news/theme/app_theme.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ProviderScope(
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'News App',
        theme: AppTheme.lightTheme,
        darkTheme: AppTheme.darkTheme,
        themeMode: ThemeMode.system,
        initialRoute: '/',
        onGenerateRoute: (settings) {
          switch (settings.name) {
            case '/':
              return MaterialPageRoute(builder: (context) => const HomePage());
            case '/details':
              Article article = settings.arguments as Article;
              return MaterialPageRoute(
                builder: (context) => DetailsPage(article: article),
              );
            default:
              break;
          }
          return null;
        },
      ),
    );
  }
}
