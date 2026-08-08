import '../database/app_database.dart';
import '../database/daos/settings_dao.dart';

class SettingsRepository {
  final SettingsDao _settingsDao;

  const SettingsRepository(this._settingsDao);

  // ----------------------------------------------------------
  // Settings
  // ----------------------------------------------------------

  Future<Setting?> getSettings() {
    return _settingsDao.getSettings();
  }

  Stream<Setting?> watchSettings() {
    return _settingsDao.watchSettings();
  }

  Future<void> updateSettings(
    SettingsCompanion companion,
  ) {
    return _settingsDao.updateSettings(companion);
  }
}