import 'package:drift/drift.dart';

import '../app_database.dart';
import '../tables/settings.dart';

part 'settings_dao.g.dart';

@DriftAccessor(tables: [Settings])
class SettingsDao extends DatabaseAccessor<AppDatabase>
    with _$SettingsDaoMixin {
  SettingsDao(super.db);

  Future<Setting?> getSettings() {
    return select(settings).getSingleOrNull();
  }

  Stream<Setting?> watchSettings() {
    return select(settings).watchSingleOrNull();
  }

  Future<void> updateSettings(
    SettingsCompanion companion,
  ) {
    return update(settings).replace(companion);
  }
}