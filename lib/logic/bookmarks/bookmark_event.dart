abstract class BookmarkEvent {}

class LoadBookmarks extends BookmarkEvent {}

class ToggleBookmark extends BookmarkEvent {
  final String aartiId;

  ToggleBookmark(this.aartiId);
}
