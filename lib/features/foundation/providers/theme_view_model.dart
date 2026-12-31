import 'package:flutter/foundation.dart';
import '../../../core/repositories/theme_repository.dart';

class ThemeViewModel extends ChangeNotifier {
  ThemeViewModel(this._repository);
  final ThemeRepository _repository;
  ThemePreference? _mode;
  ThemePreference? get mode => _mode;
  bool _saving = false;
  bool get saving => _saving;
  bool _hasError = false;
  bool get hasError => _hasError;
  bool _disposed = false;

  Future<void> setMode(ThemePreference mode) async {
    if (_saving || _disposed) return;
    _saving = true;
    _hasError = false;
    notifyListeners();
    try {
      await _repository.save(mode);
      _mode = mode;
    } catch (_) {
      _hasError = true;
    } finally {
      _saving = false;
      if (!_disposed) notifyListeners();
    }
  }

  @override
  void dispose() {
    _disposed = true;
    super.dispose();
  }
}
