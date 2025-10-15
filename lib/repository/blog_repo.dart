import 'package:flutter/services.dart';
import '../models/blog_post.dart';

class BlogRepository {
  // Hard-coded index for now; you can auto-generate this if you want.
  Future<List<BlogPost>> fetchPosts() async {
    // In a real project you might scan assets via an index file.
    return [
      BlogPost(
        id: '001',
        title: 'My first interview tips',
        excerpt:
            'Practical tips I used to pass interviews — preparation, mock practice, and more.',
        assetPath: 'assets/posts/001_my_first_interview_tips.md',
        date: DateTime(2025, 1, 5),
      ),
      BlogPost(
        id: '002',
        title: 'How I prepare for Flutter interviews',
        excerpt:
            'My study plan, sample projects, and how I practice coding under pressure.',
        assetPath: 'assets/posts/002_how_i_prepare_for_flutter.md',
        date: DateTime(2025, 3, 8),
      ),
    ];
  }

  Future<String> loadPostContent(String assetPath) async {
    return await rootBundle.loadString(assetPath);
  }
}
