import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:loading_animation_widget/loading_animation_widget.dart';

import '../models/photo.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  var photos = <Photo>[];

  FutureBuilder<List<dynamic>> _buildPhotos() {
    return FutureBuilder<List<dynamic>>(
        future: Future.delayed(const Duration(seconds: 4), () => _fetchData()),
        builder: (context, snapshot) {
          if (snapshot.hasData) {
            return ListView.builder(
                itemCount: photos.length,
                itemBuilder: (context, index) {
                  final post = photos[index];
                  return ListTile(
                    title: Text('${post.id} - ${post.title}'),
                    trailing: Image.network(post.thumbnailUrl),
                  );
                });
          }
          if (snapshot.hasError) {
            return Center(child: Text('${snapshot.error}'));
          }
          return Center(
              child: LoadingAnimationWidget.stretchedDots(
                  color: Colors.blueAccent, size: 75.0));
        });
  }

  Future<List<Photo>> _fetchData() async {
    try {
      var response = await Photo.fetchPhotos();
      setState(() {
        photos = response.reversed.toList();
      });
      return response;
    } catch (error) {
      throw Exception(error.toString());
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: const Text('Pictures'),
      ),
      body: _buildPhotos(),
      floatingActionButton: FloatingActionButton(
        onPressed: () => context.go('/newpicture'),
        child: const Icon(Icons.add),
      ),
    );
  }
}
