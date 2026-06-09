import 'package:flutter_bloc/flutter_bloc.dart';

import '../../data/repositories/bookmark_repository.dart';

import 'bookmark_event.dart';
import 'bookmark_state.dart';

class BookmarkBloc extends Bloc<BookmarkEvent, BookmarkState> {
  final BookmarkRepository repository;

  BookmarkBloc(this.repository) : super(BookmarkInitial()) {
    on<LoadBookmarks>(_load);

    on<ToggleBookmark>(_toggle);
  }

  Future<void> _load(LoadBookmarks event, Emitter<BookmarkState> emit) async {
    final data = await repository.getBookmarks();

    emit(BookmarkLoaded(data));
  }

  Future<void> _toggle(
    ToggleBookmark event,
    Emitter<BookmarkState> emit,
  ) async {
    await repository.toggleBookmark(event.aartiId);

    add(LoadBookmarks());
  }
}
