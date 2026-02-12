import 'package:ex4/view_models/article_view_model.dart';
import 'package:ex4/views/article_screen.dart';
import 'package:ex4/views/form_screen.dart';
import 'package:ex4/views/list_screen.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

import 'models/article.dart';

void main() {
  runApp(
    ChangeNotifierProvider<ArticleViewModel>(
      create: (context) => ArticleViewModel(),
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      routerConfig: _router,
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
      debugShowCheckedModeBanner: false,
    );
  }
}

class MyHomePage extends StatelessWidget {
  const MyHomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return const ListScreen();
  }
}

final GoRouter _router = GoRouter(
  initialLocation: '/',
  routes: [
    GoRoute(
      path: '/',
      builder: (context, state) {
        return const ListScreen();
      },
      routes: [
        GoRoute(
          path: 'form',
          builder: (context, state) {
            return const FormScreen();
          }
        ),
        GoRoute(
            path: 'articles',
            builder: (context, state) {
              Article article = (state.extra ?? null) as Article;
              return ArticleScreen(article: article);
            }
        ),
      ]
    )
  ]
);