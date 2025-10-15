import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../blocs/blog/blog_bloc.dart';
import '../../blocs/blog/blog_state.dart';
import '../../widgets/blog_card.dart';

class BlogListScreen extends StatelessWidget {
  final bool isPreview;
  const BlogListScreen({super.key, this.isPreview = false});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<BlogBloc, BlogState>(
      builder: (context, state) {
        if (state is BlogLoading) {
          return const Center(child: CircularProgressIndicator());
        } else if (state is BlogLoaded) {
          final posts = state.posts;
          final display = isPreview ? posts.take(3).toList() : posts;
          return GridView.builder(
            padding: const EdgeInsets.all(16),
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: MediaQuery.of(context).size.width > 1000 ? 3 : 1,
              mainAxisExtent: 220,
              crossAxisSpacing: 16,
              mainAxisSpacing: 16,
            ),
            itemCount: display.length,
            itemBuilder: (context, index) => BlogCard(post: display[index]),
          );
        } else if (state is BlogError) {
          return Center(child: Text('Error: ${state.message}'));
        } else {
          return const SizedBox.shrink();
        }
      },
    );
  }
}
