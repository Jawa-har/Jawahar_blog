import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:jawahar_blog/repository/blog_repo.dart';
import 'blog_event.dart';
import 'blog_state.dart';

class BlogBloc extends Bloc<BlogEvent, BlogState> {
  final BlogRepository repo;
  BlogBloc(this.repo) : super(BlogLoading()) {
    on<LoadBlogsEvent>((event, emit) async {
      emit(BlogLoading());
      try {
        final posts = await repo.fetchPosts();
        emit(BlogLoaded(posts));
      } catch (e) {
        emit(BlogError(e.toString()));
      }
    });
  }
}
