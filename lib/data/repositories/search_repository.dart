import '../datasource/supabase_datasource.dart';
import '../models/aarti_model.dart';

class SearchRepository {
  final SupabaseDatasource remote;

  SearchRepository(this.remote);

  Future<List<AartiModel>> search(String query) async {
    final response = await remote.searchAartis(query);

    return response.map<AartiModel>((e) => AartiModel.fromJson(e)).toList();
  }
}
