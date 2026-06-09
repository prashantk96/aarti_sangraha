import 'package:aarti_sangraha/data/models/aarti_model.dart';

import '../datasource/supabase_datasource.dart';
import '../models/category_model.dart';

class CategoryRepository {
  final SupabaseDatasource remote;

  CategoryRepository(this.remote);

  Future<List<CategoryModel>> getCategories() async {
    final response = await remote.getCategories();

    return response
        .map<CategoryModel>((e) => CategoryModel.fromJson(e))
        .toList();
  }

  Future<List<AartiModel>> getAartisByCategory(String categoryId) async {
    final response = await remote.client
        .from('aartis')
        .select()
        .eq('category_id', categoryId);

    return response.map<AartiModel>((e) => AartiModel.fromJson(e)).toList();
  }
}
