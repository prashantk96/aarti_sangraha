import '../../core/services/supabase_service.dart';

class SupabaseDatasource {
  final client = SupabaseService.client;

  Future<List<dynamic>> getAartis() async {
    final result = await client.from('aartis').select();

    print('Supabase Result:');
    print(result);

    return result;
  }

  Future<List<dynamic>> getCategories() async {
    return await client.from('categories').select().order('name');
  }

  Future<List<dynamic>> searchAartis(String query) async {
    return await client
        .from('aartis')
        .select()
        .or('title.ilike.%$query%,lyrics.ilike.%$query%');
  }

  Future<void> addFavorite(String userId, String aartiId) async {
    await client.from('favorites').insert({
      'user_id': userId,
      'aarti_id': aartiId,
    });
  }

  Future<void> removeFavorite(String aartiId) async {
    await client.from('favorites').delete().eq('aarti_id', aartiId);
  }

  Future<List<dynamic>> getFavorites(String userId) async {
    return await client.from('favorites').select().eq('user_id', userId);
  }
}
