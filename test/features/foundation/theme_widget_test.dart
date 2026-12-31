import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:healthy_application/core/repositories/theme_repository.dart';
import 'package:healthy_application/core/storage/preferences_service.dart';
import 'package:healthy_application/features/foundation/providers/foundation_view_model.dart';
import 'package:healthy_application/features/foundation/providers/theme_view_model.dart';
import 'package:healthy_application/main.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  testWidgets('테마 전환·화면 왕복·재생성 후 복원', (tester) async {
    SharedPreferences.setMockInitialValues({});
    final repo = ThemeRepository(PreferencesService());
    var startup = FoundationViewModel(repo.load);
    var theme = ThemeViewModel(repo);
    await tester.pumpWidget(
      FoundationApp(viewModel: startup, themeViewModel: theme),
    );
    await tester.pumpAndSettle();
    expect(
      Theme.of(tester.element(find.text('공통 기반'))).brightness,
      Brightness.light,
    );
    await tester.tap(find.byKey(const Key('theme-switch')));
    await tester.pumpAndSettle();
    expect(
      Theme.of(tester.element(find.text('공통 기반'))).brightness,
      Brightness.dark,
    );
    await tester.tap(find.text('화면 이동 확인'));
    await tester.pumpAndSettle();
    expect(
      Theme.of(tester.element(find.text('검증 화면'))).brightness,
      Brightness.dark,
    );
    await tester.tap(find.byTooltip('뒤로'));
    await tester.pumpAndSettle();
    await tester.pumpWidget(const SizedBox());
    startup.dispose();
    theme.dispose();
    startup = FoundationViewModel(repo.load);
    theme = ThemeViewModel(repo);
    await tester.pumpWidget(
      FoundationApp(viewModel: startup, themeViewModel: theme),
    );
    await tester.pumpAndSettle();
    expect(
      Theme.of(tester.element(find.text('공통 기반'))).brightness,
      Brightness.dark,
    );
    await tester.pumpWidget(const SizedBox());
    startup.dispose();
    theme.dispose();
  });
}
