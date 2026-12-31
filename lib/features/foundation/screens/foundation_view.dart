import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/foundation_view_model.dart';
import '../providers/theme_view_model.dart';
import '../../../core/repositories/theme_repository.dart';

class FoundationView extends StatelessWidget {
  const FoundationView({super.key});

  @override
  Widget build(BuildContext context) {
    final vm = context.watch<FoundationViewModel>();
    final theme = context.watch<ThemeViewModel?>();
    return Scaffold(
      appBar: AppBar(title: const Text('알약 정보')),
      body: SafeArea(
        child: Center(
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: switch (vm.state) {
              FoundationState.initializing => const Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  CircularProgressIndicator(),
                  SizedBox(height: 16),
                  Text('준비 중'),
                ],
              ),
              FoundationState.failed => Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Text('초기화에 실패했습니다.'),
                  const SizedBox(height: 16),
                  FilledButton(onPressed: vm.retry, child: const Text('다시 시도')),
                ],
              ),
              FoundationState.ready => Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    '공통 기반',
                    style: Theme.of(context).textTheme.headlineSmall,
                  ),
                  if (theme != null) ...[
                    const SizedBox(height: 16),
                    SwitchListTile(
                      key: const Key('theme-switch'),
                      title: const Text('어두운 테마'),
                      value:
                          (theme.mode ?? vm.initialTheme) ==
                          ThemePreference.dark,
                      onChanged: theme.saving
                          ? null
                          : (value) => theme.setMode(
                              value
                                  ? ThemePreference.dark
                                  : ThemePreference.light,
                            ),
                    ),
                    if (theme.hasError) const Text('테마를 저장할 수 없습니다.'),
                  ],
                  const SizedBox(height: 16),
                  FilledButton(
                    onPressed: () =>
                        Navigator.of(context).pushNamed('/preview'),
                    child: const Text('화면 이동 확인'),
                  ),
                ],
              ),
            },
          ),
        ),
      ),
    );
  }
}
