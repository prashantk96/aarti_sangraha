import '../../data/models/aarti_model.dart';

abstract class SearchState {}

class SearchInitial extends SearchState {}

class SearchLoading extends SearchState {}

class SearchLoaded extends SearchState {
  final List<AartiModel> result;

  SearchLoaded(this.result);
}

class SearchError extends SearchState {
  final String message;

  SearchError(this.message);
}
