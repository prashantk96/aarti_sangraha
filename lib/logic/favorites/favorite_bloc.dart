import 'package:flutter_bloc/flutter_bloc.dart';

import '../../data/repositories/favorite_repository.dart';

import 'favorite_event.dart';
import 'favorite_state.dart';

class FavoriteBloc extends Bloc<FavoriteEvent, FavoriteState> {
  final FavoriteRepository repository;

  FavoriteBloc(this.repository) : super(FavoriteInitial()) {
    on<LoadFavorites>(_loadFavorites);

    on<AddFavorite>(_addFavorite);

    on<RemoveFavorite>(_removeFavorite);
  }

  Future<void> _loadFavorites(
    LoadFavorites event,
    Emitter<FavoriteState> emit,
  ) async {
    emit(FavoriteLoading());

    try {
      final data = await repository.getFavorites(event.userId);

      emit(FavoriteLoaded(data));
    } catch (e) {
      emit(FavoriteError(e.toString()));
    }
  }

  Future<void> _addFavorite(
    AddFavorite event,
    Emitter<FavoriteState> emit,
  ) async {
    await repository.addFavorite(event.userId, event.aartiId);

    add(LoadFavorites(event.userId));
  }

  Future<void> _removeFavorite(
    RemoveFavorite event,
    Emitter<FavoriteState> emit,
  ) async {}
}
