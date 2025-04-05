import 'package:flutter/material.dart';
import 'package:flutter_avatar_connex/features/auth/auth_repository.dart';
import 'package:flutter_avatar_connex/features/template/template_viewmodel.dart';
import 'package:flutter_avatar_connex/l10n/l10n.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

class TemplatePage extends ConsumerWidget {
  const TemplatePage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final counterState = ref.watch(templateViewModelProvider);

    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.counterAppBarTitle, key: const Key('template_page_title')),
        actions: [
          IconButton(
            key: const Key('logout_button'),
            icon: const Icon(Icons.logout),
            onPressed: () async {
              await ref.read(authRepositoryProvider).logout();
              if (context.mounted) {
                context.go('/login');
              }
            },
            tooltip: '登出',
          ),
        ],
      ),
      body: Center(
        key: const Key('template_page_body'),
        child: counterState.isLoading
            ? const CircularProgressIndicator()
            : CounterText(count: counterState.count),
      ),
      floatingActionButton: Column(
        mainAxisAlignment: MainAxisAlignment.end,
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          FloatingActionButton(
            onPressed: () =>
                ref.read(templateViewModelProvider.notifier).increment(),
            child: const Icon(Icons.add),
          ),
          const SizedBox(height: 8),
          FloatingActionButton(
            onPressed: () =>
                ref.read(templateViewModelProvider.notifier).decrement(),
            child: const Icon(Icons.remove),
          ),
        ],
      ),
    );
  }
}

class CounterText extends StatelessWidget {
  final int count;

  const CounterText({super.key, required this.count});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Text('$count', style: theme.textTheme.displayLarge);
  }
}
