import '../datasource/local_datasource.dart';
import '../datasource/supabase_datasource.dart';
import '../models/aarti_model.dart';

class AartiRepository {
  final SupabaseDatasource remote;
  final LocalDatasource local;

  AartiRepository({required this.remote, required this.local});

  Future<List<AartiModel>> getAartis() async {
    try {
      final response = await remote.getAartis();

      print('Response Length: ${response.length}');

      final aartis = response
          .map<AartiModel>((e) => AartiModel.fromJson(e))
          .toList();

      print('Mapped Length: ${aartis.length}');

      return aartis;
    } catch (e, stackTrace) {
      print(e);
      print(stackTrace);
      rethrow;
    }
  }
}
