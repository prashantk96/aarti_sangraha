import '../datasource/local_datasource.dart';

class RecentRepository {
  final LocalDatasource local;

  RecentRepository(this.local);

  Future<void> addRecent(String aartiId) async {
    final box = await local.getAartiBox();

    await box.put('recent_$aartiId', DateTime.now().millisecondsSinceEpoch);
  }

  Future<List<String>> getRecent() async {
    final box = await local.getAartiBox();

    return box.keys
        .where((e) => e.toString().startsWith('recent_'))
        .map((e) => e.toString().replaceAll('recent_', ''))
        .toList();
  }
}
