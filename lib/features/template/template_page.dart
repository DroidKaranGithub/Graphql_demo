import 'package:flutter/material.dart';
import 'package:flutter_avatar_connex/features/template/template_viewmodel.dart';
import 'package:flutter_avatar_connex/l10n/l10n.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// 计数器页面
class TemplatePage extends ConsumerWidget {
  const TemplatePage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    // 监听 CounterViewModel 的状态
    final counterState = ref.watch(templateViewModelProvider);

    return Scaffold(
      appBar: AppBar(title: Text(l10n.counterAppBarTitle)),
      body: Center(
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

/// 计数器文本显示
class CounterText extends StatelessWidget {
  final int count;

  const CounterText({super.key, required this.count});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Text('$count', style: theme.textTheme.displayLarge);
  }
}
