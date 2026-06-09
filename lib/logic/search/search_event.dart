abstract class SearchEvent {}

class SearchAarti extends SearchEvent {
  final String query;

  SearchAarti(this.query);
}

class ClearSearch extends SearchEvent {}
