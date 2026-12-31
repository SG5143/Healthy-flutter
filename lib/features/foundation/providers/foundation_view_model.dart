import 'dart:async';
import 'package:flutter/foundation.dart';
import '../../../core/repositories/theme_repository.dart';

enum FoundationState { initializing, ready, failed }

class FoundationViewModel extends ChangeNotifier {
  FoundationViewModel(this._initialize);
  final Future<ThemePreference> Function() _initialize;
  FoundationState _state = FoundationState.initializing;
  FoundationState get state => _state;
  ThemePreference _initialTheme = ThemePreference.light;
  ThemePreference get initialTheme => _initialTheme;
  Future<void>? _running;
  bool _disposed = false;

  Future<void> start() {
    if (_disposed || _state == FoundationState.ready) return Future.value();
    if (_running != null) return _running!;
    final completion = Completer<void>();
    _running = completion.future;
    unawaited(
      _run().whenComplete(() {
        _running = null;
        completion.complete();
      }),
    );
    return completion.future;
  }

  Future<void> retry() => start();

  Future<void> _run() async {
    _state = FoundationState.initializing;
    if (!_disposed) notifyListeners();
    try {
      _initialTheme = await _initialize();
      _state = FoundationState.ready;
    } catch (_) {
      _state = FoundationState.failed;
    }
    if (!_disposed) notifyListeners();
  }

  @override
  void dispose() {
    _disposed = true;
    super.dispose();
  }
}
