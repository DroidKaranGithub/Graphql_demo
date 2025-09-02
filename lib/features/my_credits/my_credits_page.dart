import 'package:flutter/material.dart';
import 'package:flutter_avatar_connex/utils/color_const.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class MyCreditsPage extends ConsumerWidget {
  const MyCreditsPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return DefaultTabController(
      length: 2,
      child: Scaffold(
        backgroundColor: ColorConst.appBgColor,
      ),
    );
  }
}
