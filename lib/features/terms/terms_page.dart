import 'package:flutter/material.dart';
import 'package:flutter_avatar_connex/components/app_bar.dart';
import 'package:flutter_avatar_connex/components/common_button.dart';
import 'package:flutter_avatar_connex/features/terms/terms_viewmodel.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class TermsPage extends ConsumerWidget {
  const TermsPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final termsState = ref.watch(termsViewModelProvider);

    return Scaffold(
      backgroundColor: const Color(0xFF08021E),
      appBar: CommonAppBar(
        key: const Key('terms_app_bar'),
        onBackPressed: () =>
            ref.read(termsViewModelProvider.notifier).goBack(context),
      ),
      body: Row(
        children: [
          Expanded(
            flex: 1,
            child: _buildAgeConfirmationSection(context, ref, termsState),
          ),
          Expanded(
            flex: 1,
            child: _buildTermsSection(context, ref, termsState),
          ),
        ],
      ),
    );
  }

  Widget _buildAgeConfirmationSection(
      BuildContext context, WidgetRef ref, termsState) {
    return Padding(
      padding: const EdgeInsets.all(24),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Text(
            'Welcome to',
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
          const Text(
            'AvatarConnex',
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: Color(0xFF9557F1),
            ),
          ),
          const SizedBox(height: 40),
          Container(
            width: 120,
            height: 120,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(color: const Color(0xFF9557F1)),
            ),
            child: const Center(
              child: Text(
                '18+',
                style: TextStyle(
                  fontSize: 48,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF9557F1),
                ),
              ),
            ),
          ),
          const SizedBox(height: 40),
          const Text(
            'Our content is meant for',
            style: TextStyle(
              fontSize: 16,
              color: Colors.white,
            ),
          ),
          const Text(
            'users age 18 and older.',
            style: TextStyle(
              fontSize: 16,
              color: Colors.white,
            ),
          ),
          const SizedBox(height: 24),
          GestureDetector(
            onTap: () => ref
                .read(termsViewModelProvider.notifier)
                .toggleAgeConfirmation(),
            child: RichText(
              text: TextSpan(
                children: [
                  const TextSpan(
                    text: 'By continuing, you agree to our ',
                    style: TextStyle(
                      fontSize: 14,
                      color: Colors.white70,
                    ),
                  ),
                  TextSpan(
                    text: 'Terms of Use',
                    style: TextStyle(
                      fontSize: 14,
                      color: const Color(0xFF9557F1),
                      decoration: TextDecoration.underline,
                    ),
                  ),
                  const TextSpan(
                    text: ' and acknowledge that you understand the ',
                    style: TextStyle(
                      fontSize: 14,
                      color: Colors.white70,
                    ),
                  ),
                  TextSpan(
                    text: 'Privacy Policy',
                    style: TextStyle(
                      fontSize: 14,
                      color: const Color(0xFF9557F1),
                      decoration: TextDecoration.underline,
                    ),
                  ),
                  const TextSpan(
                    text: '.',
                    style: TextStyle(
                      fontSize: 14,
                      color: Colors.white70,
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 40),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              CommonButton(
                text: 'Back',
                onPressed: () =>
                    ref.read(termsViewModelProvider.notifier).goBack(context),
                backgroundColor: Colors.transparent,
                isFullWidth: false,
                padding: const EdgeInsets.symmetric(horizontal: 24),
              ),
              CommonButton(
                text: 'Accept',
                onPressed: () => ref
                    .read(termsViewModelProvider.notifier)
                    .acceptTerms(context),
                backgroundColor: const Color(0xFF9557F1),
                isFullWidth: false,
                padding: const EdgeInsets.symmetric(horizontal: 24),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildTermsSection(BuildContext context, WidgetRef ref, termsState) {
    return Container(
      color: const Color(0xFF100430),
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              IconButton(
                icon: const Icon(
                  Icons.arrow_back,
                  color: Colors.white,
                ),
                onPressed: () {},
              ),
              const SizedBox(width: 8),
              const Text(
                'Terms of Use',
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
            ],
          ),
          const SizedBox(height: 24),
          Expanded(
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Welcome to AvatarConnex! We provide an online marketplace for users to discover and commission digital avatars from talented 3D artists. Please read these Talent Terms of Use. If you have "any questions" about any of this, you can contact us at support@AvatarConnexapp.me, and we\'ll do our best to help. The AvatarConnex website is owned and provided by a company with a much longer corporate name. Instead, we\'ll refer to the company as "AvatarConnex". And when we say "we," "us," "our," that\'s also referring to the company. We encourage you to read these Talent Terms, our Privacy Policy, Acceptable Use Policy and our Community Guidelines, carefully because they - along with our other posted policies - govern your interaction with our website (www.AvatarConnex.com) (the "Site"), the other features and software and technologies we provide, including any web-based, computer or mobile application (collectively, the "App") we provide, and our Services. These Terms are easier to read. We use the word "Services" here to collectively describe and encompass our Site, the App, the other features and software and technologies we provide, and our communications with you. These Talent Terms apply solely to Talent users. If you do not understand and accept these Talent Terms and you accept and agree to be bound and abide by these Talent Terms. If you do not agree with any part of the Talent Terms, you must not use the Services.',
                    style: TextStyle(
                      fontSize: 14,
                      color: Colors.white70,
                    ),
                  ),
                  const SizedBox(height: 16),
                  const Text(
                    'Important Notice Regarding Arbitration',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                  const SizedBox(height: 8),
                  const Text(
                    'PLEASE READ THESE TALENT TERMS OF USE CAREFULLY, AS THEY CONTAIN AN AGREEMENT TO ARBITRATE AND OTHER IMPORTANT INFORMATION REGARDING YOUR LEGAL RIGHTS, REMEDIES, AND OBLIGATIONS.',
                    style: TextStyle(
                      fontSize: 14,
                      color: Colors.white70,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
