import '../database/daos/settings_dao.dart';
import '../database/app_database.dart';

class SettingsRepository {
  final SettingsDao _dao;

  const SettingsRepository(this._dao);

  Future<Setting?> getSettings() {
    return _dao.getSettings();
  }

  Future<void> saveSettings(SettingsCompanion companion) {
    return _dao.saveSettings(companion);
  }

  Future<void> updateTheme(String theme) {
    return _dao.updateTheme(theme);
  }

  Future<void> updateFontFamily(String fontFamily) {
    return _dao.updateFontFamily(fontFamily);
  }

  Future<void> updateFontSize(double size) {
    return _dao.updateFontSize(size);
  }

  Future<void> updateLineHeight(double lineHeight) {
    return _dao.updateLineHeight(lineHeight);
  }
}