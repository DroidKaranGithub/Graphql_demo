import 'package:flutter/material.dart';
import 'package:flutter_avatar_connex/features/favorites_page/fan_favourite_viewmodel.dart';
import 'package:flutter_avatar_connex/features/favorites_page/widgets/favorites_list.dart';
import 'package:flutter_avatar_connex/localization_service.dart';
import 'package:flutter_avatar_connex/utils/color_const.dart';
import 'package:flutter_avatar_connex/utils/text_style.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

class FavoritesPage extends ConsumerWidget {
  const FavoritesPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final viewModel = ref.watch(fanFavriteViewModelProvider);
    return Scaffold(
      backgroundColor: ColorConst.appBgColor,
      appBar: AppBar(
        backgroundColor: ColorConst.appBgColor,
        leading: IconButton(
          tooltip: LocalizationService.translate('back_arrow'),
          onPressed: () {
            context.pop();
          },
          icon: Icon(
            semanticLabel: LocalizationService.translate('back_arrow'),
            Icons.arrow_back,
            color: Colors.white,
          ),
        ),
        title: Text(
          LocalizationService.translate('favorites'),
          style: size18W700(
            textColor: Colors.white,
            letterSpacing: 0.2,
          ),
        ),
        centerTitle: true,
      ),
      body: viewModel.isLoading
          ? const SizedBox.expand(
              child: Center(
                child: CircularProgressIndicator(),
              ),
            )
          : FavoritesList(
              favoriteInfluencers: viewModel.favoriteInfluencers!,
            ),
    );
  }
}
