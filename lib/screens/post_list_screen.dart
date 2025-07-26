import 'package:flutter/material.dart';
import '../models/post_model.dart';
import '../services/post_service.dart';
import 'edit_post_screen.dart';
import 'add_post_screen.dart';

class PostListScreen extends StatefulWidget {
  const PostListScreen({super.key});

  @override
  PostListScreenState createState() => PostListScreenState();
}

class PostListScreenState extends State<PostListScreen> {
  final PostService _service = PostService();
  List<Post> _posts = [];

  @override
  void initState() {
    super.initState();
    _loadPosts();
  }

  void _loadPosts() async {
    _service.getPosts().listen((data) {
      if (!mounted) return;
      setState(() {
        _posts = data;
      });
    });
  }

  void _deletePost(String id) async {
    await _service.deletePost(id);
    _loadPosts();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Community Posts"),
        actions: [
          IconButton(
            icon: const Icon(Icons.add),
            tooltip: "Add Post",
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const AddPostScreen()),
              ).then((_) => _loadPosts());
            },
          ),
        ],
      ),
      body: _posts.isEmpty
          ? const Center(child: Text("No posts available."))
          : ListView.builder(
              itemCount: _posts.length,
              itemBuilder: (context, index) {
                final post = _posts[index];
                return Card(
                  margin: const EdgeInsets.symmetric(
                      horizontal: 12, vertical: 6),
                  child: ListTile(
                    title: Text(post.title),
                    subtitle: Text(post.description),
                    trailing: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        IconButton(
                          icon: const Icon(Icons.edit),
                          onPressed: () async {
                            final updated = await Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) =>
                                    EditPostScreen(post: post),
                              ),
                            );
                            if (!mounted) return;
                            if (updated == true) _loadPosts();
                          },
                        ),
                        IconButton(
                          icon: const Icon(Icons.delete),
                          onPressed: () => _deletePost(post.id),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
    );
  }
}
