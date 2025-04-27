import 'dart:io';
import 'package:flutter/material.dart';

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
    return Container(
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
    );
  }
}
