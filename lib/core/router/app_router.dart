import 'package:go_router/go_router.dart';
import 'package:jawahar_blog/features/blog/blog_detailscreen.dart';
import 'package:jawahar_blog/features/blog/blog_listscreen.dart';
import '../../features/home/home_screen.dart';

import '../../features/about/about_screen.dart';

final appRouter = GoRouter(
  routes: [
    GoRoute(path: '/', builder: (context, state) => const HomeScreen()),
    GoRoute(
        path: '/blogs', builder: (context, state) => const BlogListScreen()),
    GoRoute(
      path: '/blogs/:id',
      builder: (context, state) {
        final id = state.pathParameters['id']!;
        return BlogDetailScreen(id: id);
      },
    ),
    GoRoute(path: '/about', builder: (context, state) => const AboutScreen()),
  ],
);
