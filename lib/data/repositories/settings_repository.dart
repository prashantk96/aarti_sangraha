import '../datasource/local_datasource.dart';

class SettingsRepository {
  final LocalDatasource local;

  SettingsRepository(this.local);

  Future<void> saveDarkMode(bool value) async {
    final box = await local.getSettingsBox();

    await box.put('darkMode', value);
  }

  Future<bool> getDarkMode() async {
    final box = await local.getSettingsBox();

    return box.get('darkMode', defaultValue: false) ?? false;
  }

  Future<void> saveFontSize(double size) async {
    final box = await local.getSettingsBox();

    await box.put('fontSize', size);
  }

  Future<double> getFontSize() async {
    final box = await local.getSettingsBox();

    return box.get('fontSize', defaultValue: 18.0) ?? 18.0;
  }
}
