import '../datasource/local_datasource.dart';

class BookmarkRepository {
  final LocalDatasource local;

  BookmarkRepository(this.local);

  Future<void> toggleBookmark(String aartiId) async {
    final box = await local.getBookmarkBox();

    if (box.containsKey(aartiId)) {
      await box.delete(aartiId);
    } else {
      await box.put(aartiId, true);
    }
  }

  Future<List<String>> getBookmarks() async {
    final box = await local.getBookmarkBox();

    return box.keys.map((e) => e.toString()).toList();
  }
}
