import 'dart:async';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'core/config/app_config.dart';
import 'core/database/app_database_owner.dart';
import 'core/network/dio_client.dart';
import 'core/repositories/foundation_repository.dart';
import 'core/repositories/theme_repository.dart';
import 'core/storage/preferences_service.dart';
import 'core/storage/secure_storage_service.dart';
import 'core/theme/app_theme.dart';
import 'features/foundation/providers/foundation_view_model.dart';
import 'features/foundation/providers/theme_view_model.dart';
import 'features/foundation/screens/foundation_view.dart';
import 'features/foundation/screens/preview_view.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) => MultiProvider(
    providers: [
      Provider(create: (_) => PreferencesService()),
      Provider(create: (_) => SecureStorageService()),
      Provider(
        create: (_) => AppDatabaseOwner(),
        dispose: (_, db) => unawaited(db.close()),
      ),
      Provider(
        create: (_) => DioClient(const AppConfig()),
        dispose: (_, client) => client.close(),
      ),
      Provider(
        create: (context) =>
            ThemeRepository(context.read<PreferencesService>()),
      ),
      Provider(
        create: (context) => FoundationRepository(
          context.read<ThemeRepository>(),
          context.read<SecureStorageService>(),
          context.read<AppDatabaseOwner>(),
          context.read<DioClient>(),
        ),
      ),
      ChangeNotifierProvider(
        create: (context) => ThemeViewModel(context.read<ThemeRepository>()),
      ),
      ChangeNotifierProvider(
        create: (context) =>
            FoundationViewModel(context.read<FoundationRepository>().initialize)
              ..start(),
      ),
    ],
    child: const _FoundationRoot(),
  );
}

class FoundationApp extends StatefulWidget {
  const FoundationApp({
    super.key,
    required this.viewModel,
    this.themeViewModel,
  });
  final FoundationViewModel viewModel;
  final ThemeViewModel? themeViewModel;
  @override
  State<FoundationApp> createState() => _FoundationAppState();
}

class _FoundationAppState extends State<FoundationApp> {
  @override
  void initState() {
    super.initState();
    unawaited(widget.viewModel.start());
  }

  @override
  Widget build(BuildContext context) => MultiProvider(
    providers: [
      ChangeNotifierProvider.value(value: widget.viewModel),
      if (widget.themeViewModel != null)
        ChangeNotifierProvider.value(value: widget.themeViewModel!),
    ],
    child: const _FoundationRoot(),
  );
}

class _FoundationRoot extends StatelessWidget {
  const _FoundationRoot();
  @override
  Widget build(BuildContext context) {
    final startup = context.watch<FoundationViewModel>();
    final theme = context.watch<ThemeViewModel?>();
    final mode = theme?.mode ?? startup.initialTheme;
    return MaterialApp(
      theme: AppTheme.light,
      darkTheme: AppTheme.dark,
      themeMode: mode == ThemePreference.dark
          ? ThemeMode.dark
          : ThemeMode.light,
      title: '알약 정보',
      routes: {
        '/': (_) => const FoundationView(),
        '/preview': (_) => const PreviewView(),
      },
      onUnknownRoute: (_) => MaterialPageRoute<void>(
        builder: (context) => Scaffold(
          appBar: AppBar(title: const Text('화면을 찾을 수 없습니다.')),
          body: Center(
            child: FilledButton(
              onPressed: () =>
                  Navigator.of(context).popUntil((route) => route.isFirst),
              child: const Text('기본 화면으로 돌아가기'),
            ),
          ),
        ),
      ),
    );
  }
}
