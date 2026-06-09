import '../datasource/supabase_datasource.dart';

class FavoriteRepository {
  final SupabaseDatasource remote;

  FavoriteRepository(this.remote);

  Future<List<String>> getFavorites(String userId) async {
    final response = await remote.getFavorites(userId);

    return response.map<String>((e) => e['aarti_id']).toList();
  }

  Future<void> addFavorite(String userId, String aartiId) async {
    await remote.addFavorite(userId, aartiId);
  }

  Future<void> removeFavorite(String aartiId) async {
    await remote.removeFavorite(aartiId);
  }
}
