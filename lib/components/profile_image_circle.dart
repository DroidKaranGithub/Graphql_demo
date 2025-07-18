import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_avatar_connex/localization_service.dart';

class ProfileImageCircle extends StatelessWidget {
  const ProfileImageCircle({
    super.key,
    this.imagePath,
    this.size = 240,
    this.borderColor = const Color.fromARGB(255, 228, 162, 239),
  });

  final String? imagePath;
  final double size;
  final Color borderColor;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      label: LocalizationService.translate('user_profile_image'),
      child: Container(
        width: size,
        height: size,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          border: Border.all(
            color: borderColor,
          ),
          image: imagePath != null
              ? DecorationImage(
                  image: imagePath!.startsWith('assets/')
                      ? AssetImage(imagePath!) as ImageProvider
                      : FileImage(
                          FileSystemEntity.isFileSync(imagePath!)
                              ? File(imagePath!)
                              : File('assets/images/icons/profile_img.png'),
                        ),
                  fit: BoxFit.cover,
                )
              : const DecorationImage(
                  image: AssetImage('assets/images/icons/profile_img.png'),
                  fit: BoxFit.cover,
                ),
        ),
      ),
    );
  }
}
