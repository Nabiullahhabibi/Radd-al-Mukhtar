import 'package:drift/drift.dart';

import '../app_database.dart';
import '../tables/settings.dart';

part 'settings_dao.g.dart';

@DriftAccessor(
  tables: [
    Settings,
  ],
)
class SettingsDao extends DatabaseAccessor<AppDatabase>
    with _$SettingsDaoMixin {
  SettingsDao(super.db);

  Future<Setting?> getSettings() {
    return select(settings).getSingleOrNull();
  }

  Future<void> saveSettings(SettingsCompanion companion) async {
    await into(settings).insertOnConflictUpdate(companion);
  }

  Future<void> updateTheme(String theme) async {
    await (update(settings)
          ..where((tbl) => tbl.id.equals(1)))
        .write(
      SettingsCompanion(
        theme: Value(theme),
      ),
    );
  }

  Future<void> updateFontFamily(String fontFamily) async {
    await (update(settings)
          ..where((tbl) => tbl.id.equals(1)))
        .write(
      SettingsCompanion(
        fontFamily: Value(fontFamily),
      ),
    );
  }

  Future<void> updateFontSize(double size) async {
    await (update(settings)
          ..where((tbl) => tbl.id.equals(1)))
        .write(
      SettingsCompanion(
        fontSize: Value(size),
      ),
    );
  }

  Future<void> updateLineHeight(double lineHeight) async {
    await (update(settings)
          ..where((tbl) => tbl.id.equals(1)))
        .write(
      SettingsCompanion(
        lineHeight: Value(lineHeight),
      ),
    );
  }
}