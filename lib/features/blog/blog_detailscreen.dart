import 'package:flutter/material.dart';
import 'package:jawahar_blog/repository/blog_repo.dart';

import 'package:flutter_markdown/flutter_markdown.dart';

class BlogDetailScreen extends StatefulWidget {
  final String id;
  const BlogDetailScreen({super.key, required this.id});

  @override
  State<BlogDetailScreen> createState() => _BlogDetailScreenState();
}

class _BlogDetailScreenState extends State<BlogDetailScreen> {
  final BlogRepository _repo = BlogRepository();
  String content = '';
  bool loading = true;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    // match id to asset path using repository.fetchPosts
    final posts = await _repo.fetchPosts();
    final post = posts.firstWhere((p) => p.id == widget.id);
    final md = await _repo.loadPostContent(post.assetPath);
    setState(() {
      content = md;
      loading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Article')),
      body: loading
          ? const Center(child: CircularProgressIndicator())
          : Padding(
              padding: const EdgeInsets.all(20),
              child: Markdown(data: content),
            ),
    );
  }
}
