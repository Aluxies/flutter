import 'package:ex4/view_models/article_view_model.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

class ListScreen extends StatelessWidget {
  const ListScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {


    return Consumer<ArticleViewModel>(builder: (context, viewModel, child) {
    var showRead = viewModel.showRead;
    // TODO F07 get state from view model
    var articles = [
    for (var article in viewModel.articles)
    if (showRead || !article.read) article
    ]; // TODO F07 get state from view model
      return Scaffold(
        appBar: AppBar(
          title: const Text("Articles"),
          backgroundColor: Theme.of(context).colorScheme.primaryContainer,
          actions: [
              IconButton(
                icon: showRead ? const Icon(Icons.check_box) : const Icon(Icons.check_box_outline_blank),
                onPressed: () {
                  viewModel.toggleShowRead();
                  showRead = !showRead;
                }, // TODO F07 show/hide read articles
              ),
              IconButton(icon: const Icon(Icons.abc), onPressed: () {
              }),
          ],
        ),
        floatingActionButton: FloatingActionButton(
          onPressed: () {
            context.go('/form');
          }, // TODO F06 go to form screen
          child: const Icon(Icons.add),
        ),
        body: Padding(
          padding: const EdgeInsets.all(32.0),
          child: articles.isEmpty
              ? const Center(
            child: Text("There are no articles yet. Create one!"),
          )
              : ListView.builder(
            itemCount: articles.length,
            itemBuilder: (context, index) {
              var article = articles[index];
              return Column(
                children: [
                  ListTile(
                    leading: IconButton(
                      icon: article.read
                          ? const Icon(Icons.check_box)
                          : const Icon(Icons.check_box_outline_blank),
                      onPressed: () {
                        viewModel.updateArticle(article);
                      }, // TODO F07 mark as read
                    ),
                    title: Text(article.title),
                    subtitle: Text(article.author),
                    onTap: () {
                      context.go('/articles', extra:article);
                    },
                    // TODO F06 go to article screen with a path parameter (the article id) and passing the article as an extra argument
                    trailing: IconButton(
                      icon: const Icon(Icons.delete),
                      onPressed: () {
                        viewModel.removeArticle(article);
                      }, // TODO F07 delete article
                    ),
                  ),
                  const Divider(),
                ],
              );
            },
          ),
        ),
      );
    });
  }
}
