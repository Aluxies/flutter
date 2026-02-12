import 'package:ex4/models/article.dart';
import 'package:flutter/cupertino.dart';

class ArticleViewModel extends ChangeNotifier {
  var _articles = [...defaultArticles];
  var _showRead = false;

  List<Article> get articles => _articles;
  bool get showRead => _showRead;

  void toggleShowRead() {
    _showRead = !_showRead;
    notifyListeners();
  }

  void removeArticle(Article article) {
    _articles.remove(article);
    notifyListeners();
  }

  void addArticle(Article article) {
    _articles.add(article);
    notifyListeners();
  }

  void updateArticle(Article article) {
    article.read = !article.read;
    notifyListeners();
  }

}