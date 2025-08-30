import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_avatar_connex/core/logging/app_logger.dart';
import 'package:flutter_avatar_connex/localization_service.dart';
import 'package:flutter_avatar_connex/utils/color_const.dart';
import 'package:flutter_avatar_connex/utils/image_const.dart';
import 'package:flutter_avatar_connex/utils/url_validator.dart';

class GradientBorderAvatar extends StatelessWidget {
  const GradientBorderAvatar({
    this.height = 40,
    this.width = 40,
    this.imageUrl = ImageConst.demoImage1Logo,
    super.key,
  });

  final double? height;
  final double? width;
  final String? imageUrl;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Semantics(
        label: LocalizationService.translate('circle_avatar'),
        child: Container(
          width: width,
          height: height,
          decoration: const BoxDecoration(
            border: Border(
              top: BorderSide(width: 0.2, color: Colors.transparent),
              left: BorderSide(width: 0.2, color: Colors.transparent),
              right: BorderSide(width: 0.2, color: Colors.transparent),
              bottom: BorderSide(width: 0.2, color: Colors.transparent),
            ),
            shape: BoxShape.circle,
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [
                Color(0xFF9557F1),
                Color(0xFFFFFFFF),
              ],
            ),
          ),
          child: Padding(
            padding: const EdgeInsets.all(2),
            child: Container(
              decoration: const BoxDecoration(
                shape: BoxShape.circle,
                color: ColorConst.cardBgColor,
              ),
              child: ClipOval(
                child: isValidImageUrl(imageUrl)
                    ? CachedNetworkImage(
                        fit: BoxFit.cover,
                        imageUrl: imageUrl ?? '',
                        progressIndicatorBuilder:
                            (context, url, downloadProgress) => Center(
                          child: SizedBox(
                            height: 15,
                            width: 15,
                            child: CircularProgressIndicator(
                              strokeWidth: 1,
                              value: downloadProgress.progress,
                            ),
                          ),
                        ),
                        errorWidget: (context, url, error) => const Icon(
                          Icons.image_not_supported,
                          color: Colors.white,
                        ),
                      )
                    : Image.asset(
                        imageUrl ?? ImageConst.demoImage1Logo,
                        fit: BoxFit.cover,
                      ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
