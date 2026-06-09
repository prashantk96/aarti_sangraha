import 'package:flutter_bloc/flutter_bloc.dart';

import '../../data/repositories/search_repository.dart';

import 'search_event.dart';
import 'search_state.dart';

class SearchBloc extends Bloc<SearchEvent, SearchState> {
  final SearchRepository repository;

  SearchBloc(this.repository) : super(SearchInitial()) {
    on<SearchAarti>(_search);
    on<ClearSearch>(_clear);
  }

  Future<void> _search(SearchAarti event, Emitter<SearchState> emit) async {
    emit(SearchLoading());

    try {
      final result = await repository.search(event.query);

      emit(SearchLoaded(result));
    } catch (e) {
      emit(SearchError(e.toString()));
    }
  }

  void _clear(ClearSearch event, Emitter<SearchState> emit) {
    emit(SearchInitial());
  }
}
