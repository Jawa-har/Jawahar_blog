import 'package:flutter/material.dart';
import '../models/blog_post.dart';
import 'package:intl/intl.dart';

class BlogCard extends StatelessWidget {
  final BlogPost post;
  const BlogCard({super.key, required this.post});

  @override
  Widget build(BuildContext context) {
    final date = DateFormat.yMMMd().format(post.date);
    return InkWell(
      onTap: () => Navigator.pushNamed(context, '/blogs/${post.id}'),
      child: Card(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        elevation: 6,
        child: Padding(
          padding: const EdgeInsets.all(16),
          child:
              Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text(post.title, style: Theme.of(context).textTheme.titleLarge),
            const SizedBox(height: 8),
            Text(post.excerpt),
            const Spacer(),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(date, style: const TextStyle(fontSize: 12)),
                TextButton(
                    onPressed: () =>
                        Navigator.pushNamed(context, '/blogs/${post.id}'),
                    child: const Text('Read'))
              ],
            )
          ]),
        ),
      ),
    );
  }
}
