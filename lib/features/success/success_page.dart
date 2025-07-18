import 'package:flutter/material.dart';
import 'package:flutter_avatar_connex/components/common_button.dart';
import 'package:flutter_avatar_connex/localization_service.dart';
import 'package:flutter_svg/flutter_svg.dart';

class SuccessPage extends StatelessWidget {
  const SuccessPage({
    this.message =
        '''Thank you for setting up Multi-\nfactor Authentication on AvatarConnex.''',
    this.onContinue,
    super.key,
  });
  final String message;
  final VoidCallback? onContinue;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            Color(0xFF0A0118),
            Color(0xFF2A0E60),
          ],
        ),
      ),
      child: Scaffold(
        backgroundColor: Colors.transparent,
        body: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Column(
            children: [
              const SizedBox(height: 40),
              Text(
               semanticsLabel:  LocalizationService.translate('success'),
                LocalizationService.translate('success'),
                style: const TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF9557F1),
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 80),
              SizedBox(
                width: 120,
                height: 120,
                child: SvgPicture.asset(
                   semanticsLabel: LocalizationService.translate(
                                'check_circle_icon',
                              ),
                  'assets/images/icons/check_circle.svg',
                  width: 120,
                  height: 120,
                ),
              ),
              const SizedBox(height: 80),
              Text(
                message,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.normal,
                  color: Colors.white,
                  height: 1.5,
                ),
              ),
              const Spacer(),
              CommonButton(
                 semanticsLabel: LocalizationService.translate(
                    'continue_button',
                  ),
                text: LocalizationService.translate('continue'),
                onPressed: onContinue ??
                    () {
                      Navigator.of(context).pop();
                    },
                buttonKey: const Key('continue_button'),
                backgroundColor: const Color(0xFF9557F1),
              ),
              const SizedBox(height: 24),
            ],
          ),
        ),
      ),
    );
  }
}
