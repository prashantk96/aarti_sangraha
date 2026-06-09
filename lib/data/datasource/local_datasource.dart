import 'package:hive/hive.dart';

import '../../core/constants/app_constants.dart';

class LocalDatasource {
  Future<Box> getAartiBox() async {
    return await Hive.openBox(AppConstants.aartiBox);
  }

  Future<Box> getFavoriteBox() async {
    return await Hive.openBox(AppConstants.favoriteBox);
  }

  Future<Box> getBookmarkBox() async {
    return await Hive.openBox(AppConstants.bookmarkBox);
  }

  Future<Box> getSettingsBox() async {
    return await Hive.openBox(AppConstants.settingsBox);
  }
}
