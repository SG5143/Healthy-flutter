import '../database/app_database_owner.dart';
import '../network/dio_client.dart';
import '../storage/secure_storage_service.dart';
import 'theme_repository.dart';

class FoundationRepository {
  FoundationRepository(this._theme, this._secure, this._database, this.client);
  final ThemeRepository _theme;
  final SecureStorageService _secure;
  final AppDatabaseOwner _database;
  final DioClient client;
  ThemePreference? _loadedTheme;
  bool _secureReady = false;
  bool _databaseReady = false;

  Future<ThemePreference> initialize() async {
    _loadedTheme ??= await _theme.load();
    if (!_secureReady) {
      await _secure.prepare();
      _secureReady = true;
    }
    if (!_databaseReady) {
      await _database.prepare();
      _databaseReady = true;
    }
    return _loadedTheme!;
  }
}
