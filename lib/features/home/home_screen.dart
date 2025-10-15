import 'package:flutter/material.dart';
import 'package:jawahar_blog/features/blog/blog_listscreen.dart';
import '../../widgets/top_nav.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: TopNav(),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 14),
            Text('Jawahar', style: Theme.of(context).textTheme.headlineLarge),
            const SizedBox(height: 8),
            Text('Flutter Developer — Interview-focused articles & notes',
                style: Theme.of(context).textTheme.titleMedium),
            const SizedBox(height: 20),
            ElevatedButton.icon(
              onPressed: () => Navigator.pushNamed(context, '/blogs'),
              icon: const Icon(Icons.article_outlined),
              label: const Text('Read Blogs'),
            ),
            const SizedBox(height: 24),
            const BlogPreviewSection(),
          ],
        ),
      ),
    );
  }
}

class BlogPreviewSection extends StatelessWidget {
  const BlogPreviewSection({super.key});
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Latest posts', style: Theme.of(context).textTheme.titleLarge),
        const SizedBox(height: 12),
        const BlogListPreview(),
      ],
    );
  }
}

class BlogListPreview extends StatelessWidget {
  const BlogListPreview({super.key});
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 300,
      child: const BlogListScreen(isPreview: true),
    );
  }
}



// 
// import 'package:flutter/material.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';
// import 'package:jawahar_blog/blocs/blog/blog_event.dart';
// import 'package:jawahar_blog/blocs/theme/theme_state.dart';
// import 'package:jawahar_blog/repository/blog_repo.dart';
// import 'core/theme/app_theme.dart';
// import 'core/router/app_router.dart';
// import 'blocs/theme/theme_bloc.dart';
// import 'blocs/blog/blog_bloc.dart';

// void main() {
//   final blogRepo = BlogRepository();
//   runApp(MultiBlocProvider(
//     providers: [
//       BlocProvider(create: (_) => ThemeBloc()),
//       BlocProvider(create: (_) => BlogBloc(blogRepo)..add(LoadBlogsEvent())),
//     ],
//     child: const JawaharBlogApp(),
//   ));
// }

// class JawaharBlogApp extends StatelessWidget {
//   const JawaharBlogApp({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return BlocBuilder<ThemeBloc, ThemeState>(
//       builder: (context, state) {
//         return MaterialApp.router(
//           title: 'Jawahar — Blog',
//           theme: AppTheme.lightTheme,
//           darkTheme: AppTheme.darkTheme,
//           themeMode: state.isDark ? ThemeMode.dark : ThemeMode.light,
//           routeInformationParser: appRouter.routeInformationParser,
//           routerDelegate: appRouter.routerDelegate,
//           debugShowCheckedModeBanner: false,
//         );
//       },
//     );
//   }
// }